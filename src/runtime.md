# RUNNING TIME

Several of the programs take a long time to generate the answer. You
may RUN/STOP and PRINT the counter to see how slowly a long
program is running and then continue with CONT. Having checked that
the program is progressing, albeit slowly, should give you the patience
to wait for the answer.

# 実行時間

いくつかのプログラムは、答えを生成するのに長い時間がかかります。
RUN/STOPしてカウンターをPRINTし、
長時間実行されているプログラムの進行状況を確認してからCONTで続行できます。
プログラムがゆっくりではあっても進行していることを確認すれば、答えを待つ忍耐力が得られるでしょう。

# コメント

確かに、実機ならその方法でカウンタを確認することもできる。
（ただなぜか
手許のWindows環境では、プラグインのせいか、Online C64 BASIC にコマンドを入力することがほぼできない。
Macなら期待通りに動くのだけど。）

実行速度をなるべく損なわないように注意しつつ、
進行状況を確認するプログレス表示を追加するようにした。
スクロールを抑制するために `CHR$(13)` を付ける発想がなかったところが、
著者の前職はCOBOLプログラマだったのかと想像させる。

ところがCommode BASICでは `CHR$(13);` でなぜか改行が発生する（ほんとに何で？）ので、
カーソルを上に動かす `CHR$(145)` を続けるようにした。
これらを `CHR$()` で書くより PETSCII で書く方が有意に高速化するので、`"{return}{up}"`になった。

システム変数 `TI` に、リセットから 1/60 秒単位の時間が入っている。いわゆるtick。
これでプログラムの実行時間が正確に計測できる。
