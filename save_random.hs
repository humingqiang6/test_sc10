import System.Random (newStdGen, randomRs)
import System.IO (hPutStrLn, openFile, IOMode(WriteMode))
import System.FilePath ((</>))

-- Gera um nome aleatório de 8 caracteres
gerarNomeAleatorio :: IO String
gerarNomeAleatorio = do
    gen <- newStdGen
    let chars = ['a'..'z'] ++ ['0'..'9']
    let nome = take 8 (randomRs ('a', 'z') gen)
    return nome

-- Salva entrada do usuário em um arquivo com nome aleatório
salvarEntrada :: IO ()
salvarEntrada = do
    putStrLn "Digite algo para salvar (pressione Enter para finalizar):"
    entrada <- getLine
    
    -- Cria um diretório temporário e salva o arquivo lá
    dir <- getTemporaryDirectory
    nome <- gerarNomeAleatorio
    let arquivo = dir </> nome
    
    -- Abre o arquivo e escreve a entrada
    hdl <- openFile arquivo WriteMode
    hPutStrLn hdl entrada
    hClose hdl
    
    putStrLn $ "Entrada salva com sucesso em: " ++ arquivo

-- Programa principal
main :: IO ()
main = salvarEntrada
