isOK :: Int -> Int -> Bool
isOK r6r x = all (1 ==) [r1, r2, r3, r4, r5] && r6 == r6r && a > 0
  where
    (f,r1) = divMod x 5
    (e,r2) = divMod (4 * f) 5
    (d,r3) = divMod (4 * e) 5
    (c,r4) = divMod (4 * d) 5
    (b,r5) = divMod (4 * c) 5
    (a,r6) = divMod (4 * b) 5

ans1 = take 10 $ filter (isOK 0) [6, 11 ..]

ans2 = take 10 $ filter (isOK 1) [6, 11 ..]

isOK6 :: Int -> Int -> Bool
isOK6 r6r f = all (1 ==) [r2, r3, r4, r5] && r6 == r6r && a > 0
  where
    (e,r2) = divMod (4 * f) 5
    (d,r3) = divMod (4 * e) 5
    (c,r4) = divMod (4 * d) 5
    (b,r5) = divMod (4 * c) 5
    (a,r6) = divMod (4 * b) 5

ans1a = take 10 $ map (succ . (5 *)) $ filter (isOK6 0) [1 ..]

ans2a = take 10 $ map (succ . (5 *)) $ filter (isOK6 1) [1 ..]
