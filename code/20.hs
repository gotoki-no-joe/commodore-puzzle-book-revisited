cands = loop 1 (1 :: Int)
  where
    loop a _ | 150 < a = []
    loop a b =
      case compare (2 * a * a * a) (b * b - a * a) of
        EQ -> (a, b, 3 * a * a * a) : loop (succ a) (succ b)
        LT -> loop (succ a) b
        GT -> loop a (succ b)

-- 立方体 a * a * a
-- 立方体の下を除いた中庭 b * b - a * a
-- 前者の2倍か後者
