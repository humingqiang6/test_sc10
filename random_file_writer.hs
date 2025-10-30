import System.Random
import Data.Time
import Data.Time.Format
import System.IO
import Control.Monad (forM_)
import Text.Printf

-- Gera um nome de arquivo aleatório baseado em timestamp e número aleatório
generateRandomFileName :: IO String
generateRandomFileName = do
    -- Obtém o timestamp atual
    currentTime <- getCurrentTime
    let timeStr = formatTime defaultTimeLocale "%Y%m%d_%H%M%S" currentTime
    
    -- Gera um número aleatório
    randomNum <- randomRIO (1000, 9999) :: IO Int
    
    -- Combina timestamp e número aleatório para formar o nome do arquivo
    return $ printf "user_input_%s_%04d.txt" timeStr randomNum

-- Lê entrada do usuário até que uma linha vazia seja digitada
readUserInput :: IO String
readUserInput = do
    putStrLn "Digite sua entrada (pressione Enter em uma linha vazia para finalizar):"
    lines <- readLines []
    return $ unlines lines
  where
    readLines acc = do
        line <- getLine
        if null line
            then return (reverse acc)
            else readLines (line:acc)

main :: IO ()
main = do
    -- Lê a entrada do usuário
    userInput <- readUserInput
    
    -- Gera um nome de arquivo aleatório
    fileName <- generateRandomFileName
    
    -- Escreve a entrada no arquivo
    writeFile fileName userInput
    
    putStrLn $ "Entrada salva no arquivo: " ++ fileName