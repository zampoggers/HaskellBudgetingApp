module Types where

import Data.Time (Day)
import Data.Text (Text)


--Amount defined as an Int, will be handled appropriately through conversion functionality
--Allowing for accuracy and reliability in handling.
newtype Amount = Amount Int 
    deriving (Show, Eq, Ord)


--basic transaction attributes
data Transaction = Transaction
    {
        tDate :: Day
    ,   tAmount :: Amount
    ,   tCategory :: Text
    ,   tNote :: Text
    } deriving (Show, Eq)