import Data.Array.Unboxed
-- import Data.Char
import Data.List

{-
-- COMPUTER 8文字

[
| a0 = listArray (0,9) $ repeat '#'
, (c,'#') <- assocs a0, let a1 = a0 // [(c,'C')]
, (o,'#') <- assocs a0, let a1 = a0 // [(o,'O')]
, (m,'#') <- assocs a0, let a1 = a0 // [(m,'M')]
, (p,'#') <- assocs a0, let a1 = a0 // [(p,'P')]
, (u,'#') <- assocs a0, let a1 = a0 // [(u,'U')]
, (t,'#') <- assocs a0, let a1 = a0 // [(t,'T')]
, (e,'#') <- assocs a0, let a1 = a0 // [(e,'E')]
, (r,'#') <- assocs a0, let a1 = a0 // [(r,'R')]
, let 
]
-}

{-
逆にやる方がいいな。
-}

cands =
  [ (x, u)
  | let a0 = listArray ('0','9') $ repeat '#' :: UArray Char Char
  , x <- [3163 .. 9999 :: Int] -- 2乗が8桁になる範囲
  , let s = show x, 4 == length (nub s) -- 数字に重複なし
  , let t = show $ x * x
  , let a1 = a0 // zip t "COMPUTER"  -- 2乗の数字にCOMPUTERを割り当てて
  , 8 == length (filter ('#' /=) $ elems a1) -- 数字に重複なし
  , let u = map (a1 !) s, notElem '#' u
  ]
