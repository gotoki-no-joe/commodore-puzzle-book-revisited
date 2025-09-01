import Data.IntMap

ans = loop empty 2

loop :: IntMap [(Int,Int)] -> Int -> (Int,[(Int,Int)])
loop im b =
  case cabls of
    []     -> loop (unionWith (++) im2 im3) (succ b)
    cabl:_ -> cabl
  where
    b3 = b * b * b
    cabls = [cabL | cabL@(_, _:_:_) <- takeWhile ((b3 >=) . fst) $ assocs im]
    (_, im2) = split b3 im
    im3 = fromListWith (++) [(a * a * a + b3, [(a,b)]) | a <- [1 .. pred b]]

{-
inits でa候補のリストを順に伸ばしつつ、b候補はその末尾から選んで、
a^2 + b^2 の値に (a,b) を打ち込むとき、b^2 以下の値は以降で触ることはないから完了となる。
なのでそれらについては忘れてしまってよい。
というIntMapでやれば、a,b,cどれも上限なしに調べて行ける。

しかし、捨てる決断がされるときまで、最初に見つけたから最小という保証はないな。
本当は。
なので、
・作り方を知っている c とその (a,b) のマップ　状態
・bの今回の値　ループ変数
で、b^3以下の値の中に、2度作れる奴があったらその最小値が答え
なかったら、b^3以下を捨てて、
a <- [1 .. pred b] と b によって作れる c についてメモって、b++して次へ、
というループ。

足切りする区切りってb^3でいいのか？
タイミングが違うか？
-}
