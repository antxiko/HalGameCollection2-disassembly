# El BASIC

## AUTOEXEC.BAS

El MSX lo ejecuta solo al encender. Carga el menú, y según lo que devuelve, un programa u otro.

| en el disco | qué hace |
|---|---|
| <code>10 ON STOP GOSUB 20:ON ERROR GOTO 30:STOP ON</code> | CTRL+STOP y los errores vuelven a cargar el menú: no hay manera de parar el programa |
| <code>20 BLOAD "TITLE.BIN":DEF USR 0=&amp;HA000:A= USR 0(0):ON A GOTO 40,70,100,130</code> | El menú. Devuelve de 1 a 4 |
| <code>30 RESUME 20</code> | Tras un error (el disco fuera, por ejemplo), otra vez |
| <code>40 ON STOP GOSUB 50:ON ERROR GOTO 60</code> | Hole in One Professional. Desde aquí, lo que se reintenta es su carga |
| <code>50 BLOAD "HP1.BIN",R:BLOAD "HP2.BIN",R</code> | El primero busca RAM y vuelve; el segundo arranca el juego |
| <code>60 RESUME 50</code> |  |
| <code>70 ON STOP GOSUB 80:ON ERROR GOTO 90</code> | Super Billiards |
| <code>80 RUN "BILL.BAS"</code> | Es otro programa en BASIC |
| <code>90 RESUME 80</code> |  |
| <code>100 ON STOP GOSUB 110:ON ERROR GOTO 120</code> | Roller Ball |
| <code>110 BLOAD "BALL.BIN",R</code> | Se carga donde va el cartucho y arranca |
| <code>120 RESUME 110</code> |  |
| <code>130 ON STOP GOSUB 140:ON ERROR GOTO 150</code> | Eddy II |
| <code>140 CLEAR 400,&amp;HE3FF:BLOAD "EDDY2.BIN",R:&#95;EDDY2</code> | Aparta memoria, lo copia a la RAM de debajo del BASIC y lo llama como a un cartucho |
| <code>150 RESUME 140</code> |  |

Está hecho para no poder pararse: antes de cada carga, `ON STOP` y `ON ERROR` apuntan a la propia carga. Probado: con CTRL+STOP mientras se carga el golf, vuelve a leer `HP1.BIN` desde el principio; Roller Ball, que se lee de un tirón, ni se entera. Sin disquete, se queda intentándolo, y al ponerlo otra vez sigue y arranca el juego.

## BILL.BAS

El billar. Es el programa del cartucho, con los cambios que cuenta [LOS PROGRAMAS](LOS-PROGRAMAS.html): la línea 100 partida en cuatro, `CMD` en vez de `CALL` y el premio de la línea 490.

| en el disco | qué hace |
|---|---|
| <code>100 CLEAR 300,&amp;H9FFF:BLOAD "BILL.BIN":DEF USR 0=&amp;HA000:A= USR 0(0)</code> | Aparta memoria, carga las órdenes nuevas y las pone en marcha |
| <code>101 ON STOP GOSUB 120:ON ERROR GOTO 720</code> | CTRL+STOP lleva a la línea 120, y un error a la 720. En BILL.BAK esta línea está anulada con un apóstrofo |
| <code>102 DEFINT A-Y:DIM X,Y,JY(1),B(6),ZC(1):DEF FNV$(X)=MID$(STR$(X),2):CMD SYSI</code> | Todas las variables son enteras menos Z y ZC (los puntos). CMD SYSI prepara la pantalla |
| <code>103 FR=120:NS=20:SW=1000:LP=30:TI$="SUPER BILLIARDS":PLAY "V9":WIDTH 31:KEY OFF:LOCATE 13,23:PRINT "(C)1983 HAL Japan";</code> | El rozamiento, los tiros, los puntos para ganar y la tronera de la suerte, como vienen de fábrica |
| <code>110 D=-1:GM=0:NT=0:DZ=0:LOCATE 1,22:PRINT "Hit [space] or [trigger]":GOTO 310</code> | La demostración: D vale -1 y no hay tiros. El título, en la mesa |
| <code>120 JY(0)=0:RETURN 130</code> | CTRL+STOP: el jugador 1 se queda con el teclado, y al menú |
| <code>130 CMD CCC:CMD POCKET(0):CMD SCRI:T$=STRING$(6,28):Q$=CHR$(9):W$=Q$+STRING$(3,29):LOCATE 1,22:PRINT SPC(25):LOCATE 4,3:PRINT TI$:PRINT:PRINT T$"PLAY GAME":PRINT:PRINT T$"Friction"Q$W$FR:PRINT T$T$"(0-128)":PRINT T$"No. of shots"W$NS:PRINT T$T$"(9-99)"</code> | El menú: la mesa vacía y los valores que hay |
| <code>140 PRINT T$"Score to win"W$SW:PRINT T$T$"(10-9999)":PRINT T$"Lucky Pocket"W$LP:PRINT T$T$"(0-100)":PRINT T$"Place cueball"W$;-QS:PRINT T$T$"(0-1)":ERASE ZC:DIM ZC(1):MC=0:MN=1</code> | El resto del menú. Pone a cero los puntos, y el cursor en PLAY GAME |
| <code>150 LOCATE 5,2&#42;MN+3:PRINT "&gt;"CHR$(29);:CMD JOY(JY(0);X):IF X THEN MC=0:PRINT " ":IF X=1 THEN MN=(MN+4) MOD 6+1 ELSE IF X&gt;1 THEN MN=MN MOD 6+1</code> | El cursor. Arriba (1) va a la de antes; cualquier otra dirección, a la siguiente. Son seis y da la vuelta |
| <code>160 CMD TRIG(JY(0);X):IF X THEN 180</code> | Pulsado: a lo elegido |
| <code>170 IF MC&gt;500 THEN 110 ELSE MC=MC+1:Z=RND(1):GOTO 150</code> | Tras 500 vueltas sin tocar nada, la demostración. Mientras espera, gasta números al azar |
| <code>180 IF MN&gt;1 THEN 240</code> | Del 2 al 6 son valores que se cambian |
| <code>190 LOCATE 16,5:PRINT GM+1:CMD JOY(JY(0);X):IF X THEN GM=1-GM</code> | PLAY GAME: cualquier dirección cambia entre uno y dos jugadores |
| <code>200 CMD TRIG(JY(0);X):IF NOT X THEN 190</code> | Hasta que se pulsa |
| <code>210 IF GM=0 THEN 230 ELSE FOR I=0 TO 999:NEXT:LOCATE 5,5:PRINT "Player2,Hit trigger"</code> | Con dos, el segundo tiene que decir con qué juega |
| <code>220 FOR I=0 TO 3:CMD TRIG(I;X):IF X THEN JY(1)=I ELSE NEXT:GOTO 220</code> | El que pulse: 0 el teclado, 1 y 2 los mandos, 3 el trackball del puerto 2 |
| <code>230 NT=NS:LV=1:D=0:PL=0:LOCATE 0,20:PRINT SPC(90):GOTO 310</code> | Empieza la partida: nivel 1 |
| <code>240 IF INKEY$&lt;&gt;"" THEN 240 ELSE LOCATE 1,22:LINE INPUT "Set value&#95;";V$:V=VAL(V$):ON MN-1 GOSUB 260,270,280,290,300</code> | Un valor nuevo, escrito con el teclado |
| <code>250 GOTO 130</code> | Y otra vez el menú |
| <code>260 IF V&lt;0 OR V&gt;128 THEN BEEP:RETURN ELSE FR=V:RETURN</code> | El rozamiento, de 0 a 128. Si no vale, un pitido |
| <code>270 IF V&lt;9 OR V&gt;99 THEN BEEP:RETURN ELSE NS=V:RETURN</code> | Los tiros, de 9 a 99 |
| <code>280 IF V&lt;10 OR V&gt;9999 THEN BEEP:RETURN ELSE SW=V:RETURN</code> | Los puntos para ganar, de 10 a 9.999. Solo cuentan con dos jugadores |
| <code>290 IF V&lt;0 OR V&gt;100 THEN BEEP:RETURN ELSE LP=V:RETURN</code> | Cada cuánto sale la tronera de la suerte, de 0 a 100 |
| <code>300 IF V&lt;0 OR V&gt;1 THEN BEEP:RETURN ELSE QS=-V:RETURN</code> | Si la blanca la pone el jugador (1) o el azar (0) |
| <code>310 CT=NT:PQ=-1:CMD AAA:IF D THEN LOCATE 7,5:PRINT TI$:LOCATE 8,13:PRINT "by S.Matsuoka":LOCATE 11,14:PRINT "M.Kanai":LOCATE 11,15:PRINT "S.Iwata"</code> | Una mesa nueva, con las seis bolas. En la demostración, el título y los nombres |
| <code>320 IF NOT D THEN GOSUB 640:CMD POCKET(0):GOSUB 690:IF GM=0 AND CT&lt;1 THEN 630</code> | Cada tiro empieza aquí: los puntos, y sin tronera de la suerte. Con un jugador y sin tiros, se acaba |
| <code>330 X=-1:IF PQ THEN IF QS=0 OR D THEN CMD PLACEQ(RND(1)&#42;48+179,RND(1)&#42;110+61;X) ELSE M$="Place cueball":GOSUB 680:CMD PLACEQ(0,JY(PL);X):IF NOT X THEN GOSUB 710</code> | Si hay que poner la blanca: al azar en su zona, o donde diga el jugador |
| <code>340 IF NOT X THEN 330</code> | Encima de otra no vale: otra vez |
| <code>350 IF RND(1)&#42;100&gt;LP THEN SP=7 ELSE SP=1+RND(1)&#42;6:CMD POCKET(SP)</code> | La tronera de la suerte: LP veces de cada cien, una de las seis. Con 7 no hay ninguna |
| <code>360 IF NOT D THEN M$="Set target":GOSUB 680</code> | A apuntar |
| <code>370 CMD DDD(JY(PL),D;X,Y):Z=SQR(X&#42;X+Y&#42;Y):IF Z=0 THEN GOSUB 710:GOTO 370</code> | La mira. Z es lo lejos que está de la blanca; justo encima no vale |
| <code>380 IF NOT D THEN M$="Set strength":GOSUB 680</code> | La fuerza |
| <code>390 CMD BBB(JY(PL),D;S):X=X/Z&#42;S:Y=Y/Z&#42;S</code> | El mismo rumbo, con esa fuerza |
| <code>400 IF NOT D THEN M$="Shoot!":GOSUB 680</code> |  |
| <code>410 CMD SHOT(X,Y,FR,D;B(0),JY(PL))</code> | El tiro. B(0) a B(6) dicen dónde ha acabado cada bola |
| <code>420 IF D AND(JY(0)&lt;4) THEN:GOTO 130</code> | En la demostración, si alguien ha pulsado, al menú; y ese será el mando del jugador 1 |
| <code>430 PQ=0:OK=-1:CT=CT-1:GOSUB 690:IF B(0)&gt;6 THEN 460</code> | Un tiro menos. Si la blanca sigue en la mesa (255), a contar |
| <code>440 OK=0:PQ=-1:CT=CT-1:CMD SCRTCH:IF NOT D THEN M$="Scratch":GOSUB 680</code> | Se ha colado la blanca: otro tiro menos, las que han caído vuelven y no hay puntos |
| <code>450 BO=0:GOTO 520</code> |  |
| <code>460 SM=0:SS=0:BO=0:FOR I=1 TO 6:IF B(I) AND(B(I)&lt;7) THEN SM=SM+1:SS=SS+I</code> | SM, cuántas han caído; SS, la suma de sus números |
| <code>470 IF B(I)=SP THEN BO=200</code> | Una en la tronera de la suerte: 200 |
| <code>480 NEXT:IF SM=0 THEN OK=0:GOTO 510</code> | Ninguna: se pierde el turno |
| <code>490 IF D THEN 540 ELSE LOCATE 1,20:PRINT "score":S=SM&#42;SS&#42;10:LOCATE 1,21:PRINT FNV$(SS&#42;10)"x"FNV$(SM)"x"FNV$(LV);:IF BO THEN PRINT "+"FNV$(BO)  </code> | Los puntos: 10 por la suma por cuántas, y por el nivel. En el cartucho enseñaba el premio multiplicado por el nivel, y no era verdad: aquí lo han corregido |
| <code>500 FOR I=10 TO S+BO STEP 10:PLAY "M999S0O7C16M1":NEXT:ZC(PL)=ZC(PL)+S&#42;LV+BO</code> | Una nota por cada diez puntos. El premio se suma sin multiplicarlo por el nivel |
| <code>510 IF SM=0 THEN 530</code> |  |
| <code>520 FOR I=0 TO 2000+BO&#42;10:NEXT</code> | Una espera, más larga con premio |
| <code>530 IF GM=1 THEN 610</code> | Con dos jugadores, a ver a quién le toca |
| <code>540 IF D THEN DZ=DZ+1:IF DZ&gt;100 THEN JY(0)=JY:GOTO 130</code> | La demostración se cansa a los 100 tiros |
| <code>550 CMD CLRBL(;X):IF X THEN 320 ELSE IF GM=0 THEN GOSUB 570</code> | ¿Quedan bolas? Otro tiro. Si no, con un jugador, el premio |
| <code>560 FOR I=0 TO 3000:NEXT:GOTO 310</code> | Y una mesa nueva |
| <code>570 FOR I=0 TO 999:NEXT:IF CT=0 THEN 590</code> | Sin tiros de sobra no hay premio |
| <code>580 IF NOT D THEN M$="Bonus "+FNV$(50&#42;CT):GOSUB 680:FOR I=CT-1 TO 0 STEP -1:PLAY "M999S0O8C64M1":LOCATE 23,19:PRINT I:ZC(PL)=ZC(PL)+50:GOSUB 640:FOR J=0 TO 99:NEXT J,I</code> | 50 puntos por cada tiro que sobra |
| <code>590 LV=LV+1-GM:IF NT&gt;10 THEN NT=NT-1 ELSE IF NS&lt;15 THEN NT=NS ELSE NT=15</code> | El nivel siguiente, con un tiro menos hasta llegar a diez; y después, 15 (o los elegidos, si son menos) |
| <code>600 RETURN</code> |  |
| <code>610 IF NOT OK THEN PL=1-PL</code> | Si no ha metido ninguna, le toca al otro |
| <code>620 IF ZC(PL)&lt;SW THEN 550</code> | Nadie ha llegado a los puntos: sigue |
| <code>630 GOSUB 640:M$="&#42;GAME OVER&#42;":GOSUB 680:FOR I=0 TO 5000:NEXT:GOTO 130</code> | Se acabó |
| <code>640 IF CT&lt;0 THEN CT=0</code> |  |
| <code>650 LOCATE 15,20:IF GM=0 THEN PRINT " SCORE ="ZC(0):LOCATE 15,21:PRINT " LEVEL"LV ELSE PRINT " PLAYER1="ZC(0):LOCATE 15,21:PRINT " PLAYER2="ZC(1)</code> | Los puntos y el nivel, o los puntos de los dos |
| <code>660 IF GM=1 THEN LOCATE 15,20+PL:PRINT "&#42;"</code> | Un asterisco, al que le toca |
| <code>670 RETURN</code> |  |
| <code>680 LOCATE 1,21:PRINT M$SPC(14-LEN(M$)):LOCATE 1,20:PRINT SPC(5):RETURN</code> | Escribe M$ abajo a la izquierda |
| <code>690 IF NOT D THEN LOCATE 14,19:IF GM=1 THEN PRINT "TO WIN:"SW ELSE PRINT " SHOT ="CT</code> | Los tiros que quedan, o los puntos para ganar |
| <code>700 RETURN</code> |  |
| <code>710 SOUND 7,190:PLAY "V9O2C16":RETURN</code> | Eso no vale: un pitido grave |
| <code>720 CMD RES</code> | Cualquier error: reiniciar el ordenador |
