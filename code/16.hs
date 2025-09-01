import Data.List

cands =
  [ [a,b,c,d]
  | a:bs <- tails [1 .. 9 :: Int]
  , b:cs <- tails bs
  , c:ds <- tails cs
  , d    <- ds
  ]

no7 xs = all ((0 /=) . flip mod 7 . foldl (\acc x -> acc * 10 + x) 0) $ permutations xs

wins = filter no7 cands

prob = 100 * fromIntegral (length wins) / fromIntegral (length cands)
