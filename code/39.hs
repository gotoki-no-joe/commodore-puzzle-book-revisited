cands =
  [ (a,b,c,d)
  | let r0 = 58 :: Int
  , a <- [1 .. div r0 4], let r1 = r0 - a, let va = a * a * a
  , b <- [a .. div r1 3], let r2 = r1 - b, let vab = va + b * b * b
  , c <- [b .. div r2 2], let vabc = vab + c * c * c
  , let d = r2 - c, let vd = d * d * d, vabc == vd ]
