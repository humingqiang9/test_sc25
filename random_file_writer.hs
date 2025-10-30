import System.Random
import Data.Time
import Data.Char (isAlphaNum)
import Control.Monad (when)
import qualified System.IO

-- Gera um nome de arquivo aleatório
generateRandomFileName :: IO String
generateRandomFileName = do
    -- Gera um número aleatório
    randomNum <- randomRIO (100000, 999999) :: IO Int
    -- Obtém timestamp atual
    currentTime <- getCurrentTime
    let timestamp = formatTime defaultTimeLocale "%Y%m%d_%H%M%S" currentTime
    return $ "output_" ++ timestamp ++ "_" ++ show randomNum ++ ".txt"

-- Função principal
main :: IO ()
main = do
    putStrLn "Digite o texto que deseja salvar (pressione Ctrl+D para finalizar):"
    
    -- Lê múltiplas linhas de entrada do usuário
    content <- getMultiLineInput
    putStrLn $ "Conteúdo recebido: " ++ content
    
    -- Gera nome de arquivo aleatório
    fileName <- generateRandomFileName
    putStrLn $ "Salvando em: " ++ fileName
    
    -- Escreve conteúdo no arquivo
    writeFile fileName content
    putStrLn "Arquivo salvo com sucesso!"

-- Função para ler múltiplas linhas de entrada até EOF
getMultiLineInput :: IO String
getMultiLineInput = do
    line <- getLine
    rest <- getMultiLineInput'
    return (line ++ "\n" ++ rest)
  where
    getMultiLineInput' = do
        isEOF <- System.IO.isEOF
        if isEOF
            then return ""
            else do
                line <- getLine
                rest <- getMultiLineInput'
                return (line ++ "\n" ++ rest)
