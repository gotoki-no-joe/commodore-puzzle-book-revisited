# ACCURACY

How accurate is your computer? As a test, try out this command:

```basic
IF 3 ↑ 3 = 27 THEN PRINT "HOORAY"
```

Did it pass the test? It shouldn't have, so what went wrong? Try this:

```basic
PRINT 3 ↑ 3
```

As this gives a result of 27, why did the computer reject this value in
the IF/THEN statement? Now try:

```basic
PRINT 3 ↑ 3 - 27
```

Instead of the expected result of zero you get `1.49011612E-08`.
This gives us a clue to what has been happening.

As the computer uses a logarithmic function in the evaluating powers,
it has given a result of

```
27.0009999149911612
```

Although the spurious decimal value is not displayed, it is still held in
the computer's internal memory and will influence any IF/THEN
decisions.

A useful trick is to cut off these erroneous decimal places by putting
the value into a string and then taking it out again. So a line such as

```basic
A = VAL(STR$(A))
```

occurs in some of the listings. If you try:

```basic
10 T = 3 ↑ 3
20 T = VAL(STR$(T))
30 IF (T = 27) THEN PRINT "HOORAY"
```

you should get the required result.

Unfortunately, this little trick doesn't work well enough in all cases.
As a result, two of the programs use `VAL(STR$(A))` and also use
`EXP(LOG(A)/2)` instead of `SQR(A)`.

# 精度について

あなたのコンピュータの精度はどのくらいでしょうか？
テストとして、次のコマンドを試してみてください：

```basic
IF 3 ↑ 3 = 27 THEN PRINT "HOORAY"
```

このテストは通りましたか？通るはずがありません。
では、何が問題だったのでしょうか？次を試してみてください：

```basic
PRINT 3 ↑ 3
```

結果は27になりますが、なぜコンピュータはIF/THEN文でこの値を拒否したのでしょうか？
次にこれを試してください：

```basic
PRINT 3 ↑ 3 - 27
```

期待される結果は0ですが、実際には `1.49011612E-08` が返されます。
これが何が起こっているかの手がかりになります。

コンピュータはべき乗の計算に対数関数を使っているため、

```
27.0009999149911612
```

という結果を出しています。

表示上は余分な小数点以下の値は見えませんが、内部メモリには保持されており、IF/THENの判定に影響を与えます。

便利な方法として、この誤った小数点以下の値を文字列に変換してから再度数値に戻すことで切り捨てる方法があります。
例えば、次のような行がリストの中にあります。

```basic
A = VAL(STR$(A))
```

次のコードを試してみてください：

```basic
10 T = 3 ↑ 3
20 T = VAL(STR$(T))
30 IF (T = 27) THEN PRINT "HOORAY"
```

これで期待通りの結果が得られるはずです。

残念ながら、この小技はすべてのケースで十分に機能するわけではありません。
そのため、2つのプログラムでは`VAL(STR$(A))`を使い、さらに`SQR(A)`の代わりに`EXP(LOG(A)/2)`を使用しています。

# コメント

このばかげた「テクニック」が本書の価値を大きく損ねている。

例えば、平方数に対する平方根は整数を返すべきだが、

```basic
10 FOR I = 1 TO 100
20 J = SQR(I * I)
30 IF I = J            THEN C = C + 1
40 IF I = INT(J)       THEN D = D + 1
50 IF I = VAL(STR$(J)) THEN E = E + 1
60 NEXT
70 PRINT C,D,E
```

の結果は 17, 100, 99 となり、「テクニック」がこの範囲で既に破綻していることがわかる。
`INT` で丸めるやり方以外に理にかなう方法はない。

<!--
その不完全な小技を振り回してこのザマだったのか。
`INT()` は良い感じに丸めてくれるので、それ以上の精度は依存しない解法を徹底するべきだったのに。
-->
