; ==========================================================================
; Hal Game Collection Vol. 2 - HAL Laboratory (1990) - MSX2 - disco de 720 KB - arranque
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0c000


; ----------------------------------------------------------------------
; DATOS bpb: Los datos del disco: 512 bytes por sector, 2 sectores por
;   cluster, 2 copias de la FAT de 3 sectores, 112 entradas de directorio y
;   1.440 sectores
;   0xc000..0xc01e  (30 bytes)

; ----------------------------------------------------------------------
; ===== EL SECTOR DE ARRANQUE =====
; ----------------------------------------------------------------------
DATA_bpb:
	defb 0ebh,0feh,090h	; c000
	defb 04dh,053h,058h,020h,049h,050h,04ch,031h	; c003  MSX IPL1
	defw 00200h	; c00b
	defb 002h	; c00d
	defw 00001h	; c00e
	defb 002h	; c010
	defw 00070h,005a0h	; c011
	defb 0f9h	; c015
	defw 00003h,00009h,00002h,00000h	; c016

; ======================================================================
; CODIGO 0xc01e..0xc022  (4 bytes)
; ======================================================================


arranca:		; La ROM del disco lo carga en 0xC000 y lo llama dos veces; la segunda, con acarreo
	ret nc			;c01e   ; la primera vez no hace nada
	jp 04022h		;c01f   ; al BASIC del disco, que busca AUTOEXEC.BAS. Este disco no lleva MSX-DOS

; ----------------------------------------------------------------------
; DATOS relleno: A FF
;   0xc022..0xc080  (94 bytes)
DATA_relleno:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c022  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c042  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c062  ..............................

; ----------------------------------------------------------------------
; DATOS resto_pc: Un trozo de un programa de PC: es codigo de Intel 8086, no
;   de Z80. Lo que habia en la memoria al formatear el disco
;   0xc080..0xc200  (384 bytes)
DATA_resto_pc:
	defb 03dh,0feh,000h,07dh,005h,0ffh,046h,006h,0ebh,0efh,0a1h,0bah,01eh,02bh,006h,0b6h	; c080  =..}..F......+..
	defb 01eh,08bh,05eh,006h,02bh,05eh,004h,003h,0c3h,03dh,010h,004h,076h,00fh,033h,0c0h	; c090  ..^.+^...=..v.3.
	defb 050h,0e8h,098h,093h,08bh,0e5h,033h,0c0h,083h,0c4h,00ch,05dh,0c3h,08bh,046h,004h	; c0a0  P.....3....]..F.
	defb 02bh,006h,0bah,01eh,050h,0ffh,036h,0bah,01eh,0ffh,076h,010h,089h,046h,009h,0e8h	; c0b0  +...P.6...v..F..
	defb 04ah,065h,08bh,0e5h,08bh,046h,004h,08bh,01eh,0b4h,01eh,02bh,0d8h,053h,050h,0ffh	; c0c0  Je...F.....+.SP.
	defb 036h,0bah,01eh,0e8h,04ah,070h,08bh,0e5h,08bh,046h,009h,029h,006h,0b4h,01eh,08ah	; c0d0  6...Jp...F.)....
	defb 05eh,008h,030h,0ffh,081h,0fbh,0fdh,000h,075h,019h,089h,046h,000h,040h,08bh,05eh	; c0e0  ^.0.....u..F.@.^
	defb 000h,08bh,04eh,010h,003h,0d9h,0c6h,007h,0ffh,08bh,0f1h,003h,0f0h,0c6h,004h,000h	; c0f0  ..N.............
	defb 089h,046h,009h,0e8h,00dh,0c8h,0e8h,04eh,074h,0a3h,0bch,01eh,0e8h,005h,074h,0c6h	; c100  .F.....Nt.....t.
	defb 006h,0deh,01eh,001h,0e8h,0a6h,068h,0e8h,008h,09ch,0e8h,091h,073h,0b8h,004h,000h	; c110  ......h.....s...
	defb 050h,0e8h,092h,02fh,08bh,0e5h,08bh,046h,009h,083h,0c4h,00ch,05dh,0c3h,055h,083h	; c120  P../...F....].U.
	defb 0ech,008h,08bh,0ech,0a1h,0b8h,01eh,08bh,01eh,0b4h,01eh,02bh,0d8h,043h,048h,02bh	; c130  ...........+.CH+
	defb 006h,0bch,01eh,03dh,000h,000h,089h,046h,006h,089h,05eh,004h,076h,041h,050h,0ffh	; c140  ...=...F..^.vAP.
	defb 036h,0bch,01eh,0bbh,000h,068h,053h,0e8h,0a1h,065h,08bh,0e5h,0c7h,006h,0b4h,018h	; c150  6....hS..e......
	defb 002h,000h,0a1h,0b8h,01eh,048h,0ffh,076h,004h,050h,0ffh,036h,0bch,01eh,0e8h,0afh	; c160  .....H.v.P.6....
	defb 06fh,08bh,0e5h,08bh,046h,006h,029h,006h,0b8h,01eh,029h,006h,0b4h,01eh,0c6h,006h	; c170  o...F.)...).....
	defb 0deh,01eh,001h,0e8h,028h,073h,0b8h,004h,000h,050h,0e8h,029h,02fh,08bh,0e5h,083h	; c180  ....(s...P.)/...
	defb 0c4h,008h,05dh,0c3h,055h,083h,0ech,006h,08bh,0ech,0a1h,0bch,01eh,02bh,006h,0b6h	; c190  ..].U........+..
	defb 01eh,089h,046h,004h,075h,005h,083h,0c4h,006h,05dh,0c3h,0ffh,076h,004h,0ffh,036h	; c1a0  ..F.u....]..v..6
	defb 0b6h,01eh,0b8h,000h,068h,050h,0e8h,042h,065h,08bh,0e5h,0c7h,006h,0b4h,018h,002h	; c1b0  ....hP.Be.......
	defb 000h,0a1h,0beh,01eh,03bh,006h,0b6h,01eh,076h,005h,0e8h,042h,0cdh,0ebh,0f2h,0a1h	; c1c0  ....;...v..B....
	defb 0bch,01eh,08bh,01eh,0b6h,01eh,033h,0c9h,089h,046h,002h,089h,00eh,0c8h,01eh,089h	; c1d0  ......3..F......
	defb 00eh,0c6h,01eh,089h,00eh,0c4h,01eh,089h,01eh,0bch,01eh,089h,01eh,0bah,01eh,0e8h	; c1e0  ................
	defb 0bch,072h,0ffh,076h,002h,0e8h,019h,0fdh,08bh,0e5h,0b8h,004h,000h,050h,0e8h,0b5h	; c1f0  .r.v.........P..
