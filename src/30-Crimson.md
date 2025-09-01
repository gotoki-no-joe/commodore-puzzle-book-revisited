# 周回の旅

アッシュフィールド、バックランド、コンウェイは3つの村で、
それぞれ3本の真っ直ぐな道路で結ばれており、
すべての道路の長さは正確なマイル数ですが、それぞれ異なる長さです。
これらの道路に囲まれた面積は正確に180平方マイルで、どの道路が交わる角度も直角ではありません。

ある朝、私はアッシュフィールドからバックランドまで自転車で移動し、そこで昼食をとりました。
その後コンウェイに向かい、アッシュフィールドに戻る予定でした。
しばらく走った後、コンウェイに到着する直前にお茶を飲むために休憩し、
昼食後の走行距離が午前中の総走行距離を1/2で割った値に等しいことに気づきました。

予定していた旅程を完了するには、あとどれだけ走行しなければならないでしょうか？

<details><summary>原文</summary>

30 Round Trip

Ashfield, Buckland and Conway are three villages, each connected
by three straight roads, all an exact number of miles, but all of a
different length. The area bounded by these roads is exactly 180 square
miles, although none of the angles formed by the roads is a right angle.

One morning I cycled from Ashfield to Buckland where I stopped
for lunch. My intention was to cycle on to Conway and then complete
the round trip back to Ashfield. After cycling for some time, I stopped
for tea shortly before reaching Conway, and discovered that the distance
I had travelled since lunch was equal to the morning's total divided by
a half.

How much farther must I travel to complete my intended journey?
</details>

<details><summary>答え</summary>

The answer is 41 miles. The only possible triangle has sides of
37, 30 and 13 miles. The catch was in the words "the morning's
total *divided by half*!" This, of course, means *multiplied by two*.
In this case the distance from A to B could only be 13 miles and
the afternoon's journey was 26 miles, thus leaving 41 miles to go.
From A to B could not be 30 or 37 miles, as twice this distance
would have taken us *beyond* the finishing point. If you fell into
the trap and *halved* the morning's distance, you would have found
that the only values which fit the conditions are 37 miles for A
to B, thus giving an incorrect answer of 24.5 miles. 

答えは41マイルです。唯一可能な三角形の辺の長さは37, 30, 13マイルです。
トリックは「朝の合計を**半分で割る**」という言葉にありました。
これはもちろん**2倍する**ことを意味します。
この場合、AからBまでの距離は13マイルしかあり得ず、午後の移動距離は26マイルとなり、残りは41マイルとなります。
AからBが30マイルや37マイルでは、その2倍の距離がゴール地点を**超えて**しまいます。
もし罠にかかって朝の距離を**半分に**してしまった場合、
条件に合う値は37マイル（AからB）のみとなり、誤った答え24.5マイルが出てしまいます。
</details>

<details><summary>Joe's Haskell</summary>

初めに、辺の長さが整数で180を作るような組みを考える。
最長の辺を A として、これを順にカウントアップ
Bは1からAまで、CはBからAまで、
ただしB+C>AなのでC>A-B, max(B,A-B+1)から
最小の場合で (A,1,A) (A,A/2+1,A/2+1) どっちが小さいかな？
180以下の候補がなくなったところで止める

ヘロンの公式
\\(s = \frac{a+b+c}/2,S = \sqrt{s(s-a)(s-b)(s-c)} \\) から
\\(s_2 = a + b + c, s_2 (s_2 - 2a)(s_2 - 2b)(s_2 - 2c) = 16S^2\\)

```haskell
area2 = 16 * 180 * 180

bcssf a =
  [ (b,c,ss)
  | b <- [1 .. a], c <- [max(b, succ a - b) .. a]
  , let s2 = a + b + c
  , let ss = s * (s - a - a) * (s - b - b) * (s - c - c) * (s - d - d)
  , area2 <= ss
  ]

tris =
  [ (a,b,c)
  | (a, bcss@(_:_)) <- zip [1 ..] $ map bcssf [1 ..]
  , (b,c,ss) <- bcss, ss = area2
  ]
```

直角三角形でないことを確認してないな。

```
ghci> tris
[(37,13,30),(41,9,40)]
ghci> [sqrt $ 13^2 + 30^2, sqrt $ 9^2 + 40^2]
[32.69556544854363,41.0]
```
後者はそうなので、前者が唯一。

ABが長く、BCはAの半分より少し大きい、という位置関係。
AB = 30, BC = 13, CA = 37 ということか。

ひっかけ問題はやめようよ。
</details>

<details><summary>Original BASIC</summary>

This question falls into two parts:

1. Find a non-right-angled triangle with sides an exact number of
units in length (all different), with an area of 180 square miles.
2. Fit the information given into this triangle.

There is only one triangle possible, and this is found by the following
program, which generates three values A, B and C to represent the three
sides of the triangle. Note how the program ensures that the two smaller
sides add up to more than the larger side to make such a triangle possible. Note also the use of variable L, which is incremented by steps of
ten, and which allows us to check the smaller orders of triangles first.
Line 80 contains a statement to reject any right-angled triangles. 

Once you have found this triangle, you need to refer to the distances
given in the puzzle - but be warned that there is a trap and if you get
an answer of 24.5 miles you have fallen into it! 

この問題は二つの部分に分かれています：

1. 辺の長さがすべて異なる整数単位であり、面積が180平方マイルの直角でない三角形を見つけること。
2. 与えられた情報をこの三角形に当てはめること。

可能な三角形はただ一つであり、次のプログラムによって見つけられます。
このプログラムは三角形の三辺を表す値A、B、Cを生成します。
プログラムは、二つの短い辺の和が最も長い辺より大きくなるようにして、三角形が成立することを保証しています。
また、変数Lは10ずつ増加し、より小さい規模の三角形から順にチェックできるようになっています。
80行目には直角三角形を除外する文があります。

この三角形を見つけたら、パズルで与えられた距離に言及する必要があります。
ただし、24.5マイルという答えが出た場合は罠にかかっているので注意してください！

```basic
10 L = 10
20 FOR A = (L - 9) TO L
30 FOR B = 2 TO (A - 1)
40 FOR C = ((A - B) + 1) TO (B - 1)
50 S = (A + B + C) / 2
60 T = SQR(ABS(S * (S - A) * (S - B) * (S - C)))
70 T = VAL(STR$(T))
80 IF (T = 180) AND (B * B + C * C <> A * A) THEN 200
90 NEXT
100 NEXT
110 NEXT
120 L = L + 10
130 GOTO 20
200 PRINT A,B,C
```
Lは結局Aの上の桁なだけで、なんの意味もなくないかこれ。
</details>

<details><summary>Joe's BASIC</summary>

```basic
10 T0 = TI
15 TX = 16 * 180 * 180
20 FOR A = 1 TO 360
30 FOR B = 2 TO A - 1
35 PRINT A,B;CHR$(13)+CHR$(145);
40 FOR C = A - B + 1 TO B - 1
50 S2 = A + B + C
60 T2 = S2 * (S2 - A - A) * (S2 - B - B) * (S2 - C - C)
80 IF T2 = TX AND B * B + C * C <> A * A THEN 200
90 NEXT
100 NEXT
110 NEXT
200 PRINT A,B,C
210 PRINT TI - T0;"TICK"
```
10361tick
</details>
