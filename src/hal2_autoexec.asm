; ==========================================================================
; Hal Game Collection Vol. 2 - HAL Laboratory (1990) - MSX2 - disco de 720 KB - autoexec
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
; ===== AUTOEXEC.BAS =====
; Cada linea: donde empieza la siguiente, su numero, los tokens y un 0.
; ----------------------------------------------------------------------
DATA_marca:
	defb 0ffh	; 8000

; ----------------------------------------------------------------------
; DATOS l_10: 10 ON STOP GOSUB 20:ON ERROR GOTO 30:STOP ON  --  CTRL+STOP y
;   los errores vuelven a cargar el menú: no hay manera de parar el programa
;   0x8001..0x801d  (28 bytes)
DATA_l_10:
	defb 01dh,080h,00ah,000h,095h,020h,090h,020h,08dh,020h,00eh,014h,000h,03ah,095h,020h,0a6h,020h,089h,020h	; 8001  ..... . . ...:. . . 
	defb 00eh,01eh,000h,03ah,090h,020h,095h,000h	; 8015  ...:. ..

; ----------------------------------------------------------------------
; DATOS l_20: 20 BLOAD "TITLE.BIN":DEF USR 0=&HA000:A= USR 0(0):ON A GOTO
;   40,70,100,130  --  El menú. Devuelve de 1 a 4
;   0x801d..0x8055  (56 bytes)
DATA_l_20:
	defb 055h,080h,014h,000h,0cfh,020h,022h,054h,049h,054h,04ch,045h,02eh,042h,049h,04eh,022h,03ah,097h,0ddh	; 801d  U.... "TITLE.BIN":..
	defb 011h,0efh,00ch,000h,0a0h,03ah,041h,0efh,0ddh,011h,028h,011h,029h,03ah,095h,020h,041h,020h,089h,020h	; 8031  .....:A...(.):. A . 
	defb 00eh,028h,000h,02ch,00eh,046h,000h,02ch,00eh,064h,000h,02ch,00eh,082h,000h,000h	; 8045  .(.,.F.,.d.,....

; ----------------------------------------------------------------------
; DATOS l_30: 30 RESUME 20  --  Tras un error (el disco fuera, por ejemplo),
;   otra vez
;   0x8055..0x805f  (10 bytes)
DATA_l_30:
	defb 05fh,080h,01eh,000h,0a7h,020h,00eh,014h,000h,000h	; 8055  _.... ....

; ----------------------------------------------------------------------
; DATOS l_40: 40 ON STOP GOSUB 50:ON ERROR GOTO 60  --  Hole in One
;   Professional. Desde aquí, lo que se reintenta es su carga
;   0x805f..0x8077  (24 bytes)
DATA_l_40:
	defb 077h,080h,028h,000h,095h,020h,090h,020h,08dh,020h,00eh,032h,000h,03ah,095h,020h,0a6h,020h,089h,020h	; 805f  w.(.. . . .2.:. . . 
	defb 00eh,03ch,000h,000h	; 8073

; ----------------------------------------------------------------------
; DATOS l_50: 50 BLOAD "HP1.BIN",R:BLOAD "HP2.BIN",R  --  El primero busca RAM
;   y vuelve; el segundo arranca el juego
;   0x8077..0x8097  (32 bytes)
DATA_l_50:
	defb 097h,080h,032h,000h,0cfh,020h,022h,048h,050h,031h,02eh,042h,049h,04eh,022h,02ch,052h,03ah,0cfh,020h	; 8077  ..2.. "HP1.BIN",R:. 
	defb 022h,048h,050h,032h,02eh,042h,049h,04eh,022h,02ch,052h,000h	; 808b  "HP2.BIN",R.

; ----------------------------------------------------------------------
; DATOS l_60: 60 RESUME 50
;   0x8097..0x80a1  (10 bytes)
DATA_l_60:
	defb 0a1h,080h,03ch,000h,0a7h,020h,00eh,032h,000h,000h	; 8097  ..<.. .2..

; ----------------------------------------------------------------------
; DATOS l_70: 70 ON STOP GOSUB 80:ON ERROR GOTO 90  --  Super Billiards
;   0x80a1..0x80b9  (24 bytes)
DATA_l_70:
	defb 0b9h,080h,046h,000h,095h,020h,090h,020h,08dh,020h,00eh,050h,000h,03ah,095h,020h,0a6h,020h,089h,020h	; 80a1  ..F.. . . .P.:. . . 
	defb 00eh,05ah,000h,000h	; 80b5

; ----------------------------------------------------------------------
; DATOS l_80: 80 RUN "BILL.BAS"  --  Es otro programa en BASIC
;   0x80b9..0x80ca  (17 bytes)
DATA_l_80:
	defb 0cah,080h,050h,000h,08ah,020h,022h,042h,049h,04ch,04ch,02eh,042h,041h,053h,022h,000h	; 80b9  ..P.. "BILL.BAS".

; ----------------------------------------------------------------------
; DATOS l_90: 90 RESUME 80
;   0x80ca..0x80d4  (10 bytes)
DATA_l_90:
	defb 0d4h,080h,05ah,000h,0a7h,020h,00eh,050h,000h,000h	; 80ca  ..Z.. .P..

; ----------------------------------------------------------------------
; DATOS l_100: 100 ON STOP GOSUB 110:ON ERROR GOTO 120  --  Roller Ball
;   0x80d4..0x80ec  (24 bytes)
DATA_l_100:
	defb 0ech,080h,064h,000h,095h,020h,090h,020h,08dh,020h,00eh,06eh,000h,03ah,095h,020h,0a6h,020h,089h,020h	; 80d4  ..d.. . . .n.:. . . 
	defb 00eh,078h,000h,000h	; 80e8

; ----------------------------------------------------------------------
; DATOS l_110: 110 BLOAD "BALL.BIN",R  --  Se carga donde va el cartucho y
;   arranca
;   0x80ec..0x80ff  (19 bytes)
DATA_l_110:
	defb 0ffh,080h,06eh,000h,0cfh,020h,022h,042h,041h,04ch,04ch,02eh,042h,049h,04eh,022h,02ch,052h,000h	; 80ec  ..n.. "BALL.BIN",R.

; ----------------------------------------------------------------------
; DATOS l_120: 120 RESUME 110
;   0x80ff..0x8109  (10 bytes)
DATA_l_120:
	defb 009h,081h,078h,000h,0a7h,020h,00eh,06eh,000h,000h	; 80ff  ..x.. .n..

; ----------------------------------------------------------------------
; DATOS l_130: 130 ON STOP GOSUB 140:ON ERROR GOTO 150  --  Eddy II
;   0x8109..0x8121  (24 bytes)
DATA_l_130:
	defb 021h,081h,082h,000h,095h,020h,090h,020h,08dh,020h,00eh,08ch,000h,03ah,095h,020h,0a6h,020h,089h,020h	; 8109  !.... . . ...:. . . 
	defb 00eh,096h,000h,000h	; 811d

; ----------------------------------------------------------------------
; DATOS l_140: 140 CLEAR 400,&HE3FF:BLOAD "EDDY2.BIN",R:_EDDY2  --  Aparta
;   memoria, lo copia a la RAM de debajo del BASIC y lo llama como a un
;   cartucho
;   0x8121..0x8146  (37 bytes)
DATA_l_140:
	defb 046h,081h,08ch,000h,092h,020h,01ch,090h,001h,02ch,00ch,0ffh,0e3h,03ah,0cfh,020h,022h,045h,044h,044h	; 8121  F.... ...,...:. "EDD
	defb 059h,032h,02eh,042h,049h,04eh,022h,02ch,052h,03ah,05fh,045h,044h,044h,059h,032h,000h	; 8135  Y2.BIN",R:_EDDY2.

; ----------------------------------------------------------------------
; DATOS l_150: 150 RESUME 140
;   0x8146..0x8150  (10 bytes)
DATA_l_150:
	defb 050h,081h,096h,000h,0a7h,020h,00eh,08ch,000h,000h	; 8146  P.... ....

; ----------------------------------------------------------------------
; DATOS fin: 0000: se acabo el programa
;   0x8150..0x8152  (2 bytes)
DATA_fin:
	defb 000h,000h	; 8150
