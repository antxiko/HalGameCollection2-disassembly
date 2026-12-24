; ==========================================================================
; Hal Game Collection Vol. 2 - HAL Laboratory (1990) - MSX2 - disco de 720 KB - bill_bak
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x00000


; ----------------------------------------------------------------------
; DATOS l_100: 100 CLEAR300,&H9FFF:BLOAD"BILL.BIN":DEFUSR0=&HA000:A=USR0(0)
;   0x0000..0x003e  (62 bytes)

; ----------------------------------------------------------------------
; ===== BILL.BAK: BILL.BAS en texto, antes del ultimo cambio =====
; ----------------------------------------------------------------------
DATA_l_100:
	defb 031h,030h,030h,020h,043h,04ch,045h,041h,052h,033h,030h,030h,02ch,026h,048h,039h,046h,046h,046h,03ah	; 0000  100 CLEAR300,&H9FFF:
	defb 042h,04ch,04fh,041h,044h,022h,042h,049h,04ch,04ch,02eh,042h,049h,04eh,022h,03ah,044h,045h,046h,055h	; 0014  BLOAD"BILL.BIN":DEFU
	defb 053h,052h,030h,03dh,026h,048h,041h,030h,030h,030h,03ah,041h,03dh,055h,053h,052h,030h,028h,030h,029h	; 0028  SR0=&HA000:A=USR0(0)
	defb 00dh,00ah	; 003c

; ----------------------------------------------------------------------
; DATOS l_101: 101 'ONSTOPGOSUB120:ONERRORGOTO720
;   0x003e..0x0062  (36 bytes)
DATA_l_101:
	defb 031h,030h,031h,020h,027h,04fh,04eh,053h,054h,04fh,050h,047h,04fh,053h,055h,042h,031h,032h,030h,03ah	; 003e  101 'ONSTOPGOSUB120:
	defb 04fh,04eh,045h,052h,052h,04fh,052h,047h,04fh,054h,04fh,037h,032h,030h,00dh,00ah	; 0052  ONERRORGOTO720..

; ----------------------------------------------------------------------
; DATOS l_102: 102
;   DEFINTA-Y:DIMX,Y,JY(1),B(6),ZC(1):DEFFNV$(X)=MID$(STR$(X),2):CMDSYSI
;   0x0062..0x00ac  (74 bytes)
DATA_l_102:
	defb 031h,030h,032h,020h,044h,045h,046h,049h,04eh,054h,041h,02dh,059h,03ah,044h,049h,04dh,058h,02ch,059h	; 0062  102 DEFINTA-Y:DIMX,Y
	defb 02ch,04ah,059h,028h,031h,029h,02ch,042h,028h,036h,029h,02ch,05ah,043h,028h,031h,029h,03ah,044h,045h	; 0076  ,JY(1),B(6),ZC(1):DE
	defb 046h,046h,04eh,056h,024h,028h,058h,029h,03dh,04dh,049h,044h,024h,028h,053h,054h,052h,024h,028h,058h	; 008a  FFNV$(X)=MID$(STR$(X
	defb 029h,02ch,032h,029h,03ah,043h,04dh,044h,053h,059h,053h,049h,00dh,00ah	; 009e  ),2):CMDSYSI..

; ----------------------------------------------------------------------
; DATOS l_103: 103 FR=120:NS=20:SW=1000:LP=30:TI$="SUPER
;   BILLIARDS":PLAY"V9":WIDTH31:KEYOFF:LOCATE13,23:PRINT"(C)1983 HAL Japan";
;   0x00ac..0x0120  (116 bytes)
DATA_l_103:
	defb 031h,030h,033h,020h,046h,052h,03dh,031h,032h,030h,03ah,04eh,053h,03dh,032h,030h,03ah,053h,057h,03dh	; 00ac  103 FR=120:NS=20:SW=
	defb 031h,030h,030h,030h,03ah,04ch,050h,03dh,033h,030h,03ah,054h,049h,024h,03dh,022h,053h,055h,050h,045h	; 00c0  1000:LP=30:TI$="SUPE
	defb 052h,020h,042h,049h,04ch,04ch,049h,041h,052h,044h,053h,022h,03ah,050h,04ch,041h,059h,022h,056h,039h	; 00d4  R BILLIARDS":PLAY"V9
	defb 022h,03ah,057h,049h,044h,054h,048h,033h,031h,03ah,04bh,045h,059h,04fh,046h,046h,03ah,04ch,04fh,043h	; 00e8  ":WIDTH31:KEYOFF:LOC
	defb 041h,054h,045h,031h,033h,02ch,032h,033h,03ah,050h,052h,049h,04eh,054h,022h,028h,043h,029h,031h,039h	; 00fc  ATE13,23:PRINT"(C)19
	defb 038h,033h,020h,048h,041h,04ch,020h,04ah,061h,070h,061h,06eh,022h,03bh,00dh,00ah	; 0110  83 HAL Japan";..

; ----------------------------------------------------------------------
; DATOS l_110: 110 D=-1:GM=0:NT=0:DZ=0:LOCATE1,22:PRINT"Hit [space] or
;   [trigger]":GOTO310
;   0x0120..0x016c  (76 bytes)
DATA_l_110:
	defb 031h,031h,030h,020h,044h,03dh,02dh,031h,03ah,047h,04dh,03dh,030h,03ah,04eh,054h,03dh,030h,03ah,044h	; 0120  110 D=-1:GM=0:NT=0:D
	defb 05ah,03dh,030h,03ah,04ch,04fh,043h,041h,054h,045h,031h,02ch,032h,032h,03ah,050h,052h,049h,04eh,054h	; 0134  Z=0:LOCATE1,22:PRINT
	defb 022h,048h,069h,074h,020h,05bh,073h,070h,061h,063h,065h,05dh,020h,06fh,072h,020h,05bh,074h,072h,069h	; 0148  "Hit [space] or [tri
	defb 067h,067h,065h,072h,05dh,022h,03ah,047h,04fh,054h,04fh,033h,031h,030h,00dh,00ah	; 015c  gger]":GOTO310..

; ----------------------------------------------------------------------
; DATOS l_120: 120 JY(0)=0:RETURN 130
;   0x016c..0x0184  (24 bytes)
DATA_l_120:
	defb 031h,032h,030h,020h,04ah,059h,028h,030h,029h,03dh,030h,03ah,052h,045h,054h,055h,052h,04eh,020h,031h	; 016c  120 JY(0)=0:RETURN 1
	defb 033h,030h,00dh,00ah	; 0180

; ----------------------------------------------------------------------
; DATOS l_130: 130
;   CMDCCC:CMDPOCKET(0):CMDSCRI:T$=STRING$(6,28):Q$=CHR$(9):W$=Q$+STRING$(3,29):LOCATE1,22:PRINTSPC(25):LOCATE4,3:PRINTTI$:PRINT:PRINTT$"PLAY
;   GAME":PRINT:PRINTT$"Friction"Q$W$FR:PRINTT$T$"(0-128)":PRINTT$"No. of
;   shots"W$NS:PRINTT$T$"(9-99)"
;   0x0184..0x0276  (242 bytes)
DATA_l_130:
	defb 031h,033h,030h,020h,043h,04dh,044h,043h,043h,043h,03ah,043h,04dh,044h,050h,04fh,043h,04bh,045h,054h	; 0184  130 CMDCCC:CMDPOCKET
	defb 028h,030h,029h,03ah,043h,04dh,044h,053h,043h,052h,049h,03ah,054h,024h,03dh,053h,054h,052h,049h,04eh	; 0198  (0):CMDSCRI:T$=STRIN
	defb 047h,024h,028h,036h,02ch,032h,038h,029h,03ah,051h,024h,03dh,043h,048h,052h,024h,028h,039h,029h,03ah	; 01ac  G$(6,28):Q$=CHR$(9):
	defb 057h,024h,03dh,051h,024h,02bh,053h,054h,052h,049h,04eh,047h,024h,028h,033h,02ch,032h,039h,029h,03ah	; 01c0  W$=Q$+STRING$(3,29):
	defb 04ch,04fh,043h,041h,054h,045h,031h,02ch,032h,032h,03ah,050h,052h,049h,04eh,054h,053h,050h,043h,028h	; 01d4  LOCATE1,22:PRINTSPC(
	defb 032h,035h,029h,03ah,04ch,04fh,043h,041h,054h,045h,034h,02ch,033h,03ah,050h,052h,049h,04eh,054h,054h	; 01e8  25):LOCATE4,3:PRINTT
	defb 049h,024h,03ah,050h,052h,049h,04eh,054h,03ah,050h,052h,049h,04eh,054h,054h,024h,022h,050h,04ch,041h	; 01fc  I$:PRINT:PRINTT$"PLA
	defb 059h,020h,047h,041h,04dh,045h,022h,03ah,050h,052h,049h,04eh,054h,03ah,050h,052h,049h,04eh,054h,054h	; 0210  Y GAME":PRINT:PRINTT
	defb 024h,022h,046h,072h,069h,063h,074h,069h,06fh,06eh,022h,051h,024h,057h,024h,046h,052h,03ah,050h,052h	; 0224  $"Friction"Q$W$FR:PR
	defb 049h,04eh,054h,054h,024h,054h,024h,022h,028h,030h,02dh,031h,032h,038h,029h,022h,03ah,050h,052h,049h	; 0238  INTT$T$"(0-128)":PRI
	defb 04eh,054h,054h,024h,022h,04eh,06fh,02eh,020h,06fh,066h,020h,073h,068h,06fh,074h,073h,022h,057h,024h	; 024c  NTT$"No. of shots"W$
	defb 04eh,053h,03ah,050h,052h,049h,04eh,054h,054h,024h,054h,024h,022h,028h,039h,02dh,039h,039h,029h,022h	; 0260  NS:PRINTT$T$"(9-99)"
	defb 00dh,00ah	; 0274

; ----------------------------------------------------------------------
; DATOS l_140: 140 PRINTT$"Score to
;   win"W$SW:PRINTT$T$"(10-9999)":PRINTT$"Lucky
;   Pocket"W$LP:PRINTT$T$"(0-100)":PRINTT$"Place
;   cueball"W$;-QS:PRINTT$T$"(0-1)":ERASEZC:DIMZC(1):MC=0:MN=1
;   0x0276..0x0320  (170 bytes)
DATA_l_140:
	defb 031h,034h,030h,020h,050h,052h,049h,04eh,054h,054h,024h,022h,053h,063h,06fh,072h,065h,020h,074h,06fh	; 0276  140 PRINTT$"Score to
	defb 020h,077h,069h,06eh,022h,057h,024h,053h,057h,03ah,050h,052h,049h,04eh,054h,054h,024h,054h,024h,022h	; 028a   win"W$SW:PRINTT$T$"
	defb 028h,031h,030h,02dh,039h,039h,039h,039h,029h,022h,03ah,050h,052h,049h,04eh,054h,054h,024h,022h,04ch	; 029e  (10-9999)":PRINTT$"L
	defb 075h,063h,06bh,079h,020h,050h,06fh,063h,06bh,065h,074h,022h,057h,024h,04ch,050h,03ah,050h,052h,049h	; 02b2  ucky Pocket"W$LP:PRI
	defb 04eh,054h,054h,024h,054h,024h,022h,028h,030h,02dh,031h,030h,030h,029h,022h,03ah,050h,052h,049h,04eh	; 02c6  NTT$T$"(0-100)":PRIN
	defb 054h,054h,024h,022h,050h,06ch,061h,063h,065h,020h,063h,075h,065h,062h,061h,06ch,06ch,022h,057h,024h	; 02da  TT$"Place cueball"W$
	defb 03bh,02dh,051h,053h,03ah,050h,052h,049h,04eh,054h,054h,024h,054h,024h,022h,028h,030h,02dh,031h,029h	; 02ee  ;-QS:PRINTT$T$"(0-1)
	defb 022h,03ah,045h,052h,041h,053h,045h,05ah,043h,03ah,044h,049h,04dh,05ah,043h,028h,031h,029h,03ah,04dh	; 0302  ":ERASEZC:DIMZC(1):M
	defb 043h,03dh,030h,03ah,04dh,04eh,03dh,031h,00dh,00ah	; 0316  C=0:MN=1..

; ----------------------------------------------------------------------
; DATOS l_150: 150
;   LOCATE5,2*MN+3:PRINT">"CHR$(29);:CMDJOY(JY(0);X):IFXTHENMC=0:PRINT"
;   ":IFX=1THENMN=(MN+4)MOD6+1ELSEIFX>1THENMN=MNMOD6+1
;   0x0320..0x039c  (124 bytes)
DATA_l_150:
	defb 031h,035h,030h,020h,04ch,04fh,043h,041h,054h,045h,035h,02ch,032h,02ah,04dh,04eh,02bh,033h,03ah,050h	; 0320  150 LOCATE5,2*MN+3:P
	defb 052h,049h,04eh,054h,022h,03eh,022h,043h,048h,052h,024h,028h,032h,039h,029h,03bh,03ah,043h,04dh,044h	; 0334  RINT">"CHR$(29);:CMD
	defb 04ah,04fh,059h,028h,04ah,059h,028h,030h,029h,03bh,058h,029h,03ah,049h,046h,058h,054h,048h,045h,04eh	; 0348  JOY(JY(0);X):IFXTHEN
	defb 04dh,043h,03dh,030h,03ah,050h,052h,049h,04eh,054h,022h,020h,022h,03ah,049h,046h,058h,03dh,031h,054h	; 035c  MC=0:PRINT" ":IFX=1T
	defb 048h,045h,04eh,04dh,04eh,03dh,028h,04dh,04eh,02bh,034h,029h,04dh,04fh,044h,036h,02bh,031h,045h,04ch	; 0370  HENMN=(MN+4)MOD6+1EL
	defb 053h,045h,049h,046h,058h,03eh,031h,054h,048h,045h,04eh,04dh,04eh,03dh,04dh,04eh,04dh,04fh,044h,036h	; 0384  SEIFX>1THENMN=MNMOD6
	defb 02bh,031h,00dh,00ah	; 0398

; ----------------------------------------------------------------------
; DATOS l_160: 160 CMDTRIG(JY(0);X):IFXTHEN180
;   0x039c..0x03bd  (33 bytes)
DATA_l_160:
	defb 031h,036h,030h,020h,043h,04dh,044h,054h,052h,049h,047h,028h,04ah,059h,028h,030h,029h,03bh,058h,029h	; 039c  160 CMDTRIG(JY(0);X)
	defb 03ah,049h,046h,058h,054h,048h,045h,04eh,031h,038h,030h,00dh,00ah	; 03b0  :IFXTHEN180..

; ----------------------------------------------------------------------
; DATOS l_170: 170 IFMC>500THEN110ELSEMC=MC+1:Z=RND(1):GOTO150
;   0x03bd..0x03ee  (49 bytes)
DATA_l_170:
	defb 031h,037h,030h,020h,049h,046h,04dh,043h,03eh,035h,030h,030h,054h,048h,045h,04eh,031h,031h,030h,045h	; 03bd  170 IFMC>500THEN110E
	defb 04ch,053h,045h,04dh,043h,03dh,04dh,043h,02bh,031h,03ah,05ah,03dh,052h,04eh,044h,028h,031h,029h,03ah	; 03d1  LSEMC=MC+1:Z=RND(1):
	defb 047h,04fh,054h,04fh,031h,035h,030h,00dh,00ah	; 03e5  GOTO150..

; ----------------------------------------------------------------------
; DATOS l_180: 180 IFMN>1THEN240
;   0x03ee..0x0401  (19 bytes)
DATA_l_180:
	defb 031h,038h,030h,020h,049h,046h,04dh,04eh,03eh,031h,054h,048h,045h,04eh,032h,034h,030h,00dh,00ah	; 03ee  180 IFMN>1THEN240..

; ----------------------------------------------------------------------
; DATOS l_190: 190 LOCATE16,5:PRINTGM+1:CMDJOY(JY(0);X):IFXTHENGM=1-GM
;   0x0401..0x043a  (57 bytes)
DATA_l_190:
	defb 031h,039h,030h,020h,04ch,04fh,043h,041h,054h,045h,031h,036h,02ch,035h,03ah,050h,052h,049h,04eh,054h	; 0401  190 LOCATE16,5:PRINT
	defb 047h,04dh,02bh,031h,03ah,043h,04dh,044h,04ah,04fh,059h,028h,04ah,059h,028h,030h,029h,03bh,058h,029h	; 0415  GM+1:CMDJOY(JY(0);X)
	defb 03ah,049h,046h,058h,054h,048h,045h,04eh,047h,04dh,03dh,031h,02dh,047h,04dh,00dh,00ah	; 0429  :IFXTHENGM=1-GM..

; ----------------------------------------------------------------------
; DATOS l_200: 200 CMDTRIG(JY(0);X):IFNOTXTHEN190
;   0x043a..0x045e  (36 bytes)
DATA_l_200:
	defb 032h,030h,030h,020h,043h,04dh,044h,054h,052h,049h,047h,028h,04ah,059h,028h,030h,029h,03bh,058h,029h	; 043a  200 CMDTRIG(JY(0);X)
	defb 03ah,049h,046h,04eh,04fh,054h,058h,054h,048h,045h,04eh,031h,039h,030h,00dh,00ah	; 044e  :IFNOTXTHEN190..

; ----------------------------------------------------------------------
; DATOS l_210: 210
;   IFGM=0THEN230ELSEFORI=0TO999:NEXT:LOCATE5,5:PRINT"Player2,Hit trigger"
;   0x045e..0x04aa  (76 bytes)
DATA_l_210:
	defb 032h,031h,030h,020h,049h,046h,047h,04dh,03dh,030h,054h,048h,045h,04eh,032h,033h,030h,045h,04ch,053h	; 045e  210 IFGM=0THEN230ELS
	defb 045h,046h,04fh,052h,049h,03dh,030h,054h,04fh,039h,039h,039h,03ah,04eh,045h,058h,054h,03ah,04ch,04fh	; 0472  EFORI=0TO999:NEXT:LO
	defb 043h,041h,054h,045h,035h,02ch,035h,03ah,050h,052h,049h,04eh,054h,022h,050h,06ch,061h,079h,065h,072h	; 0486  CATE5,5:PRINT"Player
	defb 032h,02ch,048h,069h,074h,020h,074h,072h,069h,067h,067h,065h,072h,022h,00dh,00ah	; 049a  2,Hit trigger"..

; ----------------------------------------------------------------------
; DATOS l_220: 220 FORI=0TO3:CMDTRIG(I;X):IFXTHENJY(1)=IELSENEXT:GOTO220
;   0x04aa..0x04e5  (59 bytes)
DATA_l_220:
	defb 032h,032h,030h,020h,046h,04fh,052h,049h,03dh,030h,054h,04fh,033h,03ah,043h,04dh,044h,054h,052h,049h	; 04aa  220 FORI=0TO3:CMDTRI
	defb 047h,028h,049h,03bh,058h,029h,03ah,049h,046h,058h,054h,048h,045h,04eh,04ah,059h,028h,031h,029h,03dh	; 04be  G(I;X):IFXTHENJY(1)=
	defb 049h,045h,04ch,053h,045h,04eh,045h,058h,054h,03ah,047h,04fh,054h,04fh,032h,032h,030h,00dh,00ah	; 04d2  IELSENEXT:GOTO220..

; ----------------------------------------------------------------------
; DATOS l_230: 230 NT=NS:LV=1:D=0:PL=0:LOCATE0,20:PRINTSPC(90):GOTO310
;   0x04e5..0x051e  (57 bytes)
DATA_l_230:
	defb 032h,033h,030h,020h,04eh,054h,03dh,04eh,053h,03ah,04ch,056h,03dh,031h,03ah,044h,03dh,030h,03ah,050h	; 04e5  230 NT=NS:LV=1:D=0:P
	defb 04ch,03dh,030h,03ah,04ch,04fh,043h,041h,054h,045h,030h,02ch,032h,030h,03ah,050h,052h,049h,04eh,054h	; 04f9  L=0:LOCATE0,20:PRINT
	defb 053h,050h,043h,028h,039h,030h,029h,03ah,047h,04fh,054h,04fh,033h,031h,030h,00dh,00ah	; 050d  SPC(90):GOTO310..

; ----------------------------------------------------------------------
; DATOS l_240: 240 IFINKEY$<>""THEN240ELSELOCATE1,22:LINEINPUT"Set
;   value_";V$:V=VAL(V$):ONMN-1GOSUB260,270,280,290,300
;   0x051e..0x0587  (105 bytes)
DATA_l_240:
	defb 032h,034h,030h,020h,049h,046h,049h,04eh,04bh,045h,059h,024h,03ch,03eh,022h,022h,054h,048h,045h,04eh	; 051e  240 IFINKEY$<>""THEN
	defb 032h,034h,030h,045h,04ch,053h,045h,04ch,04fh,043h,041h,054h,045h,031h,02ch,032h,032h,03ah,04ch,049h	; 0532  240ELSELOCATE1,22:LI
	defb 04eh,045h,049h,04eh,050h,055h,054h,022h,053h,065h,074h,020h,076h,061h,06ch,075h,065h,05fh,022h,03bh	; 0546  NEINPUT"Set value_";
	defb 056h,024h,03ah,056h,03dh,056h,041h,04ch,028h,056h,024h,029h,03ah,04fh,04eh,04dh,04eh,02dh,031h,047h	; 055a  V$:V=VAL(V$):ONMN-1G
	defb 04fh,053h,055h,042h,032h,036h,030h,02ch,032h,037h,030h,02ch,032h,038h,030h,02ch,032h,039h,030h,02ch	; 056e  OSUB260,270,280,290,
	defb 033h,030h,030h,00dh,00ah	; 0582

; ----------------------------------------------------------------------
; DATOS l_250: 250 GOTO130
;   0x0587..0x0594  (13 bytes)
DATA_l_250:
	defb 032h,035h,030h,020h,047h,04fh,054h,04fh,031h,033h,030h,00dh,00ah	; 0587  250 GOTO130..

; ----------------------------------------------------------------------
; DATOS l_260: 260 IFV<0ORV>128THENBEEP:RETURNELSEFR=V:RETURN
;   0x0594..0x05c4  (48 bytes)
DATA_l_260:
	defb 032h,036h,030h,020h,049h,046h,056h,03ch,030h,04fh,052h,056h,03eh,031h,032h,038h,054h,048h,045h,04eh	; 0594  260 IFV<0ORV>128THEN
	defb 042h,045h,045h,050h,03ah,052h,045h,054h,055h,052h,04eh,045h,04ch,053h,045h,046h,052h,03dh,056h,03ah	; 05a8  BEEP:RETURNELSEFR=V:
	defb 052h,045h,054h,055h,052h,04eh,00dh,00ah	; 05bc  RETURN..

; ----------------------------------------------------------------------
; DATOS l_270: 270 IFV<9ORV>99THENBEEP:RETURNELSENS=V:RETURN
;   0x05c4..0x05f3  (47 bytes)
DATA_l_270:
	defb 032h,037h,030h,020h,049h,046h,056h,03ch,039h,04fh,052h,056h,03eh,039h,039h,054h,048h,045h,04eh,042h	; 05c4  270 IFV<9ORV>99THENB
	defb 045h,045h,050h,03ah,052h,045h,054h,055h,052h,04eh,045h,04ch,053h,045h,04eh,053h,03dh,056h,03ah,052h	; 05d8  EEP:RETURNELSENS=V:R
	defb 045h,054h,055h,052h,04eh,00dh,00ah	; 05ec

; ----------------------------------------------------------------------
; DATOS l_280: 280 IFV<10ORV>9999THENBEEP:RETURNELSESW=V:RETURN
;   0x05f3..0x0625  (50 bytes)
DATA_l_280:
	defb 032h,038h,030h,020h,049h,046h,056h,03ch,031h,030h,04fh,052h,056h,03eh,039h,039h,039h,039h,054h,048h	; 05f3  280 IFV<10ORV>9999TH
	defb 045h,04eh,042h,045h,045h,050h,03ah,052h,045h,054h,055h,052h,04eh,045h,04ch,053h,045h,053h,057h,03dh	; 0607  ENBEEP:RETURNELSESW=
	defb 056h,03ah,052h,045h,054h,055h,052h,04eh,00dh,00ah	; 061b  V:RETURN..

; ----------------------------------------------------------------------
; DATOS l_290: 290 IFV<0ORV>100THENBEEP:RETURNELSELP=V:RETURN
;   0x0625..0x0655  (48 bytes)
DATA_l_290:
	defb 032h,039h,030h,020h,049h,046h,056h,03ch,030h,04fh,052h,056h,03eh,031h,030h,030h,054h,048h,045h,04eh	; 0625  290 IFV<0ORV>100THEN
	defb 042h,045h,045h,050h,03ah,052h,045h,054h,055h,052h,04eh,045h,04ch,053h,045h,04ch,050h,03dh,056h,03ah	; 0639  BEEP:RETURNELSELP=V:
	defb 052h,045h,054h,055h,052h,04eh,00dh,00ah	; 064d  RETURN..

; ----------------------------------------------------------------------
; DATOS l_300: 300 IFV<0ORV>1THENBEEP:RETURNELSEQS=-V:RETURN
;   0x0655..0x0684  (47 bytes)
DATA_l_300:
	defb 033h,030h,030h,020h,049h,046h,056h,03ch,030h,04fh,052h,056h,03eh,031h,054h,048h,045h,04eh,042h,045h	; 0655  300 IFV<0ORV>1THENBE
	defb 045h,050h,03ah,052h,045h,054h,055h,052h,04eh,045h,04ch,053h,045h,051h,053h,03dh,02dh,056h,03ah,052h	; 0669  EP:RETURNELSEQS=-V:R
	defb 045h,054h,055h,052h,04eh,00dh,00ah	; 067d

; ----------------------------------------------------------------------
; DATOS l_310: 310
;   CT=NT:PQ=-1:CMDAAA:IFDTHENLOCATE7,5:PRINTTI$:LOCATE8,13:PRINT"by
;   S.Matsuoka":LOCATE11,14:PRINT"M.Kanai":LOCATE11,15:PRINT"S.Iwata"
;   0x0684..0x070c  (136 bytes)
DATA_l_310:
	defb 033h,031h,030h,020h,043h,054h,03dh,04eh,054h,03ah,050h,051h,03dh,02dh,031h,03ah,043h,04dh,044h,041h	; 0684  310 CT=NT:PQ=-1:CMDA
	defb 041h,041h,03ah,049h,046h,044h,054h,048h,045h,04eh,04ch,04fh,043h,041h,054h,045h,037h,02ch,035h,03ah	; 0698  AA:IFDTHENLOCATE7,5:
	defb 050h,052h,049h,04eh,054h,054h,049h,024h,03ah,04ch,04fh,043h,041h,054h,045h,038h,02ch,031h,033h,03ah	; 06ac  PRINTTI$:LOCATE8,13:
	defb 050h,052h,049h,04eh,054h,022h,062h,079h,020h,053h,02eh,04dh,061h,074h,073h,075h,06fh,06bh,061h,022h	; 06c0  PRINT"by S.Matsuoka"
	defb 03ah,04ch,04fh,043h,041h,054h,045h,031h,031h,02ch,031h,034h,03ah,050h,052h,049h,04eh,054h,022h,04dh	; 06d4  :LOCATE11,14:PRINT"M
	defb 02eh,04bh,061h,06eh,061h,069h,022h,03ah,04ch,04fh,043h,041h,054h,045h,031h,031h,02ch,031h,035h,03ah	; 06e8  .Kanai":LOCATE11,15:
	defb 050h,052h,049h,04eh,054h,022h,053h,02eh,049h,077h,061h,074h,061h,022h,00dh,00ah	; 06fc  PRINT"S.Iwata"..

; ----------------------------------------------------------------------
; DATOS l_320: 320
;   IFNOTDTHENGOSUB640:CMDPOCKET(0):GOSUB690:IFGM=0ANDCT<1THEN630
;   0x070c..0x074f  (67 bytes)
DATA_l_320:
	defb 033h,032h,030h,020h,049h,046h,04eh,04fh,054h,044h,054h,048h,045h,04eh,047h,04fh,053h,055h,042h,036h	; 070c  320 IFNOTDTHENGOSUB6
	defb 034h,030h,03ah,043h,04dh,044h,050h,04fh,043h,04bh,045h,054h,028h,030h,029h,03ah,047h,04fh,053h,055h	; 0720  40:CMDPOCKET(0):GOSU
	defb 042h,036h,039h,030h,03ah,049h,046h,047h,04dh,03dh,030h,041h,04eh,044h,043h,054h,03ch,031h,054h,048h	; 0734  B690:IFGM=0ANDCT<1TH
	defb 045h,04eh,036h,033h,030h,00dh,00ah	; 0748

; ----------------------------------------------------------------------
; DATOS l_330: 330
;   X=-1:IFPQTHENIFQS=0ORDTHENCMDPLACEQ(RND(1)*48+179,RND(1)*110+61;X)ELSEM$="Place
;   cueball":GOSUB680:CMDPLACEQ(0,JY(PL);X):IFNOTXTHENGOSUB710
;   0x074f..0x07df  (144 bytes)
DATA_l_330:
	defb 033h,033h,030h,020h,058h,03dh,02dh,031h,03ah,049h,046h,050h,051h,054h,048h,045h,04eh,049h,046h,051h	; 074f  330 X=-1:IFPQTHENIFQ
	defb 053h,03dh,030h,04fh,052h,044h,054h,048h,045h,04eh,043h,04dh,044h,050h,04ch,041h,043h,045h,051h,028h	; 0763  S=0ORDTHENCMDPLACEQ(
	defb 052h,04eh,044h,028h,031h,029h,02ah,034h,038h,02bh,031h,037h,039h,02ch,052h,04eh,044h,028h,031h,029h	; 0777  RND(1)*48+179,RND(1)
	defb 02ah,031h,031h,030h,02bh,036h,031h,03bh,058h,029h,045h,04ch,053h,045h,04dh,024h,03dh,022h,050h,06ch	; 078b  *110+61;X)ELSEM$="Pl
	defb 061h,063h,065h,020h,063h,075h,065h,062h,061h,06ch,06ch,022h,03ah,047h,04fh,053h,055h,042h,036h,038h	; 079f  ace cueball":GOSUB68
	defb 030h,03ah,043h,04dh,044h,050h,04ch,041h,043h,045h,051h,028h,030h,02ch,04ah,059h,028h,050h,04ch,029h	; 07b3  0:CMDPLACEQ(0,JY(PL)
	defb 03bh,058h,029h,03ah,049h,046h,04eh,04fh,054h,058h,054h,048h,045h,04eh,047h,04fh,053h,055h,042h,037h	; 07c7  ;X):IFNOTXTHENGOSUB7
	defb 031h,030h,00dh,00ah	; 07db

; ----------------------------------------------------------------------
; DATOS l_340: 340 IFNOTXTHEN330
;   0x07df..0x07f2  (19 bytes)
DATA_l_340:
	defb 033h,034h,030h,020h,049h,046h,04eh,04fh,054h,058h,054h,048h,045h,04eh,033h,033h,030h,00dh,00ah	; 07df  340 IFNOTXTHEN330..

; ----------------------------------------------------------------------
; DATOS l_350: 350 IFRND(1)*100>LPTHENSP=7ELSESP=1+RND(1)*6:CMDPOCKET(SP)
;   0x07f2..0x082e  (60 bytes)
DATA_l_350:
	defb 033h,035h,030h,020h,049h,046h,052h,04eh,044h,028h,031h,029h,02ah,031h,030h,030h,03eh,04ch,050h,054h	; 07f2  350 IFRND(1)*100>LPT
	defb 048h,045h,04eh,053h,050h,03dh,037h,045h,04ch,053h,045h,053h,050h,03dh,031h,02bh,052h,04eh,044h,028h	; 0806  HENSP=7ELSESP=1+RND(
	defb 031h,029h,02ah,036h,03ah,043h,04dh,044h,050h,04fh,043h,04bh,045h,054h,028h,053h,050h,029h,00dh,00ah	; 081a  1)*6:CMDPOCKET(SP)..

; ----------------------------------------------------------------------
; DATOS l_360: 360 IFNOTDTHENM$="Set target":GOSUB680
;   0x082e..0x0856  (40 bytes)
DATA_l_360:
	defb 033h,036h,030h,020h,049h,046h,04eh,04fh,054h,044h,054h,048h,045h,04eh,04dh,024h,03dh,022h,053h,065h	; 082e  360 IFNOTDTHENM$="Se
	defb 074h,020h,074h,061h,072h,067h,065h,074h,022h,03ah,047h,04fh,053h,055h,042h,036h,038h,030h,00dh,00ah	; 0842  t target":GOSUB680..

; ----------------------------------------------------------------------
; DATOS l_370: 370
;   CMDDDD(JY(PL),D;X,Y):Z=SQR(X*X+Y*Y):IFZ=0THENGOSUB710:GOTO370
;   0x0856..0x0899  (67 bytes)
DATA_l_370:
	defb 033h,037h,030h,020h,043h,04dh,044h,044h,044h,044h,028h,04ah,059h,028h,050h,04ch,029h,02ch,044h,03bh	; 0856  370 CMDDDD(JY(PL),D;
	defb 058h,02ch,059h,029h,03ah,05ah,03dh,053h,051h,052h,028h,058h,02ah,058h,02bh,059h,02ah,059h,029h,03ah	; 086a  X,Y):Z=SQR(X*X+Y*Y):
	defb 049h,046h,05ah,03dh,030h,054h,048h,045h,04eh,047h,04fh,053h,055h,042h,037h,031h,030h,03ah,047h,04fh	; 087e  IFZ=0THENGOSUB710:GO
	defb 054h,04fh,033h,037h,030h,00dh,00ah	; 0892

; ----------------------------------------------------------------------
; DATOS l_380: 380 IFNOTDTHENM$="Set strength":GOSUB680
;   0x0899..0x08c3  (42 bytes)
DATA_l_380:
	defb 033h,038h,030h,020h,049h,046h,04eh,04fh,054h,044h,054h,048h,045h,04eh,04dh,024h,03dh,022h,053h,065h	; 0899  380 IFNOTDTHENM$="Se
	defb 074h,020h,073h,074h,072h,065h,06eh,067h,074h,068h,022h,03ah,047h,04fh,053h,055h,042h,036h,038h,030h	; 08ad  t strength":GOSUB680
	defb 00dh,00ah	; 08c1

; ----------------------------------------------------------------------
; DATOS l_390: 390 CMDBBB(JY(PL),D;S):X=X/Z*S:Y=Y/Z*S
;   0x08c3..0x08eb  (40 bytes)
DATA_l_390:
	defb 033h,039h,030h,020h,043h,04dh,044h,042h,042h,042h,028h,04ah,059h,028h,050h,04ch,029h,02ch,044h,03bh	; 08c3  390 CMDBBB(JY(PL),D;
	defb 053h,029h,03ah,058h,03dh,058h,02fh,05ah,02ah,053h,03ah,059h,03dh,059h,02fh,05ah,02ah,053h,00dh,00ah	; 08d7  S):X=X/Z*S:Y=Y/Z*S..

; ----------------------------------------------------------------------
; DATOS l_400: 400 IFNOTDTHENM$="Shoot!":GOSUB680
;   0x08eb..0x090f  (36 bytes)
DATA_l_400:
	defb 034h,030h,030h,020h,049h,046h,04eh,04fh,054h,044h,054h,048h,045h,04eh,04dh,024h,03dh,022h,053h,068h	; 08eb  400 IFNOTDTHENM$="Sh
	defb 06fh,06fh,074h,021h,022h,03ah,047h,04fh,053h,055h,042h,036h,038h,030h,00dh,00ah	; 08ff  oot!":GOSUB680..

; ----------------------------------------------------------------------
; DATOS l_410: 410 CMDSHOT(X,Y,FR,D;B(0),JY(PL))
;   0x090f..0x0932  (35 bytes)
DATA_l_410:
	defb 034h,031h,030h,020h,043h,04dh,044h,053h,048h,04fh,054h,028h,058h,02ch,059h,02ch,046h,052h,02ch,044h	; 090f  410 CMDSHOT(X,Y,FR,D
	defb 03bh,042h,028h,030h,029h,02ch,04ah,059h,028h,050h,04ch,029h,029h,00dh,00ah	; 0923  ;B(0),JY(PL))..

; ----------------------------------------------------------------------
; DATOS l_420: 420 IFDAND(JY(0)<4)THEN:GOTO130
;   0x0932..0x0953  (33 bytes)
DATA_l_420:
	defb 034h,032h,030h,020h,049h,046h,044h,041h,04eh,044h,028h,04ah,059h,028h,030h,029h,03ch,034h,029h,054h	; 0932  420 IFDAND(JY(0)<4)T
	defb 048h,045h,04eh,03ah,047h,04fh,054h,04fh,031h,033h,030h,00dh,00ah	; 0946  HEN:GOTO130..

; ----------------------------------------------------------------------
; DATOS l_430: 430 PQ=0:OK=-1:CT=CT-1:GOSUB690:IFB(0)>6THEN460
;   0x0953..0x0984  (49 bytes)
DATA_l_430:
	defb 034h,033h,030h,020h,050h,051h,03dh,030h,03ah,04fh,04bh,03dh,02dh,031h,03ah,043h,054h,03dh,043h,054h	; 0953  430 PQ=0:OK=-1:CT=CT
	defb 02dh,031h,03ah,047h,04fh,053h,055h,042h,036h,039h,030h,03ah,049h,046h,042h,028h,030h,029h,03eh,036h	; 0967  -1:GOSUB690:IFB(0)>6
	defb 054h,048h,045h,04eh,034h,036h,030h,00dh,00ah	; 097b  THEN460..

; ----------------------------------------------------------------------
; DATOS l_440: 440
;   OK=0:PQ=-1:CT=CT-1:CMDSCRTCH:IFNOTDTHENM$="Scratch":GOSUB680
;   0x0984..0x09c6  (66 bytes)
DATA_l_440:
	defb 034h,034h,030h,020h,04fh,04bh,03dh,030h,03ah,050h,051h,03dh,02dh,031h,03ah,043h,054h,03dh,043h,054h	; 0984  440 OK=0:PQ=-1:CT=CT
	defb 02dh,031h,03ah,043h,04dh,044h,053h,043h,052h,054h,043h,048h,03ah,049h,046h,04eh,04fh,054h,044h,054h	; 0998  -1:CMDSCRTCH:IFNOTDT
	defb 048h,045h,04eh,04dh,024h,03dh,022h,053h,063h,072h,061h,074h,063h,068h,022h,03ah,047h,04fh,053h,055h	; 09ac  HENM$="Scratch":GOSU
	defb 042h,036h,038h,030h,00dh,00ah	; 09c0

; ----------------------------------------------------------------------
; DATOS l_450: 450 BO=0:GOTO520
;   0x09c6..0x09d8  (18 bytes)
DATA_l_450:
	defb 034h,035h,030h,020h,042h,04fh,03dh,030h,03ah,047h,04fh,054h,04fh,035h,032h,030h,00dh,00ah	; 09c6  450 BO=0:GOTO520..

; ----------------------------------------------------------------------
; DATOS l_460: 460
;   SM=0:SS=0:BO=0:FORI=1TO6:IFB(I)AND(B(I)<7)THENSM=SM+1:SS=SS+I
;   0x09d8..0x0a1b  (67 bytes)
DATA_l_460:
	defb 034h,036h,030h,020h,053h,04dh,03dh,030h,03ah,053h,053h,03dh,030h,03ah,042h,04fh,03dh,030h,03ah,046h	; 09d8  460 SM=0:SS=0:BO=0:F
	defb 04fh,052h,049h,03dh,031h,054h,04fh,036h,03ah,049h,046h,042h,028h,049h,029h,041h,04eh,044h,028h,042h	; 09ec  ORI=1TO6:IFB(I)AND(B
	defb 028h,049h,029h,03ch,037h,029h,054h,048h,045h,04eh,053h,04dh,03dh,053h,04dh,02bh,031h,03ah,053h,053h	; 0a00  (I)<7)THENSM=SM+1:SS
	defb 03dh,053h,053h,02bh,049h,00dh,00ah	; 0a14

; ----------------------------------------------------------------------
; DATOS l_470: 470 IFB(I)=SPTHENBO=200
;   0x0a1b..0x0a34  (25 bytes)
DATA_l_470:
	defb 034h,037h,030h,020h,049h,046h,042h,028h,049h,029h,03dh,053h,050h,054h,048h,045h,04eh,042h,04fh,03dh	; 0a1b  470 IFB(I)=SPTHENBO=
	defb 032h,030h,030h,00dh,00ah	; 0a2f

; ----------------------------------------------------------------------
; DATOS l_480: 480 NEXT:IFSM=0THENOK=0:GOTO510
;   0x0a34..0x0a55  (33 bytes)
DATA_l_480:
	defb 034h,038h,030h,020h,04eh,045h,058h,054h,03ah,049h,046h,053h,04dh,03dh,030h,054h,048h,045h,04eh,04fh	; 0a34  480 NEXT:IFSM=0THENO
	defb 04bh,03dh,030h,03ah,047h,04fh,054h,04fh,035h,031h,030h,00dh,00ah	; 0a48  K=0:GOTO510..

; ----------------------------------------------------------------------
; DATOS l_490: 490
;   IFDTHEN540ELSELOCATE1,20:PRINT"score":S=SM*SS*10:LOCATE1,21:PRINTFNV$(SS*10)"x"FNV$(SM)"x"FNV$(LV);:IFBOTHENPRINT"+"FNV$(BO)
;   0x0a55..0x0ada  (133 bytes)
DATA_l_490:
	defb 034h,039h,030h,020h,049h,046h,044h,054h,048h,045h,04eh,035h,034h,030h,045h,04ch,053h,045h,04ch,04fh	; 0a55  490 IFDTHEN540ELSELO
	defb 043h,041h,054h,045h,031h,02ch,032h,030h,03ah,050h,052h,049h,04eh,054h,022h,073h,063h,06fh,072h,065h	; 0a69  CATE1,20:PRINT"score
	defb 022h,03ah,053h,03dh,053h,04dh,02ah,053h,053h,02ah,031h,030h,03ah,04ch,04fh,043h,041h,054h,045h,031h	; 0a7d  ":S=SM*SS*10:LOCATE1
	defb 02ch,032h,031h,03ah,050h,052h,049h,04eh,054h,046h,04eh,056h,024h,028h,053h,053h,02ah,031h,030h,029h	; 0a91  ,21:PRINTFNV$(SS*10)
	defb 022h,078h,022h,046h,04eh,056h,024h,028h,053h,04dh,029h,022h,078h,022h,046h,04eh,056h,024h,028h,04ch	; 0aa5  "x"FNV$(SM)"x"FNV$(L
	defb 056h,029h,03bh,03ah,049h,046h,042h,04fh,054h,048h,045h,04eh,050h,052h,049h,04eh,054h,022h,02bh,022h	; 0ab9  V);:IFBOTHENPRINT"+"
	defb 046h,04eh,056h,024h,028h,042h,04fh,029h,020h,020h,020h,00dh,00ah	; 0acd  FNV$(BO)   ..

; ----------------------------------------------------------------------
; DATOS l_500: 500
;   FORI=10TOS+BOSTEP10:PLAY"M999S0O7C16M1":NEXT:ZC(PL)=ZC(PL)+S*LV+BO
;   0x0ada..0x0b22  (72 bytes)
DATA_l_500:
	defb 035h,030h,030h,020h,046h,04fh,052h,049h,03dh,031h,030h,054h,04fh,053h,02bh,042h,04fh,053h,054h,045h	; 0ada  500 FORI=10TOS+BOSTE
	defb 050h,031h,030h,03ah,050h,04ch,041h,059h,022h,04dh,039h,039h,039h,053h,030h,04fh,037h,043h,031h,036h	; 0aee  P10:PLAY"M999S0O7C16
	defb 04dh,031h,022h,03ah,04eh,045h,058h,054h,03ah,05ah,043h,028h,050h,04ch,029h,03dh,05ah,043h,028h,050h	; 0b02  M1":NEXT:ZC(PL)=ZC(P
	defb 04ch,029h,02bh,053h,02ah,04ch,056h,02bh,042h,04fh,00dh,00ah	; 0b16  L)+S*LV+BO..

; ----------------------------------------------------------------------
; DATOS l_510: 510 IFSM=0THEN530
;   0x0b22..0x0b35  (19 bytes)
DATA_l_510:
	defb 035h,031h,030h,020h,049h,046h,053h,04dh,03dh,030h,054h,048h,045h,04eh,035h,033h,030h,00dh,00ah	; 0b22  510 IFSM=0THEN530..

; ----------------------------------------------------------------------
; DATOS l_520: 520 FORI=0TO2000+BO*10:NEXT
;   0x0b35..0x0b52  (29 bytes)
DATA_l_520:
	defb 035h,032h,030h,020h,046h,04fh,052h,049h,03dh,030h,054h,04fh,032h,030h,030h,030h,02bh,042h,04fh,02ah	; 0b35  520 FORI=0TO2000+BO*
	defb 031h,030h,03ah,04eh,045h,058h,054h,00dh,00ah	; 0b49  10:NEXT..

; ----------------------------------------------------------------------
; DATOS l_530: 530 IFGM=1THEN610
;   0x0b52..0x0b65  (19 bytes)
DATA_l_530:
	defb 035h,033h,030h,020h,049h,046h,047h,04dh,03dh,031h,054h,048h,045h,04eh,036h,031h,030h,00dh,00ah	; 0b52  530 IFGM=1THEN610..

; ----------------------------------------------------------------------
; DATOS l_540: 540 IFDTHENDZ=DZ+1:IFDZ>100THENJY(0)=JY:GOTO130
;   0x0b65..0x0b96  (49 bytes)
DATA_l_540:
	defb 035h,034h,030h,020h,049h,046h,044h,054h,048h,045h,04eh,044h,05ah,03dh,044h,05ah,02bh,031h,03ah,049h	; 0b65  540 IFDTHENDZ=DZ+1:I
	defb 046h,044h,05ah,03eh,031h,030h,030h,054h,048h,045h,04eh,04ah,059h,028h,030h,029h,03dh,04ah,059h,03ah	; 0b79  FDZ>100THENJY(0)=JY:
	defb 047h,04fh,054h,04fh,031h,033h,030h,00dh,00ah	; 0b8d  GOTO130..

; ----------------------------------------------------------------------
; DATOS l_550: 550 CMDCLRBL(;X):IFXTHEN320ELSEIFGM=0THENGOSUB570
;   0x0b96..0x0bc9  (51 bytes)
DATA_l_550:
	defb 035h,035h,030h,020h,043h,04dh,044h,043h,04ch,052h,042h,04ch,028h,03bh,058h,029h,03ah,049h,046h,058h	; 0b96  550 CMDCLRBL(;X):IFX
	defb 054h,048h,045h,04eh,033h,032h,030h,045h,04ch,053h,045h,049h,046h,047h,04dh,03dh,030h,054h,048h,045h	; 0baa  THEN320ELSEIFGM=0THE
	defb 04eh,047h,04fh,053h,055h,042h,035h,037h,030h,00dh,00ah	; 0bbe  NGOSUB570..

; ----------------------------------------------------------------------
; DATOS l_560: 560 FORI=0TO3000:NEXT:GOTO310
;   0x0bc9..0x0be8  (31 bytes)
DATA_l_560:
	defb 035h,036h,030h,020h,046h,04fh,052h,049h,03dh,030h,054h,04fh,033h,030h,030h,030h,03ah,04eh,045h,058h	; 0bc9  560 FORI=0TO3000:NEX
	defb 054h,03ah,047h,04fh,054h,04fh,033h,031h,030h,00dh,00ah	; 0bdd  T:GOTO310..

; ----------------------------------------------------------------------
; DATOS l_570: 570 FORI=0TO999:NEXT:IFCT=0THEN590
;   0x0be8..0x0c0c  (36 bytes)
DATA_l_570:
	defb 035h,037h,030h,020h,046h,04fh,052h,049h,03dh,030h,054h,04fh,039h,039h,039h,03ah,04eh,045h,058h,054h	; 0be8  570 FORI=0TO999:NEXT
	defb 03ah,049h,046h,043h,054h,03dh,030h,054h,048h,045h,04eh,035h,039h,030h,00dh,00ah	; 0bfc  :IFCT=0THEN590..

; ----------------------------------------------------------------------
; DATOS l_580: 580 IFNOTDTHENM$="Bonus
;   "+FNV$(50*CT):GOSUB680:FORI=CT-1TO0STEP-1:PLAY"M999S0O8C64M1":LOCATE23,19:PRINTI:ZC(PL)=ZC(PL)+50:GOSUB640:FORJ=0TO99:NEXTJ,I
;   0x0c0c..0x0ca3  (151 bytes)
DATA_l_580:
	defb 035h,038h,030h,020h,049h,046h,04eh,04fh,054h,044h,054h,048h,045h,04eh,04dh,024h,03dh,022h,042h,06fh	; 0c0c  580 IFNOTDTHENM$="Bo
	defb 06eh,075h,073h,020h,022h,02bh,046h,04eh,056h,024h,028h,035h,030h,02ah,043h,054h,029h,03ah,047h,04fh	; 0c20  nus "+FNV$(50*CT):GO
	defb 053h,055h,042h,036h,038h,030h,03ah,046h,04fh,052h,049h,03dh,043h,054h,02dh,031h,054h,04fh,030h,053h	; 0c34  SUB680:FORI=CT-1TO0S
	defb 054h,045h,050h,02dh,031h,03ah,050h,04ch,041h,059h,022h,04dh,039h,039h,039h,053h,030h,04fh,038h,043h	; 0c48  TEP-1:PLAY"M999S0O8C
	defb 036h,034h,04dh,031h,022h,03ah,04ch,04fh,043h,041h,054h,045h,032h,033h,02ch,031h,039h,03ah,050h,052h	; 0c5c  64M1":LOCATE23,19:PR
	defb 049h,04eh,054h,049h,03ah,05ah,043h,028h,050h,04ch,029h,03dh,05ah,043h,028h,050h,04ch,029h,02bh,035h	; 0c70  INTI:ZC(PL)=ZC(PL)+5
	defb 030h,03ah,047h,04fh,053h,055h,042h,036h,034h,030h,03ah,046h,04fh,052h,04ah,03dh,030h,054h,04fh,039h	; 0c84  0:GOSUB640:FORJ=0TO9
	defb 039h,03ah,04eh,045h,058h,054h,04ah,02ch,049h,00dh,00ah	; 0c98  9:NEXTJ,I..

; ----------------------------------------------------------------------
; DATOS l_590: 590 LV=LV+1-GM:IFNT>10THENNT=NT-1ELSEIFNS<15THENNT=NSELSENT=15
;   0x0ca3..0x0ce3  (64 bytes)
DATA_l_590:
	defb 035h,039h,030h,020h,04ch,056h,03dh,04ch,056h,02bh,031h,02dh,047h,04dh,03ah,049h,046h,04eh,054h,03eh	; 0ca3  590 LV=LV+1-GM:IFNT>
	defb 031h,030h,054h,048h,045h,04eh,04eh,054h,03dh,04eh,054h,02dh,031h,045h,04ch,053h,045h,049h,046h,04eh	; 0cb7  10THENNT=NT-1ELSEIFN
	defb 053h,03ch,031h,035h,054h,048h,045h,04eh,04eh,054h,03dh,04eh,053h,045h,04ch,053h,045h,04eh,054h,03dh	; 0ccb  S<15THENNT=NSELSENT=
	defb 031h,035h,00dh,00ah	; 0cdf

; ----------------------------------------------------------------------
; DATOS l_600: 600 RETURN
;   0x0ce3..0x0cef  (12 bytes)
DATA_l_600:
	defb 036h,030h,030h,020h,052h,045h,054h,055h,052h,04eh,00dh,00ah	; 0ce3  600 RETURN..

; ----------------------------------------------------------------------
; DATOS l_610: 610 IFNOTOKTHENPL=1-PL
;   0x0cef..0x0d07  (24 bytes)
DATA_l_610:
	defb 036h,031h,030h,020h,049h,046h,04eh,04fh,054h,04fh,04bh,054h,048h,045h,04eh,050h,04ch,03dh,031h,02dh	; 0cef  610 IFNOTOKTHENPL=1-
	defb 050h,04ch,00dh,00ah	; 0d03

; ----------------------------------------------------------------------
; DATOS l_620: 620 IFZC(PL)<SWTHEN550
;   0x0d07..0x0d1f  (24 bytes)
DATA_l_620:
	defb 036h,032h,030h,020h,049h,046h,05ah,043h,028h,050h,04ch,029h,03ch,053h,057h,054h,048h,045h,04eh,035h	; 0d07  620 IFZC(PL)<SWTHEN5
	defb 035h,030h,00dh,00ah	; 0d1b

; ----------------------------------------------------------------------
; DATOS l_630: 630 GOSUB640:M$="*GAME
;   OVER*":GOSUB680:FORI=0TO5000:NEXT:GOTO130
;   0x0d1f..0x0d61  (66 bytes)
DATA_l_630:
	defb 036h,033h,030h,020h,047h,04fh,053h,055h,042h,036h,034h,030h,03ah,04dh,024h,03dh,022h,02ah,047h,041h	; 0d1f  630 GOSUB640:M$="*GA
	defb 04dh,045h,020h,04fh,056h,045h,052h,02ah,022h,03ah,047h,04fh,053h,055h,042h,036h,038h,030h,03ah,046h	; 0d33  ME OVER*":GOSUB680:F
	defb 04fh,052h,049h,03dh,030h,054h,04fh,035h,030h,030h,030h,03ah,04eh,045h,058h,054h,03ah,047h,04fh,054h	; 0d47  ORI=0TO5000:NEXT:GOT
	defb 04fh,031h,033h,030h,00dh,00ah	; 0d5b

; ----------------------------------------------------------------------
; DATOS l_640: 640 IFCT<0THENCT=0
;   0x0d61..0x0d75  (20 bytes)
DATA_l_640:
	defb 036h,034h,030h,020h,049h,046h,043h,054h,03ch,030h,054h,048h,045h,04eh,043h,054h,03dh,030h,00dh,00ah	; 0d61  640 IFCT<0THENCT=0..

; ----------------------------------------------------------------------
; DATOS l_650: 650 LOCATE15,20:IFGM=0THENPRINT" SCORE
;   ="ZC(0):LOCATE15,21:PRINT" LEVEL"LVELSEPRINT"
;   PLAYER1="ZC(0):LOCATE15,21:PRINT" PLAYER2="ZC(1)
;   0x0d75..0x0dfc  (135 bytes)
DATA_l_650:
	defb 036h,035h,030h,020h,04ch,04fh,043h,041h,054h,045h,031h,035h,02ch,032h,030h,03ah,049h,046h,047h,04dh	; 0d75  650 LOCATE15,20:IFGM
	defb 03dh,030h,054h,048h,045h,04eh,050h,052h,049h,04eh,054h,022h,020h,053h,043h,04fh,052h,045h,020h,03dh	; 0d89  =0THENPRINT" SCORE =
	defb 022h,05ah,043h,028h,030h,029h,03ah,04ch,04fh,043h,041h,054h,045h,031h,035h,02ch,032h,031h,03ah,050h	; 0d9d  "ZC(0):LOCATE15,21:P
	defb 052h,049h,04eh,054h,022h,020h,04ch,045h,056h,045h,04ch,022h,04ch,056h,045h,04ch,053h,045h,050h,052h	; 0db1  RINT" LEVEL"LVELSEPR
	defb 049h,04eh,054h,022h,020h,050h,04ch,041h,059h,045h,052h,031h,03dh,022h,05ah,043h,028h,030h,029h,03ah	; 0dc5  INT" PLAYER1="ZC(0):
	defb 04ch,04fh,043h,041h,054h,045h,031h,035h,02ch,032h,031h,03ah,050h,052h,049h,04eh,054h,022h,020h,050h	; 0dd9  LOCATE15,21:PRINT" P
	defb 04ch,041h,059h,045h,052h,032h,03dh,022h,05ah,043h,028h,031h,029h,00dh,00ah	; 0ded  LAYER2="ZC(1)..

; ----------------------------------------------------------------------
; DATOS l_660: 660 IFGM=1THENLOCATE15,20+PL:PRINT"*"
;   0x0dfc..0x0e23  (39 bytes)
DATA_l_660:
	defb 036h,036h,030h,020h,049h,046h,047h,04dh,03dh,031h,054h,048h,045h,04eh,04ch,04fh,043h,041h,054h,045h	; 0dfc  660 IFGM=1THENLOCATE
	defb 031h,035h,02ch,032h,030h,02bh,050h,04ch,03ah,050h,052h,049h,04eh,054h,022h,02ah,022h,00dh,00ah	; 0e10  15,20+PL:PRINT"*"..

; ----------------------------------------------------------------------
; DATOS l_670: 670 RETURN
;   0x0e23..0x0e2f  (12 bytes)
DATA_l_670:
	defb 036h,037h,030h,020h,052h,045h,054h,055h,052h,04eh,00dh,00ah	; 0e23  670 RETURN..

; ----------------------------------------------------------------------
; DATOS l_680: 680
;   LOCATE1,21:PRINTM$SPC(14-LEN(M$)):LOCATE1,20:PRINTSPC(5):RETURN
;   0x0e2f..0x0e74  (69 bytes)
DATA_l_680:
	defb 036h,038h,030h,020h,04ch,04fh,043h,041h,054h,045h,031h,02ch,032h,031h,03ah,050h,052h,049h,04eh,054h	; 0e2f  680 LOCATE1,21:PRINT
	defb 04dh,024h,053h,050h,043h,028h,031h,034h,02dh,04ch,045h,04eh,028h,04dh,024h,029h,029h,03ah,04ch,04fh	; 0e43  M$SPC(14-LEN(M$)):LO
	defb 043h,041h,054h,045h,031h,02ch,032h,030h,03ah,050h,052h,049h,04eh,054h,053h,050h,043h,028h,035h,029h	; 0e57  CATE1,20:PRINTSPC(5)
	defb 03ah,052h,045h,054h,055h,052h,04eh,00dh,00ah	; 0e6b  :RETURN..

; ----------------------------------------------------------------------
; DATOS l_690: 690 IFNOTDTHENLOCATE14,19:IFGM=1THENPRINT"TO WIN:"SWELSEPRINT"
;   SHOT ="CT
;   0x0e74..0x0ebf  (75 bytes)
DATA_l_690:
	defb 036h,039h,030h,020h,049h,046h,04eh,04fh,054h,044h,054h,048h,045h,04eh,04ch,04fh,043h,041h,054h,045h	; 0e74  690 IFNOTDTHENLOCATE
	defb 031h,034h,02ch,031h,039h,03ah,049h,046h,047h,04dh,03dh,031h,054h,048h,045h,04eh,050h,052h,049h,04eh	; 0e88  14,19:IFGM=1THENPRIN
	defb 054h,022h,054h,04fh,020h,057h,049h,04eh,03ah,022h,053h,057h,045h,04ch,053h,045h,050h,052h,049h,04eh	; 0e9c  T"TO WIN:"SWELSEPRIN
	defb 054h,022h,020h,020h,053h,048h,04fh,054h,020h,03dh,022h,043h,054h,00dh,00ah	; 0eb0  T"  SHOT ="CT..

; ----------------------------------------------------------------------
; DATOS l_700: 700 RETURN
;   0x0ebf..0x0ecb  (12 bytes)
DATA_l_700:
	defb 037h,030h,030h,020h,052h,045h,054h,055h,052h,04eh,00dh,00ah	; 0ebf  700 RETURN..

; ----------------------------------------------------------------------
; DATOS l_710: 710 SOUND7,190:PLAY"V9O2C16":RETURN
;   0x0ecb..0x0ef0  (37 bytes)
DATA_l_710:
	defb 037h,031h,030h,020h,053h,04fh,055h,04eh,044h,037h,02ch,031h,039h,030h,03ah,050h,04ch,041h,059h,022h	; 0ecb  710 SOUND7,190:PLAY"
	defb 056h,039h,04fh,032h,043h,031h,036h,022h,03ah,052h,045h,054h,055h,052h,04eh,00dh,00ah	; 0edf  V9O2C16":RETURN..

; ----------------------------------------------------------------------
; DATOS l_720: 720 CMDRES
;   0x0ef0..0x0efc  (12 bytes)
DATA_l_720:
	defb 037h,032h,030h,020h,043h,04dh,044h,052h,045h,053h,00dh,00ah	; 0ef0  720 CMDRES..

; ----------------------------------------------------------------------
; DATOS fin: 1A: el final del texto
;   0x0efc..0x0efd  (1 bytes)
DATA_fin:
	defb 01ah	; 0efc
