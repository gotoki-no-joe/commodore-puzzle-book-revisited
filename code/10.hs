cands = takeWhile (1_100_000 >=) $ loop squares cubes
  where
    squares = [x ^ 2 | x <- [1 ..]]
    cubes = [y ^ 3 | y <- [1 ..]]
    loop aas@(a:as) bbs@(b:bs) =
      case compare a b of
        LT -> loop as bbs
        EQ -> a + b : loop as bs
        GT -> loop aas bs

ans :: Int
ans = snd $ minimum [(abs (1_000_000 - c), c) | c <- cands]
