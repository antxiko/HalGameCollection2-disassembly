; ==========================================================================
; Hal Game Collection Vol. 2 - HAL Laboratory (1990) - MSX2 - disco de 720 KB - bill_bas
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; DATOS marca: FF: un programa en BASIC, guardado en tokens
;   0x8000..0x8001  (1 bytes)

; ----------------------------------------------------------------------
; ===== BILL.BAS =====
; Cada linea: donde empieza la siguiente, su numero, los tokens y un 0.
; ----------------------------------------------------------------------
DATA_marca:
	defb 0ffh	; 8000

; ----------------------------------------------------------------------
; DATOS l_100: 100 CLEAR 300,&H9FFF:BLOAD "BILL.BIN":DEF USR 0=&HA000:A= USR
;   0(0)  --  Aparta memoria, carga las órdenes nuevas y las pone en marcha
;   0x8001..0x802a  (41 bytes)
DATA_l_100:
	defb 02ah,080h,064h,000h,092h,01ch,02ch,001h,02ch,00ch,0ffh,09fh,03ah,0cfh,022h,042h,049h,04ch,04ch,02eh	; 8001  *.d...,.,...:."BILL.
	defb 042h,049h,04eh,022h,03ah,097h,0ddh,011h,0efh,00ch,000h,0a0h,03ah,041h,0efh,0ddh,011h,028h,011h,029h	; 8015  BIN":.......:A...(.)
	defb 000h	; 8029

; ----------------------------------------------------------------------
; DATOS l_101: 101 ON STOP GOSUB 120:ON ERROR GOTO 720  --  CTRL+STOP lleva a
;   la línea 120, y un error a la 720. En BILL.BAK esta línea está anulada con
;   un apóstrofo
;   0x802a..0x803c  (18 bytes)
DATA_l_101:
	defb 03ch,080h,065h,000h,095h,090h,08dh,00eh,078h,000h,03ah,095h,0a6h,089h,00eh,0d0h,002h,000h	; 802a  <.e.....x.:.......

; ----------------------------------------------------------------------
; DATOS l_102: 102 DEFINT A-Y:DIM X,Y,JY(1),B(6),ZC(1):DEF
;   FNV$(X)=MID$(STR$(X),2):CMD SYSI  --  Todas las variables son enteras
;   menos Z y ZC (los puntos). CMD SYSI prepara la pantalla
;   0x803c..0x8075  (57 bytes)
DATA_l_102:
	defb 075h,080h,066h,000h,0ach,041h,0f2h,059h,03ah,086h,058h,02ch,059h,02ch,04ah,059h,028h,012h,029h,02ch	; 803c  u.f..A.Y:.X,Y,JY(.),
	defb 042h,028h,017h,029h,02ch,05ah,043h,028h,012h,029h,03ah,097h,0deh,056h,024h,028h,058h,029h,0efh,0ffh	; 8050  B(.),ZC(.):..V$(X)..
	defb 083h,028h,0ffh,093h,028h,058h,029h,02ch,013h,029h,03ah,0d7h,053h,059h,053h,049h,000h	; 8064  .(..(X),.):.SYSI.

; ----------------------------------------------------------------------
; DATOS l_103: 103 FR=120:NS=20:SW=1000:LP=30:TI$="SUPER BILLIARDS":PLAY
;   "V9":WIDTH 31:KEY OFF:LOCATE 13,23:PRINT "(C)1983 HAL Japan";  --  El
;   rozamiento, los tiros, los puntos para ganar y la tronera de la suerte,
;   como vienen de fábrica
;   0x8075..0x80d2  (93 bytes)
DATA_l_103:
	defb 0d2h,080h,067h,000h,046h,052h,0efh,00fh,078h,03ah,04eh,053h,0efh,00fh,014h,03ah,053h,057h,0efh,01ch	; 8075  ..g.FR..x:NS...:SW..
	defb 0e8h,003h,03ah,04ch,050h,0efh,00fh,01eh,03ah,054h,049h,024h,0efh,022h,053h,055h,050h,045h,052h,020h	; 8089  ..:LP...:TI$."SUPER 
	defb 042h,049h,04ch,04ch,049h,041h,052h,044h,053h,022h,03ah,0c1h,022h,056h,039h,022h,03ah,0a0h,00fh,01fh	; 809d  BILLIARDS":."V9":...
	defb 03ah,0cch,0ebh,03ah,0d8h,00fh,00dh,02ch,00fh,017h,03ah,091h,022h,028h,043h,029h,031h,039h,038h,033h	; 80b1  :..:...,..:."(C)1983
	defb 020h,048h,041h,04ch,020h,04ah,061h,070h,061h,06eh,022h,03bh,000h	; 80c5   HAL Japan";.

; ----------------------------------------------------------------------
; DATOS l_110: 110 D=-1:GM=0:NT=0:DZ=0:LOCATE 1,22:PRINT "Hit [space] or
;   [trigger]":GOTO 310  --  La demostración: D vale -1 y no hay tiros. El
;   título, en la mesa
;   0x80d2..0x8111  (63 bytes)
DATA_l_110:
	defb 011h,081h,06eh,000h,044h,0efh,0f2h,012h,03ah,047h,04dh,0efh,011h,03ah,04eh,054h,0efh,011h,03ah,044h	; 80d2  ..n.D...:GM..:NT..:D
	defb 05ah,0efh,011h,03ah,0d8h,012h,02ch,00fh,016h,03ah,091h,022h,048h,069h,074h,020h,05bh,073h,070h,061h	; 80e6  Z..:..,..:."Hit [spa
	defb 063h,065h,05dh,020h,06fh,072h,020h,05bh,074h,072h,069h,067h,067h,065h,072h,05dh,022h,03ah,089h,00eh	; 80fa  ce] or [trigger]":..
	defb 036h,001h,000h	; 810e

; ----------------------------------------------------------------------
; DATOS l_120: 120 JY(0)=0:RETURN 130  --  CTRL+STOP: el jugador 1 se queda
;   con el teclado, y al menú
;   0x8111..0x8123  (18 bytes)
DATA_l_120:
	defb 023h,081h,078h,000h,04ah,059h,028h,011h,029h,0efh,011h,03ah,08eh,020h,00eh,082h,000h,000h	; 8111  #.x.JY(.)..:. ....

; ----------------------------------------------------------------------
; DATOS l_130: 130 CMD CCC:CMD POCKET(0):CMD
;   SCRI:T$=STRING$(6,28):Q$=CHR$(9):W$=Q$+STRING$(3,29):LOCATE 1,22:PRINT
;   SPC(25):LOCATE 4,3:PRINT TI$:PRINT:PRINT T$"PLAY GAME":PRINT:PRINT
;   T$"Friction"Q$W$FR:PRINT T$T$"(0-128)":PRINT T$"No. of shots"W$NS:PRINT
;   T$T$"(9-99)"  --  El menú: la mesa vacía y los valores que hay
;   0x8123..0x81cf  (172 bytes)
DATA_l_130:
	defb 0cfh,081h,082h,000h,0d7h,043h,043h,043h,03ah,0d7h,050h,04fh,043h,04bh,045h,054h,028h,011h,029h,03ah	; 8123  .....CCC:.POCKET(.):
	defb 0d7h,053h,043h,052h,049h,03ah,054h,024h,0efh,0e3h,028h,017h,02ch,00fh,01ch,029h,03ah,051h,024h,0efh	; 8137  .SCRI:T$..(.,..):Q$.
	defb 0ffh,096h,028h,01ah,029h,03ah,057h,024h,0efh,051h,024h,0f1h,0e3h,028h,014h,02ch,00fh,01dh,029h,03ah	; 814b  ..(.):W$.Q$..(.,..):
	defb 0d8h,012h,02ch,00fh,016h,03ah,091h,0dfh,00fh,019h,029h,03ah,0d8h,015h,02ch,014h,03ah,091h,054h,049h	; 815f  ..,..:....):..,.:.TI
	defb 024h,03ah,091h,03ah,091h,054h,024h,022h,050h,04ch,041h,059h,020h,047h,041h,04dh,045h,022h,03ah,091h	; 8173  $:.:.T$"PLAY GAME":.
	defb 03ah,091h,054h,024h,022h,046h,072h,069h,063h,074h,069h,06fh,06eh,022h,051h,024h,057h,024h,046h,052h	; 8187  :.T$"Friction"Q$W$FR
	defb 03ah,091h,054h,024h,054h,024h,022h,028h,030h,02dh,031h,032h,038h,029h,022h,03ah,091h,054h,024h,022h	; 819b  :.T$T$"(0-128)":.T$"
	defb 04eh,06fh,02eh,020h,06fh,066h,020h,073h,068h,06fh,074h,073h,022h,057h,024h,04eh,053h,03ah,091h,054h	; 81af  No. of shots"W$NS:.T
	defb 024h,054h,024h,022h,028h,039h,02dh,039h,039h,029h,022h,000h	; 81c3  $T$"(9-99)".

; ----------------------------------------------------------------------
; DATOS l_140: 140 PRINT T$"Score to win"W$SW:PRINT T$T$"(10-9999)":PRINT
;   T$"Lucky Pocket"W$LP:PRINT T$T$"(0-100)":PRINT T$"Place
;   cueball"W$;-QS:PRINT T$T$"(0-1)":ERASE ZC:DIM ZC(1):MC=0:MN=1  --  El
;   resto del menú. Pone a cero los puntos, y el cursor en PLAY GAME
;   0x81cf..0x825a  (139 bytes)
DATA_l_140:
	defb 05ah,082h,08ch,000h,091h,054h,024h,022h,053h,063h,06fh,072h,065h,020h,074h,06fh,020h,077h,069h,06eh	; 81cf  Z....T$"Score to win
	defb 022h,057h,024h,053h,057h,03ah,091h,054h,024h,054h,024h,022h,028h,031h,030h,02dh,039h,039h,039h,039h	; 81e3  "W$SW:.T$T$"(10-9999
	defb 029h,022h,03ah,091h,054h,024h,022h,04ch,075h,063h,06bh,079h,020h,050h,06fh,063h,06bh,065h,074h,022h	; 81f7  )":.T$"Lucky Pocket"
	defb 057h,024h,04ch,050h,03ah,091h,054h,024h,054h,024h,022h,028h,030h,02dh,031h,030h,030h,029h,022h,03ah	; 820b  W$LP:.T$T$"(0-100)":
	defb 091h,054h,024h,022h,050h,06ch,061h,063h,065h,020h,063h,075h,065h,062h,061h,06ch,06ch,022h,057h,024h	; 821f  .T$"Place cueball"W$
	defb 03bh,0f2h,051h,053h,03ah,091h,054h,024h,054h,024h,022h,028h,030h,02dh,031h,029h,022h,03ah,0a5h,05ah	; 8233  ;.QS:.T$T$"(0-1)":.Z
	defb 043h,03ah,086h,05ah,043h,028h,012h,029h,03ah,04dh,043h,0efh,011h,03ah,04dh,04eh,0efh,012h,000h	; 8247  C:.ZC(.):MC..:MN...

; ----------------------------------------------------------------------
; DATOS l_150: 150 LOCATE 5,2*MN+3:PRINT ">"CHR$(29);:CMD JOY(JY(0);X):IF X
;   THEN MC=0:PRINT " ":IF X=1 THEN MN=(MN+4) MOD 6+1 ELSE IF X>1 THEN MN=MN
;   MOD 6+1  --  El cursor. Arriba (1) va a la de antes; cualquier otra
;   dirección, a la siguiente. Son seis y da la vuelta
;   0x825a..0x82b2  (88 bytes)
DATA_l_150:
	defb 0b2h,082h,096h,000h,0d8h,016h,02ch,013h,0f3h,04dh,04eh,0f1h,014h,03ah,091h,022h,03eh,022h,0ffh,096h	; 825a  ......,..MN..:.">"..
	defb 028h,00fh,01dh,029h,03bh,03ah,0d7h,04ah,04fh,059h,028h,04ah,059h,028h,011h,029h,03bh,058h,029h,03ah	; 826e  (..);:.JOY(JY(.);X):
	defb 08bh,058h,0dah,04dh,043h,0efh,011h,03ah,091h,022h,020h,022h,03ah,08bh,058h,0efh,012h,0dah,04dh,04eh	; 8282  .X.MC..:." ":.X...MN
	defb 0efh,028h,04dh,04eh,0f1h,015h,029h,0fbh,017h,0f1h,012h,03ah,0a1h,08bh,058h,0eeh,012h,0dah,04dh,04eh	; 8296  .(MN..)....:..X...MN
	defb 0efh,04dh,04eh,0fbh,017h,0f1h,012h,000h	; 82aa  .MN.....

; ----------------------------------------------------------------------
; DATOS l_160: 160 CMD TRIG(JY(0);X):IF X THEN 180  --  Pulsado: a lo elegido
;   0x82b2..0x82cc  (26 bytes)
DATA_l_160:
	defb 0cch,082h,0a0h,000h,0d7h,054h,052h,049h,047h,028h,04ah,059h,028h,011h,029h,03bh,058h,029h,03ah,08bh	; 82b2  .....TRIG(JY(.);X):.
	defb 058h,0dah,00eh,0b4h,000h,000h	; 82c6

; ----------------------------------------------------------------------
; DATOS l_170: 170 IF MC>500 THEN 110 ELSE MC=MC+1:Z=RND(1):GOTO 150  --  Tras
;   500 vueltas sin tocar nada, la demostración. Mientras espera, gasta
;   números al azar
;   0x82cc..0x82f2  (38 bytes)
DATA_l_170:
	defb 0f2h,082h,0aah,000h,08bh,04dh,043h,0eeh,01ch,0f4h,001h,0dah,00eh,06eh,000h,03ah,0a1h,04dh,043h,0efh	; 82cc  .....MC......n.:.MC.
	defb 04dh,043h,0f1h,012h,03ah,05ah,0efh,0ffh,088h,028h,012h,029h,03ah,089h,00eh,096h,000h,000h	; 82e0  MC..:Z...(.):.....

; ----------------------------------------------------------------------
; DATOS l_180: 180 IF MN>1 THEN 240  --  Del 2 al 6 son valores que se cambian
;   0x82f2..0x8300  (14 bytes)
DATA_l_180:
	defb 000h,083h,0b4h,000h,08bh,04dh,04eh,0eeh,012h,0dah,00eh,0f0h,000h,000h	; 82f2  .....MN.......

; ----------------------------------------------------------------------
; DATOS l_190: 190 LOCATE 16,5:PRINT GM+1:CMD JOY(JY(0);X):IF X THEN GM=1-GM
;   --  PLAY GAME: cualquier dirección cambia entre uno y dos jugadores
;   0x8300..0x8329  (41 bytes)
DATA_l_190:
	defb 029h,083h,0beh,000h,0d8h,00fh,010h,02ch,016h,03ah,091h,047h,04dh,0f1h,012h,03ah,0d7h,04ah,04fh,059h	; 8300  )......,.:.GM..:.JOY
	defb 028h,04ah,059h,028h,011h,029h,03bh,058h,029h,03ah,08bh,058h,0dah,047h,04dh,0efh,012h,0f2h,047h,04dh	; 8314  (JY(.);X):.X.GM...GM
	defb 000h	; 8328

; ----------------------------------------------------------------------
; DATOS l_200: 200 CMD TRIG(JY(0);X):IF NOT X THEN 190  --  Hasta que se pulsa
;   0x8329..0x8344  (27 bytes)
DATA_l_200:
	defb 044h,083h,0c8h,000h,0d7h,054h,052h,049h,047h,028h,04ah,059h,028h,011h,029h,03bh,058h,029h,03ah,08bh	; 8329  D....TRIG(JY(.);X):.
	defb 0e0h,058h,0dah,00eh,0beh,000h,000h	; 833d

; ----------------------------------------------------------------------
; DATOS l_210: 210 IF GM=0 THEN 230 ELSE FOR I=0 TO 999:NEXT:LOCATE 5,5:PRINT
;   "Player2,Hit trigger"  --  Con dos, el segundo tiene que decir con qué
;   juega
;   0x8344..0x837a  (54 bytes)
DATA_l_210:
	defb 07ah,083h,0d2h,000h,08bh,047h,04dh,0efh,011h,0dah,00eh,0e6h,000h,03ah,0a1h,082h,049h,0efh,011h,0d9h	; 8344  z....GM......:..I...
	defb 01ch,0e7h,003h,03ah,083h,03ah,0d8h,016h,02ch,016h,03ah,091h,022h,050h,06ch,061h,079h,065h,072h,032h	; 8358  ...:.:..,.:."Player2
	defb 02ch,048h,069h,074h,020h,074h,072h,069h,067h,067h,065h,072h,022h,000h	; 836c  ,Hit trigger".

; ----------------------------------------------------------------------
; DATOS l_220: 220 FOR I=0 TO 3:CMD TRIG(I;X):IF X THEN JY(1)=I ELSE NEXT:GOTO
;   220  --  El que pulse: 0 el teclado, 1 y 2 los mandos, 3 el trackball del
;   puerto 2
;   0x837a..0x83a3  (41 bytes)
DATA_l_220:
	defb 0a3h,083h,0dch,000h,082h,049h,0efh,011h,0d9h,014h,03ah,0d7h,054h,052h,049h,047h,028h,049h,03bh,058h	; 837a  .....I....:.TRIG(I;X
	defb 029h,03ah,08bh,058h,0dah,04ah,059h,028h,012h,029h,0efh,049h,03ah,0a1h,083h,03ah,089h,00eh,0dch,000h	; 838e  ):.X.JY(.).I:..:....
	defb 000h	; 83a2

; ----------------------------------------------------------------------
; DATOS l_230: 230 NT=NS:LV=1:D=0:PL=0:LOCATE 0,20:PRINT SPC(90):GOTO 310  --
;   Empieza la partida: nivel 1
;   0x83a3..0x83cc  (41 bytes)
DATA_l_230:
	defb 0cch,083h,0e6h,000h,04eh,054h,0efh,04eh,053h,03ah,04ch,056h,0efh,012h,03ah,044h,0efh,011h,03ah,050h	; 83a3  ....NT.NS:LV..:D..:P
	defb 04ch,0efh,011h,03ah,0d8h,011h,02ch,00fh,014h,03ah,091h,0dfh,00fh,05ah,029h,03ah,089h,00eh,036h,001h	; 83b7  L..:..,..:...Z):..6.
	defb 000h	; 83cb

; ----------------------------------------------------------------------
; DATOS l_240: 240 IF INKEY$<>"" THEN 240 ELSE LOCATE 1,22:LINE INPUT "Set
;   value_";V$:V=VAL(V$):ON MN-1 GOSUB 260,270,280,290,300  --  Un valor
;   nuevo, escrito con el teclado
;   0x83cc..0x8417  (75 bytes)
DATA_l_240:
	defb 017h,084h,0f0h,000h,08bh,0ech,0f0h,0eeh,022h,022h,0dah,00eh,0f0h,000h,03ah,0a1h,0d8h,012h,02ch,00fh	; 83cc  ........""....:...,.
	defb 016h,03ah,0afh,085h,022h,053h,065h,074h,020h,076h,061h,06ch,075h,065h,05fh,022h,03bh,056h,024h,03ah	; 83e0  .:.."Set value_";V$:
	defb 056h,0efh,0ffh,094h,028h,056h,024h,029h,03ah,095h,04dh,04eh,0f2h,012h,08dh,00eh,004h,001h,02ch,00eh	; 83f4  V...(V$):.MN......,.
	defb 00eh,001h,02ch,00eh,018h,001h,02ch,00eh,022h,001h,02ch,00eh,02ch,001h,000h	; 8408  ..,...,.".,.,..

; ----------------------------------------------------------------------
; DATOS l_250: 250 GOTO 130  --  Y otra vez el menú
;   0x8417..0x8420  (9 bytes)
DATA_l_250:
	defb 020h,084h,0fah,000h,089h,00eh,082h,000h,000h	; 8417   ........

; ----------------------------------------------------------------------
; DATOS l_260: 260 IF V<0 OR V>128 THEN BEEP:RETURN ELSE FR=V:RETURN  --  El
;   rozamiento, de 0 a 128. Si no vale, un pitido
;   0x8420..0x843a  (26 bytes)
DATA_l_260:
	defb 03ah,084h,004h,001h,08bh,056h,0f0h,011h,0f7h,056h,0eeh,00fh,080h,0dah,0c0h,03ah,08eh,03ah,0a1h,046h	; 8420  :....V...V.....:.:.F
	defb 052h,0efh,056h,03ah,08eh,000h	; 8434

; ----------------------------------------------------------------------
; DATOS l_270: 270 IF V<9 OR V>99 THEN BEEP:RETURN ELSE NS=V:RETURN  --  Los
;   tiros, de 9 a 99
;   0x843a..0x8454  (26 bytes)
DATA_l_270:
	defb 054h,084h,00eh,001h,08bh,056h,0f0h,01ah,0f7h,056h,0eeh,00fh,063h,0dah,0c0h,03ah,08eh,03ah,0a1h,04eh	; 843a  T....V...V..c..:.:.N
	defb 053h,0efh,056h,03ah,08eh,000h	; 844e

; ----------------------------------------------------------------------
; DATOS l_280: 280 IF V<10 OR V>9999 THEN BEEP:RETURN ELSE SW=V:RETURN  --
;   Los puntos para ganar, de 10 a 9.999. Solo cuentan con dos jugadores
;   0x8454..0x8470  (28 bytes)
DATA_l_280:
	defb 070h,084h,018h,001h,08bh,056h,0f0h,00fh,00ah,0f7h,056h,0eeh,01ch,00fh,027h,0dah,0c0h,03ah,08eh,03ah	; 8454  p....V....V...'..:.:
	defb 0a1h,053h,057h,0efh,056h,03ah,08eh,000h	; 8468  .SW.V:..

; ----------------------------------------------------------------------
; DATOS l_290: 290 IF V<0 OR V>100 THEN BEEP:RETURN ELSE LP=V:RETURN  --  Cada
;   cuánto sale la tronera de la suerte, de 0 a 100
;   0x8470..0x848a  (26 bytes)
DATA_l_290:
	defb 08ah,084h,022h,001h,08bh,056h,0f0h,011h,0f7h,056h,0eeh,00fh,064h,0dah,0c0h,03ah,08eh,03ah,0a1h,04ch	; 8470  .."..V...V..d..:.:.L
	defb 050h,0efh,056h,03ah,08eh,000h	; 8484

; ----------------------------------------------------------------------
; DATOS l_300: 300 IF V<0 OR V>1 THEN BEEP:RETURN ELSE QS=-V:RETURN  --  Si la
;   blanca la pone el jugador (1) o el azar (0)
;   0x848a..0x84a4  (26 bytes)
DATA_l_300:
	defb 0a4h,084h,02ch,001h,08bh,056h,0f0h,011h,0f7h,056h,0eeh,012h,0dah,0c0h,03ah,08eh,03ah,0a1h,051h,053h	; 848a  ..,..V...V....:.:.QS
	defb 0efh,0f2h,056h,03ah,08eh,000h	; 849e

; ----------------------------------------------------------------------
; DATOS l_310: 310 CT=NT:PQ=-1:CMD AAA:IF D THEN LOCATE 7,5:PRINT TI$:LOCATE
;   8,13:PRINT "by S.Matsuoka":LOCATE 11,14:PRINT "M.Kanai":LOCATE 11,15:PRINT
;   "S.Iwata"  --  Una mesa nueva, con las seis bolas. En la demostración, el
;   título y los nombres
;   0x84a4..0x8501  (93 bytes)
DATA_l_310:
	defb 001h,085h,036h,001h,043h,054h,0efh,04eh,054h,03ah,050h,051h,0efh,0f2h,012h,03ah,0d7h,041h,041h,041h	; 84a4  ..6.CT.NT:PQ...:.AAA
	defb 03ah,08bh,044h,0dah,0d8h,018h,02ch,016h,03ah,091h,054h,049h,024h,03ah,0d8h,019h,02ch,00fh,00dh,03ah	; 84b8  :.D...,.:.TI$:..,..:
	defb 091h,022h,062h,079h,020h,053h,02eh,04dh,061h,074h,073h,075h,06fh,06bh,061h,022h,03ah,0d8h,00fh,00bh	; 84cc  ."by S.Matsuoka":...
	defb 02ch,00fh,00eh,03ah,091h,022h,04dh,02eh,04bh,061h,06eh,061h,069h,022h,03ah,0d8h,00fh,00bh,02ch,00fh	; 84e0  ,..:."M.Kanai":...,.
	defb 00fh,03ah,091h,022h,053h,02eh,049h,077h,061h,074h,061h,022h,000h	; 84f4  .:."S.Iwata".

; ----------------------------------------------------------------------
; DATOS l_320: 320 IF NOT D THEN GOSUB 640:CMD POCKET(0):GOSUB 690:IF GM=0 AND
;   CT<1 THEN 630  --  Cada tiro empieza aquí: los puntos, y sin tronera de la
;   suerte. Con un jugador y sin tiros, se acaba
;   0x8501..0x852d  (44 bytes)
DATA_l_320:
	defb 02dh,085h,040h,001h,08bh,0e0h,044h,0dah,08dh,00eh,080h,002h,03ah,0d7h,050h,04fh,043h,04bh,045h,054h	; 8501  -.@...D.....:.POCKET
	defb 028h,011h,029h,03ah,08dh,00eh,0b2h,002h,03ah,08bh,047h,04dh,0efh,011h,0f6h,043h,054h,0f0h,012h,0dah	; 8515  (.):....:.GM...CT...
	defb 00eh,076h,002h,000h	; 8529

; ----------------------------------------------------------------------
; DATOS l_330: 330 X=-1:IF PQ THEN IF QS=0 OR D THEN CMD
;   PLACEQ(RND(1)*48+179,RND(1)*110+61;X) ELSE M$="Place cueball":GOSUB
;   680:CMD PLACEQ(0,JY(PL);X):IF NOT X THEN GOSUB 710  --  Si hay que poner
;   la blanca: al azar en su zona, o donde diga el jugador
;   0x852d..0x859b  (110 bytes)
DATA_l_330:
	defb 09bh,085h,04ah,001h,058h,0efh,0f2h,012h,03ah,08bh,050h,051h,0dah,08bh,051h,053h,0efh,011h,0f7h,044h	; 852d  ..J.X...:.PQ..QS...D
	defb 0dah,0d7h,050h,04ch,041h,043h,045h,051h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,030h,0f1h,00fh,0b3h	; 8541  ..PLACEQ(..(.)..0...
	defb 02ch,0ffh,088h,028h,012h,029h,0f3h,00fh,06eh,0f1h,00fh,03dh,03bh,058h,029h,03ah,0a1h,04dh,024h,0efh	; 8555  ,..(.)..n..=;X):.M$.
	defb 022h,050h,06ch,061h,063h,065h,020h,063h,075h,065h,062h,061h,06ch,06ch,022h,03ah,08dh,00eh,0a8h,002h	; 8569  "Place cueball":....
	defb 03ah,0d7h,050h,04ch,041h,043h,045h,051h,028h,011h,02ch,04ah,059h,028h,050h,04ch,029h,03bh,058h,029h	; 857d  :.PLACEQ(.,JY(PL);X)
	defb 03ah,08bh,0e0h,058h,0dah,08dh,00eh,0c6h,002h,000h	; 8591  :..X......

; ----------------------------------------------------------------------
; DATOS l_340: 340 IF NOT X THEN 330  --  Encima de otra no vale: otra vez
;   0x859b..0x85a7  (12 bytes)
DATA_l_340:
	defb 0a7h,085h,054h,001h,08bh,0e0h,058h,0dah,00eh,04ah,001h,000h	; 859b  ..T...X..J..

; ----------------------------------------------------------------------
; DATOS l_350: 350 IF RND(1)*100>LP THEN SP=7 ELSE SP=1+RND(1)*6:CMD
;   POCKET(SP)  --  La tronera de la suerte: LP veces de cada cien, una de las
;   seis. Con 7 no hay ninguna
;   0x85a7..0x85d7  (48 bytes)
DATA_l_350:
	defb 0d7h,085h,05eh,001h,08bh,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0eeh,04ch,050h,0dah,053h,050h,0efh	; 85a7  ..^....(.)..d.LP.SP.
	defb 018h,03ah,0a1h,053h,050h,0efh,012h,0f1h,0ffh,088h,028h,012h,029h,0f3h,017h,03ah,0d7h,050h,04fh,043h	; 85bb  .:.SP.....(.)..:.POC
	defb 04bh,045h,054h,028h,053h,050h,029h,000h	; 85cf  KET(SP).

; ----------------------------------------------------------------------
; DATOS l_360: 360 IF NOT D THEN M$="Set target":GOSUB 680  --  A apuntar
;   0x85d7..0x85f4  (29 bytes)
DATA_l_360:
	defb 0f4h,085h,068h,001h,08bh,0e0h,044h,0dah,04dh,024h,0efh,022h,053h,065h,074h,020h,074h,061h,072h,067h	; 85d7  ..h...D.M$."Set targ
	defb 065h,074h,022h,03ah,08dh,00eh,0a8h,002h,000h	; 85eb  et":.....

; ----------------------------------------------------------------------
; DATOS l_370: 370 CMD DDD(JY(PL),D;X,Y):Z=SQR(X*X+Y*Y):IF Z=0 THEN GOSUB
;   710:GOTO 370  --  La mira. Z es lo lejos que está de la blanca; justo
;   encima no vale
;   0x85f4..0x8628  (52 bytes)
DATA_l_370:
	defb 028h,086h,072h,001h,0d7h,044h,044h,044h,028h,04ah,059h,028h,050h,04ch,029h,02ch,044h,03bh,058h,02ch	; 85f4  (.r..DDD(JY(PL),D;X,
	defb 059h,029h,03ah,05ah,0efh,0ffh,087h,028h,058h,0f3h,058h,0f1h,059h,0f3h,059h,029h,03ah,08bh,05ah,0efh	; 8608  Y):Z...(X.X.Y.Y):.Z.
	defb 011h,0dah,08dh,00eh,0c6h,002h,03ah,089h,00eh,072h,001h,000h	; 861c  ......:..r..

; ----------------------------------------------------------------------
; DATOS l_380: 380 IF NOT D THEN M$="Set strength":GOSUB 680  --  La fuerza
;   0x8628..0x8647  (31 bytes)
DATA_l_380:
	defb 047h,086h,07ch,001h,08bh,0e0h,044h,0dah,04dh,024h,0efh,022h,053h,065h,074h,020h,073h,074h,072h,065h	; 8628  G.|...D.M$."Set stre
	defb 06eh,067h,074h,068h,022h,03ah,08dh,00eh,0a8h,002h,000h	; 863c  ngth":.....

; ----------------------------------------------------------------------
; DATOS l_390: 390 CMD BBB(JY(PL),D;S):X=X/Z*S:Y=Y/Z*S  --  El mismo rumbo,
;   con esa fuerza
;   0x8647..0x866c  (37 bytes)
DATA_l_390:
	defb 06ch,086h,086h,001h,0d7h,042h,042h,042h,028h,04ah,059h,028h,050h,04ch,029h,02ch,044h,03bh,053h,029h	; 8647  l....BBB(JY(PL),D;S)
	defb 03ah,058h,0efh,058h,0f4h,05ah,0f3h,053h,03ah,059h,0efh,059h,0f4h,05ah,0f3h,053h,000h	; 865b  :X.X.Z.S:Y.Y.Z.S.

; ----------------------------------------------------------------------
; DATOS l_400: 400 IF NOT D THEN M$="Shoot!":GOSUB 680
;   0x866c..0x8685  (25 bytes)
DATA_l_400:
	defb 085h,086h,090h,001h,08bh,0e0h,044h,0dah,04dh,024h,0efh,022h,053h,068h,06fh,06fh,074h,021h,022h,03ah	; 866c  ......D.M$."Shoot!":
	defb 08dh,00eh,0a8h,002h,000h	; 8680

; ----------------------------------------------------------------------
; DATOS l_410: 410 CMD SHOT(X,Y,FR,D;B(0),JY(PL))  --  El tiro. B(0) a B(6)
;   dicen dónde ha acabado cada bola
;   0x8685..0x86a5  (32 bytes)
DATA_l_410:
	defb 0a5h,086h,09ah,001h,0d7h,053h,048h,04fh,054h,028h,058h,02ch,059h,02ch,046h,052h,02ch,044h,03bh,042h	; 8685  .....SHOT(X,Y,FR,D;B
	defb 028h,011h,029h,02ch,04ah,059h,028h,050h,04ch,029h,029h,000h	; 8699  (.),JY(PL)).

; ----------------------------------------------------------------------
; DATOS l_420: 420 IF D AND(JY(0)<4) THEN:GOTO 130  --  En la demostración, si
;   alguien ha pulsado, al menú; y ese será el mando del jugador 1
;   0x86a5..0x86bc  (23 bytes)
DATA_l_420:
	defb 0bch,086h,0a4h,001h,08bh,044h,0f6h,028h,04ah,059h,028h,011h,029h,0f0h,015h,029h,0dah,03ah,089h,00eh	; 86a5  .....D.(JY(.)..).:..
	defb 082h,000h,000h	; 86b9

; ----------------------------------------------------------------------
; DATOS l_430: 430 PQ=0:OK=-1:CT=CT-1:GOSUB 690:IF B(0)>6 THEN 460  --  Un
;   tiro menos. Si la blanca sigue en la mesa (255), a contar
;   0x86bc..0x86e4  (40 bytes)
DATA_l_430:
	defb 0e4h,086h,0aeh,001h,050h,051h,0efh,011h,03ah,04fh,04bh,0efh,0f2h,012h,03ah,043h,054h,0efh,043h,054h	; 86bc  ....PQ..:OK...:CT.CT
	defb 0f2h,012h,03ah,08dh,00eh,0b2h,002h,03ah,08bh,042h,028h,011h,029h,0eeh,017h,0dah,00eh,0cch,001h,000h	; 86d0  ..:....:.B(.).......

; ----------------------------------------------------------------------
; DATOS l_440: 440 OK=0:PQ=-1:CT=CT-1:CMD SCRTCH:IF NOT D THEN
;   M$="Scratch":GOSUB 680  --  Se ha colado la blanca: otro tiro menos, las
;   que han caído vuelven y no hay puntos
;   0x86e4..0x8719  (53 bytes)
DATA_l_440:
	defb 019h,087h,0b8h,001h,04fh,04bh,0efh,011h,03ah,050h,051h,0efh,0f2h,012h,03ah,043h,054h,0efh,043h,054h	; 86e4  ....OK..:PQ...:CT.CT
	defb 0f2h,012h,03ah,0d7h,053h,043h,052h,054h,043h,048h,03ah,08bh,0e0h,044h,0dah,04dh,024h,0efh,022h,053h	; 86f8  ..:.SCRTCH:..D.M$."S
	defb 063h,072h,061h,074h,063h,068h,022h,03ah,08dh,00eh,0a8h,002h,000h	; 870c  cratch":.....

; ----------------------------------------------------------------------
; DATOS l_450: 450 BO=0:GOTO 520
;   0x8719..0x8727  (14 bytes)
DATA_l_450:
	defb 027h,087h,0c2h,001h,042h,04fh,0efh,011h,03ah,089h,00eh,008h,002h,000h	; 8719  '...BO..:.....

; ----------------------------------------------------------------------
; DATOS l_460: 460 SM=0:SS=0:BO=0:FOR I=1 TO 6:IF B(I) AND(B(I)<7) THEN
;   SM=SM+1:SS=SS+I  --  SM, cuántas han caído; SS, la suma de sus números
;   0x8727..0x8760  (57 bytes)
DATA_l_460:
	defb 060h,087h,0cch,001h,053h,04dh,0efh,011h,03ah,053h,053h,0efh,011h,03ah,042h,04fh,0efh,011h,03ah,082h	; 8727  `...SM..:SS..:BO..:.
	defb 049h,0efh,012h,0d9h,017h,03ah,08bh,042h,028h,049h,029h,0f6h,028h,042h,028h,049h,029h,0f0h,018h,029h	; 873b  I....:.B(I).(B(I)..)
	defb 0dah,053h,04dh,0efh,053h,04dh,0f1h,012h,03ah,053h,053h,0efh,053h,053h,0f1h,049h,000h	; 874f  .SM.SM..:SS.SS.I.

; ----------------------------------------------------------------------
; DATOS l_470: 470 IF B(I)=SP THEN BO=200  --  Una en la tronera de la suerte:
;   200
;   0x8760..0x8773  (19 bytes)
DATA_l_470:
	defb 073h,087h,0d6h,001h,08bh,042h,028h,049h,029h,0efh,053h,050h,0dah,042h,04fh,0efh,00fh,0c8h,000h	; 8760  s....B(I).SP.BO....

; ----------------------------------------------------------------------
; DATOS l_480: 480 NEXT:IF SM=0 THEN OK=0:GOTO 510  --  Ninguna: se pierde el
;   turno
;   0x8773..0x8789  (22 bytes)
DATA_l_480:
	defb 089h,087h,0e0h,001h,083h,03ah,08bh,053h,04dh,0efh,011h,0dah,04fh,04bh,0efh,011h,03ah,089h,00eh,0feh	; 8773  .....:.SM...OK..:...
	defb 001h,000h	; 8787

; ----------------------------------------------------------------------
; DATOS l_490: 490 IF D THEN 540 ELSE LOCATE 1,20:PRINT
;   "score":S=SM*SS*10:LOCATE 1,21:PRINT FNV$(SS*10)"x"FNV$(SM)"x"FNV$(LV);:IF
;   BO THEN PRINT "+"FNV$(BO)    --  Los puntos: 10 por la suma por cuántas, y
;   por el nivel. En el cartucho enseñaba el premio multiplicado por el nivel,
;   y no era verdad: aquí lo han corregido
;   0x8789..0x87e9  (96 bytes)
DATA_l_490:
	defb 0e9h,087h,0eah,001h,08bh,044h,0dah,00eh,01ch,002h,03ah,0a1h,0d8h,012h,02ch,00fh,014h,03ah,091h,022h	; 8789  .....D....:...,..:."
	defb 073h,063h,06fh,072h,065h,022h,03ah,053h,0efh,053h,04dh,0f3h,053h,053h,0f3h,00fh,00ah,03ah,0d8h,012h	; 879d  score":S.SM.SS...:..
	defb 02ch,00fh,015h,03ah,091h,0deh,056h,024h,028h,053h,053h,0f3h,00fh,00ah,029h,022h,078h,022h,0deh,056h	; 87b1  ,..:..V$(SS...)"x".V
	defb 024h,028h,053h,04dh,029h,022h,078h,022h,0deh,056h,024h,028h,04ch,056h,029h,03bh,03ah,08bh,042h,04fh	; 87c5  $(SM)"x".V$(LV);:.BO
	defb 0dah,091h,022h,02bh,022h,0deh,056h,024h,028h,042h,04fh,029h,020h,020h,020h,000h	; 87d9  .."+".V$(BO)   .

; ----------------------------------------------------------------------
; DATOS l_500: 500 FOR I=10 TO S+BO STEP 10:PLAY
;   "M999S0O7C16M1":NEXT:ZC(PL)=ZC(PL)+S*LV+BO  --  Una nota por cada diez
;   puntos. El premio se suma sin multiplicarlo por el nivel
;   0x87e9..0x8824  (59 bytes)
DATA_l_500:
	defb 024h,088h,0f4h,001h,082h,049h,0efh,00fh,00ah,0d9h,053h,0f1h,042h,04fh,0dch,00fh,00ah,03ah,0c1h,022h	; 87e9  $....I....S.BO...:."
	defb 04dh,039h,039h,039h,053h,030h,04fh,037h,043h,031h,036h,04dh,031h,022h,03ah,083h,03ah,05ah,043h,028h	; 87fd  M999S0O7C16M1":.:ZC(
	defb 050h,04ch,029h,0efh,05ah,043h,028h,050h,04ch,029h,0f1h,053h,0f3h,04ch,056h,0f1h,042h,04fh,000h	; 8811  PL).ZC(PL).S.LV.BO.

; ----------------------------------------------------------------------
; DATOS l_510: 510 IF SM=0 THEN 530
;   0x8824..0x8832  (14 bytes)
DATA_l_510:
	defb 032h,088h,0feh,001h,08bh,053h,04dh,0efh,011h,0dah,00eh,012h,002h,000h	; 8824  2....SM.......

; ----------------------------------------------------------------------
; DATOS l_520: 520 FOR I=0 TO 2000+BO*10:NEXT  --  Una espera, más larga con
;   premio
;   0x8832..0x8847  (21 bytes)
DATA_l_520:
	defb 047h,088h,008h,002h,082h,049h,0efh,011h,0d9h,01ch,0d0h,007h,0f1h,042h,04fh,0f3h,00fh,00ah,03ah,083h	; 8832  G....I.......BO...:.
	defb 000h	; 8846

; ----------------------------------------------------------------------
; DATOS l_530: 530 IF GM=1 THEN 610  --  Con dos jugadores, a ver a quién le
;   toca
;   0x8847..0x8855  (14 bytes)
DATA_l_530:
	defb 055h,088h,012h,002h,08bh,047h,04dh,0efh,012h,0dah,00eh,062h,002h,000h	; 8847  U....GM....b..

; ----------------------------------------------------------------------
; DATOS l_540: 540 IF D THEN DZ=DZ+1:IF DZ>100 THEN JY(0)=JY:GOTO 130  --  La
;   demostración se cansa a los 100 tiros
;   0x8855..0x8879  (36 bytes)
DATA_l_540:
	defb 079h,088h,01ch,002h,08bh,044h,0dah,044h,05ah,0efh,044h,05ah,0f1h,012h,03ah,08bh,044h,05ah,0eeh,00fh	; 8855  y....D.DZ.DZ..:.DZ..
	defb 064h,0dah,04ah,059h,028h,011h,029h,0efh,04ah,059h,03ah,089h,00eh,082h,000h,000h	; 8869  d.JY(.).JY:.....

; ----------------------------------------------------------------------
; DATOS l_550: 550 CMD CLRBL(;X):IF X THEN 320 ELSE IF GM=0 THEN GOSUB 570  --
;   ¿Quedan bolas? Otro tiro. Si no, con un jugador, el premio
;   0x8879..0x889b  (34 bytes)
DATA_l_550:
	defb 09bh,088h,026h,002h,0d7h,043h,04ch,052h,042h,04ch,028h,03bh,058h,029h,03ah,08bh,058h,0dah,00eh,040h	; 8879  ..&..CLRBL(;X):.X..@
	defb 001h,03ah,0a1h,08bh,047h,04dh,0efh,011h,0dah,08dh,00eh,03ah,002h,000h	; 888d  .:..GM.....:..

; ----------------------------------------------------------------------
; DATOS l_560: 560 FOR I=0 TO 3000:NEXT:GOTO 310  --  Y una mesa nueva
;   0x889b..0x88af  (20 bytes)
DATA_l_560:
	defb 0afh,088h,030h,002h,082h,049h,0efh,011h,0d9h,01ch,0b8h,00bh,03ah,083h,03ah,089h,00eh,036h,001h,000h	; 889b  ..0..I......:.:..6..

; ----------------------------------------------------------------------
; DATOS l_570: 570 FOR I=0 TO 999:NEXT:IF CT=0 THEN 590  --  Sin tiros de
;   sobra no hay premio
;   0x88af..0x88c8  (25 bytes)
DATA_l_570:
	defb 0c8h,088h,03ah,002h,082h,049h,0efh,011h,0d9h,01ch,0e7h,003h,03ah,083h,03ah,08bh,043h,054h,0efh,011h	; 88af  ..:..I......:.:.CT..
	defb 0dah,00eh,04eh,002h,000h	; 88c3

; ----------------------------------------------------------------------
; DATOS l_580: 580 IF NOT D THEN M$="Bonus "+FNV$(50*CT):GOSUB 680:FOR I=CT-1
;   TO 0 STEP -1:PLAY "M999S0O8C64M1":LOCATE 23,19:PRINT
;   I:ZC(PL)=ZC(PL)+50:GOSUB 640:FOR J=0 TO 99:NEXT J,I  --  50 puntos por
;   cada tiro que sobra
;   0x88c8..0x8937  (111 bytes)
DATA_l_580:
	defb 037h,089h,044h,002h,08bh,0e0h,044h,0dah,04dh,024h,0efh,022h,042h,06fh,06eh,075h,073h,020h,022h,0f1h	; 88c8  7.D...D.M$."Bonus ".
	defb 0deh,056h,024h,028h,00fh,032h,0f3h,043h,054h,029h,03ah,08dh,00eh,0a8h,002h,03ah,082h,049h,0efh,043h	; 88dc  .V$(.2.CT):....:.I.C
	defb 054h,0f2h,012h,0d9h,011h,0dch,0f2h,012h,03ah,0c1h,022h,04dh,039h,039h,039h,053h,030h,04fh,038h,043h	; 88f0  T.......:."M999S0O8C
	defb 036h,034h,04dh,031h,022h,03ah,0d8h,00fh,017h,02ch,00fh,013h,03ah,091h,049h,03ah,05ah,043h,028h,050h	; 8904  64M1":...,..:.I:ZC(P
	defb 04ch,029h,0efh,05ah,043h,028h,050h,04ch,029h,0f1h,00fh,032h,03ah,08dh,00eh,080h,002h,03ah,082h,04ah	; 8918  L).ZC(PL)..2:....:.J
	defb 0efh,011h,0d9h,00fh,063h,03ah,083h,04ah,02ch,049h,000h	; 892c  ....c:.J,I.

; ----------------------------------------------------------------------
; DATOS l_590: 590 LV=LV+1-GM:IF NT>10 THEN NT=NT-1 ELSE IF NS<15 THEN NT=NS
;   ELSE NT=15  --  El nivel siguiente, con un tiro menos hasta llegar a diez;
;   y después, 15 (o los elegidos, si son menos)
;   0x8937..0x896a  (51 bytes)
DATA_l_590:
	defb 06ah,089h,04eh,002h,04ch,056h,0efh,04ch,056h,0f1h,012h,0f2h,047h,04dh,03ah,08bh,04eh,054h,0eeh,00fh	; 8937  j.N.LV.LV...GM:.NT..
	defb 00ah,0dah,04eh,054h,0efh,04eh,054h,0f2h,012h,03ah,0a1h,08bh,04eh,053h,0f0h,00fh,00fh,0dah,04eh,054h	; 894b  ..NT.NT..:..NS....NT
	defb 0efh,04eh,053h,03ah,0a1h,04eh,054h,0efh,00fh,00fh,000h	; 895f  .NS:.NT....

; ----------------------------------------------------------------------
; DATOS l_600: 600 RETURN
;   0x896a..0x8970  (6 bytes)
DATA_l_600:
	defb 070h,089h,058h,002h,08eh,000h	; 896a

; ----------------------------------------------------------------------
; DATOS l_610: 610 IF NOT OK THEN PL=1-PL  --  Si no ha metido ninguna, le
;   toca al otro
;   0x8970..0x8981  (17 bytes)
DATA_l_610:
	defb 081h,089h,062h,002h,08bh,0e0h,04fh,04bh,0dah,050h,04ch,0efh,012h,0f2h,050h,04ch,000h	; 8970  ..b...OK.PL...PL.

; ----------------------------------------------------------------------
; DATOS l_620: 620 IF ZC(PL)<SW THEN 550  --  Nadie ha llegado a los puntos:
;   sigue
;   0x8981..0x8994  (19 bytes)
DATA_l_620:
	defb 094h,089h,06ch,002h,08bh,05ah,043h,028h,050h,04ch,029h,0f0h,053h,057h,0dah,00eh,026h,002h,000h	; 8981  ..l..ZC(PL).SW..&..

; ----------------------------------------------------------------------
; DATOS l_630: 630 GOSUB 640:M$="*GAME OVER*":GOSUB 680:FOR I=0 TO
;   5000:NEXT:GOTO 130  --  Se acabó
;   0x8994..0x89c3  (47 bytes)
DATA_l_630:
	defb 0c3h,089h,076h,002h,08dh,00eh,080h,002h,03ah,04dh,024h,0efh,022h,02ah,047h,041h,04dh,045h,020h,04fh	; 8994  ..v.....:M$."*GAME O
	defb 056h,045h,052h,02ah,022h,03ah,08dh,00eh,0a8h,002h,03ah,082h,049h,0efh,011h,0d9h,01ch,088h,013h,03ah	; 89a8  VER*":....:.I......:
	defb 083h,03ah,089h,00eh,082h,000h,000h	; 89bc

; ----------------------------------------------------------------------
; DATOS l_640: 640 IF CT<0 THEN CT=0
;   0x89c3..0x89d2  (15 bytes)
DATA_l_640:
	defb 0d2h,089h,080h,002h,08bh,043h,054h,0f0h,011h,0dah,043h,054h,0efh,011h,000h	; 89c3  .....CT...CT...

; ----------------------------------------------------------------------
; DATOS l_650: 650 LOCATE 15,20:IF GM=0 THEN PRINT " SCORE ="ZC(0):LOCATE
;   15,21:PRINT " LEVEL"LV ELSE PRINT " PLAYER1="ZC(0):LOCATE 15,21:PRINT "
;   PLAYER2="ZC(1)  --  Los puntos y el nivel, o los puntos de los dos
;   0x89d2..0x8a33  (97 bytes)
DATA_l_650:
	defb 033h,08ah,08ah,002h,0d8h,00fh,00fh,02ch,00fh,014h,03ah,08bh,047h,04dh,0efh,011h,0dah,091h,022h,020h	; 89d2  3......,..:.GM...." 
	defb 053h,043h,04fh,052h,045h,020h,03dh,022h,05ah,043h,028h,011h,029h,03ah,0d8h,00fh,00fh,02ch,00fh,015h	; 89e6  SCORE ="ZC(.):...,..
	defb 03ah,091h,022h,020h,04ch,045h,056h,045h,04ch,022h,04ch,056h,03ah,0a1h,091h,022h,020h,050h,04ch,041h	; 89fa  :." LEVEL"LV:.." PLA
	defb 059h,045h,052h,031h,03dh,022h,05ah,043h,028h,011h,029h,03ah,0d8h,00fh,00fh,02ch,00fh,015h,03ah,091h	; 8a0e  YER1="ZC(.):...,..:.
	defb 022h,020h,050h,04ch,041h,059h,045h,052h,032h,03dh,022h,05ah,043h,028h,012h,029h,000h	; 8a22  " PLAYER2="ZC(.).

; ----------------------------------------------------------------------
; DATOS l_660: 660 IF GM=1 THEN LOCATE 15,20+PL:PRINT "*"  --  Un asterisco,
;   al que le toca
;   0x8a33..0x8a4c  (25 bytes)
DATA_l_660:
	defb 04ch,08ah,094h,002h,08bh,047h,04dh,0efh,012h,0dah,0d8h,00fh,00fh,02ch,00fh,014h,0f1h,050h,04ch,03ah	; 8a33  L....GM......,...PL:
	defb 091h,022h,02ah,022h,000h	; 8a47

; ----------------------------------------------------------------------
; DATOS l_670: 670 RETURN
;   0x8a4c..0x8a52  (6 bytes)
DATA_l_670:
	defb 052h,08ah,09eh,002h,08eh,000h	; 8a4c

; ----------------------------------------------------------------------
; DATOS l_680: 680 LOCATE 1,21:PRINT M$SPC(14-LEN(M$)):LOCATE 1,20:PRINT
;   SPC(5):RETURN  --  Escribe M$ abajo a la izquierda
;   0x8a52..0x8a78  (38 bytes)
DATA_l_680:
	defb 078h,08ah,0a8h,002h,0d8h,012h,02ch,00fh,015h,03ah,091h,04dh,024h,0dfh,00fh,00eh,0f2h,0ffh,092h,028h	; 8a52  x.....,..:.M$......(
	defb 04dh,024h,029h,029h,03ah,0d8h,012h,02ch,00fh,014h,03ah,091h,0dfh,016h,029h,03ah,08eh,000h	; 8a66  M$)):..,..:...):..

; ----------------------------------------------------------------------
; DATOS l_690: 690 IF NOT D THEN LOCATE 14,19:IF GM=1 THEN PRINT "TO WIN:"SW
;   ELSE PRINT " SHOT ="CT  --  Los tiros que quedan, o los puntos para ganar
;   0x8a78..0x8aa9  (49 bytes)
DATA_l_690:
	defb 0a9h,08ah,0b2h,002h,08bh,0e0h,044h,0dah,0d8h,00fh,00eh,02ch,00fh,013h,03ah,08bh,047h,04dh,0efh,012h	; 8a78  ......D....,..:.GM..
	defb 0dah,091h,022h,054h,04fh,020h,057h,049h,04eh,03ah,022h,053h,057h,03ah,0a1h,091h,022h,020h,020h,053h	; 8a8c  .."TO WIN:"SW:.."  S
	defb 048h,04fh,054h,020h,03dh,022h,043h,054h,000h	; 8aa0  HOT ="CT.

; ----------------------------------------------------------------------
; DATOS l_700: 700 RETURN
;   0x8aa9..0x8aaf  (6 bytes)
DATA_l_700:
	defb 0afh,08ah,0bch,002h,08eh,000h	; 8aa9

; ----------------------------------------------------------------------
; DATOS l_710: 710 SOUND 7,190:PLAY "V9O2C16":RETURN  --  Eso no vale: un
;   pitido grave
;   0x8aaf..0x8ac6  (23 bytes)
DATA_l_710:
	defb 0c6h,08ah,0c6h,002h,0c4h,018h,02ch,00fh,0beh,03ah,0c1h,022h,056h,039h,04fh,032h,043h,031h,036h,022h	; 8aaf  ......,..:."V9O2C16"
	defb 03ah,08eh,000h	; 8ac3

; ----------------------------------------------------------------------
; DATOS l_720: 720 CMD RES  --  Cualquier error: reiniciar el ordenador
;   0x8ac6..0x8acf  (9 bytes)
DATA_l_720:
	defb 0cfh,08ah,0d0h,002h,0d7h,052h,045h,053h,000h	; 8ac6  .....RES.

; ----------------------------------------------------------------------
; DATOS fin: 0000: se acabo el programa
;   0x8acf..0x8ad1  (2 bytes)
DATA_fin:
	defb 000h,000h	; 8acf
