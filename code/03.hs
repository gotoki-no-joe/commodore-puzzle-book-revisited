{-
横の5より、10 ≦ A ≦ 99
横の4より、10 ≦ B ≦ 99

横の1より、1000 ≦ B^2 ≦ 9999, 32 ≦ B ≦ 99
横の7より、1000 ≦ (A-B)^4 ≦ 9999 は保留。

縦の2より、1000 ≦ A^2 ≦ 9999, 32 ≦ A ≦ 99
縦の3より、Bは3の倍数、10 ≦ B/3 ≦ 99, 30 ≦ B ≦ 297 は役に立たない
縦の6より、Aは2の倍数

AH,ALとBH,BLを総当たりして、横のカギから6以外のマスの数字を決め、
縦のカギと矛盾しないものを選ぶ、かな？

めんどいので、[[Char]]を作って、transposeして一致するか調べよう。
-}

import Data.List
import Control.Monad
import Data.List.Split

ans =
  [ (a, b, chunksOf 4 mx)
  | a <- [32, 34 .. 99] :: [Int]
  , b <- [33, 36 .. 99]
  , let a7 = (a - b) ^ 4, 1000 <= a7, a7 <= 9999
  , let mA = [show $ b * b, '#' : show b ++ "#", show a ++ "#.", show a7]
  , let mB = [".#" ++ show a, show $ a * a, show (div b 3) ++ "#.", ".#" ++ show (div a 2)]
  , Just mx <- [check mA $ transpose mB]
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
[(82,75,["5625","#75#","82#4","2401"])]
(0.01 secs, 1,297,016 bytes)
-}
