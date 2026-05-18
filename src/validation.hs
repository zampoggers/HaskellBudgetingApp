{-# LANGUAGE OverloadedStrings #-}

module Validation where

import Types
import Data.Text (Text)
import qualified Data.Text as T
import qualified Data.Text.IO as TIO
import Data.Char (isAlpha, isAlphaNum, isPunctuation, isSpace)

--validation module responsible for input parsing and validation
--all functions re-prompt on failure rather than a silent failiure

--prompts the user for a dollar amount and reprompts until valid input is given.
--returns an amount in cents for processing.
getValidAmount :: Text -> IO Amount
getValidAmount prompt = do
    TIO.putStrLn prompt
    input <- getLine
    case parseAmount input of
        Nothing -> do
            TIO.putStrLn "Invalid amount. Please enter a positive number (e.g. 42.50)"
            getValidAmount prompt
        Just amount -> return amount


--parses a dollar string into an amount in cents.
--returns Nothing on invalid input, Just Amount on success.
parseAmount :: String -> Maybe Amount
parseAmount input =
    let (dollarsStr, rest) = break (== '.') input
        centsStr = case rest of
            []      -> "00"
            (_:cs)  -> take 2 (cs ++ "00")
        parsedDollars   = readMaybeInt dollarsStr
        parsedCents     = readMaybeInt  centsStr
    in case (parsedDollars, parsedCents) of
        (Just d, Just c)
            | d >= 0 && c >= 0  -> Just(Amount (d * 100 + c))
        _                       -> Nothing

readMaybeInt :: String -> Maybe Int
readMaybeInt s = case reads s of
    [(n, "")]   -> Just n
    _           -> Nothing


getValidCategory :: Text -> IO Category
getValidCategory prompt = do
    TIO.putStrLn prompt
    input <- TIO.getLine
    if isValidCategory input
        then return (Category input)
        else do
            TIO.putStrLn "Invalid category. Letters and spaces only:"
            getValidCategory prompt


isValidCategory :: Text -> Bool
isValidCategory t = not (T.null t) && T.all (\c -> isAlpha c || isSpace c) t


getValidNote :: Text -> IO Text
getValidNote prompt = do
    TIO.putStrLn prompt
    input <- TIO.getLine
    if T.null input || isValidNote input
        then return input
        else do
            TIO.putStrLn "Invalid note. Letters, numbers and punctuation only: "
            getValidNote prompt

isValidNote :: Text -> Bool
isValidNote = T.all (\c -> isAlphaNum c || isPunctuation c || isSpace c)


getValidType :: IO TransactionType
getValidType = do
    TIO.putStrLn "\nTransaction Type:"
    TIO.putStrLn "1. Income"
    TIO.putStrLn "2. Expense"
    input <- getLine
    case input of
        "1" -> return Income
        "2" -> return Expense
        _   -> do
            TIO.putStrLn "Invalid choice. Please enter 1 or 2:"
            getValidType
                    
