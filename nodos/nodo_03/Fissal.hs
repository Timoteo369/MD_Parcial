-- Fissal.hs (esqueleto del examen): reglas de asociacion sobre atenciones oncologicas FISSAL
-- Modos:
--   local      minsup minconf archivo1.csv archivo2.csv ...
--   particionar k archivo.csv
--   contar     salida.cnt archivo1 archivo2 ...
--   fusionar   minsup minconf nodo1.cnt nodo2.cnt ...
import qualified Data.ByteString.Char8 as B
import qualified Data.ByteString.Lazy.Char8 as L
import qualified Data.Map.Strict as M
import qualified Data.Set as S
import Control.DeepSeq (NFData (..))
import Control.Parallel.Strategies (parMap, rdeepseq)
import Data.Char (ord)
import Data.List (sortBy, tails, foldl')
import Data.Ord (comparing, Down (..))
import System.Environment (getArgs)
import System.IO
import Text.Printf (printf, hPrintf)

type Item     = B.ByteString
type Paciente = B.ByteString

-- Canasta de un paciente: edad minima y conjunto de items
data Canasta = Canasta !Int !(S.Set Item)

instance Semigroup Canasta where
  -- H3: edad minima y union de items
  Canasta e1 s1 <> Canasta e2 s2 = Canasta (min e1 e2) (S.union s1 s2)

instance NFData Canasta where
  rnf (Canasta _ s) = rnf s

-- Conteos: numero de canastas, conteo de items y de pares
data Conteos = Conteos !Int !(M.Map Item Int) !(M.Map (Item, Item) Int)

instance Semigroup Conteos where
  -- H6: sumar canastas, items y pares
  Conteos n1 a1 p1 <> Conteos n2 a2 p2 =
    Conteos (n1 + n2) (M.unionWith (+) a1 a2) (M.unionWith (+) p1 p2)

instance Monoid Conteos where
  mempty = Conteos 0 M.empty M.empty

instance NFData Conteos where
  rnf (Conteos n a p) = rnf n `seq` rnf a `seq` rnf p

---------------------------------------------------------------
-- 1. Lectura
---------------------------------------------------------------
servicio :: B.ByteString -> Item
servicio s
  | p "Consulta externa por"        = B.pack "S:CE_NOMED"
  | p "Consulta externa"            = B.pack "S:CE"
  | p "Apoyo al diagn"              = B.pack "S:DX"
  | p "Intervenci"                  = B.pack "S:QX_AMB"
  | p "Internamiento en EESS"       = B.pack "S:HOSP"
  | p "Internamiento con Estancia"  = B.pack "S:UCI"
  | p "Internamiento con"           = B.pack "S:QX_INTERN"
  | p "Atenci\195\179n por emergencia" = B.pack "S:EMERG"
  | otherwise                       = B.pack "S:OTRO"
  where p x = B.pack x `B.isPrefixOf` s

grupo :: B.ByteString -> Item
grupo g = B.append (B.pack "G:") (B.map espacio sinPrefijo)
  where sinPrefijo = maybe g id (B.stripPrefix (B.pack "CANCER DE ") g)
        espacio c  = if c == ' ' then '_' else c

region :: B.ByteString -> Item
region r
  | r `elem` map B.pack ["LIMA METROPOLITANA", "CALLAO"] = B.pack "LIMA"
  | otherwise                                           = B.pack "REGIONES"

edad :: Int -> Item
-- H1
edad e
  | e < 18    = B.pack "EDAD<18"
  | e < 40    = B.pack "EDAD18-39"
  | e < 60    = B.pack "EDAD40-59"
  | otherwise = B.pack "EDAD60+"

-- H2: convertir una linea del CSV en (paciente, canasta).
-- Columnas (desde 0): 0 documento, 4 region, 11 grupo de diagnostico,
-- 13 sexo, 14 edad, 16 servicio. Devuelve Nothing si la linea no es
-- valida (cabecera, numero de columnas distinto de 20, edad no numerica).
-- Items: servicio, grupo, region y SEXO:F / SEXO:M (la edad va aparte).
fila :: B.ByteString -> Maybe (Paciente, Canasta)
fila l = case B.split ';' l of
  cs@[doc,_,_,_,reg,_,_,_,_,_,_,grp,_,sexo,ed,_,serv,_,_,_]
    | length cs == 20, Just (e, resto) <- B.readInt ed, B.null resto ->
        Just (doc, Canasta e (S.fromList
          [ servicio serv, grupo grp, region reg
          , B.pack (if sexo == B.pack "Femenino" then "SEXO:F" else "SEXO:M") ]))
  _ -> Nothing

leerFilas :: FilePath -> IO [B.ByteString]
leerFilas f = do
  t <- L.readFile f
  return [ L.toStrict l' | l <- L.lines t
         , let l' = L.filter (/= '\r') l
         , not (L.null l') ]

---------------------------------------------------------------
-- 2. Canastas
---------------------------------------------------------------
canastas :: [B.ByteString] -> M.Map Paciente Canasta
-- H4: una canasta por paciente
canastas ls = M.fromListWith (<>) [ x | Just x <- map fila ls ]

items :: Canasta -> [Item]
items (Canasta e s) = S.toAscList (S.insert (edad e) s)

---------------------------------------------------------------
-- 3. Conteo (todos los items y todos los pares)
---------------------------------------------------------------
-- H5: contar canastas, cada item y cada par (x, y) con x < y.
-- Se cuentan TODOS los pares, sin poda (ver pregunta 4).
contar :: M.Map Paciente Canasta -> Conteos
contar = foldl' paso mempty . M.elems
  where
    paso (Conteos n a p) c =
      let is = items c   -- ordenados, por eso x < y en cada par
      in Conteos (n + 1)
           (foldl' (\acc i -> M.insertWith (+) i 1 acc) a is)
           (foldl' (\acc k -> M.insertWith (+) k 1 acc) p
                   [ (x, y) | (x : ys) <- tails is, y <- ys ])

---------------------------------------------------------------
-- 4. Reglas X -> Y con poda Apriori
---------------------------------------------------------------
data Regla = Regla { ant, cons :: Item, soporte, confianza, lift :: Double }

-- H7: reglas X -> Y (un item en cada lado) con
-- soporte >= minsup y confianza >= minconf, ordenadas por lift
-- de mayor a menor. Use la poda Apriori: solo pares de items frecuentes.
reglas :: Double -> Double -> Conteos -> [Regla]
reglas minsup minconf (Conteos n a p) =
  sortBy (comparing (Down . lift))
    [ Regla x y sup conf (conf / frac (a M.! y))
    | ((i, j), k) <- M.toList p
    , M.member i frecuentes, M.member j frecuentes   -- poda Apriori
    , let sup = frac k, sup >= minsup
    , (x, y) <- [(i, j), (j, i)]
    , let conf = fromIntegral k / fromIntegral (a M.! x), conf >= minconf ]
  where
    frac k = fromIntegral k / fromIntegral n
    frecuentes = M.filter (\k -> frac k >= minsup) a

mostrar :: Conteos -> [Regla] -> IO ()
mostrar (Conteos n a _) rs = do
  printf "Canastas: %d   items distintos: %d   reglas: %d\n" n (M.size a) (length rs)
  printf "%-16s -> %-16s %8s %8s %8s\n" "X" "Y" "soporte" "confianza" "lift"
  mapM_ (\r -> printf "%-16s -> %-16s %8.4f %8.4f %8.2f\n"
                 (B.unpack (ant r)) (B.unpack (cons r))
                 (soporte r) (confianza r) (lift r)) rs

---------------------------------------------------------------
-- 5. Archivos de conteos (.cnt) y particion por paciente
---------------------------------------------------------------
guardarConteos :: FilePath -> Conteos -> IO ()
guardarConteos f (Conteos n a p) = withFile f WriteMode $ \h -> do
  hPrintf h "N;%d\n" n
  mapM_ (\(i, k) -> hPrintf h "1;%s;%d\n" (B.unpack i) k) (M.toList a)
  mapM_ (\((i, j), k) -> hPrintf h "2;%s;%s;%d\n" (B.unpack i) (B.unpack j) k) (M.toList p)

leerConteos :: FilePath -> IO Conteos
leerConteos f = do
  ls <- B.lines <$> B.readFile f
  return (mconcat (map linea ls))
  where
    num = maybe 0 fst . B.readInt
    linea l = case B.split ';' l of
      [t, k] | t == B.pack "N"    -> Conteos (num k) M.empty M.empty
      [t, i, k] | t == B.pack "1" -> Conteos 0 (M.singleton i (num k)) M.empty
      [t, i, j, k] | t == B.pack "2" -> Conteos 0 M.empty (M.singleton (i, j) (num k))
      _ -> mempty

hashPaciente :: Paciente -> Int
hashPaciente = B.foldl' (\h c -> (h * 31 + ord c) `mod` 1000003) 7

particionar :: Int -> FilePath -> IO ()
particionar k f = do
  ls <- leerFilas f
  hs <- mapM (\j -> openFile (f ++ ".p" ++ show j) WriteMode) [0 .. k - 1]
  mapM_ (\l -> case fila l of
            Just (pac, _) -> B.hPutStrLn (hs !! (hashPaciente pac `mod` k)) l
            Nothing       -> return ()) ls
  mapM_ hClose hs

---------------------------------------------------------------
main :: IO ()
main = do
  args <- getArgs
  case args of
    ("local" : ms : mc : fs) -> do
      ms' <- mapM leerFilas fs
      let porArchivo = parMap rdeepseq canastas ms'
          c = contar (M.unionsWith (<>) porArchivo)
      mostrar c (reglas (read ms) (read mc) c)
    ["particionar", k, f] -> particionar (read k) f
    ("contar" : salida : fs) -> do
      ls <- concat <$> mapM leerFilas fs
      let c@(Conteos n _ _) = contar (canastas ls)
      guardarConteos salida c
      printf "%s: %d canastas\n" salida n
    ("fusionar" : ms : mc : cs) -> do
      c <- mconcat <$> mapM leerConteos cs
      mostrar c (reglas (read ms) (read mc) c)
    _ -> putStrLn "uso: local | particionar | contar | fusionar (ver enunciado)"
