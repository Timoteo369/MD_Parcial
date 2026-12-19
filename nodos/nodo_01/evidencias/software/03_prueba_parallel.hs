-- Prueba auxiliar independiente; requiere el paquete parallel.
import Control.DeepSeq (force)
import Control.Exception (evaluate)
import Control.Monad (unless)
import Control.Parallel.Strategies (parMap, rdeepseq)
import GHC.Conc (getNumCapabilities)
import System.Environment (getArgs)

main :: IO ()
main = do
  args <- getArgs
  caps <- getNumCapabilities
  unless (args == [show caps]) $ fail "Cantidad de capabilities inesperada"
  resultado <- evaluate (force (parMap rdeepseq (\n -> n*n) [1,2,3,4 :: Int]))
  unless (resultado == [1,4,9,16]) $ fail "parMap: resultado inesperado"
  putStrLn ("OK: parallel y deepseq; capacidades RTS: " ++ show caps)
