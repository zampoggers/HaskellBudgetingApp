module Types where

import Data.Time (Day)
import Data.Text (Text)


-- Stored in cents to avoid floating point issues
newtype Amount = Amount Int 
    deriving (Show, Eq, Ord)

data TransactionType = Income | Expense
    deriving (Show, Eq)

newtype Category = Category Text
    deriving (Show, Eq, Ord)


--basic transaction attributes
data Transaction = Transaction
    {
        tDate       :: Day
    ,   tAmount     :: Amount
    ,   tType       :: TransactionType
    ,   tCategory   :: Category
    ,   tNote       :: Text
    } deriving (Show, Eq)

--allows the user to set a budget per category
data BudgetEntry = BudgetEntry
    {
        bCategory   :: Category
    ,   bLimit      :: Amount
    } deriving (Show, Eq)

--sets the profile of overall budget entries
data BudgetProfie = BudgetProfile
    {   
        bpName      :: Text
    ,   bpEntries   :: [BudgetEntry]
    } deriving (Show, Eq)


--provides insight into the spending habits surrounding each category
data CategorySummary = CategorySummary
    {   
        csCategory  :: Category
    ,   csSpent     :: Amount
    ,   csLimit     :: Amount
    ,   csStatus    :: BudgetStatus
    } deriving (Show, Eq)

--a basic status flag for determining if the budget is being met or not
data BudgetStatus = UnderBudget | AtBudget | OverBudget
    deriving (Show, Eq)