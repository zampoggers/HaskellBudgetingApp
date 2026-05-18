module Transaction where

import Types
import Data.List (sortBy, groupBy)
import Data.Ord (comparing)
import Data.Time (Day)

-- transaction module for filtering and grouping operations on lists of transactions
-- provides pure functions used by Budget and Report modules.
--Transaction filtering functionality, allowing for user to filter by 
--Type, Category, and a Date Range.

filterByType :: TransactionType -> [Transaction] -> [Transaction]
filterByType tt = filter ((==tt) . tType)

filterByCategory :: Category -> [Transaction] -> [Transaction]
filterByCategory cat = filter ((== cat) . tCategory)

filterByDateRange :: Day -> Day -> [Transaction] -> [Transaction]
filterByDateRange from to = filter inRange
    where inRange t = tDate t >= from && tDate t <= to


--Grouping functionality allowing a user to group Transactions
groupByCategory :: [Transaction] -> [(Category, [Transaction])]
groupByCategory txs =
    let sorted = sortBy (comparing tCategory) txs
        grouped = groupBy (\a b -> tCategory a == tCategory b) sorted
        
    in map (\g -> (tCategory (head g), g)) grouped
