module HigherOrderFunctionToFile where

import System.Random
import Data.List (intercalate)

-- Función de orden superior que aplica una función a una lista y la guarda en un archivo con nombre aleatorio
applyAndSaveRandomly :: (Show a, Show b) => (a -> b) -> [a] -> IO ()
applyAndSaveRandomly func lst = do
    -- Generar un nombre de archivo aleatorio
    randomName <- generateRandomFileName
    let fileName = randomName ++ ".txt"
    
    -- Aplicar la función a la lista
    let result = map func lst
    
    -- Guardar el resultado en el archivo
    writeFile fileName (intercalate "\n" (map show result))
    putStrLn $ "Resultado guardado en: " ++ fileName

-- Función auxiliar para generar un nombre de archivo aleatorio
generateRandomFileName :: IO String
generateRandomFileName = do
    -- Generar una lista de 10 caracteres aleatorios
    gen <- newStdGen
    let randomChars = take 10 (randomRs ('a', 'z') gen)
    return $ "output_" ++ randomChars