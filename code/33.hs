msgs =
  [ "AJR NCO VS SVCE NLTRN VS F AELFWBKR ARWTN AV XR F XLA YVWSCNLWB"
  , "EJFM OV RLOEFKB MJCMZ... HLC SO TWMV WZ UWDMPMD."
  , "XLFJUM WPPW UI IPVCIPM YLFJTR. VRP IP JRVFRL IQR XFVO. ZCR KUCCAPLJ \"UWWU\"."
  , "KO'J B MBPO... DKPAKPVQEJ BEQ GMOQA OSQ MGEQJO'J DEKFQ QHKZ."
  ]

f 'Z' = 'A'
f c | 'A' <= c, c <= 'Y' = succ c
    | otherwise = c

run = putStrLn . unlines . init . take 26 . iterate (map f)

