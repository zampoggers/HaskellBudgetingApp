module Types where

import Data.Time (Day)
import Data.Text (Text)

--type module housing core domain types for the budgeting application
--all other modules import from here as the single source of data definitions.

-- Stored in cents to avoid floating point issues, typical in money handling applications
newtype Amount = Amount Int 
    deriving (Show, Eq, Ord)

data TransactionType = Income | Expense
    deriving (Show, Eq, Ord)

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

--data type to allow the user to set a budget per category
data BudgetEntry = BudgetEntry
    {
        bCategory   :: Category
    ,   bLimit      :: Amount
    } deriving (Show, Eq)

--data type that allows the user to set the profile of overall budget entries
data BudgetProfile = BudgetProfile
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
    deriving (Show, Eq, Ord)