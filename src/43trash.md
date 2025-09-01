ordinal brushup

```basic
1 T0 = TI
10 N = 221
20 PRINT N;"{return}{up}";
30 A = N : GOSUB 200 : M = T : IF N >= M THEN 110
70 A = M : GOSUB 200 : IF N = T  THEN 300
110 N = N + 1
120 GOTO 20
200 L = INT(SQR(A)) : T = 1
205 FOR M = 2 TO L
210 AM = INT(A / M) : IF AM * M = A THEN T = T + M + AM
220 NEXT
230 RETURN
300 PRINT N, A
999 PRINT TI - T0;"TICK"
```
30509 tick-

サブルーチンを行番号の若い位置におくことで呼び出しが高速化されるという噂を検証。

```basic
100 T0 = TI
110 GOTO 300
200 L = INT(SQR(A)) : T = 1
210 FOR M = 2 TO L
220 AM = INT(A / M) : IF AM * M = A THEN T = T + M + AM
230 NEXT
240 RETURN
300 N = 221
310 PRINT N;"{return}{up}";
320 A = N : GOSUB 200 : M = T : IF N >= M THEN 340
330 A = M : GOSUB 200 : L = T : IF N = L  THEN 400
340 N = N + 1
350 GOTO 310
400 PRINT N, A
410 PRINT TI - T0;"TICK"
```
30532 tick 失敗。

