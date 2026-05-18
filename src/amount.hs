{-# LANGUAGE OverloadedStrings #-}

module Amount where

import Types
import Data.Text (Text)
import qualified Data.Text as T

--amount module, core focus on arithmetic and formatting operations for Amount type
--all monetary values are stored in cents to avoid floating point precision issues.

--adds two transaction amounts together
addAmount :: Amount -> Amount -> Amount
addAmount (Amount a) (Amount b) = Amount (a + b)

--subtracts two transaction amounts
subtractAmount :: Amount -> Amount -> Amount
subtractAmount (Amount a) (Amount b) = Amount (a - b)

--sums total transaction amounts
sumAmounts :: [Amount] -> Amount
sumAmounts = foldr addAmount (Amount 0)

--outputs a formatted amount, converting cents value to dollars.
formatAmount :: Amount -> Text
formatAmount (Amount cents) =
    let (dollars, remainder) = abs cents `divMod` 100
        sign = if cents < 0 then "-" else ""
    in sign <> "$" <> T.pack (show dollars) <> "."
        <> T.pack (pad (show remainder))
    where
        pad s = if length s < 2 then "0" <> s else s
    