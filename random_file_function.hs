import System.Random
import Control.Monad
import Data.Time
import Text.Printf

-- Función de orden superior que aplica una función a una lista y guarda el resultado en un archivo con nombre aleatorio
applyAndSaveRandom :: (Show a, Show b) => (a -> b) -> [a] -> IO ()
applyAndSaveRandom func lst = do
    -- Aplicar la función a la lista
    let result = map func lst
    
    -- Generar un nombre de archivo aleatorio basado en la hora actual y un número aleatorio
    currentTime <- getCurrentTime
    randomNum <- randomIO :: IO Int
    let fileName = printf "output_%s_%d.txt" (formatTime defaultTimeLocale "%Y%m%d_%H%M%S" currentTime) randomNum
    
    -- Escribir el resultado en el archivo
    writeFile fileName (show result)
    putStrLn $ "Resultado guardado en: " ++ fileName

-- Ejemplo de uso
main :: IO ()
main = do
    let numbers = [1, 2, 3, 4, 5]
    let square x = x * x
    
    applyAndSaveRandom square numbers