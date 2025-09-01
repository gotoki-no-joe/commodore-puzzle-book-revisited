# ANGLES

As the Commodore machines calculate in radians rather than degrees,
the listings are writteIl using the radian as the unit of angular measure.
Angles can be converted as follows:

- To convert from degrees to radians multiply by \\(\pi/180\\).
- To convert from radians to degrees multply by  \\(180/pi\\).

Also, the two programs involving trigonometry use \\{\cos^{-1}\\) in the analysis.
Since this function isn't available on your machine, but tan-1 is, the
iden-tity \\(\cos^{-1}(x) = \pi/2 - \tan^{-1}(x / sqrt{1 - x^2})\\)
is used to convert from \\(\cos^{-1}\\) to \\(\tan^{-1}\)).

# 角度について

コモドール機は度ではなくラジアンで計算するため、
リストはラジアンを角度の単位として記述されています。
角度は以下のように変換できます：

- 度からラジアンへの変換は \\(\pi/180\\) を掛けます。
- ラジアンから度への変換は \\(180/\pi\\) を掛けます。

また、三角関数を含む2つのプログラムでは解析に \\(\cos^{-1}\\) を使用しています。
この関数はお使いの機種では利用できませんが、\\(\tan^{-1}\\) は利用できるため、
恒等式 \\(\cos^{-1}(x) = \pi/2 - \tan^{-1}(x / \sqrt{1 - x^2})\\)
を使用して \\(\cos^{-1}\\) から \\(\tan^{-1}\\) に変換しています。
