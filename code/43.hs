import Data.Bool
import qualified Data.IntMap as IM
import Data.Array

fns =
  [ (x, y)
  | x <- [1 ..]
  , let y = ff x, x < y
  , let z = ff y, z == x ]

-- @gotoki_no_joe
factorsR :: Int -> [Int]
factorsR 1 = [1]
factorsR n = n : loop 2 [1]
  where
    loop k us
      | k2 >  n =     us
      | k2 == n = k : us
      | r  == 0 = q : next (k:us)
      | True    =     next    us
      where
        (q,r) = divMod n k
        next = loop (succ k)
        k2 = k * k

fss = 0 : map ff [1 ..]

fns2 = [(x, y) | (x, y) <- zip [0 ..] fss, x < y, fss !! y == x]

{-
ghci> take 8 fns2
[(220,284),(1184,1210),(2620,2924),(5020,5564),(6232,6368),(10744,10856),(12285,14595),(17296,18416)]
(3.30 secs, 1,060,647,696 bytes)
線形探索ではだめだ。
-}

{-
自然数と二分木の頂点をヒープのアドレス的に対応づけるやり方、どんなんだっけ？
   1
 2   3
4 5 6 7

p = div c 2 で親がたどれるので、逆に p から c は even なら左 odd なら右
でルートを最初に求めてから進むやつ。

-}

data Tree a = Node a (Tree a) (Tree a)

node f k = Node (f k) (node f $ k + k) (node f $ k + succ k)

get root k = go root $ path k []
  where
    path 1 p = p
    path i p = path (div i 2) (odd i : p)
    go (Node x _ _) [] = x
    go (Node _ l r) (b:bs) = go (bool l r b) bs

fsT = node ff 1

fns3 = [(x, y) | x <- [1 ..], let y = get fsT x, x < y, get fsT y == x]

{-
ghci> take 8 fns3
[(220,284),(1184,1210),(2620,2924),(5020,5564),(6232,6368),(10744,10856),(12285,14595),(17296,18416)]
(3.40 secs, 1,299,939,072 bytes)
ghci> take 13 fns3
[(220,284),(1184,1210),(2620,2924),(5020,5564),(6232,6368),(10744,10856),(12285,14595),(17296,18416)
,(63020,76084),(66928,66992),(67095,71145),(69615,87633),(79750,88730)]
(26.65 secs, 10,362,951,088 bytes)

少し待つと続きも行けた。

ghci> take 13 fns2
(41.06 secs, 10,371,775,128 bytes)

こっちでも一回り遅いだけだった。

ghci> take 13 fns
(31.63 secs, 12,241,294,976 bytes)

なんだいけるんじゃん。
-}

ff k = sum $ tail $ factorsR k

fns4 = loop IM.empty 1
  where
    loop :: IM.IntMap Int -> Int -> [(Int,Int)]
    loop im x
      | x < y, x == z = (x, y) : next
      | otherwise = next
      where
        (im1, y) = if IM.member x im  then (im , im  IM.! x) else let ffx = ff x in (IM.insert x ffx im , ffx)
        (im2, z) = if IM.member y im1 then (im1, im1 IM.! y) else let ffy = ff y in (IM.insert y ffy im1, ffy)
        next = loop im2 $ succ x

_ = 1

{-
              13     8
1 再計算      33.38  3.29 : むしろこれが最善とは、ffがもっと重ければ違うんだろうけど。
2 線形探索    40.81  3.27 : さすがに重いね
3 独自の木    30.38  3.38 : IntMapは定数だから、log入るとこんなものか
4 IntMap状態  27.16  2.90 : やっぱ速いね
5 上限配列    26.30  2.83 : IntMapにあまり差が付いてないね

ghci> take 13 fns
(33.38 secs, 12,241,295,672 bytes)
ghci> take 13 fns2
(40.81 secs, 10,371,775,128 bytes)
ghci> take 13 fns3
(30.38 secs, 11,662,629,656 bytes)
ghci> take 13 fns4
(27.16 secs, 10,439,776,448 bytes)
ghci> take 13 fns5
(26.30 secs, 9,865,729,296 bytes)

ghci> take 8 fns
(3.29 secs, 1,247,525,448 bytes)
ghci> take 8 fns2
(3.27 secs, 1,060,647,320 bytes)
ghci> take 8 fns3
(3.38 secs, 1,299,938,464 bytes)
ghci> take 8 fns4
(2.90 secs, 1,074,464,792 bytes)
ghci> take 8 fns5
(2.83 secs, 1,070,480,216 bytes)
-}

fns5 = [(x,y) | x <- [1 .. pred ub], let y = farr ! x, x < y, y <= ub, farr ! y == x]
  where
    ub = 99999
    farr = listArray (1,ub) $ map ff [1 .. ub]
