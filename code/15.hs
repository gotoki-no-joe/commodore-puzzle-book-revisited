ps = [2,3,5,7] :: [Int]

psOnly x = all (flip elem "2357") $ show x

ans =
  [ (x,d*10+e,y1,y2,y)
  | a <- ps, b <- ps, c <- ps, let x = a * 100 + b * 10 + c
  , d <- ps, let y1 = x * d, psOnly y1
  , e <- ps, let y2 = x * e, psOnly y2
  , let y = y1 * 10 + y2, psOnly y ]
