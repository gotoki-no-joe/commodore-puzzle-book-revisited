as :: [Int]
as = [1731, 5363, 7179, 9903]

cands =
  [ (d, r)
  | r <- [0 .. minimum as]
  , let d = foldl1 gcd $ map (subtract r) as
  , d > r
  ]

ans = maximum cands
