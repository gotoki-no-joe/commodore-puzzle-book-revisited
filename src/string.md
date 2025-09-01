# STRINGS AND SUBSTRINGS

Strings are sliced using the form:

```basic
B$ = MID$(A$,2,3)
```

which puts into `B$` the characters from `A$(2)` to `A$(4)`.
In addition, some of the programs use the command:

```basic
B$ = MID$(A$, 1 ,5) or B$ = LEFT$(A$,5)
```

which would put into `B$` all characters from the beginning of string `A$`
up to and including `A$(5)`. Similarly, the command

```basic
B$ = MID$(A$,3)
```

would include all characters from `A$(3)` to the end of the string. This
is useful where the length of `A$` might vary and `B$ = RIGHT$(A$,5)`
might give an incorrect answer.

Note also that the `STR$` function produces a string with a blank as
the first character; this is eliminated with `A$ = MID$(A$,2)`.

# 文字列と部分文字列

文字列は以下の形式でスライスされます：

```basic
B$ = MID$(A$,2,3)
```

これは `A$(2)` から `A$(4)` までの文字を `B$` に代入します。（原文ではここ `BS` とインド人を右にしている）
さらに、一部のプログラムでは以下のコマンドを使用します：

```basic
B$ = MID$(A$,1,5) または B$ = LEFT$(A$,5)
```

これは文字列 `A$` の先頭から `A$(5)` までのすべての文字を `B$` に代入します。
同様に、コマンド

```basic
B$ = MID$(A$,3)
```

は `A$(3)` から文字列の末尾までのすべての文字を含みます。
これは `A$` の長さが変動する場合に便利で、`B$ = RIGHT$(A$,5)` では誤った結果が得られる可能性があります。

また、`STR$` 関数は最初の文字が空白の文字列を生成することに注意してください。
これは `A$ = MID$(A$,2)` で削除されます。

## コメント

原著のプログラムではこの文字列操作が、配列や`DATA`文を活用するべき場面など、不適当な文脈まで多用されていてつらい。

正の数に対する `STR$()` はマイナス記号を入れる位置を詰めずにスペースを空けるため、
これを飛ばす `MID$(STR$(X),2)` がイディオムとして至る所に現れる。
そもそも `MID$()` の位置指定が0始まりでなく1始まりな時点で不自然
（もしかしてこれはBASICの標準仕様？）
だし、計算量を少しでも減らそうと思うなら、後で桁ごとに取り出すときに添え字を1増やしてやればよいだろうに。
