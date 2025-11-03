module Main where

import System.Random
import Data.List (intercalate)

-- Función de orden superior que aplica una función a una lista y guarda el resultado en un archivo con nombre aleatorio
applyAndSave :: (a -> b) -> [a] -> IO ()
applyAndSave func lst = do
    -- Aplicar la función a la lista
    let result = map func lst
    
    -- Generar un nombre de archivo aleatorio
    randomName <- generateRandomFileName
    
    -- Convertir el resultado a string y guardarlo en el archivo
    writeFile randomName (show result)
    putStrLn $ "Resultado guardado en: " + randomName

-- Función auxiliar para generar un nombre de archivo aleatorio
generateRandomFileName :: IO String
generateRandomFileName = do
    gen <- getStdGen
    let (randomInt, newGen) = randomR (1000, 9999) gen
    setStdGen newGen
    return $ "output_" ++ show randomInt ++ ".txt"

-- Ejemplo de uso
main :: IO ()
main = do
    let numbers = [1, 2, 3, 4, 5]
    let square x = x * x
    applyAndSave square numbers