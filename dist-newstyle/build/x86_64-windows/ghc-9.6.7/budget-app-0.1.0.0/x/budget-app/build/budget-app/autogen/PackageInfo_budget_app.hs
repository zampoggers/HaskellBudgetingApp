{-# LANGUAGE NoRebindableSyntax #-}
{-# OPTIONS_GHC -fno-warn-missing-import-lists #-}
{-# OPTIONS_GHC -w #-}
module PackageInfo_budget_app (
    name,
    version,
    synopsis,
    copyright,
    homepage,
  ) where

import Data.Version (Version(..))
import Prelude

name :: String
name = "budget_app"
version :: Version
version = Version [0,1,0,0] []

synopsis :: String
synopsis = "A CLI budgeting application in Haskell"
copyright :: String
copyright = ""
homepage :: String
homepage = ""
