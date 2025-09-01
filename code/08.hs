{-
48 + 1 is SQ
48/2 + 1 is SQ

つまり、平方数Sに対して、(S-1)/2 + 1 = (S+1)/2 もまた平方数であるようなものを小さい方から4ついえと。
Sは奇数の平方数しかダメで、しかし小さい方はどちらでもよい。
平方数を順に作ってIntSetに入れながら、試していくしかないだろう。
-}

import Data.IntSet

ans = take 4 $ loop empty 1

loop is k
  | odd k, member t is = pred s : next
  | otherwise          =          next
  where
    s = k * k
    t = div (succ s) 2
    next = loop (insert s is) (succ k)

{-
ghci> ans
[48,1680,57120,1940448,65918160,2239277040,76069501248,2584123765440Interrupted.
-}
