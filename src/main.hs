{-# LANGUAGE OverloadedStrings #-}

module Main where

import Types
import Data.Time
import qualified Data.Text as Text

main :: IO ()
main = loop []

loop :: [Transaction] -> IO ()
loop txs = do
    putStrLn "\n=== Budget Application ==="
    putStrLn "1. Add Transaction"
    putStrLn "2. View Transactions"
    putStrLn "3. Set Budget Profile"
    putStrLn " . Exit"
    putStrLn "Choose an Option:"

    choice <- getLine

    case choice of
        "1" -> do
            tx <- 