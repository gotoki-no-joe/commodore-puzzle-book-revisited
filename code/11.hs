import Data.Char

julie  abcd = elem 9 abcd
ken    abcd = foldl (\a x -> a * 10 + x) 0 abcd > 5000
liz    abcd = abcd == reverse abcd
morris abcd = even $ last abcd
naomi  abcd = digRoot (sum abcd) == 9

digRoot x
  | x < 10 = x
  | otherwise = digRoot $ sum $ map digitToInt $ show x

{-
誰か一人が間違っている、という場合を探しても大量にあった。そうじゃない。

cands =
  [ (k, map intToDigit [a,b,c,d])
  | let ds = [0 .. 9]
  , a <- ds, b <- ds, c <- ds, d <- ds
  , let k = length $ filter (\f -> not $ f a b c d) [julie, ken, liz, morris, naomi]
  , k <= 1
  ]
-}

-- 述語リストに対して、全てを満たす組み合わせをリストで返す
findCands fs =
  [ ((a * 10 + b) * 10 + c) * 10 + d
  | let ds = [0 .. 9]
  , a <- ds, b <- ds, c <- ds, d <- ds
  , all (\f -> f [a,b,c,d]) fs
  ]

-- リストのk番目を、関数fを適用した結果に差し替えるレンズ
modify :: Int -> (t -> t) -> [t] -> [t]
modify k f xs = as ++ f x : bs
  where
    (as,x:bs) = splitAt k xs

-- 具体的な述語リストの0～番目に not をかけ、
-- それで findCands した結果が長さ1なら
-- それの名前を出す
ans =
  [ (c, name)
  | (k, name) <- zip [0 ..] ["Julie", "Ken", "Liz", "Morris", "Naomi"]
  , [c] <- [findCands $ modify k (not .) [julie, ken, liz, morris, naomi]]
  ]
