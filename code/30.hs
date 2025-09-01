area2 = 16 * 180 * 180

bcssf :: Int -> [(Int,Int,Int)]
bcssf a =
  [ (b,c,ss)
  | b <- [1 .. a], c <- [max b $ succ a - b .. a]
  , let s2 = a + b + c
  , let ss = s2 * (s2 - a - a) * (s2 - b - b) * (s2 - c - c)
  , ss <= area2
  ]

tris =
  [ (a,b,c)
  | (a, bcss) <- zip [1 ..] $ takeWhile (not . null) $ map bcssf [1 ..]
  , (b,c,ss) <- bcss, ss == area2
  ]

_ = 1
