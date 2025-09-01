ans = loop 1 2

loop bl bh
  | bl == bh = 100 * bl
  | otherwise =
      case compare a (pi / 4) of
        LT -> loop l bh
        GT -> loop bl l
        EQ -> 100 * l
  where
    l = (bl + bh) / 2
    ll4 = sqrt $ 4 - l * l
    d = l * l * (pi / 2 - atan2 l ll4) / 2
    b = atan2 l ll4
    s1 = l / 2
    s = s1 + 1
    t = sqrt $ s * s1 * s1 * (s - l)
    a = d + b - t
