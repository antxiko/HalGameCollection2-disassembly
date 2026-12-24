; ==========================================================================
; Hal Game Collection Vol. 2 - HAL Laboratory (1990) - MSX2 - disco de 720 KB - title
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x09ff9


; ----------------------------------------------------------------------
; DATOS cabecera: Lo que lee BLOAD: FE, desde A000, hasta C979 y se ejecuta en
;   A000. El fichero acaba en C809: los 368 bytes que faltan son las variables
;   de la musica
;   0x9ff9..0xa000  (7 bytes)
DATA_cabecera:
	defb 0feh	; 9ff9
	defw 0a000h,0c979h,0a000h	; 9ffa  -> principio 0xc979 principio

; ======================================================================
; CODIGO 0xa000..0xa040  (64 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL TITULO Y EL MENU =====
; AUTOEXEC.BAS lo carga en A000 y lo llama con USR0. Devuelve un entero de 1 a 4: lo elegido. SCREEN 2, con todo escrito en casillas propias.
; La memoria: C4F7, un cuadro ha pasado; C4FC, que teclas cuentan solo al pulsarlas; C4FD-C500, lo pulsado la vez anterior; C501, FF si no hay FM; C503, el parpadeo; C506 y C507, columna y fila; C809-C979, la musica.
; ----------------------------------------------------------------------
principio:		; Lo que ejecuta USR0
	di			;a000   ; sin interrupciones
	xor a			;a001   ; todo a cero
	ld (0c505h),a		;a002   ; no se usa
	ld (0c4fah),a		;a005   ; pasar sola a la siguiente
	ld (0c504h),a		;a008   ; parpadea?
	dec a			;a00b   ; FF: todas las teclas cuentan solo al pulsarlas
	call prepara_mandos		;a00c   ; prepara mandos
	ld a,0ffh		;a00f   ; FF: no hay FM, solo el PSG
	ld (0c501h),a		;a011   ; FF: sin FM
	call pon_registros		;a014   ; SCREEN 2
	ld a,002h		;a017   ; SCRMOD: SCREEN 2, para la BIOS
	ld (0fcafh),a		;a019   ; SCRMOD
	ld hl,(0fd9ah)		;a01c   ; lo que habia en H.KEYI, guardado
	ld (0a040h),hl		;a01f
	ld hl,(0fd9ch)		;a022   ; H.KEYI, los otros dos
	ld (0a042h),hl		;a025
	ld hl,0c3f1h		;a028   ; estos cuatro bytes, F1 C3 97 B7, son codigo: `pop af` y `jp B797`
	ld (0fd9ah),hl		;a02b   ; H.KEYI
	ld hl,0b797h		;a02e
	ld (0fd9ch),hl		;a031   ; H.KEYI, los otros dos
	call musica_pon		;a034   ; limpia la memoria y se pone en H.TIMI
	ei			;a037   ; ya puede
	ld a,0ffh		;a038   ; FF: la musica, callada
	call toca		;a03a   ; la orden A, para la interrupcion
	jp titulo		;a03d   ; titulo

; ----------------------------------------------------------------------
; DATOS keyi_de_antes: Los cuatro primeros bytes de H.KEYI
;   0xa040..0xa044  (4 bytes)
DATA_keyi_de_antes:
	defw 00000h,00000h	; a040

; ======================================================================
; CODIGO 0xa044..0xa08e  (74 bytes)
; ======================================================================


pantalla_si:		; R#1: enciende la pantalla, con interrupciones
	ld a,062h		;a044
	ld (0f3e0h),a		;a046   ; la copia de R#1
	jr espera_cuadro		;a049
pantalla_no:		; R#1: la apaga
	ld a,022h		;a04b
	ld (0f3e0h),a		;a04d   ; la copia de R#1
espera_cuadro:		; Espera a que la interrupcion escriba R#1
	ld a,001h		;a050   ; la interrupcion lo pondra a cero
	ld (0c4f7h),a		;a052   ; 1, hasta que pasa un cuadro
espera_cuadro_a055:
	ld a,(0c4f7h)		;a055   ; 1, hasta que pasa un cuadro
	or a			;a058   ; cero?
	jr nz,espera_cuadro_a055		;a059
	ret			;a05b
pon_borde:		; No se usa: R#7, con el valor pegado detras del call
	ex (sp),hl			;a05c   ; el valor va detras del call
	push af			;a05d
	ld a,(hl)			;a05e
	inc hl			;a05f
	out (099h),a		;a060   ; al chip de video
	ld a,087h		;a062   ; R#7
	out (099h),a		;a064   ; al chip de video
	pop af			;a066
	ex (sp),hl			;a067
	ret			;a068
esconde_sprites:		; Los 32 sprites, a la fila 200
	di			;a069   ; sin interrupciones
	ld hl,01c00h		;a06a
	call pon_direccion		;a06d   ; la direccion de escribir de la VRAM
	ld b,020h		;a070   ; 32 veces
esconde_sprites_a072:
	ld a,0c8h		;a072   ; 200: por debajo de lo que se ve
	out (098h),a		;a074   ; a la VRAM
	out (098h),a		;a076   ; a la VRAM
	out (098h),a		;a078   ; a la VRAM
	out (098h),a		;a07a   ; a la VRAM
	djnz esconde_sprites_a072		;a07c
	ei			;a07e   ; ya puede
	ret			;a07f
pon_registros:		; SCREEN 2: los ocho primeros registros
	ld a,022h		;a080
	ld (0f3e0h),a		;a082   ; la copia de R#1
	ld hl,0a097h		;a085   ; los ocho valores
	ld bc,00800h		;a088
pon_registros_a08b:
	push bc			;a08b
	ld b,(hl)			;a08c
	rst 30h			;a08d   ; CALLF: la BIOS, en su ranura

; ----------------------------------------------------------------------
; DATOS callf_wrtvdp: Detras del rst 30: la ranura 0 y WRTVDP
;   0xa08e..0xa091  (3 bytes)
DATA_callf_wrtvdp:
	defb 000h	; a08e
	defw 00047h	; a08f

; ======================================================================
; CODIGO 0xa091..0xa097  (6 bytes)
; ======================================================================


	pop bc			;a091
	inc hl			;a092
	inc c			;a093   ; el registro siguiente
	djnz $-9		;a094
	ret			;a096

; ----------------------------------------------------------------------
; DATOS t_registros: R#0 a R#7: 02 22 06 FF 03 38 07 04. Dibujos en 0000,
;   colores en 2000, casillas en 1800, sprites en 1C00 y 3800, borde azul
;   0xa097..0xa09f  (8 bytes)
DATA_t_registros:
	defb 002h,022h,006h,0ffh,003h,038h,007h,004h	; a097  ."...8..

; ======================================================================
; CODIGO 0xa09f..0xa1de  (319 bytes)
; ======================================================================


borra_casillas:		; La pantalla, llena de la casilla FF, que esta vacia
	ld hl,01800h		;a09f
	ld a,0ffh		;a0a2
	ld bc,00300h		;a0a4
	call llena		;a0a7   ; BC veces el byte A desde la VRAM HL
	ret			;a0aa
a_vram:		; BC bytes desde DE a la VRAM HL
	push bc			;a0ab   ; guarda los registros
	push de			;a0ac
	di			;a0ad   ; sin interrupciones
	call pon_direccion		;a0ae   ; la direccion de escribir de la VRAM
a_vram_a0b1:
	ld a,(de)			;a0b1
	inc de			;a0b2
	call un_byte		;a0b3   ; un byte
	dec bc			;a0b6   ; uno menos
	ld a,c			;a0b7   ; hasta que BC sea cero
	or b			;a0b8
	jr nz,a_vram_a0b1		;a0b9
	ei			;a0bb   ; ya puede
	pop de			;a0bc   ; y los devuelve como estaban
	pop bc			;a0bd
	ret			;a0be
un_byte:
	out (098h),a		;a0bf   ; a la VRAM
	ret			;a0c1
en_sitio:		; Columna y fila, pegadas detras del call
	ex (sp),hl			;a0c2   ; HL = lo que hay detras del call
	push de			;a0c3
	ld e,(hl)			;a0c4   ; una direccion
	inc hl			;a0c5
	ld d,(hl)			;a0c6
	inc hl			;a0c7
	ld (0c506h),de		;a0c8   ; la columna
	pop de			;a0cc
	ex (sp),hl			;a0cd
	ret			;a0ce
casilla:		; La casilla A en la VRAM HL
	di			;a0cf   ; sin interrupciones
	push af			;a0d0
	call pon_direccion		;a0d1   ; la direccion de escribir de la VRAM
	ex (sp),hl			;a0d4   ; una pausa para el chip de video
	ex (sp),hl			;a0d5
	pop af			;a0d6
	out (098h),a		;a0d7   ; a la VRAM
	ei			;a0d9   ; ya puede
	ret			;a0da
llena:		; BC veces el byte A desde la VRAM HL
	push af			;a0db   ; guarda los registros
	push bc			;a0dc
	push de			;a0dd
	push hl			;a0de
	di			;a0df   ; sin interrupciones
	push af			;a0e0
	call pon_direccion		;a0e1   ; la direccion de escribir de la VRAM
	pop af			;a0e4
llena_a0e5:
	out (098h),a		;a0e5   ; a la VRAM
	dec c			;a0e7
	jr nz,llena_a0e5		;a0e8
	djnz llena_a0e5		;a0ea
	ei			;a0ec   ; ya puede
	pop hl			;a0ed   ; y los devuelve como estaban
	pop de			;a0ee
	pop bc			;a0ef
	pop af			;a0f0
	ret			;a0f1
pon_direccion:		; La direccion de escribir de la VRAM
	xor a			;a0f2
	out (099h),a		;a0f3   ; al chip de video
	ld a,08eh		;a0f5   ; R#14: los 16 primeros KB
	out (099h),a		;a0f7   ; al chip de video
	ld a,l			;a0f9
	out (099h),a		;a0fa   ; al chip de video
	ld a,h			;a0fc
	and 03fh		;a0fd   ; y el bit de escribir
	or 040h		;a0ff
	out (099h),a		;a101   ; al chip de video
	ret			;a103
por_64:		; No se usa: HL por 64
	add hl,hl			;a104   ; por 64
por_32:		; HL por 32
	add hl,hl			;a105
	add hl,hl			;a106
	add hl,hl			;a107
	add hl,hl			;a108
	add hl,hl			;a109
	ret			;a10a
mandos:		; El teclado o el mando 1. Bit 0, izquierda; 1, arriba; 2, derecha; 3, abajo; 4, espacio o boton
	push bc			;a10b
	call teclado		;a10c   ; el teclado
	ld b,a			;a10f
	call mando_1		;a110   ; y el mando
	or b			;a113
	pop bc			;a114
	ret			;a115

; ----------------------------------------------------------------------
; ===== EL TITULO =====
; ----------------------------------------------------------------------
titulo:
	ld hl,00000h		;a116
	xor a			;a119
	ld bc,01800h		;a11a
	call llena		;a11d   ; BC veces el byte A desde la VRAM HL
	ld de,0a517h		;a120   ; los dibujos
	ld bc,00520h		;a123
	ld hl,00000h		;a126
	call a_vram		;a129   ; BC bytes desde DE a la VRAM HL
	ld de,0aa37h		;a12c   ; y sus colores
	ld bc,00520h		;a12f
	ld hl,02000h		;a132
	call a_vram		;a135   ; BC bytes desde DE a la VRAM HL
	ld de,0a517h		;a138   ; lo mismo en el segundo tercio de la pantalla
	ld bc,00520h		;a13b
	ld hl,00800h		;a13e
	call a_vram		;a141   ; BC bytes desde DE a la VRAM HL
	ld de,0aa37h		;a144   ; y sus colores
	ld bc,00520h		;a147
	ld hl,02800h		;a14a
	call a_vram		;a14d   ; BC bytes desde DE a la VRAM HL
	ld de,0a517h		;a150   ; y en el tercero
	ld bc,00520h		;a153
	ld hl,01000h		;a156
	call a_vram		;a159   ; BC bytes desde DE a la VRAM HL
	ld de,0aa37h		;a15c   ; y sus colores
	ld bc,00520h		;a15f
	ld hl,03000h		;a162
	call a_vram		;a165   ; BC bytes desde DE a la VRAM HL
	ld a,040h		;a168   ; azul sobre azul, las casillas 84 a A3 en los dos primeros tercios: ahi no se usa ninguna, y no se nota
	ld hl,02420h		;a16a
	ld bc,00100h		;a16d
	call llena		;a170   ; BC veces el byte A desde la VRAM HL
	ld hl,02c20h		;a173
	call llena		;a176   ; BC veces el byte A desde la VRAM HL
	ld de,0af57h		;a179   ; la pantalla del titulo
	ld bc,00300h		;a17c
	ld hl,01800h		;a17f
	call a_vram		;a182   ; BC bytes desde DE a la VRAM HL
	call esconde_sprites		;a185   ; los 32 sprites, a la fila 200
	ld a,001h		;a188   ; a parpadear
	ld (0c503h),a		;a18a   ; la cuenta del parpadeo
	ld (0c504h),a		;a18d   ; parpadea?
	call pantalla_si		;a190   ; pantalla si
titulo_espera:		; Hasta que se pulsa espacio o el boton
	call mandos		;a193   ; el teclado o el mando 1
	bit 4,a		;a196   ; espacio o boton
	jr z,titulo_espera		;a198
	call pantalla_no		;a19a   ; pantalla no
	call esconde_sprites		;a19d   ; los 32 sprites, a la fila 200

; ----------------------------------------------------------------------
; ===== EL MENU =====
; ----------------------------------------------------------------------
	ld de,0b257h		;a1a0   ; las casillas del menu, en los tres tercios
	ld bc,00540h		;a1a3
	ld hl,00000h		;a1a6
	call a_vram		;a1a9   ; BC bytes desde DE a la VRAM HL
	ld de,0b257h		;a1ac   ; las letras del menu
	ld bc,00540h		;a1af
	ld hl,00800h		;a1b2
	call a_vram		;a1b5   ; BC bytes desde DE a la VRAM HL
	ld de,0b257h		;a1b8   ; las letras del menu
	ld bc,00540h		;a1bb
	ld hl,01000h		;a1be
	call a_vram		;a1c1   ; BC bytes desde DE a la VRAM HL
	di			;a1c4   ; sin interrupciones
	ld hl,02000h		;a1c5   ; y todo en blanco
	ld a,0f0h		;a1c8
	ld bc,01800h		;a1ca
	call llena		;a1cd   ; BC veces el byte A desde la VRAM HL
	ei			;a1d0   ; ya puede
	xor a			;a1d1   ; sin parpadeo
	ld (0c504h),a		;a1d2   ; parpadea?
	call borra_casillas		;a1d5   ; la pantalla, llena de la casilla FF, que esta vacia
	call pantalla_si		;a1d8   ; pantalla si
	call en_sitio		;a1db   ; columna 5, fila 1

; ----------------------------------------------------------------------
; DATOS en_1: Columna 5, fila 1
;   0xa1de..0xa1e0  (2 bytes)
DATA_en_1:
	defb 005h,001h	; a1de

; ======================================================================
; CODIGO 0xa1e0..0xa1e3  (3 bytes)
; ======================================================================


	call texto		;a1e0   ; lo que hay detras del call, hasta FF

; ----------------------------------------------------------------------
; DATOS texto_1: "SELECT GAME"
;   0xa1e3..0xa1ef  (12 bytes)
DATA_texto_1:
	defb 024h,017h,01eh,017h,025h,026h,03fh,027h,01fh,028h,017h,0ffh	; a1e3  $...%&?'.(..

; ======================================================================
; CODIGO 0xa1ef..0xa1f2  (3 bytes)
; ======================================================================


	call en_sitio		;a1ef   ; columna y fila, pegadas detras del call

; ----------------------------------------------------------------------
; DATOS en_2: Columna 8, fila 5
;   0xa1f2..0xa1f4  (2 bytes)
DATA_en_2:
	defb 008h,005h	; a1f2

; ======================================================================
; CODIGO 0xa1f4..0xa1f7  (3 bytes)
; ======================================================================


	call texto		;a1f4   ; lo que hay detras del call, hasta FF

; ----------------------------------------------------------------------
; DATOS texto_2: "ホール・イン・ワン"
;   0xa1f7..0xa201  (10 bytes)
DATA_texto_2:
	defb 000h,001h,002h,003h,004h,005h,003h,006h,005h,0ffh	; a1f7  ..........

; ======================================================================
; CODIGO 0xa201..0xa204  (3 bytes)
; ======================================================================


	call en_sitio		;a201   ; columna y fila, pegadas detras del call

; ----------------------------------------------------------------------
; DATOS en_3: Columna 10, fila 8
;   0xa204..0xa206  (2 bytes)
DATA_en_3:
	defb 00ah,008h	; a204

; ======================================================================
; CODIGO 0xa206..0xa209  (3 bytes)
; ======================================================================


	call texto		;a206   ; lo que hay detras del call, hasta FF

; ----------------------------------------------------------------------
; DATOS texto_3: "プロフェッショナル"
;   0xa209..0xa213  (10 bytes)
DATA_texto_3:
	defb 007h,008h,009h,00ah,00bh,00ch,00dh,00eh,002h,0ffh	; a209  ..........

; ======================================================================
; CODIGO 0xa213..0xa216  (3 bytes)
; ======================================================================


	call en_sitio		;a213   ; columna y fila, pegadas detras del call

; ----------------------------------------------------------------------
; DATOS en_4: Columna 8, fila 12
;   0xa216..0xa218  (2 bytes)
DATA_en_4:
	defb 008h,00ch	; a216

; ======================================================================
; CODIGO 0xa218..0xa21b  (3 bytes)
; ======================================================================


	call texto		;a218   ; lo que hay detras del call, hasta FF

; ----------------------------------------------------------------------
; DATOS texto_4: "スーパービリヤード"
;   0xa21b..0xa225  (10 bytes)
DATA_texto_4:
	defb 00fh,001h,010h,001h,011h,012h,013h,001h,014h,0ffh	; a21b  ..........

; ======================================================================
; CODIGO 0xa225..0xa228  (3 bytes)
; ======================================================================


	call en_sitio		;a225   ; columna y fila, pegadas detras del call

; ----------------------------------------------------------------------
; DATOS en_5: Columna 8, fila 16
;   0xa228..0xa22a  (2 bytes)
DATA_en_5:
	defb 008h,010h	; a228

; ======================================================================
; CODIGO 0xa22a..0xa22d  (3 bytes)
; ======================================================================


	call texto		;a22a   ; lo que hay detras del call, hasta FF

; ----------------------------------------------------------------------
; DATOS texto_5: "ローラーボール"
;   0xa22d..0xa235  (8 bytes)
DATA_texto_5:
	defb 008h,001h,015h,001h,016h,001h,002h,0ffh	; a22d  ........

; ======================================================================
; CODIGO 0xa235..0xa238  (3 bytes)
; ======================================================================


	call en_sitio		;a235   ; columna y fila, pegadas detras del call

; ----------------------------------------------------------------------
; DATOS en_6: Columna 8, fila 20
;   0xa238..0xa23a  (2 bytes)
DATA_en_6:
	defb 008h,014h	; a238

; ======================================================================
; CODIGO 0xa23a..0xa23d  (3 bytes)
; ======================================================================


	call texto		;a23a   ; lo que hay detras del call, hasta FF

; ----------------------------------------------------------------------
; DATOS texto_6: "EDDY II"
;   0xa23d..0xa244  (7 bytes)
DATA_texto_6:
	defb 017h,018h,018h,019h,03fh,01ah,0ffh	; a23d

; ======================================================================
; CODIGO 0xa244..0xa247  (3 bytes)
; ======================================================================


	call en_sitio		;a244   ; columna y fila, pegadas detras del call

; ----------------------------------------------------------------------
; DATOS en_7: Columna 5, fila 5: donde empieza la mano
;   0xa247..0xa249  (2 bytes)
DATA_en_7:
	defb 005h,005h	; a247

; ======================================================================
; CODIGO 0xa249..0xa25b  (18 bytes)
; ======================================================================


	call elige		;a249   ; a elegir
	push af			;a24c
	ld a,0ffh		;a24d   ; callada
	call toca		;a24f   ; la orden A, para la interrupcion
	call pantalla_no		;a252   ; pantalla no
	call borra_casillas		;a255   ; la pantalla, llena de la casilla FF, que esta vacia
	call en_sitio		;a258   ; columna y fila, pegadas detras del call

; ----------------------------------------------------------------------
; DATOS en_8: Columna 4, fila 10
;   0xa25b..0xa25d  (2 bytes)
DATA_en_8:
	defb 004h,00ah	; a25b

; ======================================================================
; CODIGO 0xa25d..0xa260  (3 bytes)
; ======================================================================


	call texto		;a25d   ; lo que hay detras del call, hasta FF

; ----------------------------------------------------------------------
; DATOS texto_7: "NOW LOADING!": lo que se ve mientras carga
;   0xa260..0xa26d  (13 bytes)
DATA_texto_7:
	defb 01bh,01ch,01dh,03fh,01eh,01ch,01fh,018h,020h,021h,022h,023h,0ffh	; a260  ...?.... !"#.

; ======================================================================
; CODIGO 0xa26d..0xa388  (283 bytes)
; ======================================================================


	call pantalla_si		;a26d   ; pantalla si
	di			;a270   ; sin interrupciones
	call musica_quita		;a271   ; fuera la musica de la interrupcion
	ld hl,(0a040h)		;a274   ; H.KEYI, como estaba
	ld (0fd9ah),hl		;a277   ; H.KEYI
	ld hl,(0a042h)		;a27a
	ld (0fd9ch),hl		;a27d   ; H.KEYI, los otros dos
	ei			;a280   ; ya puede
	pop af			;a281
	inc a			;a282   ; de 1 a 4
	ld hl,0f663h		;a283   ; VALTYP: lo que devuelve USR es un entero
	ld (hl),002h		;a286
	ld h,000h		;a288   ; en dieciseis bits
	ld l,a			;a28a
	ld (0f7f8h),hl		;a28b   ; DAC+2: el numero
	ret			;a28e
prepara_mandos:		; A: que teclas cuentan solo al pulsarlas
	push af			;a28f   ; guarda los registros
	push bc			;a290
	push de			;a291
	push hl			;a292
	ld (0c4fch),a		;a293   ; las teclas que cuentan solo al pulsarlas
	xor a			;a296
	ld (0f3dbh),a		;a297   ; CLIKSW: sin el ruido de las teclas
	ld hl,0c4fdh		;a29a   ; nada pulsado antes
	ld b,004h		;a29d   ; 4 veces
prepara_mandos_a29f:
	ld (hl),a			;a29f
	inc hl			;a2a0
	djnz prepara_mandos_a29f		;a2a1
	pop hl			;a2a3   ; y los devuelve como estaban
	pop de			;a2a4
	pop bc			;a2a5
	pop af			;a2a6
	ret			;a2a7

; ----------------------------------------------------------------------
; ===== LOS MANDOS =====
; ----------------------------------------------------------------------
mando_1:		; La palanca y los dos botones del mando 1
	push bc			;a2a8   ; guarda los registros
	push de			;a2a9
	push hl			;a2aa
	ld a,001h		;a2ab
	call palanca		;a2ad   ; la palanca, en ocho direcciones
	call direccion_en_bits		;a2b0   ; en bits
	ld d,a			;a2b3
	ld a,001h		;a2b4
	call boton		;a2b6   ; el boton A
	inc a			;a2b9
	jr nz,mando_1_a2be		;a2ba   ; el primer boton
	set 4,d		;a2bc
mando_1_a2be:
	ld a,003h		;a2be
	call boton		;a2c0   ; el boton A
	inc a			;a2c3
	jr nz,mando_1_a2c8		;a2c4   ; el segundo
	set 5,d		;a2c6
mando_1_a2c8:
	ld a,d			;a2c8
	ld hl,0c4fdh		;a2c9   ; lo que habia pulsado en el mando 1
	call solo_al_pulsar		;a2cc   ; las teclas de la mascara, solo la vez que se pulsan
	pop hl			;a2cf   ; y los devuelve como estaban
	pop de			;a2d0
	pop bc			;a2d1
	ret			;a2d2
mando_2:		; No se usa: el mando 2
	push bc			;a2d3   ; guarda los registros
	push de			;a2d4
	push hl			;a2d5
	ld a,002h		;a2d6
	call palanca		;a2d8   ; la palanca
	call direccion_en_bits		;a2db   ; en bits
	ld d,a			;a2de
	ld a,002h		;a2df
	call boton		;a2e1   ; el boton A
	inc a			;a2e4
	jr nz,mando_2_a2e9		;a2e5   ; el primer boton
	set 4,d		;a2e7
mando_2_a2e9:
	ld a,004h		;a2e9
	call boton		;a2eb   ; el boton A
	inc a			;a2ee
	jr nz,mando_2_a2f3		;a2ef   ; el segundo
	set 5,d		;a2f1
mando_2_a2f3:
	ld a,d			;a2f3
	ld hl,0c4feh		;a2f4   ; lo que habia pulsado en el mando 2
	call solo_al_pulsar		;a2f7   ; las teclas de la mascara, solo la vez que se pulsan
	pop hl			;a2fa   ; y los devuelve como estaban
	pop de			;a2fb
	pop bc			;a2fc
	ret			;a2fd
teclado:		; Los cursores, espacio, SHIFT y ESC
	push bc			;a2fe   ; guarda los registros
	push de			;a2ff
	push hl			;a300
	ld a,000h		;a301
	call palanca		;a303   ; los cursores
	call direccion_en_bits		;a306   ; en bits
	ld d,a			;a309
	ld a,008h		;a30a   ; la fila 8 del teclado
	call fila_teclado		;a30c   ; la fila A del teclado
	bit 0,a		;a30f   ; espacio
	jr nz,teclado_a315		;a311
	set 4,d		;a313
teclado_a315:
	ld a,006h		;a315   ; la fila 6
	call fila_teclado		;a317   ; la fila A del teclado
	bit 0,a		;a31a   ; SHIFT
	jr nz,teclado_a320		;a31c
	set 5,d		;a31e
teclado_a320:
	ld a,007h		;a320   ; la fila 7
	call fila_teclado		;a322   ; la fila A del teclado
	bit 2,a		;a325   ; ESC
	jr nz,teclado_a32b		;a327
	set 6,d		;a329
teclado_a32b:
	ld a,d			;a32b
	ld hl,0c4ffh		;a32c   ; lo que habia pulsado en el teclado
	call solo_al_pulsar		;a32f   ; las teclas de la mascara, solo la vez que se pulsan
	pop hl			;a332   ; y los devuelve como estaban
	pop de			;a333
	pop bc			;a334
	ret			;a335
teclado_2:		; No se usa: un segundo jugador con F, T, G y V, y X y Z de botones
	push bc			;a336   ; guarda los registros
	push de			;a337
	push hl			;a338
	ld d,000h		;a339
	ld a,003h		;a33b   ; la fila 3 del teclado
	call fila_teclado		;a33d   ; la fila A del teclado
	bit 3,a		;a340   ; F, izquierda
	jr nz,teclado_2_a346		;a342
	set 0,d		;a344
teclado_2_a346:
	bit 4,a		;a346   ; G, derecha
	jr nz,teclado_2_a34c		;a348
	set 2,d		;a34a
teclado_2_a34c:
	ld a,005h		;a34c   ; la fila 5
	call fila_teclado		;a34e   ; la fila A del teclado
	bit 1,a		;a351   ; T, arriba
	jr nz,teclado_2_a357		;a353
	set 1,d		;a355
teclado_2_a357:
	bit 3,a		;a357   ; V, abajo
	jr nz,teclado_2_a35d		;a359
	set 3,d		;a35b
teclado_2_a35d:
	bit 5,a		;a35d   ; X, el primer boton
	jr nz,teclado_2_a363		;a35f
	set 4,d		;a361
teclado_2_a363:
	bit 7,a		;a363   ; Z, el segundo
	jr nz,teclado_2_a369		;a365
	set 5,d		;a367
teclado_2_a369:
	ld a,007h		;a369   ; la fila 7
	call fila_teclado		;a36b   ; la fila A del teclado
	bit 2,a		;a36e   ; ESC
	jr nz,teclado_2_a374		;a370
	set 6,d		;a372
teclado_2_a374:
	ld a,d			;a374
	ld hl,0c500h		;a375   ; lo que habia pulsado en el segundo teclado
	call solo_al_pulsar		;a378   ; las teclas de la mascara, solo la vez que se pulsan
	pop hl			;a37b   ; y los devuelve como estaban
	pop de			;a37c
	pop bc			;a37d
	ret			;a37e
direccion_en_bits:		; La direccion A (0 a 8) en cuatro bits
	ld h,000h		;a37f   ; en dieciseis bits
	ld l,a			;a381
	ld de,0a388h		;a382   ; por direccion
	add hl,de			;a385   ; su sitio en la tabla
	ld a,(hl)			;a386
	ret			;a387

; ----------------------------------------------------------------------
; DATOS t_direcciones: Por direccion: izquierda 1, arriba 2, derecha 4, abajo
;   8
;   0xa388..0xa391  (9 bytes)
DATA_t_direcciones:
	defb 000h,002h,006h,004h,00ch,008h,009h,001h,003h	; a388  .........

; ======================================================================
; CODIGO 0xa391..0xa418  (135 bytes)
; ======================================================================


solo_al_pulsar:		; Las teclas de la mascara, solo la vez que se pulsan
	ld b,a			;a391
	xor (hl)			;a392   ; lo que ha cambiado y esta pulsado
	and b			;a393
	ld (hl),b			;a394   ; para la vez siguiente
	ld hl,0c4fch		;a395   ; la mascara
	and (hl)			;a398
	ld c,a			;a399   ; las otras, siempre
	ld a,(hl)			;a39a
	cpl			;a39b   ; al reves
	and b			;a39c
	or c			;a39d
	ret			;a39e
fila_teclado:		; La fila A del teclado
	di			;a39f   ; sin interrupciones
	ld c,a			;a3a0
	in a,(0aah)		;a3a1
	and 0f0h		;a3a3
	add a,c			;a3a5
	out (0aah),a		;a3a6
	in a,(0a9h)		;a3a8
	ret			;a3aa
boton:		; El boton A: 0, espacio; 1 a 4, los de los mandos. FF, pulsado
	dec a			;a3ab
	jp p,boton_mando		;a3ac   ; boton mando
	call fila_8		;a3af   ; los cursores y el espacio
	and 001h		;a3b2
	jr boton_fin		;a3b4
boton_mando:
	push af			;a3b6
	and 001h		;a3b7
	call lee_mando		;a3b9   ; el estado del mando
	pop bc			;a3bc
	dec b			;a3bd
	dec b			;a3be
	ld b,010h		;a3bf   ; el primer boton
	jp m,boton_y		;a3c1   ; boton y
	ld b,020h		;a3c4   ; el segundo
boton_y:
	and b			;a3c6
boton_fin:
	sub 001h		;a3c7
	sbc a,a			;a3c9   ; cero: pulsado, FF
	ret			;a3ca
palanca:		; La direccion: A = 0, los cursores; 1 y 2, los mandos
	dec a			;a3cb
	jp p,palanca_mando		;a3cc   ; palanca mando
	call fila_8		;a3cf   ; los cursores y el espacio
	rrca			;a3d2
	rrca			;a3d3
	rrca			;a3d4
	rrca			;a3d5
	ld hl,0a428h		;a3d6   ; de los cursores a la direccion
	jr palanca_tabla		;a3d9
palanca_mando:
	call lee_mando		;a3db   ; el mando A
	ld hl,0a418h		;a3de   ; del mando a la direccion, de 0 a 8
palanca_tabla:
	and 00fh		;a3e1
	ld e,a			;a3e3
	ld d,000h		;a3e4   ; en dieciseis bits
	add hl,de			;a3e6   ; su sitio en la tabla
	ld a,(hl)			;a3e7
	ret			;a3e8
lee_mando:		; El mando A (0 o 1), por el PSG
	di			;a3e9   ; sin interrupciones
	ld b,a			;a3ea
	ld a,00fh		;a3eb   ; el registro 15 elige cual
	call psg_lee		;a3ed   ; lee el registro A
	dec b			;a3f0
	jr z,lee_mando_2		;a3f1
	and 0afh		;a3f3
	or 003h		;a3f5
	jr lee_mando_ya		;a3f7
lee_mando_2:
	and 0dfh		;a3f9
	or 04ch		;a3fb
lee_mando_ya:
	out (0a1h),a		;a3fd   ; y su valor
	call psg_14		;a3ff   ; lee el registro 14
	ei			;a402   ; ya puede
	ret			;a403
fila_8:		; Los cursores y el espacio
	di			;a404   ; sin interrupciones
	in a,(0aah)		;a405
	and 0f0h		;a407
	add a,008h		;a409
	out (0aah),a		;a40b
	in a,(0a9h)		;a40d
	ei			;a40f   ; ya puede
	ret			;a410
psg_14:		; Lee el registro 14
	ld a,00eh		;a411
psg_lee:		; Lee el registro A
	out (0a0h),a		;a413   ; que registro del PSG
	in a,(0a2h)		;a415
	ret			;a417

; ----------------------------------------------------------------------
; DATOS t_palanca: Del mando a la direccion, de 0 a 8
;   0xa418..0xa428  (16 bytes)
DATA_t_palanca:
	defb 000h,005h,001h,000h,003h,004h,002h,003h,007h,006h,008h,007h,000h,005h,001h,000h	; a418  ................

; ----------------------------------------------------------------------
; DATOS t_cursores: De los cursores a la direccion
;   0xa428..0xa438  (16 bytes)
DATA_t_cursores:
	defb 000h,003h,005h,004h,001h,002h,000h,003h,007h,000h,006h,005h,008h,001h,007h,000h	; a428  ................

; ======================================================================
; CODIGO 0xa438..0xa4ab  (115 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== ESCRIBIR =====
; ----------------------------------------------------------------------
letra:		; Una letra: cuatro casillas, dos por dos, desde la 4 veces A
	push af			;a438   ; guarda los registros
	push hl			;a439
	push de			;a43a
	ld hl,(0c507h)		;a43b   ; la fila
	ld h,000h		;a43e
	call por_32		;a440   ; la fila, por 32
	ld de,(0c506h)		;a443   ; y la columna
	ld d,000h		;a447   ; en dieciseis bits
	add hl,de			;a449
	ld de,01800h		;a44a
	add hl,de			;a44d
	add a,a			;a44e   ; por cuatro: su primera casilla
	add a,a			;a44f
	call casilla		;a450   ; arriba a la izquierda
	inc hl			;a453
	inc a			;a454
	call casilla		;a455   ; arriba a la derecha
	ld de,0001fh		;a458   ; la fila de abajo
	add hl,de			;a45b
	inc a			;a45c
	call casilla		;a45d   ; la casilla A en la VRAM HL
	inc hl			;a460
	inc a			;a461
	call casilla		;a462   ; la casilla A en la VRAM HL
	ld hl,0c506h		;a465   ; dos columnas mas alla
	inc (hl)			;a468
	inc (hl)			;a469
	pop de			;a46a   ; y los devuelve como estaban
	pop hl			;a46b
	pop af			;a46c
	ret			;a46d
texto:		; Lo que hay detras del call, hasta FF
	ex (sp),hl			;a46e
	push af			;a46f
texto_sigue:
	ld a,(hl)			;a470
	inc hl			;a471
	cp 0ffh		;a472   ; el final
	jr nz,texto_letra		;a474
	pop af			;a476
	ex (sp),hl			;a477
	ret			;a478
texto_letra:
	call letra		;a479   ; una letra
	jr texto_sigue		;a47c
texto_en:		; No se usa: fila y columna, y el texto detras
	ex (sp),hl			;a47e
	push af			;a47f
	ld a,(hl)			;a480
	inc hl			;a481
	ld (0c507h),a		;a482   ; la fila
	ld a,(hl)			;a485
	inc hl			;a486
	ld (0c506h),a		;a487   ; la columna
	jr texto_sigue		;a48a
cifras:		; No se usa: igual, hasta 0 y sumando 30
	ex (sp),hl			;a48c
	push af			;a48d
cifras_sigue:
	ld a,(hl)			;a48e
	inc hl			;a48f
	or a			;a490
	jr nz,cifras_letra		;a491
	pop af			;a493
	ex (sp),hl			;a494
	ret			;a495
cifras_letra:
	add a,030h		;a496
	call letra		;a498   ; una letra
	jr cifras_sigue		;a49b
cifras_en:		; No se usa: fila y columna, y luego igual
	ex (sp),hl			;a49d
	push af			;a49e
	ld a,(hl)			;a49f
	inc hl			;a4a0
	ld (0c507h),a		;a4a1   ; la fila
	ld a,(hl)			;a4a4
	inc hl			;a4a5
	ld (0c506h),a		;a4a6   ; la columna
	jr cifras_sigue		;a4a9

; ----------------------------------------------------------------------
; DATOS t_filas: La fila de cada juego en el menu
;   0xa4ab..0xa4af  (4 bytes)
DATA_t_filas:
	defb 005h,00ch,010h,014h	; a4ab

; ======================================================================
; CODIGO 0xa4af..0xa517  (104 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== ELEGIR =====
; ----------------------------------------------------------------------
elige:		; La mano, arriba y abajo. Devuelve en A el juego, de 0 a 3
	push bc			;a4af   ; guarda los registros
	push de			;a4b0
	push hl			;a4b1
	ld de,00003h		;a4b2   ; D, el juego; E, el ultimo
	ld bc,(0c506h)		;a4b5   ; la columna
	ld a,029h		;a4b9   ; la mano
	call letra		;a4bb   ; una letra
elige_espera:
	call mandos		;a4be   ; el teclado o el mando 1
	or a			;a4c1   ; nada pulsado?
	jr z,elige_espera		;a4c2
	bit 1,a		;a4c4   ; arriba
	jr nz,elige_arriba		;a4c6
	bit 3,a		;a4c8   ; abajo
	jr nz,elige_abajo		;a4ca
	bit 4,a		;a4cc   ; espacio o boton
	jr z,elige_nada		;a4ce
	ld a,d			;a4d0
	pop hl			;a4d1   ; y los devuelve como estaban
	pop de			;a4d2
	pop bc			;a4d3
	ret			;a4d4
elige_nada:
	jr elige_espera		;a4d5
elige_arriba:
	ld a,d			;a4d7
	cp 001h		;a4d8   ; ya es el primero?
	jr c,elige_vuelve		;a4da
	ld (0c506h),bc		;a4dc   ; la columna
	ld a,080h		;a4e0   ; el pitido
	call toca		;a4e2   ; la orden A, para la interrupcion
	dec d			;a4e5   ; el de encima
	call mueve_mano		;a4e6   ; borra la mano y la pinta en la fila del juego D
elige_vuelve:
	jr elige_espera		;a4e9
elige_abajo:
	ld a,d			;a4eb
	cp e			;a4ec   ; ya es el ultimo?
	jr nc,elige_vuelve_2		;a4ed
	ld (0c506h),bc		;a4ef   ; la columna
	ld a,080h		;a4f3   ; el pitido
	call toca		;a4f5   ; la orden A, para la interrupcion
	inc d			;a4f8   ; el de debajo
	call mueve_mano		;a4f9   ; borra la mano y la pinta en la fila del juego D
elige_vuelve_2:
	jr elige_espera		;a4fc
mueve_mano:		; Borra la mano y la pinta en la fila del juego D
	ld a,03fh		;a4fe   ; un hueco encima de la mano de antes
	call letra		;a500   ; una letra
	ld hl,0a4abh		;a503   ; la fila de cada juego en el menu
	ld a,d			;a506
	add a,l			;a507
	ld l,a			;a508
	ld a,000h		;a509
	adc a,h			;a50b
	ld h,a			;a50c
	ld b,(hl)			;a50d
	ld (0c506h),bc		;a50e   ; la columna
	ld a,029h		;a512   ; la mano
	jp letra		;a514   ; una letra

; ----------------------------------------------------------------------
; DATOS dibujos_titulo: Las casillas del titulo, de la 0 a la A3
;   0xa517..0xaa37  (1312 bytes)
DATA_dibujos_titulo:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a517  ........
	defb 000h,000h,000h,073h,073h,073h,073h,073h	; a51f  ...sssss
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a527  ........
	defb 073h,073h,073h,073h,073h,073h,073h,073h	; a52f  ssssssss
	defb 000h,000h,000h,080h,080h,080h,080h,080h	; a537  ........
	defb 000h,000h,000h,01ch,01ch,01ch,01ch,01ch	; a53f  ........
	defb 080h,080h,080h,080h,080h,0ffh,0ffh,0ffh	; a547  ........
	defb 01ch,01ch,01ch,01ch,01ch,0fch,0fch,0fch	; a54f  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a557  ........
	defb 070h,070h,073h,073h,073h,073h,073h,073h	; a55f  ppssssss
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a567  ........
	defb 073h,073h,073h,073h,073h,000h,000h,000h	; a56f  sssss...
	defb 000h,000h,0ffh,0ffh,0ffh,080h,080h,080h	; a577  ........
	defb 000h,000h,0fch,0fch,0fch,01ch,01ch,01ch	; a57f  ........
	defb 080h,080h,080h,080h,080h,000h,000h,000h	; a587  ........
	defb 01ch,01ch,01ch,01ch,01ch,000h,000h,000h	; a58f  ........
	defb 000h,000h,000h,0e0h,0e0h,0e0h,0e0h,0e0h	; a597  ........
	defb 000h,000h,000h,039h,073h,073h,073h,0e7h	; a59f  ...9sss.
	defb 0e0h,0e1h,0e1h,0e1h,0e3h,0e3h,0e7h,0e7h	; a5a7  ........
	defb 0e7h,0ceh,0ceh,0ceh,09ch,09ch,03fh,03fh	; a5af  ......??
	defb 000h,000h,000h,09ch,0ceh,0ceh,0ceh,0e7h	; a5b7  ........
	defb 000h,000h,000h,007h,007h,007h,007h,007h	; a5bf  ........
	defb 0e7h,073h,073h,073h,039h,039h,0fch,0fch	; a5c7  .sss99..
	defb 007h,087h,087h,087h,0c7h,0c7h,0e7h,0e7h	; a5cf  ........
	defb 0e7h,0eeh,0eeh,0fch,0fch,0fch,0f9h,0f9h	; a5d7  ........
	defb 000h,000h,07fh,0ffh,0ffh,0e0h,0c0h,0c0h	; a5df  ........
	defb 0f3h,0f3h,0f3h,0e7h,0e7h,000h,000h,000h	; a5e7  ........
	defb 080h,080h,080h,000h,000h,000h,000h,000h	; a5ef  ........
	defb 000h,000h,0feh,0ffh,0ffh,007h,003h,003h	; a5f7  ........
	defb 0e7h,077h,077h,03fh,03fh,03fh,09fh,09fh	; a5ff  .ww???..
	defb 001h,001h,001h,000h,000h,000h,000h,000h	; a607  ........
	defb 0cfh,0cfh,0cfh,0e7h,0e7h,000h,000h,000h	; a60f  ........
	defb 000h,000h,000h,0f8h,0f8h,0f8h,038h,038h	; a617  ......88
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a61f  ........
	defb 038h,038h,038h,038h,038h,038h,038h,038h	; a627  88888888
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a62f  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a637  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a63f  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a647  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a64f  ........
	defb 038h,038h,038h,038h,038h,03fh,03fh,03fh	; a657  88888???
	defb 000h,000h,000h,000h,000h,0ffh,0ffh,0ffh	; a65f  ........
	defb 000h,000h,03fh,03fh,03fh,000h,000h,000h	; a667  ..???...
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h	; a66f  ........
	defb 000h,000h,000h,000h,000h,0fch,0fch,0fch	; a677  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a67f  ........
	defb 01ch,01ch,0fch,0fch,0fch,000h,000h,000h	; a687  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a68f  ........
	defb 000h,000h,03fh,03fh,03fh,03fh,03fh,03fh	; a697  ..??????
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a69f  ........
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; a6a7  ????????
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6af  ........
	defb 0ffh,0ffh,0ffh,0fbh,0fbh,0fbh,0fbh,0fbh	; a6b7  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0fbh	; a6bf  ........
	defb 0fbh,0fbh,0fbh,0f8h,0ffh,0ffh,03fh,03fh	; a6c7  ......??
	defb 0fch,0fbh,0fbh,01ch,0ffh,0ffh,0ffh,0ffh	; a6cf  ........
	defb 0ffh,0ffh,0ffh,0feh,0feh,0feh,01eh,0eeh	; a6d7  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,087h,07bh	; a6df  .......{
	defb 00eh,0eeh,0eeh,00eh,0ffh,0ffh,03fh,03fh	; a6e7  ......??
	defb 0fbh,0fbh,07bh,087h,0ffh,0ffh,0ffh,0ffh	; a6ef  ..{.....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c1h,0beh	; a6f7  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e8h,0e7h	; a6ff  ........
	defb 0beh,0beh,0beh,0c1h,0ffh,0ffh,03fh,03fh	; a707  ......??
	defb 0efh,0efh,0efh,0efh,0ffh,0ffh,0ffh,0ffh	; a70f  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,06fh	; a717  .......o
	defb 0ffh,0ffh,0ffh,0ffh,0fbh,0fbh,060h,0bbh	; a71f  ......`.
	defb 0f0h,0efh,0efh,0f0h,0ffh,0ffh,03fh,03fh	; a727  ......??
	defb 03bh,0bbh,0bbh,03ch,0ffh,0ffh,0ffh,0ffh	; a72f  ;..<....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,038h,0f7h	; a737  ......8.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,03dh,0dch	; a73f  ......=.
	defb 0f7h,0f7h,0b7h,078h,0ffh,0ffh,03fh,03fh	; a747  ...x..??
	defb 0ddh,0ddh,0ddh,03dh,0ffh,0ffh,0ffh,0ffh	; a74f  ...=....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,01dh,0edh	; a757  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0dfh,0dfh	; a75f  ........
	defb 0feh,0feh,0ffh,0ffh,0fch,0ffh,03fh,03fh	; a767  ......??
	defb 0bfh,0bfh,07fh,07fh,0ffh,0ffh,0ffh,0ffh	; a76f  ........
	defb 000h,018h,018h,018h,01fh,03fh,030h,070h	; a777  .....?0p
	defb 036h,03fh,01bh,01bh,0fch,0fch,060h,060h	; a77f  6?....``
	defb 0e0h,0c0h,000h,000h,001h,007h,01fh,01ch	; a787  ........
	defb 060h,060h,0e0h,0c0h,0c0h,080h,000h,000h	; a78f  ``......
	defb 000h,000h,000h,000h,000h,000h,000h,070h	; a797  .......p
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a79f  ........
	defb 07fh,01fh,000h,000h,000h,000h,000h,000h	; a7a7  ........
	defb 0feh,0feh,000h,000h,000h,000h,000h,000h	; a7af  ........
	defb 000h,003h,003h,007h,006h,006h,00eh,00ch	; a7b7  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a7bf  ........
	defb 00ch,01ch,018h,019h,03fh,0ffh,0f0h,000h	; a7c7  ....?...
	defb 060h,070h,030h,0f8h,0f8h,01ch,00ch,00ch	; a7cf  `p0.....
	defb 000h,000h,000h,07fh,07fh,000h,000h,000h	; a7d7  ........
	defb 000h,000h,000h,0f0h,0f0h,030h,030h,030h	; a7df  .....000
	defb 000h,000h,000h,000h,000h,07fh,07fh,000h	; a7e7  ........
	defb 030h,030h,030h,030h,030h,0f0h,0f0h,000h	; a7ef  00000...
	defb 000h,000h,018h,018h,018h,018h,018h,018h	; a7f7  ........
	defb 000h,000h,000h,000h,000h,000h,00ch,00ch	; a7ff  ........
	defb 018h,018h,018h,018h,018h,01bh,01fh,01eh	; a807  ........
	defb 01ch,018h,038h,070h,0e0h,0c0h,080h,000h	; a80f  ..8p....
	defb 000h,006h,006h,007h,00fh,00ch,01ch,038h	; a817  .......8
	defb 000h,000h,000h,0f8h,0f8h,018h,018h,018h	; a81f  ........
	defb 070h,060h,000h,000h,001h,007h,01fh,01ch	; a827  p`......
	defb 038h,030h,070h,0e0h,0c0h,080h,000h,000h	; a82f  80p.....
	defb 000h,000h,03ch,03fh,007h,000h,078h,07eh	; a837  ..<?..x~
	defb 000h,000h,000h,000h,000h,00ch,00ch,00ch	; a83f  ........
	defb 00eh,000h,000h,000h,000h,003h,03fh,03eh	; a847  ......?>
	defb 01ch,018h,038h,070h,0e0h,0c0h,080h,000h	; a84f  ..8p....
	defb 000h,000h,000h,000h,000h,000h,01fh,01fh	; a857  ........
	defb 000h,000h,000h,000h,000h,000h,0e0h,0e0h	; a85f  ........
	defb 000h,01fh,01fh,000h,000h,01fh,01fh,000h	; a867  ........
	defb 060h,0e0h,0e0h,060h,060h,0e0h,0e0h,000h	; a86f  `..``...
	defb 000h,000h,078h,07eh,00eh,000h,000h,000h	; a877  ..x~....
	defb 000h,000h,000h,000h,000h,00ch,00ch,00ch	; a87f  ........
	defb 000h,000h,000h,000h,000h,003h,03fh,03eh	; a887  ......?>
	defb 01ch,018h,038h,070h,0e0h,0c0h,080h,000h	; a88f  ..8p....
	defb 000h,000h,000h,000h,03eh,03eh,00ch,00eh	; a897  ....>>..
	defb 000h,000h,000h,000h,07ch,07ch,030h,070h	; a89f  ....||0p
	defb 006h,006h,007h,003h,003h,001h,001h,000h	; a8a7  ........
	defb 060h,060h,0e0h,0c0h,0c0h,080h,080h,000h	; a8af  ``......
	defb 000h,000h,000h,000h,007h,00fh,01ch,018h	; a8b7  ........
	defb 000h,000h,000h,000h,0e0h,0f0h,038h,018h	; a8bf  ......8.
	defb 018h,018h,018h,018h,01ch,00fh,007h,000h	; a8c7  ........
	defb 018h,018h,018h,018h,038h,0f0h,0e0h,000h	; a8cf  ....8...
	defb 00fh,00fh,001h,001h,001h,001h,001h,001h	; a8d7  ........
	defb 080h,080h,080h,080h,080h,080h,080h,080h	; a8df  ........
	defb 001h,001h,001h,001h,001h,01fh,01fh,000h	; a8e7  ........
	defb 080h,080h,080h,080h,080h,0f8h,0f8h,000h	; a8ef  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a8f7  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a8ff  ........
	defb 000h,000h,000h,00ch,01eh,01eh,00ch,000h	; a907  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a90f  ........
	defb 000h,001h,00fh,00fh,001h,001h,001h,001h	; a917  ........
	defb 000h,080h,080h,080h,080h,080h,080h,080h	; a91f  ........
	defb 001h,001h,001h,001h,001h,001h,01fh,01fh	; a927  ........
	defb 080h,080h,080h,080h,080h,080h,0f8h,0f8h	; a92f  ........
	defb 000h,007h,00fh,01ch,018h,018h,000h,000h	; a937  ........
	defb 000h,0e0h,0f0h,038h,018h,018h,038h,070h	; a93f  ...8..8p
	defb 001h,003h,007h,00eh,00ch,01ch,01fh,01fh	; a947  ........
	defb 0e0h,0c0h,000h,000h,018h,018h,0f8h,0f8h	; a94f  ........
	defb 000h,03fh,03fh,00ch,00ch,00ch,00ch,00fh	; a957  .??.....
	defb 000h,0f0h,0f8h,01ch,00ch,00ch,01ch,0f8h	; a95f  ........
	defb 00fh,00ch,00ch,00ch,00ch,03fh,03fh,000h	; a967  .....??.
	defb 0f0h,000h,000h,000h,000h,080h,080h,000h	; a96f  ........
	defb 000h,07eh,07eh,018h,018h,018h,018h,018h	; a977  .~~.....
	defb 000h,0fch,0fch,030h,030h,030h,030h,030h	; a97f  ...00000
	defb 018h,018h,018h,018h,01ch,00fh,007h,000h	; a987  ........
	defb 030h,030h,030h,030h,070h,0e0h,0c0h,000h	; a98f  0000p...
	defb 000h,00fh,01fh,038h,030h,030h,03ch,01fh	; a997  ...800<.
	defb 000h,0f0h,0f0h,070h,030h,030h,000h,0e0h	; a99f  ...p00..
	defb 007h,030h,030h,038h,03ch,03fh,037h,000h	; a9a7  .008<?7.
	defb 0f0h,038h,018h,018h,038h,0f0h,0e0h,000h	; a9af  .8..8...
	defb 000h,07eh,07eh,018h,018h,018h,018h,01fh	; a9b7  .~~.....
	defb 000h,0fch,0fch,030h,030h,030h,030h,0f0h	; a9bf  ...0000.
	defb 01fh,018h,018h,018h,018h,07eh,07eh,000h	; a9c7  .....~~.
	defb 0f0h,030h,030h,030h,030h,0fch,0fch,000h	; a9cf  .0000...
	defb 000h,001h,001h,003h,003h,003h,007h,006h	; a9d7  ........
	defb 000h,080h,080h,0c0h,0c0h,0c0h,0e0h,060h	; a9df  .......`
	defb 00eh,00fh,00fh,01ch,018h,07eh,07eh,000h	; a9e7  .....~~.
	defb 070h,0f0h,0f0h,038h,018h,07eh,07eh,000h	; a9ef  p..8.~~.
	defb 000h,007h,00fh,01ch,018h,038h,030h,030h	; a9f7  .....800
	defb 000h,0f8h,0f8h,038h,018h,018h,000h,000h	; a9ff  ...8....
	defb 030h,030h,038h,018h,01ch,00fh,007h,000h	; aa07  008.....
	defb 000h,000h,018h,018h,038h,0f0h,0e0h,000h	; aa0f  ....8...
	defb 000h,03fh,03fh,00ch,00ch,00ch,00ch,00fh	; aa17  .??.....
	defb 000h,0fch,0fch,00ch,00ch,060h,060h,0e0h	; aa1f  .....``.
	defb 00fh,00ch,00ch,00ch,00ch,03fh,03fh,000h	; aa27  .....??.
	defb 0e0h,060h,060h,00ch,00ch,0fch,0fch,000h	; aa2f  .``.....

; ----------------------------------------------------------------------
; DATOS colores_titulo: Y sus colores
;   0xaa37..0xaf57  (1312 bytes)
DATA_colores_titulo:
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; aa37  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; aa3f  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; aa47  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; aa4f  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; aa57  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; aa5f  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; aa67  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; aa6f  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; aa77  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; aa7f  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; aa87  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; aa8f  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; aa97  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; aa9f  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; aaa7  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; aaaf  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; aab7  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; aabf  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; aac7  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; aacf  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; aad7  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; aadf  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; aae7  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; aaef  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; aaf7  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; aaff  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; ab07  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; ab0f  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; ab17  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; ab1f  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; ab27  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; ab2f  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; ab37  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; ab3f  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; ab47  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; ab4f  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; ab57  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; ab5f  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; ab67  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; ab6f  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; ab77  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; ab7f  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; ab87  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; ab8f  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; ab97  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; ab9f  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; aba7  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; abaf  ........
	defb 0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h	; abb7  ........
	defb 0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h	; abbf  ........
	defb 0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h	; abc7  ........
	defb 0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h	; abcf  ........
	defb 0f0h,0f0h,0f0h,0f1h,0f1h,0f1h,0f1h,0f1h	; abd7  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f1h,0f1h	; abdf  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f0h,0f0h,0a0h,0a0h	; abe7  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f0h,0f0h,0a0h,0a0h	; abef  ........
	defb 0f0h,0f0h,0f0h,0f1h,0f1h,0f1h,0f1h,0f1h	; abf7  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f1h,0f1h	; abff  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f0h,0f0h,0a0h,0a0h	; ac07  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f0h,0f0h,0a0h,0a0h	; ac0f  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f1h,0f1h	; ac17  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f1h,0f1h	; ac1f  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f0h,0f0h,0a0h,0a0h	; ac27  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f0h,0f0h,0a0h,0a0h	; ac2f  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f1h,0f1h	; ac37  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f1h,0f1h,0f1h,0f1h	; ac3f  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f0h,0f0h,0a0h,0a0h	; ac47  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f0h,0f0h,0a0h,0a0h	; ac4f  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f1h,0f1h	; ac57  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f1h,0f1h	; ac5f  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f0h,0f0h,0a0h,0a0h	; ac67  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f0h,0f0h,0a0h,0a0h	; ac6f  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f1h,0f1h	; ac77  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f1h,0f1h	; ac7f  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f0h,0a0h,0a0h	; ac87  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0a0h,0a0h	; ac8f  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; ac97  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; ac9f  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; aca7  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; acaf  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; acb7  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; acbf  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; acc7  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; accf  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; acd7  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; acdf  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; ace7  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; acef  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; acf7  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; acff  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; ad07  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; ad0f  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; ad17  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; ad1f  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; ad27  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; ad2f  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; ad37  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; ad3f  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; ad47  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; ad4f  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; ad57  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; ad5f  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; ad67  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; ad6f  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; ad77  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; ad7f  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; ad87  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; ad8f  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; ad97  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; ad9f  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; ada7  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; adaf  ........
	defb 030h,030h,030h,030h,030h,030h,030h,030h	; adb7  00000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h	; adbf  00000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h	; adc7  00000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h	; adcf  00000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h	; add7  00000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h	; addf  00000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h	; ade7  00000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h	; adef  00000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h	; adf7  00000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h	; adff  00000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h	; ae07  00000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h	; ae0f  00000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h	; ae17  00000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h	; ae1f  00000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h	; ae27  00000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h	; ae2f  00000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h	; ae37  00000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h	; ae3f  00000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h	; ae47  00000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h	; ae4f  00000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h	; ae57  00000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h	; ae5f  00000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h	; ae67  00000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h	; ae6f  00000000
	defb 0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h	; ae77  ........
	defb 0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h	; ae7f  ........
	defb 0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h	; ae87  ........
	defb 0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h	; ae8f  ........
	defb 0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h	; ae97  ........
	defb 0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h	; ae9f  ........
	defb 0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h	; aea7  ........
	defb 0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h	; aeaf  ........
	defb 0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h	; aeb7  ........
	defb 0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h	; aebf  ........
	defb 0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h	; aec7  ........
	defb 0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h	; aecf  ........
	defb 0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h	; aed7  ........
	defb 0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h	; aedf  ........
	defb 0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h	; aee7  ........
	defb 0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h	; aeef  ........
	defb 0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h	; aef7  ........
	defb 0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h	; aeff  ........
	defb 0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h	; af07  ........
	defb 0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h	; af0f  ........
	defb 0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h	; af17  ........
	defb 0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h	; af1f  ........
	defb 0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h	; af27  ........
	defb 0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h	; af2f  ........
	defb 0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h	; af37  ........
	defb 0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h	; af3f  ........
	defb 0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h	; af47  ........
	defb 0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h	; af4f  ........

; ----------------------------------------------------------------------
; DATOS pantalla_titulo: La pantalla del titulo: 24 filas de 32 casillas
;   0xaf57..0xb257  (768 bytes)
DATA_pantalla_titulo:
	defb 030h,031h,030h,031h,030h,031h,030h,031h,030h,031h,030h,031h,030h,031h,030h,031h,030h,031h,030h,031h,030h,031h,030h,031h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af57  010101010101010101010101........
	defb 032h,033h,032h,033h,032h,033h,032h,033h,032h,033h,032h,033h,032h,033h,032h,033h,032h,033h,032h,033h,032h,033h,032h,033h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af77  232323232323232323232323........
	defb 030h,031h,000h,001h,004h,005h,010h,011h,014h,015h,020h,021h,024h,025h,030h,031h,030h,031h,0ffh,0ffh,030h,031h,0ffh,0ffh,0ffh,0ffh,030h,031h,0ffh,0ffh,0ffh,0ffh	; af97  01........ !$%0101..01....01....
	defb 032h,033h,002h,003h,006h,007h,012h,013h,016h,017h,022h,023h,026h,027h,032h,033h,032h,033h,0ffh,0ffh,032h,033h,0ffh,0ffh,0ffh,0ffh,032h,033h,0ffh,0ffh,0ffh,0ffh	; afb7  23........"#&'2323..23....23....
	defb 030h,031h,008h,009h,00ch,00dh,018h,019h,01ch,01dh,028h,029h,02ch,02dh,030h,031h,030h,031h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afd7  01........(),-0101..............
	defb 032h,033h,00ah,00bh,00eh,00fh,01ah,01bh,01eh,01fh,02ah,02bh,02eh,02fh,032h,033h,032h,033h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aff7  23........*+./2323..............
	defb 030h,031h,034h,035h,038h,039h,03ch,03dh,040h,041h,044h,045h,048h,049h,030h,031h,030h,031h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b017  014589<=@ADEHI0101..............
	defb 032h,033h,036h,037h,03ah,03bh,03eh,03fh,042h,043h,046h,047h,04ah,04bh,032h,033h,032h,033h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b037  2367:;>?BCFGJK2323..............
	defb 030h,031h,030h,031h,030h,031h,030h,031h,030h,031h,030h,031h,030h,031h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b057  01010101010101..................
	defb 032h,033h,032h,033h,032h,033h,032h,033h,032h,033h,032h,033h,032h,033h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b077  23232323232323..................
	defb 030h,031h,030h,031h,030h,031h,030h,031h,030h,031h,030h,031h,0ffh,0ffh,0ffh,0ffh,030h,031h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b097  010101010101....01..............
	defb 032h,033h,032h,033h,032h,033h,032h,033h,032h,033h,032h,033h,0ffh,0ffh,0ffh,0ffh,032h,033h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b0b7  232323232323....23..............
	defb 030h,031h,030h,031h,030h,031h,030h,031h,030h,031h,030h,031h,030h,031h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b0d7  01010101010101..................
	defb 032h,033h,032h,033h,032h,033h,032h,033h,032h,033h,032h,033h,032h,033h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b0f7  23232323232323..................
	defb 030h,031h,030h,031h,030h,031h,030h,031h,030h,031h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b117  0101010101......................
	defb 032h,033h,032h,033h,032h,033h,032h,033h,032h,033h,0ffh,04ch,04dh,050h,051h,054h,055h,058h,059h,05ch,05dh,060h,061h,064h,065h,068h,069h,06ch,06dh,0ffh,0ffh,0ffh	; b137  2323232323.LMPQTUXY\]`adehilm...
	defb 030h,031h,030h,031h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,04eh,04fh,052h,053h,056h,057h,05ah,05bh,05eh,05fh,062h,063h,066h,067h,06ah,06bh,06eh,06fh,0ffh,0ffh,0ffh	; b157  0101.......NORSVWZ[^_bcfgjkno...
	defb 032h,033h,032h,033h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b177  2323............................
	defb 030h,031h,030h,031h,030h,031h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,070h,071h,074h,075h,078h,079h,07ch,07dh,084h,085h,0ffh,0ffh,0ffh,0ffh,0ffh	; b197  010101...........pqtuxy|}.......
	defb 032h,033h,032h,033h,032h,033h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,072h,073h,076h,077h,07ah,07bh,07eh,07fh,086h,087h,0ffh,0ffh,0ffh,0ffh,0ffh	; b1b7  232323...........rsvwz{~........
	defb 030h,031h,030h,031h,0ffh,0ffh,030h,031h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b1d7  0101..01........................
	defb 032h,033h,032h,033h,0ffh,0ffh,032h,033h,0ffh,0ffh,088h,089h,08ch,08dh,090h,091h,094h,095h,0ffh,0ffh,090h,091h,088h,089h,098h,099h,09ch,09dh,0a0h,0a1h,0ffh,0ffh	; b1f7  2323..23........................
	defb 030h,031h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,08ah,08bh,08eh,08fh,092h,093h,096h,097h,0ffh,0ffh,092h,093h,08ah,08bh,09ah,09bh,09eh,09fh,0a2h,0a3h,0ffh,0ffh	; b217  01..............................
	defb 032h,033h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b237  23..............................

; ----------------------------------------------------------------------
; DATOS dibujos_menu: Las letras del menu: 42 dibujos de dos por dos casillas
;   0xb257..0xb797  (1344 bytes)
DATA_dibujos_menu:
	defb 000h,003h,003h,003h,07fh,07fh,003h,003h	; b257  ........
	defb 000h,000h,000h,000h,0f8h,0f8h,000h,000h	; b25f  ........
	defb 033h,033h,073h,063h,0e3h,0c3h,00fh,00fh	; b267  33sc....
	defb 030h,038h,018h,01ch,00ch,00ch,000h,000h	; b26f  08......
	defb 000h,000h,000h,000h,000h,000h,000h,070h	; b277  .......p
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b27f  ........
	defb 07fh,01fh,000h,000h,000h,000h,000h,000h	; b287  ........
	defb 0feh,0feh,000h,000h,000h,000h,000h,000h	; b28f  ........
	defb 000h,000h,001h,019h,019h,019h,019h,019h	; b297  ........
	defb 000h,000h,080h,080h,080h,080h,080h,086h	; b29f  ........
	defb 019h,019h,019h,019h,039h,031h,071h,061h	; b2a7  ....91qa
	defb 086h,08eh,08ch,09ch,0b8h,0f0h,0e0h,0c0h	; b2af  ........
	defb 000h,000h,000h,000h,000h,000h,000h,003h	; b2b7  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b2bf  ........
	defb 007h,007h,003h,000h,000h,000h,000h,000h	; b2c7  ........
	defb 080h,080h,000h,000h,000h,000h,000h,000h	; b2cf  ........
	defb 000h,000h,000h,000h,000h,001h,007h,01fh	; b2d7  ........
	defb 000h,030h,030h,070h,0e0h,0c0h,080h,000h	; b2df  .00p....
	defb 0ffh,0f3h,003h,003h,003h,003h,003h,003h	; b2e7  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b2ef  ........
	defb 000h,000h,078h,07eh,00eh,000h,000h,000h	; b2f7  ..x~....
	defb 000h,000h,000h,000h,000h,00ch,00ch,00ch	; b2ff  ........
	defb 000h,000h,000h,000h,000h,003h,03fh,03eh	; b307  ......?>
	defb 01ch,018h,038h,070h,0e0h,0c0h,080h,000h	; b30f  ..8p....
	defb 000h,000h,07fh,07fh,060h,060h,060h,060h	; b317  ....````
	defb 000h,000h,0f8h,0f8h,018h,018h,018h,018h	; b31f  ........
	defb 000h,000h,000h,000h,000h,003h,00fh,00eh	; b327  ........
	defb 018h,038h,030h,070h,0e0h,0c0h,080h,000h	; b32f  .80p....
	defb 000h,000h,0ffh,0ffh,000h,000h,000h,000h	; b337  ........
	defb 00eh,01fh,0fbh,0ffh,06eh,060h,060h,0e0h	; b33f  ....n``.
	defb 000h,000h,001h,003h,007h,01eh,07ch,070h	; b347  ......|p
	defb 0c0h,0c0h,0c0h,080h,000h,000h,000h,000h	; b34f  ........
	defb 000h,000h,07fh,07fh,060h,060h,060h,060h	; b357  ....````
	defb 000h,000h,0f8h,0f8h,018h,018h,018h,018h	; b35f  ........
	defb 060h,060h,060h,060h,060h,07fh,07fh,000h	; b367  `````...
	defb 018h,018h,018h,018h,018h,0f8h,0f8h,000h	; b36f  ........
	defb 000h,000h,07fh,07fh,000h,000h,000h,000h	; b377  ........
	defb 000h,000h,0f8h,0f8h,018h,018h,018h,038h	; b37f  .......8
	defb 000h,000h,000h,000h,001h,007h,01fh,01ch	; b387  ........
	defb 030h,030h,070h,0e0h,0c0h,080h,000h,000h	; b38f  00p.....
	defb 000h,000h,000h,000h,000h,000h,01fh,01fh	; b397  ........
	defb 000h,000h,000h,000h,000h,000h,0e0h,0e0h	; b39f  ........
	defb 003h,003h,003h,003h,003h,03fh,03fh,000h	; b3a7  .....??.
	defb 000h,000h,000h,000h,000h,0f0h,0f0h,000h	; b3af  ........
	defb 000h,000h,000h,000h,00ch,06ch,06eh,076h	; b3b7  .....lnv
	defb 000h,000h,000h,000h,060h,060h,060h,060h	; b3bf  ....````
	defb 036h,030h,001h,003h,007h,01eh,01ch,000h	; b3c7  60......
	defb 0e0h,0c0h,0c0h,080h,000h,000h,000h,000h	; b3cf  ........
	defb 000h,000h,03ch,03fh,007h,000h,078h,07eh	; b3d7  ..<?..x~
	defb 000h,000h,000h,000h,000h,00ch,00ch,00ch	; b3df  ........
	defb 00eh,000h,000h,000h,000h,003h,03fh,03eh	; b3e7  ......?>
	defb 01ch,018h,038h,070h,0e0h,0c0h,080h,000h	; b3ef  ..8p....
	defb 000h,000h,000h,000h,000h,000h,01fh,01fh	; b3f7  ........
	defb 000h,000h,000h,000h,000h,000h,0e0h,0e0h	; b3ff  ........
	defb 000h,01fh,01fh,000h,000h,01fh,01fh,000h	; b407  ........
	defb 060h,0e0h,0e0h,060h,060h,0e0h,0e0h,000h	; b40f  `..``...
	defb 000h,001h,001h,001h,001h,07fh,07fh,001h	; b417  ........
	defb 000h,080h,080h,080h,080h,0fch,0fch,080h	; b41f  ........
	defb 001h,001h,001h,003h,003h,00fh,03eh,038h	; b427  ......>8
	defb 080h,080h,080h,080h,000h,000h,000h,000h	; b42f  ........
	defb 000h,000h,07fh,07fh,000h,000h,000h,000h	; b437  ........
	defb 000h,000h,0e0h,0e0h,060h,0e0h,0c0h,0c0h	; b43f  ....`...
	defb 001h,001h,003h,007h,00eh,03ch,0f8h,0e0h	; b447  .....<..
	defb 0c0h,080h,0c0h,0e0h,070h,038h,018h,018h	; b44f  ....p8..
	defb 000h,000h,001h,019h,018h,018h,018h,018h	; b457  ........
	defb 00eh,01fh,09bh,0dfh,0eeh,060h,070h,030h	; b45f  .....`p0
	defb 038h,030h,030h,070h,060h,0e0h,0c0h,000h	; b467  800p`...
	defb 030h,038h,018h,018h,018h,018h,018h,000h	; b46f  08......
	defb 000h,060h,060h,060h,060h,063h,07fh,07eh	; b477  .````c.~
	defb 006h,037h,03bh,01bh,078h,0e0h,0c0h,000h	; b47f  .7;.x...
	defb 060h,060h,060h,060h,060h,07fh,03fh,000h	; b487  `````.?.
	defb 000h,000h,000h,000h,000h,0f0h,0f0h,000h	; b48f  ........
	defb 000h,000h,030h,030h,030h,030h,030h,030h	; b497  ..000000
	defb 000h,000h,030h,030h,030h,030h,030h,030h	; b49f  ..000000
	defb 030h,000h,000h,000h,000h,003h,00fh,00eh	; b4a7  0.......
	defb 030h,030h,070h,060h,0e0h,0c0h,080h,000h	; b4af  00p`....
	defb 000h,018h,018h,01bh,0ffh,0feh,00ch,00ch	; b4b7  ........
	defb 000h,000h,000h,0fch,0fch,01ch,018h,038h	; b4bf  .......8
	defb 00ch,00ch,00eh,006h,006h,006h,006h,006h	; b4c7  ........
	defb 070h,060h,000h,000h,000h,000h,000h,000h	; b4cf  p`......
	defb 000h,00ch,00ch,00ch,00ch,00ch,00fh,00fh	; b4d7  ........
	defb 000h,00ch,06eh,076h,036h,030h,000h,0c0h	; b4df  ..nv60..
	defb 00dh,00ch,00ch,00ch,00ch,00ch,00ch,00ch	; b4e7  ........
	defb 0f0h,078h,018h,000h,000h,000h,000h,000h	; b4ef  .x......
	defb 000h,000h,07fh,07fh,000h,000h,0ffh,0ffh	; b4f7  ........
	defb 000h,000h,0f0h,0f0h,000h,000h,0f8h,0f8h	; b4ff  ........
	defb 000h,000h,000h,000h,000h,001h,01fh,01fh	; b507  ........
	defb 018h,018h,038h,030h,070h,0e0h,0c0h,000h	; b50f  ..80p...
	defb 000h,003h,003h,003h,07fh,07fh,003h,003h	; b517  ........
	defb 036h,03fh,01bh,01bh,0f8h,0f8h,000h,000h	; b51f  6?......
	defb 033h,033h,073h,063h,0e3h,0c3h,00fh,00fh	; b527  33sc....
	defb 030h,038h,018h,01ch,00ch,00ch,000h,000h	; b52f  08......
	defb 000h,03fh,03fh,00ch,00ch,00ch,00ch,00fh	; b537  .??.....
	defb 000h,0fch,0fch,00ch,00ch,060h,060h,0e0h	; b53f  .....``.
	defb 00fh,00ch,00ch,00ch,00ch,03fh,03fh,000h	; b547  .....??.
	defb 0e0h,060h,060h,00ch,00ch,0fch,0fch,000h	; b54f  .``.....
	defb 000h,03fh,03fh,00ch,00ch,00ch,00ch,00ch	; b557  .??.....
	defb 000h,0e0h,0f0h,038h,018h,01ch,00ch,00ch	; b55f  ...8....
	defb 00ch,00ch,00ch,00ch,00ch,03fh,03fh,000h	; b567  .....??.
	defb 00ch,00ch,01ch,018h,038h,0f0h,0e0h,000h	; b56f  ....8...
	defb 000h,07eh,07eh,018h,01ch,00eh,006h,007h	; b577  .~~.....
	defb 000h,07eh,07eh,018h,038h,070h,060h,0e0h	; b57f  .~~.8p`.
	defb 003h,001h,001h,001h,001h,00fh,00fh,000h	; b587  ........
	defb 0c0h,080h,080h,080h,080h,0f0h,0f0h,000h	; b58f  ........
	defb 000h,03fh,03fh,00ch,00ch,00ch,00ch,00ch	; b597  .??.....
	defb 000h,0f8h,0f8h,060h,060h,060h,060h,060h	; b59f  ...`````
	defb 00ch,00ch,00ch,00ch,00ch,03fh,03fh,000h	; b5a7  .....??.
	defb 060h,060h,060h,060h,060h,0f8h,0f8h,000h	; b5af  `````...
	defb 000h,07ch,07eh,01eh,01fh,01bh,01bh,019h	; b5b7  .|~.....
	defb 000h,07eh,07eh,018h,018h,018h,098h,098h	; b5bf  .~~.....
	defb 019h,018h,018h,018h,018h,07eh,07eh,000h	; b5c7  .....~~.
	defb 0d8h,0d8h,0f8h,078h,078h,038h,038h,000h	; b5cf  ...xx88.
	defb 000h,007h,00fh,01ch,018h,038h,030h,030h	; b5d7  .....800
	defb 000h,0e0h,0f0h,038h,018h,01ch,00ch,00ch	; b5df  ...8....
	defb 030h,030h,038h,018h,01ch,00fh,007h,000h	; b5e7  008.....
	defb 00ch,00ch,01ch,018h,038h,0f0h,0e0h,000h	; b5ef  ....8...
	defb 000h,0fch,0fdh,031h,031h,033h,03bh,01bh	; b5f7  ...113;.
	defb 000h,03fh,0bfh,08ch,08ch,0cch,0dch,0d8h	; b5ff  .?......
	defb 01fh,01eh,01eh,01eh,00ch,00ch,00ch,000h	; b607  ........
	defb 0f8h,078h,078h,078h,030h,030h,030h,000h	; b60f  .xxx000.
	defb 000h,03fh,03fh,00ch,00ch,00ch,00ch,00ch	; b617  .??.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b61f  ........
	defb 00ch,00ch,00ch,00ch,00ch,03fh,03fh,000h	; b627  .....??.
	defb 000h,000h,00ch,00ch,00ch,0fch,0fch,000h	; b62f  ........
	defb 000h,001h,001h,003h,003h,003h,007h,006h	; b637  ........
	defb 000h,080h,080h,0c0h,0c0h,0c0h,0e0h,060h	; b63f  .......`
	defb 00eh,00fh,00fh,01ch,018h,07eh,07eh,000h	; b647  .....~~.
	defb 070h,0f0h,0f0h,038h,018h,07eh,07eh,000h	; b64f  p..8.~~.
	defb 000h,01fh,01fh,001h,001h,001h,001h,001h	; b657  ........
	defb 000h,0f8h,0f8h,080h,080h,080h,080h,080h	; b65f  ........
	defb 001h,001h,001h,001h,001h,01fh,01fh,000h	; b667  ........
	defb 080h,080h,080h,080h,080h,0f8h,0f8h,000h	; b66f  ........
	defb 000h,07ch,07eh,01eh,01fh,01bh,01bh,019h	; b677  .|~.....
	defb 000h,07eh,07eh,018h,018h,018h,098h,098h	; b67f  .~~.....
	defb 019h,018h,018h,018h,018h,07eh,07eh,000h	; b687  .....~~.
	defb 0d8h,0d8h,0f8h,078h,078h,038h,038h,000h	; b68f  ...xx88.
	defb 000h,007h,00fh,01ch,018h,038h,030h,030h	; b697  .....800
	defb 000h,0f8h,0f8h,038h,018h,018h,000h,000h	; b69f  ...8....
	defb 030h,030h,038h,018h,01ch,00fh,007h,000h	; b6a7  008.....
	defb 0fch,0fch,018h,018h,038h,0f8h,0f8h,000h	; b6af  ....8...
	defb 000h,001h,001h,001h,001h,001h,001h,000h	; b6b7  ........
	defb 080h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,080h	; b6bf  ........
	defb 000h,000h,000h,000h,000h,000h,001h,000h	; b6c7  ........
	defb 080h,080h,080h,000h,000h,080h,0c0h,080h	; b6cf  ........
	defb 000h,00fh,01fh,038h,030h,030h,03ch,01fh	; b6d7  ...800<.
	defb 000h,0f0h,0f0h,070h,030h,030h,000h,0e0h	; b6df  ...p00..
	defb 007h,030h,030h,038h,03ch,03fh,037h,000h	; b6e7  .008<?7.
	defb 0f0h,038h,018h,018h,038h,0f0h,0e0h,000h	; b6ef  .8..8...
	defb 000h,007h,00fh,01ch,018h,038h,030h,030h	; b6f7  .....800
	defb 000h,0f8h,0f8h,038h,018h,018h,000h,000h	; b6ff  ...8....
	defb 030h,030h,038h,018h,01ch,00fh,007h,000h	; b707  008.....
	defb 000h,000h,018h,018h,038h,0f0h,0e0h,000h	; b70f  ....8...
	defb 000h,03fh,03fh,031h,031h,031h,001h,001h	; b717  .??111..
	defb 000h,0fch,0fch,08ch,08ch,08ch,080h,080h	; b71f  ........
	defb 001h,001h,001h,001h,001h,00fh,00fh,000h	; b727  ........
	defb 080h,080h,080h,080h,080h,0f0h,0f0h,000h	; b72f  ........
	defb 000h,007h,00fh,01ch,018h,038h,030h,030h	; b737  .....800
	defb 000h,0f8h,0f8h,038h,018h,018h,000h,000h	; b73f  ...8....
	defb 030h,030h,038h,018h,01ch,00fh,007h,000h	; b747  008.....
	defb 0fch,0fch,018h,018h,038h,0f8h,0f8h,000h	; b74f  ....8...
	defb 000h,0f8h,0f8h,03ch,03ch,03ch,03eh,036h	; b757  ...<<<>6
	defb 000h,01fh,01fh,03ch,03ch,03ch,07ch,06ch	; b75f  ...<<<|l
	defb 036h,037h,033h,033h,033h,0fdh,0fdh,000h	; b767  67333...
	defb 06ch,0ech,0cch,0cch,0cch,0bfh,0bfh,000h	; b76f  l.......
	defb 000h,000h,01fh,07fh,0f8h,0ffh,0ffh,0f8h	; b777  ........
	defb 000h,000h,080h,07eh,07fh,0ffh,0feh,020h	; b77f  ...~... 
	defb 0f7h,0f7h,0f8h,0f7h,077h,078h,03fh,000h	; b787  ....wx?.
	defb 0f0h,0f0h,040h,0e0h,0e0h,040h,080h,000h	; b78f  ..@..@..

; ======================================================================
; CODIGO 0xb797..0xb83d  (166 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA INTERRUPCION =====
; ----------------------------------------------------------------------
interrupcion:		; H.KEYI. Quita la direccion de vuelta a la BIOS y termina ella misma
	di			;b797   ; sin interrupciones
	ld c,099h		;b798   ; el registro de estado
	in a,(c)		;b79a
	and 080h		;b79c   ; ha terminado de pintar la pantalla?
	ei			;b79e   ; ya puede
	jr z,int_vuelve		;b79f
	di			;b7a1   ; sin interrupciones
	ld a,(0f3e0h)		;b7a2   ; la copia de R#1
	and 0dfh		;b7a5   ; sin interrupciones hasta acabar
	out (c),a		;b7a7
	ld (0f3e0h),a		;b7a9   ; la copia de R#1
	ld a,081h		;b7ac
	out (c),a		;b7ae
	ei			;b7b0   ; ya puede
	call 0fd9fh		;b7b1   ; H.TIMI: la musica
	ld a,(0c4fah)		;b7b4   ; 0: no pasa sola de una cancion a otra
	or a			;b7b7   ; cero?
	jr z,int_parpadeo		;b7b8
	ld a,(0c4f8h)		;b7ba   ; ha acabado la que sonaba?
	or a			;b7bd   ; cero?
	jr z,int_parpadeo		;b7be
	xor a			;b7c0
	ld (0c4f8h),a		;b7c1   ; ha acabado la cancion
	ld a,(0c4f9h)		;b7c4   ; que cancion es
	inc a			;b7c7   ; a la siguiente, y de la sexta a la primera
	cp 086h		;b7c8
	jr nz,cancion_siguiente		;b7ca
	ld a,080h		;b7cc
cancion_siguiente:
	ld (0c818h),a		;b7ce   ; la orden que espera
int_parpadeo:
	ld a,(0c504h)		;b7d1   ; parpadea?
	or a			;b7d4
	call nz,parpadea		;b7d5   ; "PUSH SPACE"
	ld c,099h		;b7d8
	di			;b7da   ; sin interrupciones
	ld a,(0f3e0h)		;b7db   ; la copia de R#1
	or 020h		;b7de   ; otra vez con interrupciones
	out (c),a		;b7e0
	ld (0f3e0h),a		;b7e2   ; la copia de R#1
	ld a,081h		;b7e5
	out (c),a		;b7e7
	ei			;b7e9   ; ya puede
	xor a			;b7ea
	ld (0c4f7h),a		;b7eb   ; ha pasado un cuadro
int_vuelve:		; Lo que haria la BIOS: devuelve los registros y vuelve al programa
	pop ix		;b7ee
	pop iy		;b7f0
	pop af			;b7f2
	pop bc			;b7f3
	pop de			;b7f4
	pop hl			;b7f5
	ex af,af'			;b7f6
	exx			;b7f7
	pop af			;b7f8   ; y los devuelve como estaban
	pop bc			;b7f9
	pop de			;b7fa
	pop hl			;b7fb
	ret			;b7fc
parpadea:		; "PUSH SPACE": medio segundo si y medio no
	ld hl,0c503h		;b7fd   ; el parpadeo
	inc (hl)			;b800
	ld a,(hl)			;b801
	cp 01eh		;b802   ; a los 30 cuadros, se borra
	jr z,push_no		;b804
	cp 03ch		;b806   ; a los 60, se pinta
	jr z,push_si		;b808
	ret			;b80a
push_si:
	xor a			;b80b
	ld (0c503h),a		;b80c   ; la cuenta del parpadeo
	ld de,01aaah		;b80f   ; fila 21, columna 10
	ld hl,0b83dh		;b812   ; "PUSH SPACE", la fila de arriba
	ld bc,00014h		;b815
	call 0005ch		;b818   ; BIOS LDIRVM - Block transfers to VRAM from memory | BIOS LDIRVM
	ld de,01acah		;b81b   ; la fila de debajo
	ld hl,0b851h		;b81e   ; y la de abajo
	ld bc,00014h		;b821
	jp 0005ch		;b824   ; BIOS LDIRVM - Block transfers to VRAM from memory
push_no:
	ld hl,01aaah		;b827
	ld a,0ffh		;b82a
	ld bc,00014h		;b82c
	call 00056h		;b82f   ; BIOS FILVRM - Fills VRAM with value | BIOS FILVRM
	ld hl,01acah		;b832
	ld a,0ffh		;b835
	ld bc,00014h		;b837
	jp 00056h		;b83a   ; BIOS FILVRM - Fills VRAM with value

; ----------------------------------------------------------------------
; DATOS push_arriba: "PUSH SPACE", la fila de arriba
;   0xb83d..0xb851  (20 bytes)
DATA_push_arriba:
	defb 088h,089h,08ch,08dh,090h,091h,094h,095h,0ffh,0ffh,090h,091h,088h,089h,098h,099h,09ch,09dh,0a0h,0a1h	; b83d  ....................

; ----------------------------------------------------------------------
; DATOS push_abajo: Y la de abajo
;   0xb851..0xb865  (20 bytes)
DATA_push_abajo:
	defb 08ah,08bh,08eh,08fh,092h,093h,096h,097h,0ffh,0ffh,092h,093h,08ah,08bh,09ah,09bh,09eh,09fh,0a2h,0a3h	; b851  ....................

; ======================================================================
; CODIGO 0xb865..0xbad0  (619 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA MUSICA =====
; Un motor para diez voces y dos chips: de la 0 a la 6, la musica, en el FM (MSX-MUSIC) o, si C501 vale FF, las tres primeras en el PSG; de la 7 a la 9, los efectos, en el PSG. Aqui solo toca un pitido: el FM no se usa nunca.
; Cada voz tiene su byte en cada una de las tablas de diez: C81A, el instrumento; C824, el volumen; C82E, los semitonos que se suman; C842, el canal del chip; C8A6, si esta callada, y las de los cuatro efectos (volumen, vibrato, caida y temblor), que son C874-C964.
; ----------------------------------------------------------------------
fm_guarda:		; El valor E en el registro D del FM, mas el canal; y una copia
	push af			;b865   ; guarda los registros
	push bc			;b866
	push hl			;b867
	call canal		;b868   ; el canal
	add a,d			;b86b
	ld b,000h		;b86c
	ld c,a			;b86e
	ld hl,0c971h		;b86f   ; las copias
	add hl,bc			;b872
	ld (hl),e			;b873
	out (07ch),a		;b874   ; el registro
	ld a,e			;b876
	out (07dh),a		;b877   ; y el valor
	pop hl			;b879   ; y los devuelve como estaban
	pop bc			;b87a
	pop af			;b87b
	ret			;b87c
fm_copia:		; La copia del registro D
	push bc			;b87d   ; guarda los registros
	push hl			;b87e
	call canal		;b87f   ; el canal del chip de esta voz
	add a,d			;b882
	ld b,000h		;b883
	ld c,a			;b885
	ld hl,0c971h		;b886   ; las copias de los registros
	add hl,bc			;b889
	ld a,(hl)			;b88a
	pop hl			;b88b   ; y los devuelve como estaban
	pop bc			;b88c
	ret			;b88d
fm_pon:		; El valor E en el registro A del FM
	push af			;b88e
	out (07ch),a		;b88f
	ld a,e			;b891
	out (07dh),a		;b892
	pop af			;b894
	ret			;b895
toca:		; La orden A, para la interrupcion: de 80 en adelante, una cancion; de 1 a 7F, un efecto; FF, silencio
	push af			;b896
	ld (0c818h),a		;b897   ; la orden que espera
	xor a			;b89a
	ld (0c979h),a		;b89b   ; no se lee nunca
	pop af			;b89e
	ret			;b89f
musica_pon:		; Limpia la memoria y se pone en H.TIMI
	di			;b8a0   ; sin interrupciones
	call musica_limpia		;b8a1   ; musica limpia
	ld hl,musica		;b8a4
	ld (0fda0h),hl		;b8a7   ; H.TIMI
	ld a,0c3h		;b8aa   ; `jp B92D` en H.TIMI
	ld (0fd9fh),a		;b8ac   ; H.TIMI
	ei			;b8af   ; ya puede
	ret			;b8b0
musica_limpia:
	ld hl,0c809h		;b8b1   ; las dos pistas
	ld de,0c80ah		;b8b4
	ld bc,0016fh		;b8b7
	ld (hl),000h		;b8ba
	ldir		;b8bc   ; copiado
	ret			;b8be
musica_quita:		; H.TIMI, con un `ret`
	di			;b8bf   ; sin interrupciones
	ld a,0c9h		;b8c0
	ld (0fd9fh),a		;b8c2   ; H.TIMI
	ei			;b8c5   ; ya puede
	ret			;b8c6
lee_partitura:		; El byte siguiente de la pista (C975: 0, musica; 1, efecto)
	push de			;b8c7   ; guarda los registros
	push hl			;b8c8
	ld hl,(0c975h)		;b8c9   ; la pista: 0, musica; 1, efecto
	ld h,000h		;b8cc   ; en dieciseis bits
	add hl,hl			;b8ce   ; por 2
	ld de,0c809h		;b8cf   ; las dos pistas
	add hl,de			;b8d2   ; donde esta su puntero
	push hl			;b8d3
	ld e,(hl)			;b8d4   ; una direccion
	inc hl			;b8d5
	ld d,(hl)			;b8d6
	ld a,(de)			;b8d7
	inc de			;b8d8
	pop hl			;b8d9
	ld (hl),e			;b8da   ; uno mas alla
	inc hl			;b8db
	ld (hl),d			;b8dc
	pop hl			;b8dd   ; y los devuelve como estaban
	pop de			;b8de
	ret			;b8df
canal:		; El canal del chip de esta voz
	ld hl,0c842h		;b8e0   ; los canales
de_la_voz:		; El byte de esta voz en la tabla HL
	push hl			;b8e3   ; guarda los registros
	push de			;b8e4
	ld de,(0c817h)		;b8e5   ; la voz
	ld d,000h		;b8e9   ; en dieciseis bits
	add hl,de			;b8eb
	ld a,(hl)			;b8ec
	pop de			;b8ed   ; y los devuelve como estaban
	pop hl			;b8ee
	ret			;b8ef
de_la_voz_2:		; Los dos bytes de esta voz en la tabla HL
	push hl			;b8f0   ; guarda los registros
	push de			;b8f1
	push hl			;b8f2
	ld hl,(0c817h)		;b8f3   ; la voz
	ld h,000h		;b8f6   ; en dieciseis bits
	add hl,hl			;b8f8   ; por 2
	ex de,hl			;b8f9
	pop hl			;b8fa
	add hl,de			;b8fb
	ld c,(hl)			;b8fc
	inc hl			;b8fd
	ld b,(hl)			;b8fe
	pop de			;b8ff   ; y los devuelve como estaban
	pop hl			;b900
	ret			;b901
a_la_voz:		; Guarda A en la tabla HL
	push hl			;b902   ; guarda los registros
	push de			;b903
	ld de,(0c817h)		;b904   ; la voz
	ld d,000h		;b908   ; en dieciseis bits
	add hl,de			;b90a
	ld (hl),a			;b90b
	pop de			;b90c   ; y los devuelve como estaban
	pop hl			;b90d
	ret			;b90e
a_la_voz_2:		; Guarda BC en la tabla HL
	push hl			;b90f   ; guarda los registros
	push de			;b910
	push hl			;b911
	ld hl,(0c817h)		;b912   ; la voz
	ld h,000h		;b915   ; en dieciseis bits
	add hl,hl			;b917   ; por 2
	ex de,hl			;b918
	pop hl			;b919
	add hl,de			;b91a
	ld (hl),c			;b91b
	inc hl			;b91c
	ld (hl),b			;b91d
	pop de			;b91e   ; y los devuelve como estaban
	pop hl			;b91f
	ret			;b920
uno_mas:
	call de_la_voz		;b921   ; el byte de esta voz en la tabla HL
	inc a			;b924
	jr a_la_voz		;b925
uno_menos:
	call de_la_voz		;b927   ; el byte de esta voz en la tabla HL
	dec a			;b92a
	jr a_la_voz		;b92b
musica:		; H.TIMI: la orden que haya, y un paso
	push af			;b92d
	ld hl,0c818h		;b92e   ; la orden que espera
	ld a,(hl)			;b931
	ld (hl),000h		;b932   ; la orden se da una vez
	call musica_paso		;b934   ; musica paso
	pop af			;b937
	ret			;b938
musica_paso:
	push bc			;b939   ; guarda los registros
	push de			;b93a
	push hl			;b93b
	cp 0ffh		;b93c   ; FF: silencio
	jr z,musica_calla		;b93e
	or a			;b940
	call nz,empieza		;b941   ; una cancion o un efecto
	ld a,(0c977h)		;b944   ; suena?
	or a			;b947   ; cero?
	jr nz,musica_sigue		;b948
	ld a,(0c978h)		;b94a   ; 0: al acabar no empieza otra vez
	or a			;b94d   ; cero?
	jr z,musica_sigue		;b94e
	ld hl,(0c80dh)		;b950   ; donde empieza la cancion
	ld (0c809h),hl		;b953   ; las dos pistas
	ld hl,0c976h		;b956   ; lo que suena: bit 0, el efecto; bit 1, la musica
	ld a,(hl)			;b959
	or 002h		;b95a
	ld (hl),a			;b95c
	ld a,001h		;b95d
	ld (0c977h),a		;b95f   ; la musica, en marcha
	call voces_limpias		;b962   ; las voces de 0 a 6
musica_sigue:
	call pistas		;b965   ; avanza la del efecto y la de la musica
	call efectos		;b968   ; los efectos de cada voz
musica_sale:
	pop hl			;b96b   ; y los devuelve como estaban
	pop de			;b96c
	pop bc			;b96d
	ret			;b96e
musica_calla:		; Las dos pistas
	xor a			;b96f
	ld (0c976h),a		;b970   ; lo que suena: bit 0, el efecto; bit 1, la musica
	ld a,000h		;b973   ; la musica
	ld (0c975h),a		;b975   ; la pista: 0, musica; 1, efecto
	call acaba		;b978   ; el final de la pista
	ld a,001h		;b97b   ; y el efecto
	ld (0c975h),a		;b97d   ; la pista: 0, musica; 1, efecto
	call acaba		;b980   ; el final de la pista
	jr musica_sale		;b983
empieza:		; La orden A
	bit 7,a		;b985   ; 80 en adelante, una cancion
	jr nz,empieza_cancion		;b987
	dec a			;b989
	ld h,000h		;b98a   ; en dieciseis bits
	ld l,a			;b98c
	add hl,hl			;b98d   ; por 2
	ld de,0c4a5h		;b98e   ; la tabla de canciones
	add hl,de			;b991
	ld e,(hl)			;b992   ; una direccion
	inc hl			;b993
	ld d,(hl)			;b994
	ld (0c80bh),de		;b995   ; la pista del efecto
	ld hl,0c976h		;b999   ; lo que suena: bit 0, el efecto; bit 1, la musica
	ld a,(hl)			;b99c
	or 001h		;b99d   ; suena un efecto
	ld (hl),a			;b99f
	ld hl,00001h		;b9a0
	ld (0c811h),hl		;b9a3   ; lo que queda, en el efecto
	ld hl,00032h		;b9a6   ; el paso de siempre, 50
	ld (0c815h),hl		;b9a9   ; el paso del efecto
	ld a,007h		;b9ac   ; las voces 7, 8 y 9
	ld (0c817h),a		;b9ae   ; la voz
empieza_voz:
	call voz_limpia		;b9b1   ; sin efectos y sin transportar
	ld hl,0c817h		;b9b4   ; la voz
	inc (hl)			;b9b7
	ld a,(hl)			;b9b8
	cp 00ah		;b9b9
	jr nz,empieza_voz		;b9bb
	ret			;b9bd
empieza_cancion:
	ld (0c4f9h),a		;b9be   ; que cancion es
	and 07fh		;b9c1
	ld h,000h		;b9c3   ; en dieciseis bits
	ld l,a			;b9c5
	add hl,hl			;b9c6   ; por 2
	ld de,0c4a5h		;b9c7   ; la tabla de canciones
	add hl,de			;b9ca
	ld e,(hl)			;b9cb   ; una direccion
	inc hl			;b9cc
	ld d,(hl)			;b9cd
	ld (0c809h),de		;b9ce   ; la pista
	ld (0c80dh),de		;b9d2   ; y donde vuelve a empezar
	ld hl,0c976h		;b9d6   ; lo que suena: bit 0, el efecto; bit 1, la musica
	ld a,(hl)			;b9d9
	or 002h		;b9da   ; suena la musica
	ld (hl),a			;b9dc
	ld hl,00001h		;b9dd
	ld (0c80fh),hl		;b9e0   ; lo que queda, en la musica
	ld hl,00032h		;b9e3   ; el paso de siempre, 50
	ld (0c813h),hl		;b9e6   ; el paso de la musica
	ld a,(0c501h)		;b9e9   ; hay FM?
	inc a			;b9ec   ; FF?
	call nz,bateria_si		;b9ed   ; el FM, con bateria
	xor a			;b9f0
	ld (0c978h),a		;b9f1   ; volver a empezar al acabar
	ld (0c4f8h),a		;b9f4   ; ha acabado la cancion
	inc a			;b9f7
	ld (0c977h),a		;b9f8   ; en marcha
voces_limpias:		; Las voces de 0 a 6
	xor a			;b9fb
	ld (0c817h),a		;b9fc   ; la voz
voces_limpias_una:
	call voz_limpia		;b9ff   ; sin efectos y sin transportar
	ld hl,0c817h		;ba02   ; la voz
	inc (hl)			;ba05
	ld a,(hl)			;ba06
	cp 007h		;ba07
	jr nz,voces_limpias_una		;ba09
	ret			;ba0b
voz_limpia:		; Sin efectos y sin transportar
	call sin_efectos		;ba0c   ; FF en los cuatro
	xor a			;ba0f
	ld hl,0c82eh		;ba10   ; los semitonos
	jp a_la_voz		;ba13   ; guarda A en la tabla HL
bateria_si:		; El FM, con bateria
	ld a,00eh		;ba16   ; el registro 0E: bateria puesta
	ld e,020h		;ba18
	call fm_pon		;ba1a   ; el valor E en el registro A del FM
	ld a,e			;ba1d
	ld (0c970h),a		;ba1e   ; el registro de la bateria
	ld a,017h		;ba21
	ld e,020h		;ba23
	call fm_pon		;ba25   ; el valor E en el registro A del FM
	inc a			;ba28
	jp fm_pon		;ba29   ; el valor E en el registro A del FM
pistas:		; Avanza la del efecto y la de la musica
	ld a,(0c976h)		;ba2c   ; lo que suena: bit 0, el efecto; bit 1, la musica
	srl a		;ba2f
	push af			;ba31
	jr nc,pista_musica		;ba32
	ld a,001h		;ba34
	ld (0c975h),a		;ba36   ; la pista: 0, musica; 1, efecto
	call pista_efecto		;ba39   ; pista efecto
pista_musica:
	pop af			;ba3c
	srl a		;ba3d
	ret nc			;ba3f
	ld hl,(0c80fh)		;ba40   ; lo que queda, en la musica
	ld de,(0c813h)		;ba43   ; el paso de la musica
	or a			;ba47   ; el paso: cada cuadro se resta
	sbc hl,de		;ba48
	ld (0c80fh),hl		;ba4a   ; lo que queda, en la musica
	ret nc			;ba4d
	push hl			;ba4e
	ld a,000h		;ba4f
	ld (0c975h),a		;ba51   ; la musica
	call lee_ordenes		;ba54   ; hasta que haya que esperar
	pop hl			;ba57
	add hl,de			;ba58
	ld (0c80fh),hl		;ba59   ; lo que queda, en la musica
	ret			;ba5c
pista_efecto:
	ld hl,(0c811h)		;ba5d   ; lo que queda, en el efecto
	ld de,(0c815h)		;ba60   ; el paso del efecto
	or a			;ba64
	or a			;ba65
	sbc hl,de		;ba66
	ld (0c811h),hl		;ba68   ; lo que queda, en el efecto
	ret nc			;ba6b
	push hl			;ba6c
	ld a,001h		;ba6d
	ld (0c975h),a		;ba6f   ; la pista: 0, musica; 1, efecto
	call lee_ordenes		;ba72   ; hasta que haya que esperar
	pop hl			;ba75
	add hl,de			;ba76
	ld (0c811h),hl		;ba77   ; lo que queda, en el efecto
	ret			;ba7a
lee_ordenes:		; Hasta que haya que esperar
	call lee_partitura		;ba7b   ; el byte siguiente de la pista
	cp 0feh		;ba7e   ; FE: el final
	jp z,acaba		;ba80   ; el final de la pista
	ld b,a			;ba83
	and 0c0h		;ba84   ; C0 en adelante, una orden
	cp 0c0h		;ba86
	jr z,orden		;ba88
	ld a,b			;ba8a
	and 01fh		;ba8b   ; la voz
	ld hl,0c975h		;ba8d   ; la pista: 0, musica; 1, efecto
	dec (hl)			;ba90
	jr nz,lee_nota		;ba91
	add a,007h		;ba93   ; las del efecto van de la 7 a la 9
lee_nota:
	inc (hl)			;ba95
	ld (0c817h),a		;ba96   ; la voz
	call lee_partitura		;ba99   ; el byte siguiente de la pista
	cp 03fh		;ba9c   ; 3F: callar esta voz
	jp z,calla_y_sigue		;ba9e   ; calla y sigue
	add a,018h		;baa1   ; mas 24 semitonos
	ld b,a			;baa3
	ld hl,0c82eh		;baa4   ; los semitonos
	call de_la_voz		;baa7   ; y los de la voz
	add a,b			;baaa
	call nota		;baab   ; la nota A en esta voz
	jr lee_ordenes		;baae
orden:
	ld a,b			;bab0
	and 03fh		;bab1
	jr z,$+45		;bab3   ; C0: esperar
	cp 031h		;bab5   ; F1: el paso
	jr z,$+57		;bab7
	cp 032h		;bab9   ; F2: el instrumento
	jr z,$+76		;babb
	sub 033h		;babd   ; de F3 a FA, un byte en una tabla
	ld h,000h		;babf   ; en dieciseis bits
	ld l,a			;bac1
	add hl,hl			;bac2   ; por 2
	ld de,0bad0h		;bac3   ; de la F3 a la FA
	add hl,de			;bac6   ; su sitio en la tabla
	ld a,(hl)			;bac7
	inc hl			;bac8
	ld h,(hl)			;bac9
	ld l,a			;baca
	call valor_de_voz		;bacb   ; la voz y su valor, a la tabla HL
	jr lee_ordenes		;bace

; ----------------------------------------------------------------------
; DATOS t_tablas: De la F3 a la FA: volumen, semitonos y otras seis
;   0xbad0..0xbae0  (16 bytes)
DATA_t_tablas:
	defw 0c824h,0c82eh,0c838h,0c842h	; bad0
	defw 0c84ch,0c856h,0c860h,0c86ah	; bad8

; ======================================================================
; CODIGO 0xbae0..0xbb59  (121 bytes)
; ======================================================================


orden_espera:		; Lo que hay que esperar, por 64
	call lee_partitura		;bae0   ; el byte siguiente de la pista
	ld h,a			;bae3
	ld l,000h		;bae4
	srl h		;bae6
	rr l		;bae8
	srl h		;baea
	rr l		;baec
	ex de,hl			;baee
	ret			;baef
orden_paso:		; Cuanto se resta en cada cuadro
	ld hl,0c813h		;baf0   ; el paso de la musica
	ld a,(0c975h)		;baf3   ; la pista: 0, musica; 1, efecto
	or a			;baf6   ; cero?
	jr z,orden_paso_ya		;baf7
	inc hl			;baf9
	inc hl			;bafa
orden_paso_ya:
	call lee_partitura		;bafb   ; el byte siguiente de la pista
	ld (hl),a			;bafe
	inc hl			;baff
	call lee_partitura		;bb00   ; el byte siguiente de la pista
	ld (hl),a			;bb03
	jp lee_ordenes		;bb04   ; hasta que haya que esperar
orden_instrumento:
	ld hl,0c81ah		;bb07   ; los instrumentos
	call valor_de_voz		;bb0a   ; la voz y su valor, a la tabla HL
	ld a,(0c975h)		;bb0d   ; la pista: 0, musica; 1, efecto
	or a			;bb10   ; cero?
	jr nz,instrumento_psg		;bb11
	ld a,(0c501h)		;bb13   ; hay FM?
	inc a			;bb16   ; FF?
	jr z,instrumento_psg		;bb17
	jp lee_ordenes		;bb19   ; hasta que haya que esperar
valor_de_voz:		; La voz y su valor, a la tabla HL
	call lee_partitura		;bb1c   ; el byte siguiente de la pista
	ld b,a			;bb1f
	ld a,(0c975h)		;bb20   ; la pista: 0, musica; 1, efecto
	or a			;bb23   ; cero?
	jr z,valor_de_voz_ya		;bb24
	ld a,007h		;bb26
	add a,b			;bb28
	ld b,a			;bb29
valor_de_voz_ya:
	ld a,b			;bb2a
	ld (0c817h),a		;bb2b   ; la voz
	call lee_partitura		;bb2e   ; el byte siguiente de la pista
	jp a_la_voz		;bb31   ; guarda A en la tabla HL
instrumento_psg:		; En el PSG un instrumento es una lista de efectos
	call sin_efectos		;bb34   ; FF en los cuatro
	ld hl,0c81ah		;bb37   ; los instrumentos
	call de_la_voz		;bb3a   ; el byte de esta voz en la tabla HL
	ld h,000h		;bb3d   ; en dieciseis bits
	ld l,a			;bb3f
	add hl,hl			;bb40   ; por 2
	ld de,0c3a5h		;bb41   ; los instrumentos
	add hl,de			;bb44
	ld e,(hl)			;bb45   ; una direccion
	inc hl			;bb46
	ld d,(hl)			;bb47
instrumento_sigue:
	ld a,(de)			;bb48
	inc de			;bb49
	push de			;bb4a
	ld h,000h		;bb4b   ; en dieciseis bits
	ld l,a			;bb4d
	add hl,hl			;bb4e   ; por 2
	ld de,0bb59h		;bb4f   ; las cinco ordenes
	add hl,de			;bb52   ; su sitio en la tabla
	ld a,(hl)			;bb53
	inc hl			;bb54
	ld h,(hl)			;bb55
	ld l,a			;bb56
	pop de			;bb57
	jp (hl)			;bb58   ; a su rutina

; ----------------------------------------------------------------------
; DATOS t_instrumento: Las cinco ordenes: final, volumen, vibrato, caida y
;   temblor
;   0xbb59..0xbb63  (10 bytes)
DATA_t_instrumento:
	defw 0ba7bh,0bb63h,0bbb0h,0bbd2h,0bbech	; bb59

; ======================================================================
; CODIGO 0xbb63..0xbda6  (579 bytes)
; ======================================================================


ins_volumen:		; Como sube y baja el volumen
	xor a			;bb63
	ld hl,0c8b0h		;bb64   ; por donde va el volumen
	call a_la_voz		;bb67   ; guarda A en la tabla HL
	ld a,(de)			;bb6a
	inc de			;bb6b
	ld h,000h		;bb6c   ; en dieciseis bits
	ld l,a			;bb6e
	push hl			;bb6f
	pop bc			;bb70
	add hl,hl			;bb71   ; por 2
	add hl,bc			;bb72
	ld bc,0c3c5h		;bb73   ; su curva, de tres bytes
	add hl,bc			;bb76
	ld b,(hl)			;bb77
	inc hl			;bb78
	push hl			;bb79
	ld hl,0c824h		;bb7a   ; los volumenes
	call de_la_voz		;bb7d   ; el byte de esta voz en la tabla HL
	ld hl,0c87eh		;bb80   ; el volumen mas alto
	call a_la_voz		;bb83   ; guarda A en la tabla HL
	ld h,000h		;bb86
	ld l,b			;bb88
	add hl,hl			;bb89   ; por 16
	add hl,hl			;bb8a
	add hl,hl			;bb8b
	add hl,hl			;bb8c
	ld d,000h		;bb8d
	ld e,a			;bb8f
	add hl,de			;bb90
	ld de,0c2a5h		;bb91   ; el volumen de salida, segun el de la voz
	add hl,de			;bb94
	ld a,(hl)			;bb95
	ld hl,0c874h		;bb96   ; el volumen de salida
	call a_la_voz		;bb99   ; guarda A en la tabla HL
	pop hl			;bb9c
	ld a,(hl)			;bb9d
	inc hl			;bb9e
	push hl			;bb9f
	ld hl,0c888h		;bba0   ; cada cuanto sube
	call a_la_voz		;bba3   ; guarda A en la tabla HL
	pop hl			;bba6
	ld a,(hl)			;bba7
	ld hl,0c892h		;bba8   ; cada cuanto baja
	call a_la_voz		;bbab   ; guarda A en la tabla HL
	jr $-102		;bbae
ins_vibrato:
	xor a			;bbb0
	ld hl,0c8ech		;bbb1   ; por donde va el vibrato
	call a_la_voz		;bbb4   ; guarda A en la tabla HL
	ld a,(de)			;bbb7
	inc de			;bbb8
	ld hl,0c8bah		;bbb9   ; cuanto tarda
	call a_la_voz		;bbbc   ; guarda A en la tabla HL
	ld a,(de)			;bbbf
	inc de			;bbc0
	ld hl,0c8c4h		;bbc1   ; cada cuanto
	call a_la_voz		;bbc4   ; guarda A en la tabla HL
	ld a,(de)			;bbc7
	inc de			;bbc8
	ld hl,0c8ceh		;bbc9   ; y cuanto
	call a_la_voz		;bbcc   ; guarda A en la tabla HL
	jp instrumento_sigue		;bbcf   ; instrumento sigue
ins_caida:
	xor a			;bbd2
	ld hl,0c928h		;bbd3   ; por donde va la caida
	call a_la_voz		;bbd6   ; guarda A en la tabla HL
	ld a,(de)			;bbd9
	inc de			;bbda
	ld hl,0c90ah		;bbdb   ; cada cuanto
	call a_la_voz		;bbde   ; guarda A en la tabla HL
	ld a,(de)			;bbe1
	inc de			;bbe2
	ld hl,0c91eh		;bbe3   ; y cuanto baja
	call a_la_voz		;bbe6   ; guarda A en la tabla HL
	jp instrumento_sigue		;bbe9   ; instrumento sigue
ins_temblor:
	xor a			;bbec
	ld hl,0c964h		;bbed   ; por donde va el temblor
	call a_la_voz		;bbf0   ; guarda A en la tabla HL
	ld a,(de)			;bbf3
	inc de			;bbf4
	ld hl,0c932h		;bbf5   ; cuanto tarda
	call a_la_voz		;bbf8   ; guarda A en la tabla HL
	ld a,(de)			;bbfb
	inc de			;bbfc
	ld hl,0c93ch		;bbfd   ; cada cuanto
	call a_la_voz		;bc00   ; guarda A en la tabla HL
	ld a,(de)			;bc03
	inc de			;bc04
	ld hl,0c946h		;bc05   ; y cuanto
	call a_la_voz		;bc08   ; guarda A en la tabla HL
	jp instrumento_sigue		;bc0b   ; instrumento sigue
sin_efectos:		; FF en los cuatro: esta voz no los lleva
	ld a,0ffh		;bc0e
	ld hl,0c8b0h		;bc10   ; por donde va el volumen
	call a_la_voz		;bc13   ; guarda A en la tabla HL
	ld hl,0c8ech		;bc16   ; por donde va el vibrato
	call a_la_voz		;bc19   ; guarda A en la tabla HL
	ld hl,0c928h		;bc1c   ; por donde va la caida
	call a_la_voz		;bc1f   ; guarda A en la tabla HL
	ld hl,0c964h		;bc22   ; por donde va el temblor
	jp a_la_voz		;bc25   ; guarda A en la tabla HL
acaba:		; El final de la pista
	ld a,(0c975h)		;bc28   ; la pista: 0, musica; 1, efecto
	cp 001h		;bc2b   ; el efecto?
	jr nz,acaba_musica		;bc2d
	ld hl,0c976h		;bc2f   ; lo que suena: bit 0, el efecto; bit 1, la musica
	ld a,(hl)			;bc32
	and 0feh		;bc33   ; ya no suena
	ld (hl),a			;bc35
	ld a,007h		;bc36
	ld (0c817h),a		;bc38   ; la voz
acaba_voz:
	call calla_voz		;bc3b   ; calla voz
	ld hl,0c817h		;bc3e   ; la voz
	inc (hl)			;bc41
	ld a,(hl)			;bc42
	cp 00ah		;bc43
	jr nz,acaba_voz		;bc45
	ret			;bc47
acaba_musica:
	ld hl,0c976h		;bc48   ; lo que suena: bit 0, el efecto; bit 1, la musica
	ld a,(hl)			;bc4b
	and 0fdh		;bc4c
	ld (hl),a			;bc4e
	xor a			;bc4f
	ld (0c977h),a		;bc50   ; la musica, en marcha
	ld (0c817h),a		;bc53   ; la voz
	inc a			;bc56
	ld (0c4f8h),a		;bc57   ; para pasar a la siguiente
acaba_musica_voz:
	call calla_voz		;bc5a   ; calla voz
	ld hl,0c817h		;bc5d   ; la voz
	inc (hl)			;bc60
	ld a,(hl)			;bc61
	cp 007h		;bc62
	ret z			;bc64
	jr acaba_musica_voz		;bc65
calla_y_sigue:
	call calla_voz		;bc67   ; calla voz
	jp lee_ordenes		;bc6a   ; hasta que haya que esperar
calla_voz:
	ld a,001h		;bc6d
	ld hl,0c8a6h		;bc6f   ; las voces calladas
	call a_la_voz		;bc72   ; guarda A en la tabla HL
	ld a,(0c975h)		;bc75   ; la pista: 0, musica; 1, efecto
	or a			;bc78   ; cero?
	jr nz,calla_psg		;bc79
	ld a,(0c501h)		;bc7b   ; hay FM?
	inc a			;bc7e   ; FF?
	jr z,calla_psg		;bc7f
	call canal		;bc81   ; el canal del chip de esta voz
	cp 006h		;bc84   ; la bateria no se calla
	ret z			;bc86
	ld d,020h		;bc87
	call fm_copia		;bc89   ; la copia del registro D
	and 0efh		;bc8c   ; el bit de sonar
	ld e,a			;bc8e
	jp fm_guarda		;bc8f   ; el valor E en el registro D del FM, mas el canal; y una copia
calla_psg:
	call canal		;bc92   ; el canal del chip de esta voz
	cp 003h		;bc95   ; solo hay tres
	ret nc			;bc97
	add a,008h		;bc98   ; su volumen
	ld e,000h		;bc9a
	out (0a0h),a		;bc9c   ; que registro del PSG
	ld a,e			;bc9e
	out (0a1h),a		;bc9f   ; y su valor
	ret			;bca1
nota:		; La nota A en esta voz
	ld (0c819h),a		;bca2   ; la nota
	xor a			;bca5
	ld hl,0c8a6h		;bca6   ; las voces calladas
	call a_la_voz		;bca9   ; guarda A en la tabla HL
	ld a,(0c975h)		;bcac   ; la pista: 0, musica; 1, efecto
	or a			;bcaf   ; cero?
	jr nz,nota_psg		;bcb0
	ld a,(0c501h)		;bcb2   ; hay FM?
	inc a			;bcb5   ; FF?
	jr nz,nota_fm		;bcb6
nota_psg:
	call canal		;bcb8   ; el canal del chip de esta voz
	cp 003h		;bcbb   ; solo hay tres
	ret nc			;bcbd
	call efectos_otra_vez		;bcbe   ; los efectos, desde el principio
	ld hl,(0c819h)		;bcc1   ; la nota
	ld h,000h		;bcc4   ; en dieciseis bits
	add hl,hl			;bcc6   ; por 2
	ld de,0c1e5h		;bcc7   ; los periodos
	add hl,de			;bcca
	push hl			;bccb
	call canal		;bccc   ; el canal del chip de esta voz
	add a,a			;bccf   ; por 2
	pop hl			;bcd0
	ld e,(hl)			;bcd1
	ld c,e			;bcd2
	inc hl			;bcd3
	call psg_pon		;bcd4   ; el byte bajo
	inc a			;bcd7
	ld e,(hl)			;bcd8
	ld b,e			;bcd9
	call psg_pon		;bcda   ; y el alto
	ld hl,0c8f6h		;bcdd   ; los periodos
	call a_la_voz_2		;bce0   ; apuntado, para el vibrato
	ld hl,0c824h		;bce3   ; los volumenes
	call de_la_voz		;bce6   ; el byte de esta voz en la tabla HL
	ld e,a			;bce9
	call canal		;bcea   ; el canal del chip de esta voz
	add a,008h		;bced   ; su volumen
psg_pon:		; El valor E en el registro A del PSG
	push af			;bcef
	out (0a0h),a		;bcf0   ; que registro del PSG
	ld a,e			;bcf2
	out (0a1h),a		;bcf3   ; y su valor
	pop af			;bcf5
	ret			;bcf6
efectos_otra_vez:		; Los que lleve, a su principio
	ld hl,0c8b0h		;bcf7   ; por donde va el volumen
	call de_la_voz		;bcfa   ; el byte de esta voz en la tabla HL
	inc a			;bcfd
	jr z,efectos_2		;bcfe
	xor a			;bd00
	call a_la_voz		;bd01   ; guarda A en la tabla HL
efectos_2:
	ld hl,0c8ech		;bd04   ; por donde va el vibrato
	call de_la_voz		;bd07   ; el byte de esta voz en la tabla HL
	inc a			;bd0a
	jr z,efectos_3		;bd0b
	xor a			;bd0d
	call a_la_voz		;bd0e   ; guarda A en la tabla HL
efectos_3:
	ld hl,0c928h		;bd11   ; por donde va la caida
	call de_la_voz		;bd14   ; el byte de esta voz en la tabla HL
	inc a			;bd17
	jr z,efectos_4		;bd18
	xor a			;bd1a
	call a_la_voz		;bd1b   ; guarda A en la tabla HL
efectos_4:
	ld hl,0c964h		;bd1e   ; por donde va el temblor
	call de_la_voz		;bd21   ; el byte de esta voz en la tabla HL
	inc a			;bd24
	ret z			;bd25
	xor a			;bd26
	jp a_la_voz		;bd27   ; guarda A en la tabla HL
nota_fm:
	call canal		;bd2a   ; el canal del chip de esta voz
	cp 006h		;bd2d   ; la voz 6 es la bateria
	jr z,golpe		;bd2f
	ld hl,(0c819h)		;bd31   ; la nota
	ld h,000h		;bd34   ; en dieciseis bits
	add hl,hl			;bd36   ; por 2
	ld de,0c10dh		;bd37   ; la octava y la nota
	add hl,de			;bd3a
	ld b,(hl)			;bd3b
	inc hl			;bd3c
	ld l,(hl)			;bd3d
	ld h,000h		;bd3e   ; en dieciseis bits
	add hl,hl			;bd40   ; por 2
	ld de,0c1cdh		;bd41   ; su frecuencia
	add hl,de			;bd44
	ld a,(hl)			;bd45
	inc hl			;bd46
	ld d,010h		;bd47   ; el byte bajo
	ld e,a			;bd49
	call fm_guarda		;bd4a   ; el valor E en el registro D del FM, mas el canal; y una copia
	ld a,(hl)			;bd4d
	sla b		;bd4e   ; por 2
	or b			;bd50
	push af			;bd51
	ld d,020h		;bd52   ; primero sin sonar
	ld e,a			;bd54
	call fm_guarda		;bd55   ; el valor E en el registro D del FM, mas el canal; y una copia
	pop af			;bd58
	or 010h		;bd59   ; y ahora sonando
	ld d,020h		;bd5b
	ld e,a			;bd5d
	call fm_guarda		;bd5e   ; el valor E en el registro D del FM, mas el canal; y una copia
	ld hl,0c81ah		;bd61   ; el instrumento, en el medio byte de arriba
	call de_la_voz		;bd64   ; el byte de esta voz en la tabla HL
	sla a		;bd67   ; por 16
	sla a		;bd69
	sla a		;bd6b
	sla a		;bd6d
	ld b,a			;bd6f
	ld hl,0c824h		;bd70   ; el volumen, al reves: 0 es lo mas fuerte
	call de_la_voz		;bd73   ; el byte de esta voz en la tabla HL
	ld c,a			;bd76
	ld hl,0c86ah		;bd77   ; lo que se suma al volumen
	call de_la_voz		;bd7a   ; el byte de esta voz en la tabla HL
	add a,c			;bd7d
	and 00fh		;bd7e
	ld c,a			;bd80
	xor a			;bd81
	call a_la_voz		;bd82   ; guarda A en la tabla HL
	ld a,00fh		;bd85
	sub c			;bd87
	or b			;bd88
	ld d,030h		;bd89
	ld e,a			;bd8b
	jp fm_guarda		;bd8c   ; el valor E en el registro D del FM, mas el canal; y una copia
golpe:		; Un golpe de bateria, segun la nota
	call volumen_golpe		;bd8f   ; el volumen al reves, en los dos medios bytes
	ld a,(0c819h)		;bd92   ; la nota
	sub 018h		;bd95   ; desde la 33
	sub 009h		;bd97
	ld h,000h		;bd99   ; en dieciseis bits
	ld l,a			;bd9b
	add hl,hl			;bd9c   ; por 2
	ld de,0bda6h		;bd9d   ; los cinco golpes
	add hl,de			;bda0   ; su sitio en la tabla
	ld a,(hl)			;bda1
	inc hl			;bda2
	ld h,(hl)			;bda3
	ld l,a			;bda4
	jp (hl)			;bda5   ; a su rutina

; ----------------------------------------------------------------------
; DATOS t_golpes: Los cinco golpes
;   0xbda6..0xbdb0  (10 bytes)
DATA_t_golpes:
	defw 0bdb0h,0bdbdh,0bdd2h,0bde7h,0bdfch	; bda6

; ======================================================================
; CODIGO 0xbdb0..0xc10d  (861 bytes)
; ======================================================================


golpe_bombo:
	ld d,0efh		;bdb0
	ld e,010h		;bdb2
	call da_golpe		;bdb4   ; apaga y enciende el bit de ese golpe
	ld e,c			;bdb7
	ld a,036h		;bdb8   ; el volumen del bombo
	jp fm_pon		;bdba   ; el valor E en el registro A del FM
golpe_caja:
	ld d,0f7h		;bdbd
	ld e,008h		;bdbf
	call da_golpe		;bdc1   ; apaga y enciende el bit de ese golpe
	ld hl,0c96eh		;bdc4   ; los volumenes de la bateria
	ld a,(hl)			;bdc7
	and 0f0h		;bdc8
	or c			;bdca
	ld (hl),a			;bdcb
	ld e,a			;bdcc
	ld a,037h		;bdcd   ; el volumen de la caja
	jp fm_pon		;bdcf   ; el valor E en el registro A del FM
golpe_tom:
	ld d,0fbh		;bdd2
	ld e,004h		;bdd4
	call da_golpe		;bdd6   ; apaga y enciende el bit de ese golpe
	ld hl,0c96fh		;bdd9   ; los volumenes de la bateria
	ld a,(hl)			;bddc
	and 00fh		;bddd
	or b			;bddf
	ld (hl),a			;bde0
	ld e,a			;bde1
	ld a,038h		;bde2   ; el volumen del tom
	jp fm_pon		;bde4   ; el valor E en el registro A del FM
golpe_plato:
	ld d,0fdh		;bde7
	ld e,002h		;bde9
	call da_golpe		;bdeb   ; apaga y enciende el bit de ese golpe
	ld hl,0c96fh		;bdee   ; los volumenes de la bateria
	ld a,(hl)			;bdf1
	and 0f0h		;bdf2
	or c			;bdf4
	ld (hl),a			;bdf5
	ld e,a			;bdf6
	ld a,038h		;bdf7   ; el volumen del plato
	jp fm_pon		;bdf9   ; el valor E en el registro A del FM
golpe_charles:
	ld d,0feh		;bdfc
	ld e,001h		;bdfe
golpe_charles_ya:
	call da_golpe		;be00   ; apaga y enciende el bit de ese golpe
	ld hl,0c96eh		;be03   ; los volumenes de la bateria
	ld a,(hl)			;be06
	and 00fh		;be07
	or b			;be09
	ld (hl),a			;be0a
	ld e,a			;be0b
	ld a,037h		;be0c   ; el volumen del charles
	jp fm_pon		;be0e   ; el valor E en el registro A del FM
volumen_golpe:		; El volumen al reves, en los dos medios bytes
	ld hl,0c824h		;be11   ; los volumenes
	call de_la_voz		;be14   ; el byte de esta voz en la tabla HL
	ld c,a			;be17
	ld hl,0c86ah		;be18   ; lo que se suma al volumen
	call de_la_voz		;be1b   ; el byte de esta voz en la tabla HL
	add a,c			;be1e
	and 00fh		;be1f
	push af			;be21
	xor a			;be22
	call a_la_voz		;be23   ; guarda A en la tabla HL
	pop af			;be26
	ld c,a			;be27
	ld a,00fh		;be28
	sub c			;be2a
	ld c,a			;be2b
	sla a		;be2c   ; por 16
	sla a		;be2e
	sla a		;be30
	sla a		;be32
	ld b,a			;be34
	ret			;be35
da_golpe:		; Apaga y enciende el bit de ese golpe
	ld hl,0c970h		;be36   ; el registro de la bateria
	ld a,(hl)			;be39
	and d			;be3a
	ld (hl),a			;be3b
	push af			;be3c
	push de			;be3d
	ld e,a			;be3e
	ld a,00eh		;be3f
	call fm_pon		;be41   ; el valor E en el registro A del FM
	pop de			;be44
	pop af			;be45
	or e			;be46
	ld e,a			;be47
	ld a,00eh		;be48
	jp fm_pon		;be4a   ; el valor E en el registro A del FM
efectos:		; Los de las voces que suenan en el PSG
	ld a,(0c501h)		;be4d   ; FF: sin FM
	inc a			;be50   ; con FM, solo los de los efectos
	jr nz,efectos_del_efecto		;be51
	xor a			;be53
	ld (0c817h),a		;be54   ; la voz
efectos_voz:
	ld hl,0c8a6h		;be57   ; las voces calladas
	call de_la_voz		;be5a   ; el byte de esta voz en la tabla HL
	or a			;be5d   ; callada?
	jr nz,efectos_voz_mas		;be5e
	call volumen_paso		;be60   ; la curva del volumen
	call vibrato_paso		;be63   ; el vibrato
	call caida_paso		;be66   ; la caida
	call temblor_paso		;be69   ; el temblor
efectos_voz_mas:
	ld hl,0c817h		;be6c   ; la voz
	inc (hl)			;be6f
	ld a,(hl)			;be70
	cp 003h		;be71
	jr z,efectos_del_efecto		;be73
	jr efectos_voz		;be75
efectos_del_efecto:
	ld a,(0c976h)		;be77   ; lo que suena: bit 0, el efecto; bit 1, la musica
	and 001h		;be7a
	ret z			;be7c
	ld a,007h		;be7d
	ld (0c817h),a		;be7f   ; la voz
efectos_del_efecto_voz:
	ld hl,0c8a6h		;be82   ; las voces calladas
	call de_la_voz		;be85   ; el byte de esta voz en la tabla HL
	or a			;be88
	jr nz,efectos_del_efecto_mas		;be89
	call volumen_paso		;be8b   ; la curva del volumen
	call vibrato_paso		;be8e   ; el vibrato
	call caida_paso		;be91   ; la caida
	call temblor_paso		;be94   ; el temblor
efectos_del_efecto_mas:
	ld hl,0c817h		;be97   ; la voz
	inc (hl)			;be9a
	ld a,(hl)			;be9b
	cp 00ah		;be9c
	jr nz,efectos_del_efecto_voz		;be9e
	ret			;bea0
volumen_paso:		; La curva del volumen: subir hasta el tope, y bajar hasta cero
	ld hl,0c8b0h		;bea1   ; por donde va el volumen
	call de_la_voz		;bea4   ; el byte de esta voz en la tabla HL
	cp 001h		;bea7   ; la primera parte?
	jr z,volumen_sube		;bea9
	cp 002h		;beab   ; la segunda?
	jr z,volumen_baja		;bead
	ld hl,0c874h		;beaf   ; el volumen de salida
	call de_la_voz		;beb2   ; el byte de esta voz en la tabla HL
	ld hl,0c824h		;beb5   ; los volumenes
	call a_la_voz		;beb8   ; guarda A en la tabla HL
	call volumen_pon		;bebb   ; el volumen A, en el PSG
	ld hl,0c8b0h		;bebe   ; por donde va el volumen
	call uno_mas		;bec1   ; uno mas
	xor a			;bec4
	ld hl,0c89ch		;bec5   ; la cuenta del volumen
	jp a_la_voz		;bec8   ; guarda A en la tabla HL
volumen_sube:
	ld hl,0c888h		;becb   ; cada cuanto sube
	call de_la_voz		;bece   ; el byte de esta voz en la tabla HL
	ld b,a			;bed1
	ld hl,0c89ch		;bed2   ; la cuenta del volumen
	call uno_mas		;bed5   ; uno mas
	cp b			;bed8   ; aun no toca
	ret nz			;bed9
	xor a			;beda
	call a_la_voz		;bedb   ; guarda A en la tabla HL
	ld hl,0c824h		;bede   ; los volumenes
	call uno_mas		;bee1   ; uno mas
	ld e,a			;bee4
	call volumen_pon		;bee5   ; el volumen A, en el PSG
	ld hl,0c87eh		;bee8   ; el volumen mas alto
	call de_la_voz		;beeb   ; el byte de esta voz en la tabla HL
	cp e			;beee   ; ha llegado al tope?
	ret nz			;beef
	ld hl,0c8b0h		;bef0   ; por donde va el volumen
	call uno_mas		;bef3   ; uno mas
volumen_baja:
	ld hl,0c892h		;bef6   ; cada cuanto baja
	call de_la_voz		;bef9   ; el byte de esta voz en la tabla HL
	ld b,a			;befc
	ld hl,0c89ch		;befd   ; la cuenta del volumen
	call de_la_voz		;bf00   ; el byte de esta voz en la tabla HL
	inc a			;bf03
	call a_la_voz		;bf04   ; guarda A en la tabla HL
	cp b			;bf07
	ret nz			;bf08
	xor a			;bf09
	call a_la_voz		;bf0a   ; guarda A en la tabla HL
	ld hl,0c824h		;bf0d   ; los volumenes
	call de_la_voz		;bf10   ; el byte de esta voz en la tabla HL
	or a			;bf13
	ret z			;bf14
	dec a			;bf15
	call a_la_voz		;bf16   ; guarda A en la tabla HL
volumen_pon:		; El volumen A, en el PSG
	push af			;bf19   ; guarda los registros
	push de			;bf1a
	push hl			;bf1b
	and 00fh		;bf1c
	ld e,a			;bf1e
	call canal		;bf1f   ; el canal del chip de esta voz
	add a,008h		;bf22
	out (0a0h),a		;bf24   ; que registro del PSG
	ld a,e			;bf26
	out (0a1h),a		;bf27   ; y su valor
	pop hl			;bf29   ; y los devuelve como estaban
	pop de			;bf2a
	pop af			;bf2b
	ret			;bf2c
vibrato_paso:		; El vibrato: espera, y va subiendo y bajando el tono
	ld hl,0c8ech		;bf2d   ; por donde va el vibrato
	call de_la_voz		;bf30   ; el byte de esta voz en la tabla HL
	cp 001h		;bf33   ; la primera parte?
	jr z,vibrato_espera		;bf35
	cp 002h		;bf37   ; la segunda?
	jr z,vibrato_baja		;bf39
	cp 003h		;bf3b   ; la tercera?
	jr z,vibrato_sube		;bf3d
	ld hl,0c8bah		;bf3f   ; lo que tarda el vibrato
	call de_la_voz		;bf42   ; el byte de esta voz en la tabla HL
	ld hl,0c8e2h		;bf45   ; la cuenta del vibrato
	call a_la_voz		;bf48   ; guarda A en la tabla HL
	ld hl,0c8ech		;bf4b   ; por donde va el vibrato
	jp uno_mas		;bf4e   ; uno mas
vibrato_espera:
	ld hl,0c8e2h		;bf51   ; la cuenta del vibrato
	call uno_menos		;bf54   ; uno menos
	or a			;bf57
	ret nz			;bf58
	ld hl,0c8ech		;bf59   ; por donde va el vibrato
	call uno_mas		;bf5c   ; uno mas
	ld hl,0c8c4h		;bf5f   ; cada cuanto, el vibrato
	call de_la_voz		;bf62   ; el byte de esta voz en la tabla HL
	ld hl,0c8e2h		;bf65   ; la cuenta del vibrato
	call a_la_voz		;bf68   ; guarda A en la tabla HL
	xor a			;bf6b
	ld hl,0c8d8h		;bf6c   ; los pasos dados
	jp a_la_voz		;bf6f   ; guarda A en la tabla HL
vibrato_baja:
	ld hl,0c8e2h		;bf72   ; la cuenta del vibrato
	call uno_menos		;bf75   ; uno menos
	or a			;bf78
	ret nz			;bf79
	ld hl,0c8c4h		;bf7a   ; cada cuanto, el vibrato
	call de_la_voz		;bf7d   ; el byte de esta voz en la tabla HL
	ld hl,0c8e2h		;bf80   ; la cuenta del vibrato
	call a_la_voz		;bf83   ; guarda A en la tabla HL
	ld hl,0c8f6h		;bf86   ; los periodos
	call de_la_voz_2		;bf89   ; los dos bytes de esta voz en la tabla HL
	inc bc			;bf8c   ; el tono, uno mas bajo
	call a_la_voz_2		;bf8d   ; guarda BC en la tabla HL
	call tono_pon		;bf90   ; el periodo BC, en el PSG
	ld hl,0c8d8h		;bf93   ; los pasos dados
	call uno_mas		;bf96   ; uno mas
	ld b,a			;bf99
	ld hl,0c8ceh		;bf9a   ; cuantos pasos, el vibrato
	call de_la_voz		;bf9d   ; el byte de esta voz en la tabla HL
	cp b			;bfa0
	ret nz			;bfa1
	xor a			;bfa2
	ld hl,0c8d8h		;bfa3   ; los pasos dados
	call a_la_voz		;bfa6   ; guarda A en la tabla HL
	ld hl,0c8ech		;bfa9   ; por donde va el vibrato
	jp uno_mas		;bfac   ; uno mas
vibrato_sube:
	ld hl,0c8e2h		;bfaf   ; la cuenta del vibrato
	call uno_menos		;bfb2   ; uno menos
	or a			;bfb5
	ret nz			;bfb6
	ld hl,0c8c4h		;bfb7   ; cada cuanto, el vibrato
	call de_la_voz		;bfba   ; el byte de esta voz en la tabla HL
	ld hl,0c8e2h		;bfbd   ; la cuenta del vibrato
	call a_la_voz		;bfc0   ; guarda A en la tabla HL
	ld hl,0c8f6h		;bfc3   ; los periodos
	call de_la_voz_2		;bfc6   ; los dos bytes de esta voz en la tabla HL
	dec bc			;bfc9   ; y uno mas alto
	call a_la_voz_2		;bfca   ; guarda BC en la tabla HL
	call tono_pon		;bfcd   ; el periodo BC, en el PSG
	ld hl,0c8d8h		;bfd0   ; los pasos dados
	call uno_mas		;bfd3   ; uno mas
	ld b,a			;bfd6
	ld hl,0c8ceh		;bfd7   ; cuantos pasos, el vibrato
	call de_la_voz		;bfda   ; el byte de esta voz en la tabla HL
	cp b			;bfdd
	ret nz			;bfde
	xor a			;bfdf
	ld hl,0c8d8h		;bfe0   ; los pasos dados
	call a_la_voz		;bfe3   ; guarda A en la tabla HL
	ld hl,0c8ech		;bfe6   ; por donde va el vibrato
	jp uno_menos		;bfe9   ; uno menos
caida_paso:		; La caida: el tono va cambiando siempre hacia el mismo lado
	ld hl,0c928h		;bfec   ; por donde va la caida
	call de_la_voz		;bfef   ; el byte de esta voz en la tabla HL
	cp 001h		;bff2   ; la primera parte?
	jr z,caida_ya		;bff4
	ld hl,0c90ah		;bff6   ; cada cuanto, la caida
	call de_la_voz		;bff9   ; el byte de esta voz en la tabla HL
	ld hl,0c914h		;bffc   ; la cuenta de la caida
	call a_la_voz		;bfff   ; guarda A en la tabla HL
	ld hl,0c928h		;c002   ; por donde va la caida
	jp uno_mas		;c005   ; uno mas
caida_ya:
	ld hl,0c914h		;c008   ; la cuenta de la caida
	call uno_menos		;c00b   ; uno menos
	or a			;c00e
	ret nz			;c00f
	ld hl,0c90ah		;c010   ; cada cuanto, la caida
	call de_la_voz		;c013   ; el byte de esta voz en la tabla HL
	ld hl,0c914h		;c016   ; la cuenta de la caida
	call a_la_voz		;c019   ; guarda A en la tabla HL
	ld hl,0c91eh		;c01c   ; cuanto cae
	call de_la_voz		;c01f   ; el byte de esta voz en la tabla HL
	ld hl,0c8f6h		;c022   ; los periodos
	call de_la_voz_2		;c025   ; los dos bytes de esta voz en la tabla HL
	neg		;c028   ; con el signo cambiado
	add a,c			;c02a
	ld c,a			;c02b
	ld a,b			;c02c
	adc a,000h		;c02d
	ld b,a			;c02f
	call a_la_voz_2		;c030   ; guarda BC en la tabla HL
tono_pon:		; El periodo BC, en el PSG
	call canal		;c033   ; el canal del chip de esta voz
	add a,a			;c036   ; por 2
	ld e,c			;c037
	push af			;c038
	out (0a0h),a		;c039   ; que registro del PSG
	ld a,e			;c03b
	out (0a1h),a		;c03c   ; y su valor
	pop af			;c03e
	inc a			;c03f
	ld e,b			;c040
	out (0a0h),a		;c041   ; que registro del PSG
	ld a,e			;c043
	out (0a1h),a		;c044   ; y su valor
	ret			;c046
temblor_paso:		; El temblor: el volumen, arriba y abajo
	ld hl,0c964h		;c047   ; por donde va el temblor
	call de_la_voz		;c04a   ; el byte de esta voz en la tabla HL
	cp 001h		;c04d   ; la primera parte?
	jr z,temblor_espera		;c04f
	cp 002h		;c051   ; la segunda?
	jr z,temblor_baja		;c053
	cp 003h		;c055   ; la tercera?
	jr z,temblor_sube		;c057
	ld hl,0c932h		;c059   ; lo que tarda el temblor
	call de_la_voz		;c05c   ; el byte de esta voz en la tabla HL
	ld hl,0c95ah		;c05f   ; la cuenta del temblor
	call a_la_voz		;c062   ; guarda A en la tabla HL
	ld hl,0c964h		;c065   ; por donde va el temblor
	jp uno_mas		;c068   ; uno mas
temblor_espera:
	ld hl,0c95ah		;c06b   ; la cuenta del temblor
	call uno_menos		;c06e   ; uno menos
	or a			;c071
	ret nz			;c072
	ld hl,0c964h		;c073   ; por donde va el temblor
	call uno_mas		;c076   ; uno mas
	ld hl,0c93ch		;c079   ; cada cuanto, el temblor
	call de_la_voz		;c07c   ; el byte de esta voz en la tabla HL
	ld hl,0c95ah		;c07f   ; la cuenta del temblor
	call a_la_voz		;c082   ; guarda A en la tabla HL
	xor a			;c085
	ld hl,0c950h		;c086   ; los pasos dados
	jp a_la_voz		;c089   ; guarda A en la tabla HL
temblor_baja:
	ld hl,0c95ah		;c08c   ; la cuenta del temblor
	call uno_menos		;c08f   ; uno menos
	or a			;c092
	ret nz			;c093
	ld hl,0c93ch		;c094   ; cada cuanto, el temblor
	call de_la_voz		;c097   ; el byte de esta voz en la tabla HL
	ld hl,0c95ah		;c09a   ; la cuenta del temblor
	call a_la_voz		;c09d   ; guarda A en la tabla HL
	ld hl,0c824h		;c0a0   ; los volumenes
	call de_la_voz		;c0a3   ; el byte de esta voz en la tabla HL
	or a			;c0a6
	jr z,temblor_baja_ya		;c0a7
	dec a			;c0a9
	call a_la_voz		;c0aa   ; guarda A en la tabla HL
	call volumen_pon		;c0ad   ; el volumen A, en el PSG
temblor_baja_ya:
	ld hl,0c950h		;c0b0   ; los pasos dados
	call uno_mas		;c0b3   ; uno mas
	ld b,a			;c0b6
	ld hl,0c946h		;c0b7   ; cuantos pasos, el temblor
	call de_la_voz		;c0ba   ; el byte de esta voz en la tabla HL
	cp b			;c0bd
	ret nz			;c0be
	xor a			;c0bf
	ld hl,0c950h		;c0c0   ; los pasos dados
	call a_la_voz		;c0c3   ; guarda A en la tabla HL
	ld hl,0c964h		;c0c6   ; por donde va el temblor
	jp uno_mas		;c0c9   ; uno mas
temblor_sube:
	ld hl,0c95ah		;c0cc   ; la cuenta del temblor
	call uno_menos		;c0cf   ; uno menos
	or a			;c0d2
	ret nz			;c0d3
	ld hl,0c93ch		;c0d4   ; cada cuanto, el temblor
	call de_la_voz		;c0d7   ; el byte de esta voz en la tabla HL
	ld hl,0c95ah		;c0da   ; la cuenta del temblor
	call a_la_voz		;c0dd   ; guarda A en la tabla HL
	ld hl,0c824h		;c0e0   ; los volumenes
	call de_la_voz		;c0e3   ; el byte de esta voz en la tabla HL
	cp 00fh		;c0e6   ; 15 es lo maximo
	jr nc,temblor_sube_ya		;c0e8
	inc a			;c0ea
	call a_la_voz		;c0eb   ; guarda A en la tabla HL
	call volumen_pon		;c0ee   ; el volumen A, en el PSG
temblor_sube_ya:
	ld hl,0c950h		;c0f1   ; los pasos dados
	call uno_mas		;c0f4   ; uno mas
	ld b,a			;c0f7
	ld hl,0c946h		;c0f8   ; cuantos pasos, el temblor
	call de_la_voz		;c0fb   ; el byte de esta voz en la tabla HL
	cp b			;c0fe
	ret nz			;c0ff
	xor a			;c100
	ld hl,0c950h		;c101   ; los pasos dados
	call a_la_voz		;c104   ; guarda A en la tabla HL
	ld hl,0c964h		;c107   ; por donde va el temblor
	jp uno_menos		;c10a   ; uno menos

; ----------------------------------------------------------------------
; DATOS t_notas_fm: Para el FM: la octava y la nota, por cada una de las 96
;   0xc10d..0xc1cd  (192 bytes)
DATA_t_notas_fm:
	defb 000h,000h,000h,001h,000h,002h,000h,003h,000h,004h,000h,005h,000h,006h,000h,007h,000h,008h,000h,009h,000h,00ah,000h,00bh	; c10d  ........................
	defb 001h,000h,001h,001h,001h,002h,001h,003h,001h,004h,001h,005h,001h,006h,001h,007h,001h,008h,001h,009h,001h,00ah,001h,00bh	; c125  ........................
	defb 002h,000h,002h,001h,002h,002h,002h,003h,002h,004h,002h,005h,002h,006h,002h,007h,002h,008h,002h,009h,002h,00ah,002h,00bh	; c13d  ........................
	defb 003h,000h,003h,001h,003h,002h,003h,003h,003h,004h,003h,005h,003h,006h,003h,007h,003h,008h,003h,009h,003h,00ah,003h,00bh	; c155  ........................
	defb 004h,000h,004h,001h,004h,002h,004h,003h,004h,004h,004h,005h,004h,006h,004h,007h,004h,008h,004h,009h,004h,00ah,004h,00bh	; c16d  ........................
	defb 005h,000h,005h,001h,005h,002h,005h,003h,005h,004h,005h,005h,005h,006h,005h,007h,005h,008h,005h,009h,005h,00ah,005h,00bh	; c185  ........................
	defb 006h,000h,006h,001h,006h,002h,006h,003h,006h,004h,006h,005h,006h,006h,006h,007h,006h,008h,006h,009h,006h,00ah,006h,00bh	; c19d  ........................
	defb 007h,000h,007h,001h,007h,002h,007h,003h,007h,004h,007h,005h,007h,006h,007h,007h,007h,008h,007h,009h,007h,00ah,007h,00bh	; c1b5  ........................

; ----------------------------------------------------------------------
; DATOS t_frecuencias: Las doce frecuencias del FM
;   0xc1cd..0xc1e5  (24 bytes)
DATA_t_frecuencias:
	defw 000abh,000b5h,000c0h,000cch,000d8h,000e5h,000f2h,00101h,00110h,00120h,00131h,00143h	; c1cd

; ----------------------------------------------------------------------
; DATOS t_periodos: Los 96 periodos del PSG
;   0xc1e5..0xc2a5  (192 bytes)
DATA_t_periodos:
	defw 00d5dh,00c9ch,00be7h,00b3ch,00a9bh,00a02h,00973h,008ebh,0086bh,007f2h,00780h,00714h	; c1e5
	defw 006afh,0064eh,005f4h,0059eh,0054eh,00501h,004bah,00476h,00436h,003f9h,003c0h,0038ah	; c1fd
	defw 00357h,00327h,002fah,002cfh,002a7h,00281h,0025dh,0023bh,0021bh,001fdh,001e0h,001c5h	; c215
	defw 001ach,00194h,0017dh,00168h,00153h,00140h,0012eh,0011dh,0010dh,000feh,000f0h,000e3h	; c22d
	defw 000d6h,000cah,000beh,000b4h,000aah,000a0h,00097h,0008fh,00087h,0007fh,00078h,00071h	; c245
	defw 0006bh,00065h,0005fh,0005ah,00055h,00050h,0004ch,00047h,00043h,00040h,0003ch,00039h	; c25d
	defw 00035h,00032h,00030h,0002dh,0002ah,00028h,00026h,00024h,00022h,00020h,0001eh,0001ch	; c275
	defw 0001bh,00019h,00018h,00016h,00015h,00014h,00013h,00012h,00011h,00010h,0000fh,0000eh	; c28d

; ----------------------------------------------------------------------
; DATOS t_volumenes: El volumen que sale: una fila por el de la voz y una
;   columna por el de la curva
;   0xc2a5..0xc3a5  (256 bytes)
DATA_t_volumenes:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c2a5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h	; c2b5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,002h	; c2c5  ................
	defb 000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,002h,002h,002h,002h,002h,003h	; c2d5  ................
	defb 000h,000h,000h,000h,001h,001h,001h,001h,002h,002h,002h,002h,003h,003h,003h,004h	; c2e5  ................
	defb 000h,000h,000h,001h,001h,001h,002h,002h,002h,003h,003h,003h,004h,004h,004h,005h	; c2f5  ................
	defb 000h,000h,000h,001h,001h,002h,002h,002h,003h,003h,004h,004h,004h,005h,005h,006h	; c305  ................
	defb 000h,000h,000h,001h,001h,002h,002h,003h,003h,004h,004h,005h,005h,006h,006h,007h	; c315  ................
	defb 000h,000h,001h,001h,002h,002h,003h,003h,004h,004h,005h,005h,006h,006h,007h,008h	; c325  ................
	defb 000h,000h,001h,001h,002h,003h,003h,004h,004h,005h,006h,006h,007h,007h,008h,009h	; c335  ................
	defb 000h,000h,001h,002h,002h,003h,004h,004h,005h,006h,006h,007h,008h,008h,009h,00ah	; c345  ................
	defb 000h,000h,001h,002h,002h,003h,004h,005h,005h,006h,007h,008h,008h,009h,00ah,00bh	; c355  ................
	defb 000h,000h,001h,002h,003h,004h,004h,005h,006h,007h,008h,008h,009h,00ah,00bh,00ch	; c365  ................
	defb 000h,000h,001h,002h,003h,004h,005h,006h,006h,007h,008h,009h,00ah,00bh,00ch,00dh	; c375  ................
	defb 000h,000h,001h,002h,003h,004h,005h,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh	; c385  ................
	defb 000h,001h,002h,003h,004h,005h,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,00fh	; c395  ................

; ----------------------------------------------------------------------
; DATOS t_instrumentos: Donde esta cada uno de los dieciseis
;   0xc3a5..0xc3c5  (32 bytes)
DATA_t_instrumentos:
	defw 0c3f5h,0c400h,0c40bh,0c416h,0c421h,0c42ch,0c437h,0c442h	; c3a5
	defw 0c44dh,0c458h,0c463h,0c46eh,0c479h,0c484h,0c48fh,0c49ah	; c3b5

; ----------------------------------------------------------------------
; DATOS t_curvas: Dieciseis curvas de volumen: tope, cada cuanto sube y cada
;   cuanto baja
;   0xc3c5..0xc3f5  (48 bytes)
DATA_t_curvas:
	defb 00eh,002h,008h	; c3c5
	defb 00ch,003h,005h	; c3c8
	defb 00eh,001h,004h	; c3cb
	defb 00eh,001h,003h	; c3ce
	defb 00eh,001h,003h	; c3d1
	defb 00eh,001h,003h	; c3d4
	defb 00eh,001h,003h	; c3d7
	defb 00eh,001h,003h	; c3da
	defb 00eh,001h,003h	; c3dd
	defb 00eh,001h,003h	; c3e0
	defb 00eh,001h,003h	; c3e3
	defb 00eh,001h,003h	; c3e6
	defb 00eh,001h,003h	; c3e9
	defb 00eh,001h,003h	; c3ec
	defb 00eh,001h,003h	; c3ef
	defb 00eh,001h,003h	; c3f2

; ----------------------------------------------------------------------
; DATOS instrumentos: Los dieciseis, iguales salvo el numero de su curva
;   0xc3f5..0xc4a5  (176 bytes)
DATA_instrumentos:
	defb 001h,000h,002h,008h,002h,002h,004h,008h,002h,002h,000h	; c3f5  ...........
	defb 001h,000h,002h,008h,002h,002h,004h,008h,002h,002h,000h	; c400  ...........
	defb 001h,000h,002h,008h,002h,002h,004h,008h,002h,002h,000h	; c40b  ...........
	defb 001h,000h,002h,008h,002h,002h,004h,008h,002h,002h,000h	; c416  ...........
	defb 001h,000h,002h,008h,002h,002h,004h,008h,002h,002h,000h	; c421  ...........
	defb 001h,000h,002h,008h,002h,002h,004h,008h,002h,002h,000h	; c42c  ...........
	defb 001h,000h,002h,008h,002h,002h,004h,008h,002h,002h,000h	; c437  ...........
	defb 001h,000h,002h,008h,002h,002h,004h,008h,002h,002h,000h	; c442  ...........
	defb 001h,000h,002h,008h,002h,002h,004h,008h,002h,002h,000h	; c44d  ...........
	defb 001h,000h,002h,008h,002h,002h,004h,008h,002h,002h,000h	; c458  ...........
	defb 001h,000h,002h,008h,002h,002h,004h,008h,002h,002h,000h	; c463  ...........
	defb 001h,000h,002h,008h,002h,002h,004h,008h,002h,002h,000h	; c46e  ...........
	defb 001h,000h,002h,008h,002h,002h,004h,008h,002h,002h,000h	; c479  ...........
	defb 001h,000h,002h,008h,002h,002h,004h,008h,002h,002h,000h	; c484  ...........
	defb 001h,000h,002h,008h,002h,002h,004h,008h,002h,002h,000h	; c48f  ...........
	defb 001h,000h,002h,008h,002h,002h,004h,008h,002h,002h,000h	; c49a  ...........

; ----------------------------------------------------------------------
; DATOS t_canciones: Solo hay una: C4A7
;   0xc4a5..0xc4a7  (2 bytes)
DATA_t_canciones:
	defw 0c4a7h	; c4a5  -> DATA_pitido

; ----------------------------------------------------------------------
; DATOS pitido: La unica cancion: el pitido de mover la mano, do, mi y sol en
;   tres voces
;   0xc4a7..0xc4f7  (80 bytes)
DATA_pitido:
	defb 0f6h,000h,000h	; c4a7
	defb 0f3h,000h,00fh	; c4aa
	defb 0f2h,000h,000h	; c4ad
	defb 0f4h,000h,00ch	; c4b0
	defb 0f1h,0c8h,000h	; c4b3
	defb 080h,018h,0f6h	; c4b6
	defb 001h,001h,0f3h	; c4b9
	defb 001h,00ah,0f2h	; c4bc
	defb 001h,000h,0f4h	; c4bf
	defb 001h,00ch,081h	; c4c2
	defb 03fh,0f6h,002h	; c4c5
	defb 002h,0f3h,002h	; c4c8
	defb 005h,0f2h,002h	; c4cb
	defb 000h,0f4h,002h	; c4ce
	defb 00ch,082h,03fh	; c4d1
	defb 0c0h,006h,080h	; c4d4
	defb 01ch,0c0h,006h	; c4d7
	defb 080h,01fh,0c0h	; c4da
	defb 006h,081h,018h	; c4dd
	defb 0c0h,006h,081h	; c4e0
	defb 01ch,0c0h,006h	; c4e3
	defb 081h,01fh,0c0h	; c4e6
	defb 006h,082h,018h	; c4e9
	defb 0c0h,006h,082h	; c4ec
	defb 01ch,0c0h,006h	; c4ef
	defb 082h,01fh,0c0h	; c4f2
	defb 030h,0feh	; c4f5

; ----------------------------------------------------------------------
; DATOS variables: Las del titulo, a cero en el fichero
;   0xc4f7..0xc50a  (19 bytes)
DATA_variables:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c4f7  ...................

; ----------------------------------------------------------------------
; DATOS relleno: Ceros: aqui no hay nada
;   0xc50a..0xc80a  (768 bytes)
DATA_relleno:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c50a  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c52a  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c54a  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c56a  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c58a  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c5aa  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c5ca  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c5ea  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c60a  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c62a  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c64a  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c66a  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c68a  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c6aa  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c6ca  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c6ea  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c70a  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c72a  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c74a  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c76a  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c78a  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c7aa  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c7ca  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0e8h	; c7ea  ................................
