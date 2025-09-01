import Data.List

ans =
  [ (a * 10 + b, c * 10 + d, x)
  | a <- [1 .. 9] :: [Int]
  , b <- [0 .. 9], notElem b [a]
  , c <- [1 .. 9], notElem c [a,b]
  , d <- [0 .. 9], notElem d [a,b,c]
  , let x = (a * 10 + b) * (c * 10 + d)
  , sort [a,b,c,d] == sort (digits x)
  ]

digits 0 = []
digits x = let (q,r) = divMod x 10 in r : digits q
