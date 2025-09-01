
```basic
100 T0 = TI
110 DIM Q%(10000)
120 FOR I = 1 TO 100 : Q%(I * I) = 1 : NEXT
130 FOR A = 1 TO 33
140 FOR S = 1 TO 50
150 C = 100 - A - S
160 IF A * 6 + S * 4 + C <> 200 THEN 190
170 F = Q%(A) + Q%(S) + Q%(C)
180 PRINT "A = " A, "S = " S, "C = "C, "F = "F
190 NEXT
200 NEXT
210 PRINT TI - T0;"TICK"
```
平方数の判定つけて2256tick

Q% の代わりに INT(SQR(X)) ^ 2 = X を判定するサブルーチンを立てたらめちゃ遅くなった。
8000tick台に。
