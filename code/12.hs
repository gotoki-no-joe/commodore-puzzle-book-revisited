import Data.List

ds2i = foldl' f 0
  where
    f acc x = acc * 10 + x

ans =
  [ (u, d)
  | ds <- permutations $ filter (3 /=) [1 .. 9 :: Int]
  , let (ds1,ds2) = splitAt 2 ds
  , let (ds3,ds4) = splitAt 2 ds2
  , let u = ds2i $ ds1 ++ 3 : ds3
  , let d = ds2i ds4
  , u == d + d
  ]
