import Data.Bool
import Data.Array
import Data.List.Split
import Control.Monad

fwd = [1 .. 8] :: [Int]
bak = [8, 7 .. 1]

cs =   [(a,b) | a <- bak, b <- bool bak fwd $ even a] ++
  tail [(a,b) | b <- fwd, a <- bool bak fwd $ odd b]

buildArray a b = accumArray (/=) False ((1,1),(8,8)) $ loop a b cs
  where
    loop x y abs =
      case drop (pred x) abs of
        [] -> []
        ab:abs1 -> (ab, True) : loop y x abs1

q1q2 = (minC, maxC, [cab | cab@(c,_) <- cabs, c == minC || c == maxC])
  where
    cabs = [(length $ filter id $ elems $ buildArray a b, (a,b)) | a <- [1 .. 6], b <- [1 .. 6]]
    minC = minimum $ map fst cabs
    maxC = maximum $ map fst cabs

disp arr = putStrLn $ unlines $ chunksOf 8 $ map (bool '.' '#') $ elems arr

q3 =
  forM_ [1 .. 6] (\a ->
    forM_ [1 .. 6] (\b -> do
      print (a,b)
      disp $ buildArray a b
      ))
