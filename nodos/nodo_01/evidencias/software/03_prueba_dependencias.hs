-- Prueba auxiliar de herramientas; no procesa datos del examen.
import qualified Data.ByteString.Char8 as B
import qualified Data.ByteString.Lazy.Char8 as L
import qualified Data.Map.Strict as M
import qualified Data.Set as S
import Control.DeepSeq (NFData (..), force)
import Control.Exception (ErrorCall, evaluate, try)
import Control.Monad (unless)
import Data.Char (ord)
import Data.List (sortBy, tails, foldl')
import Data.Ord (comparing, Down (..))
import GHC.Conc (getNumCapabilities)
import System.Environment (getArgs)
import System.IO
import Text.Printf (printf, hPrintf)

main :: IO ()
main = do
  args <- getArgs
  caps <- getNumCapabilities
  unless (args == [show caps]) $ fail "Cantidad de capabilities inesperada"
  let mapa = M.singleton (B.pack "prueba") (S.fromList [1,2,2 :: Int])
  _ <- evaluate (force mapa)
  unless (M.lookup (B.pack "prueba") mapa == Just (S.fromList [1,2])) $
    fail "Map/Set/ByteString: resultado inesperado"
  unless (L.toStrict (L.pack "ok") == B.pack "ok") $
    fail "ByteString lazy/strict: resultado inesperado"
  unless (sortBy (comparing Down) [1,3,2 :: Int] == [3,2,1]
          && foldl' (+) 0 [1,2,3 :: Int] == 6
          && length (tails [1,2 :: Int]) == 3 && ord 'A' == 65) $
    fail "Funciones de base: resultado inesperado"
  -- Si force recorre la estructura completa, detecta el error interior.
  profundidad <- try (evaluate (force [[1], [error "prueba deepseq"] :: [Int]]))
    :: IO (Either ErrorCall [[Int]])
  case profundidad of
    Left _ -> putStrLn "deepseq: evaluacion profunda comprobada"
    Right _ -> fail "deepseq no detecto el error interior"
  printf "Capacidades RTS: %d\n" caps
  hPrintf stdout "OK: base, bytestring, containers y deepseq\n"
