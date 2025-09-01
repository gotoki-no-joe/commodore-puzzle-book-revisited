import Data.List

ans :: [(Int,Int,Int)]
ans =
  [ (i, j, k)
  | i <- [102 .. 329], let j = i + i, let k = i + j
  , let s = dig3 i ++ dig3 j ++ dig3 k
  , nub s == s
  ]

dig3 :: Int -> String
dig3 x = tail $ show $ 1000 + x
