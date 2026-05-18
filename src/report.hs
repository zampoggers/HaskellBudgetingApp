{-# LANGUAGE OverloadedStrings #-}

module Report where

import Types
import Amount
import Transaction
import Data.Text (Text)
import qualified Data.Text as T
import qualified Data.Text.IO as TIO
import Data.Time (Day)


--report module handles all CLI output and formatting for the application
--provides formatted display of transactions, budget summaries and balance reports
--Colours for readability in reporting.
--each wraps text in ANSI colour escape codes based on listed colour.

red :: Text -> Text
red t =  "\ESC[31m" <> t <> "\ESC[0m"

green :: Text -> Text
green t = "\ESC[32m" <> t <> "\ESC[0m"

yellow :: Text -> Text
yellow t = "\ESC[33m" <> t <> "\ESC[0m"

bold :: Text -> Text
bold t = "\ESC[1m" <> t <> "\ESC[0m"


-- applying colours to text for report.

formatStatus :: BudgetStatus -> Text
formatStatus OverBudget     = red "OVER"
formatStatus AtBudget       = yellow "AT"
formatStatus UnderBudget    = green "UNDER"

formatType :: TransactionType -> Text
formatType Income = "Income"
formatType Expense = "Expense"

formatCategory :: Category -> Text
formatCategory (Category t) = t

formatDay :: Day -> Text
formatDay = T.pack . show


-- formats a single transaction utilizing pipe delimiters
formatTransaction :: Transaction -> Text
formatTransaction tx =
    formatDay(tDate tx)
    <> " | " <> formatType (tType tx)
    <> " | " <> formatCategory (tCategory tx)
    <> " | " <> formatAmount (tAmount tx)
    <> " | " <> tNote tx

--prints all transactions as a formatted list with a header
--displays a message if no transactions exist
printTransactionList :: [Transaction] -> IO ()
printTransactionList [] = TIO.putStrLn "No transactions found."
printTransactionList txs = do
    TIO.putStrLn $ bold "Date   |   Type    | Category  | Amount    | Note"
    TIO.putStrLn $ T.replicate 60 "-"
    mapM_ (TIO.putStrLn . formatTransaction) txs


--prints a single category budget summary line
--show category name, amount spent, limit, and colour coded status.
printCategorySummary :: CategorySummary -> IO ()
printCategorySummary cs =
    TIO.putStrLn $
    formatCategory (csCategory cs)
    <> "    "
    <> formatAmount (csSpent cs)
    <> " / "
    <>formatAmount (csLimit cs)
    <> "    "
    <> formatStatus (csStatus cs)

--prints a full budget report for all categories in a profile
--displays a message if no budget entries exist
printBudgetReport :: [CategorySummary] -> IO ()
printBudgetReport [] = TIO.putStrLn "No budget entries to display."
printBudgetReport summaries = do
    TIO.putStrLn $ bold "\nBudget Report"
    TIO.putStrLn $ T.replicate 60 "-"
    TIO.putStrLn $ bold "Category   Spent / Limit   Status"
    TIO.putStrLn $ T.replicate 60 "-"
    mapM_ printCategorySummary summaries
    TIO.putStrLn $ T.replicate 60 "-"


--prints a summary of total income, total expenses, and net balance
-- net balance is colour coded green if positive, red if negative
printBalanceSummary :: [Transaction] -> IO ()
printBalanceSummary [] = TIO.putStrLn "No transactions found."
printBalanceSummary txs = do
    let income      = sumAmounts . map tAmount $ filterByType Income txs
        expenses    = sumAmounts . map tAmount $ filterByType Expense txs
        Amount i    = income
        Amount e    = expenses
        net         = Amount (i - e)
        --colour the net balance based on whether income exceeds expense.
        netLabel    = if i >= e then green (formatAmount net)
                                else red (formatAmount net)

    TIO.putStrLn $ bold "\nBalance Summary"
    TIO.putStrLn $ T.replicate 60 "-"
    TIO.putStrLn $ "Total Income:   " <> green (formatAmount income)
    TIO.putStrLn $ "Total Expenses: " <> red (formatAmount expenses)
    TIO.putStrLn $ "Net Balance:    " <> netLabel
    TIO.putStrLn $ T.replicate 60 "-"

