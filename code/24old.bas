```basic
100 T0 = TI
110 DIM F%(1000)
120 FOR I = 2 TO 1000 : PRINT I;"{return}{up}";
130 I% = I : J% = I%
140 F%(J%) = F%(J%) + I%
150 J% = J% + I%
160 IF J% < 1000 THEN 140
170 NEXT
175 PRINT
180 FOR I = 2 TO 1000
190 IF F(I) + 1 = I + I THEN PRINT I "IS PERFECT NUMBER"
200 NEXT
210 PRINT TI - T0;"TICK"
```
7468tickで6,28,496を見つけ、次は1000を超えることも確定。
Fに`%`付けたら減速した…
