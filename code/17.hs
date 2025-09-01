import Data.IntMap as IM

ans = loop 1 empty
  where
    d = 14 * 12 * 12
    loop n im =
      case (IM.lookup (nn - d) im, IM.lookup (nn - d - d) im) of
        (Just i, Just j) -> (i,j,n)
        _ -> loop (succ n) (insert nn n im)
      where
        nn = n * n

ans2 = loop 1 1 1 1 1 (1 :: Int)
  where
    loop i ii j jj k kk
      | ii + 2016 > jj = loop i ii (succ j) (jj + j + j + 1) k kk
      | ii + 2016 < jj = loop (succ i) (ii + i + i + 1) j jj k kk
      | jj + 2016 > kk = loop i ii j jj (succ k) (kk + k + k + 1)
      | jj + 2016 < kk = loop i ii (succ j) (jj + j + j + 1) k kk
      | otherwise = (i,j,k)
