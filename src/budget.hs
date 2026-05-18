module Budget where
    
import Types
import Amount
import Transaction
import qualified Data.Map.Strict as Map


--budget module containing core budget analysis logic
--compares actual budget spending against a set limit
--analyse a budget profile against a list of transactions
-- filters to expenses only, groups by category, and summarises each budget entry
analyseBudget :: BudgetProfile -> [Transaction] -> [CategorySummary]
analyseBudget profile txs =
    let expenses = filterByType Expense txs
    -- build a map of category to total amount spent
        spendByCategory = Map.fromList
            [   (cat, sumAmounts (map tAmount ts))
            |   (cat, ts) <- groupByCategory expenses ]
    in map (summarise spendByCategory) (bpEntries profile)
    where
        --produces a category summary for a single budget entry
        --looks up actual spent from the map, defaulting to 0 if no transactions found
        summarise spendMap entry =
            let cat = bCategory entry
                limit = bLimit entry
                spent = Map.findWithDefault (Amount 0) cat spendMap
            in CategorySummary
                {
                    csCategory  = cat
                ,   csSpent     = spent
                ,   csLimit     = limit
                ,   csStatus    = budgetStatus spent limit
                }


--assigns a BudgetStatus based on the amount spent in a transaction, comparing against the set limit
budgetStatus :: Amount -> Amount -> BudgetStatus
budgetStatus (Amount spent) (Amount limit)
    | spent < limit     = UnderBudget
    | spent == limit    = AtBudget
    | otherwise         = OverBudget