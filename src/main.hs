{-# LANGUAGE OverloadedStrings #-}

module Main where

import Types
import Validation
import Budget
import Report
import Data.Time
import qualified Data.Text.IO as TIO

data AppState = AppState
    {
        transactions    :: [Transaction]
    ,   budgetProfile   :: Maybe BudgetProfile
    }

initialState :: AppState
initialState = AppState
    {
        transactions    = []
    ,   budgetProfile   = Nothing
    }

main :: IO ()
main = loop initialState

loop :: AppState -> IO ()
loop state = do
    putStrLn "\n=== Budget Application ==="
    putStrLn "1. Add Transaction"
    putStrLn "2. View Transactions"
    putStrLn "3. Set Budget Profile"
    putStrLn "4. View Budget Report"
    putStrLn "5. View Balance Summary"
    putStrLn "6. Exit"
    putStrLn "Choose an Option:"

    choice <- getLine

    case choice of
        "1" -> do
            tx <- createTransaction
            let newState = state { transactions = tx : transactions state}
            loop newState 

        "2" -> do
            printTransactionList (transactions state)
            loop state
        
        "3" -> do
            profile <- createBudgetProfile
            let newState = state { budgetProfile = Just profile}
            loop newState 

        "4" -> do
            case budgetProfile state of
                Nothing -> putStrLn "No budget profile set. Please create one first."
                Just profile -> do
                    print (bpEntries profile)
                    let summaries = analyseBudget profile (transactions state)
                    printBudgetReport summaries
            loop state

        "5" -> do
            printBalanceSummary (transactions state)
            loop state

        "6" -> putStrLn "Goodbye!"

        _ -> do
            putStrLn "Invalid option, please try again."
            loop state


createTransaction :: IO Transaction
createTransaction = do
    today       <- fmap utctDay getCurrentTime
    txType      <- getValidType
    cat         <- getValidCategory "Category (e.g Groceries, Salary, Rent):"
    amount      <- getValidAmount   "Amount (in dollars, e.g. 42.50)"
    note        <- getValidNote     "Note (optional, press Enter to skip):"

    return Transaction
        {
            tDate       = today
        ,   tAmount     = amount
        ,   tType       = txType
        ,   tCategory   = cat
        ,   tNote       = note    
        }


createBudgetProfile :: IO BudgetProfile
createBudgetProfile = do
    TIO.putStrLn "\nBudget Profile Name:"
    name <- TIO.getLine
    entries <- collectEntries []
    return BudgetProfile
        {
            bpName      = name
        ,   bpEntries   = entries
        }


collectEntries :: [BudgetEntry] -> IO [BudgetEntry]
collectEntries acc = do
    TIO.putStrLn "\nAdd a budget entry? (y/n):"
    confirm <- TIO.getLine
    print confirm
    case confirm of
        "y" -> do
            entry <- createBudgetEntry
            collectEntries (entry : acc)

        _ -> return acc


createBudgetEntry :: IO BudgetEntry
createBudgetEntry = do
    cat     <- getValidCategory     "Category: "
    limit   <- getValidAmount       "Monthly limit (in dollars, e.g. 300.00)"

    return BudgetEntry
        {
            bCategory   = cat
        ,   bLimit      = limit
        }
