{-# LANGUAGE OverloadedStrings #-}

import System.IO
import System.Random
import Data.Time
import Data.Char
import Control.Monad

-- Function to generate a random string of given length
generateRandomString :: Int -> IO String
generateRandomString len = do
    gen <- newStdGen
    let randomChars = take len $ randomRs ('a', 'z') gen
    return randomChars

-- Function to generate a random filename with timestamp
generateRandomFilename :: IO String
generateRandomFilename = do
    -- Get current time for unique identifier
    currentTime <- getCurrentTime
    let timeStr = formatTime defaultTimeLocale "%Y%m%d_%H%M%S" currentTime
    
    -- Generate a random string
    randomStr <- generateRandomString 8
    return $ "file_" ++ timeStr ++ "_" ++ randomStr ++ ".txt"

-- Main function to read user input and save to a random filename
main :: IO ()
main = do
    putStrLn "Digite sua entrada (pressione Ctrl+D para finalizar):"
    
    -- Read multi-line input from user until EOF
    userInput <- getContents
    
    -- Generate random filename
    randomFilename <- generateRandomFilename
    
    -- Write the input to the file
    writeFile randomFilename userInput
    
    putStrLn $ "Entrada salva no arquivo: " ++ randomFilename