module Amount where

import Types
import Data.Text (Text)
import qualified Data.Text as T

addAmount :: Amount -> Amount -> Amount
addAmount (Amount a) (Amount b) = Amount (a + b)

subtractAmount :: Amount -> Amount -> Amount
subtractAmount (Amount a) (Amount b) = Amount (a - b)

sumAmounts :: [Amount] -> Amount
sumAmounts = foldr addAmount (Amount) 0


formatAmount :: Amount -> Text
formatAmount (Amount cents) =
    let (dollars, remainder) = abs cents `divMod` 100
        sign = if cents < 0 then "-" else ""
    in sign <> "$" <> T.pack (show dollars) <> "."
        <> T.pack (pad (show remainder))
    where
        pad s = if length s < 2 then "0" <> s else s
    