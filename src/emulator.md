訳者による追記。

# Wiki

訳者も Commodore 64 とは縁がなかったので [C64-Wiki](https://www.c64-wiki.com/wiki/Main_Page)
を大変参考にした。

# 検証環境

[Online C64 BASIC](https://stigc.dk/c64/basic/) では、
ページの下の方にソースを入力するテキストフィールドがあり、
ここにプログラムを書いて Load BASIC ボタンを押すと実行できる。

実行速度もエミュレーションしてくれるので当時の空気に浸れるのはいいのだが、
結構待たされるので、速度をエミュレーションしないモードが欲しくなった。
あと、Load BASICボタンがオンラインでないと動作しないのは残念。
オフラインでも動くならこの本に組み込みたかった。
（そもそもソースが公開されてない？）

`PRINT` 文中に記号文字が入っていることがある。
これはカーソル移動などの機能を指定する。
これらをASCIIで表現するための記法も標準化されているようなので、
それに従って置き換えている。
（参照：[PETSCII Codes in Listings](https://www.c64-wiki.com/wiki/PETSCII_Codes_in_Listings)のBASTEXT(V1.0)）
