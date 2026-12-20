import System.Environment (getArgs)
import GHC.IO.Encoding (getLocaleEncoding)
import Data.Char (ord)

main :: IO ()
main = do
    [archivo] <- getArgs
    codificacion <- getLocaleEncoding

    putStrLn $ "Codificacion del entorno: " ++ show codificacion

    contenido <- readFile archivo

    putStrLn $ "Primer caracter (codigo Unicode): "
        ++ show (map ord (take 1 contenido))

    putStrLn $ "Cantidad de lineas: "
        ++ show (length (lines contenido))
