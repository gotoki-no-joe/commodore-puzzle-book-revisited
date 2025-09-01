cands :: [Int]
cands =
  [ inch
  | h <- [0,1,5,6]
  , i <- [1 .. 9], notElem i [h]
  , n <- [0 .. 9], notElem n [h,i]
  , c <- [0 .. 9], notElem c [h,i,n]
  , let inch = (((i * 10) + n) * 10 + c) * 10 + h
  , mod (inch * inch) 10000 == inch ]
