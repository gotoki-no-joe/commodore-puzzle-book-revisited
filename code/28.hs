import Data.List

names = ["beedle", "devere", "farrer", "heeley", "lowell", "nanson", "otoole", "strutt"]

solve =
  [ (i, ns)
  | let ub = floor $ sqrt 999999 :: Int
  , i <- takeWhile ((100000 <=) . (^ 2)) [ub, pred ub ..]
  , let ns = filter (match $ show $ i * i) names
  , not $ null ns
  ]

match :: String -> String -> Bool
match xs ys = all p $ tails $ zip xs ys
  where
    p [] = True
    p ((x,y):xys) = and [w == y | (z,w) <- xys, z == x] &&
                    and [z == x | (z,w) <- xys, w == y]

match2 :: String -> String -> Bool
match2 xs ys = all p $ tails $ zip xs ys
  where
    p [] = True
    p (xy:xys) = all (xy ==) $ filter (eq xy) xys
    eq (x,y) (z,w) = x == z || y == w
