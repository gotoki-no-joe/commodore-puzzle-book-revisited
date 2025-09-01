sqs = takeWhile (200 >=) $ map (^ 2) [1 ..]

ans =
  [ (a,s,c,f)
  | a <- [0 .. 100] -- Adult
  , s <- [0 .. 100 - a] -- Senior
  , let c = 100 - a - s  -- Children
  , a * 6 + s * 4 + c == 200
  , let f = elem a sqs || elem s sqs || elem c sqs
  ]
