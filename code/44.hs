cands0 =
  [ x0 :: Int
-- イーストリーを出発
  | x0 <- [3, 6 ..]
-- パドルコム
  , let (q1,r1) = divMod x0 3
  , r1 == 0
  , even q1
  , let x1 = x0 - q1 + 16
-- ノートン
  , let (q2,r2) = divMod x1 5
  , r2 == 0
  , let x2 = x1 - q2 + 76
-- ミドルトン
  , let (q3,r3) = divMod x2 10
  , r3 == 0
  , let x3 = x2 - q3 + div q1 2
-- チェスフォード
  , let (q4,r4) = divMod x3 3
  , r4 == 0
  , let x4 = x3 - q4 + q2
-- バーベリー
  , let x5 = x4 + 28
-- ウェスト
  , mod x5 5 == 0
  ]

cands =
  [ x0 :: Int
  | x0 <- [3, 6 ..]                                        -- イーストリーを出発
  , (q1,0) <- [divMod x0 3]  , let x1 = x0 - q1 + 16       -- パドルコム
  , even q1
  , (q2,0) <- [divMod x1 5]  , let x2 = x1 - q2 + 76       -- ノートン
  , (q3,0) <- [divMod x2 10] , let x3 = x2 - q3 + div q1 2 -- ミドルトン
  , (q4,0) <- [divMod x3 3]  , let x4 = x3 - q4 + q2       -- チェスフォード
                             , let x5 = x4 + 28            -- バーベリー
  , mod x5 5 == 0                                          -- ウェスト
  ]
