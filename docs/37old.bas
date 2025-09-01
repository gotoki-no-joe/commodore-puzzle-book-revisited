
```basic
1 T0 = TI
2 H(0) = 0 : H(1) = 1 : H(2) = 5 : H(3) = 6
3 NL = 1 : CL = 6 : HL = 2
10 FOR I = 3  TO 9
20 FOR N = NL TO 9 : NL = 0
30 FOR C = CL TO 9 : CL = 0 : PRINT I;N;C;"{return}{up}";
40 FOR H = HL TO 3 : HL = 0
70 INCH = 1000 * I + 100 * N + 10 * C + H(H)
80 P = INCH * INCH
85 Q = P - INT(P / 10000) * 10000
90 IF Q <> INCH THEN 100
95 PRINT INCH
96 PRINT TI - T0;"TICK"
97 END
100 NEXT
110 NEXT
120 NEXT
130 NEXT
```
9414 tick

数字の重複もチェックすると余計に重くなりそうだけどやってみると

ビット演算でやる、気をてらった版
```basic
1 T0 = TI
2 H(0) = 0 : H(1) = 1 : H(2) = 5 : H(3) = 6
3 NL = 1 : CL = 6 : HL = 2
4 B(0) = 1 : FOR I = 1 TO 10 : B(I) = B(I-1) * 2 : NEXT
10 FOR I = 3  TO 9 : BB = B(I)
20 FOR N = NL TO 9 : NL = 0 : IF BB AND B(N) THEN 120
25 BB = BB OR B(N)
30 FOR C = CL TO 9 : CL = 0 : PRINT I;N;C;"{return}{up}";
33 IF BB AND B(C) THEN 110
35 BB = BB OR B(C)
40 FOR H = HL TO 3 : HL = 0
43 IF BB AND B(H(H)) THEN 100
70 INCH = 1000 * I + 100 * N + 10 * C + H(H)
80 P = INCH * INCH
85 Q = P - INT(P / 10000) * 10000
90 IF Q <> INCH THEN 100
95 PRINT INCH
96 PRINT TI - T0;"TICK"
97 END
100 NEXT H
105 BB = BB - B(C)
110 NEXT C
115 BB = BB - B(N)
120 NEXT N
130 NEXT I
```
7454 tick でプログレス表示しつつオリジナルを上回れた。
7191 に更新
