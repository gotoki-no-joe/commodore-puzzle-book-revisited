import Data.List.Split
import Control.Monad
import Data.List

ans =
  [ (a,b,c,d, chunksOf 5 mx)
  | a <- [32 .. 89]
  , b <- [44, 46 .. 92]
  , c <- [32 .. 99]
  , let ac = a + c, even ac, 20 <= ac, ac <= 99 * 2
  , d <- [32 .. 99]
  , let mA = across a b c d
  , let mD = down a b c d
  , Just mx <- [check mA $ transpose mD]
  ]

across :: Int -> Int -> Int -> Int -> [String]
across a b c _d =
  [ '#' : show a ++ "#."
  , show (div b 2 ^ 3)
  , ".##" ++ show b
  , show c ++ '#' : show (div (a + c) 2)
  , show ((a + 10)^2) ++ "#"
  ]

down :: Int -> Int -> Int -> Int -> [String]
down a _b c d =
  [ '#' : show (c * c)
  , show a ++ '#' : reverse (show c)
  , show d ++ "##."
  , '#' : show (a * a)
  , show (d * d) ++ "#"
  ]

check :: [String] -> [String] -> Maybe String
check m1 m2 = zipWithM f (concat m1) (concat m2)
  where
    f '.' c = Just c
    f c '.' = Just c
    f c d
      | c == d = Just c
      | otherwise = Nothing

{-
ghci> ans
[(87,52,43,75,["#87#5","17576","8##52","43#65","9409#"])]
(19.17 secs)

これはちょっとマズいかな。
-}
