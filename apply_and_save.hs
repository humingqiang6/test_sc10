-- Función de orden superior que aplica una función a una lista
-- y guarda el resultado en un archivo con nombre aleatorio

import System.Random (randomRIO)
import System.IO (writeFile)
import Text.Printf (printf)
import Control.Monad (replicateM)

-- | Genera un nombre de archivo aleatorio con extensión .txt
generateRandomFileName :: IO String
generateRandomFileName = do
    chars <- replicateM 8 randomChar
    return $ "output_" ++ chars ++ ".txt"
  where
    randomChar :: IO Char
    randomChar = do
        idx <- randomRIO (0, length charsPool - 1)
        return $ charsPool !! idx
    charsPool = ['a'..'z'] ++ ['0'..'9']

-- | Función de orden superior que:
--   1. Aplica una función (a -> b) a cada elemento de una lista [a]
--   2. Convierte los resultados a String usando show
--   3. Guarda el resultado en un archivo con nombre aleatorio
applyAndSave :: Show b => (a -> b) -> [a] -> IO FilePath
applyAndSave f xs = do
    let result = map f xs
    fileName <- generateRandomFileName
    writeFile fileName (unlines $ map show result)
    return fileName

-- | Ejemplo de uso
main :: IO ()
main = do
    -- Ejemplo 1: Aplicar la función doble a una lista de números
    let numeros = [1, 2, 3, 4, 5]
    file1 <- applyAndSave (*2) numeros
    putStrLn $ "Resultado guardado en: " ++ file1
    
    -- Ejemplo 2: Aplicar una función que calcula cuadrados
    file2 <- applyAndSave (\x -> x * x) numeros
    putStrLn $ "Resultado guardado en: " ++ file2
    
    -- Ejemplo 3: Aplicar una función que convierte a texto
    let palabras = ["hola", "mundo", "haskell"]
    file3 <- applyAndSave length palabras
    putStrLn $ "Resultado guardado en: " ++ file3
