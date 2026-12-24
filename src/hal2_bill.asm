; ==========================================================================
; Hal Game Collection Vol. 2 - HAL Laboratory (1990) - MSX2 - disco de 720 KB - bill
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x09ff9


; ----------------------------------------------------------------------
; Etiquetas que no caen en ninguna posicion emitida del listado
; (destinos fuera del binario o dentro de una instruccion).
; ----------------------------------------------------------------------
L_A2A1:	equ 0x0a2a1
L_A2B4:	equ 0x0a2b4
L_A2BD:	equ 0x0a2bd
L_A2D0:	equ 0x0a2d0
L_B053:	equ 0x0b053
L_B07C:	equ 0x0b07c
L_B170:	equ 0x0b170
L_B196:	equ 0x0b196
L_B1A0:	equ 0x0b1a0

; ----------------------------------------------------------------------
; DATOS cabecera: Lo que lee BLOAD: FE, de A000 a B54B, y se ejecuta en A000
;   (BILL.BAS no lo ejecuta al cargar: lo llama con USR0)
;   0x9ff9..0xa000  (7 bytes)
DATA_cabecera:
	defb 0feh	; 9ff9
	defw 0a000h,0b54bh,0a000h	; 9ffa  -> pon_gancho DATA_sobra pon_gancho

; ======================================================================
; CODIGO 0xa000..0xa010  (16 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL BILLAR, EN LA MEMORIA =====
; Es el codigo del cartucho Super Billiards, movido 0x2001 bytes: 0x80FE alli es 0xA0FF aqui, y asi hasta el final. Solo cambia el principio. En el cartucho las catorce ordenes se daban con CALL, que solo busca en los cartuchos; aqui, con CMD, que tiene un gancho en la memoria (H.CMD, 0xFE0D). Los nombres y los comentarios de lo que no cambia son los del desensamblado del cartucho.
; ----------------------------------------------------------------------
pon_gancho:		; Lo que llama USR0: se pone en H.CMD
	ld bc,00005h		;a000   ; cinco bytes
	ld de,0fe0dh		;a003   ; H.CMD
	ld hl,gancho		;a006
	ldir		;a009
	ret			;a00b
gancho:		; Lo que se copia en H.CMD: quita la direccion de vuelta, que daria "Illegal function call", y salta
	pop af			;a00c   ; fuera la vuelta al BASIC
	jp orden		;a00d

; ----------------------------------------------------------------------
; DATOS gancho_quinto: El quinto byte del gancho
;   0xa010..0xa011  (1 bytes)
DATA_gancho_quinto:
	defb 000h	; a010

; ======================================================================
; CODIGO 0xa011..0xa027  (22 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LAS ORDENES NUEVAS DEL BASIC =====
; ----------------------------------------------------------------------
orden:		; Cada CMD viene aqui con HL en el nombre. Lo busca, recoge los parametros y salta a su rutina
	ld (0a027h),hl		;a011   ; por donde va el programa
	ld c,01ch		;a014   ; catorce nombres, a dos bytes cada uno en la tabla
	ld de,0a09bh		;a016   ; los nombres
busca_nombre:
	ld hl,(0a027h)		;a019   ; el nombre, tal como esta en el programa
busca_letra:
	ld a,(de)			;a01c
	or a			;a01d
	jr z,$+25		;a01e   ; el 0 del final: es esta
	cp (hl)			;a020   ; es la misma letra?
	jr nz,$+8		;a021
	inc de			;a023
	inc hl			;a024
	jr busca_letra		;a025

; ----------------------------------------------------------------------
; DATOS por_donde_va: Donde esta el nombre en el programa
;   0xa027..0xa029  (2 bytes)
DATA_por_donde_va:
	defw 00000h	; a027

; ======================================================================
; CODIGO 0xa029..0xa05e  (53 bytes)
; ======================================================================


busca_siguiente:
	ld a,(de)			;a029   ; hasta el 0 de este nombre
	and a			;a02a
	inc de			;a02b
	jr nz,busca_siguiente		;a02c
	dec c			;a02e   ; dos menos
	dec c			;a02f
	jr nz,$-23		;a030   ; quedan nombres
	ld hl,(0a027h)		;a032
	scf			;a035   ; acarreo: no es de las nuestras
	ret			;a036
encontrada:
	push hl			;a037   ; HL ya esta detras del nombre
	ld hl,0a0ffh		;a038   ; el final de la tabla de direcciones
	ld b,000h		;a03b
	or a			;a03d
	sbc hl,bc		;a03e   ; menos lo que faltaba: la suya
	ld a,(hl)			;a040   ; su direccion
	inc hl			;a041
	ld h,(hl)			;a042
	ld l,a			;a043
	ex (sp),hl			;a044   ; a la pila, y el puntero del programa de vuelta
	call recoge_parametros		;a045   ; los parametros, a 0xE800
	ex (sp),hl			;a048   ; el puntero, a la pila otra vez
	ld de,vuelve_al_basic		;a049   ; por donde vuelve
	push de			;a04c
	push hl			;a04d   ; y encima, la rutina
	ld hl,0e800h		;a04e   ; HL = los parametros
	ei			;a051
	ret			;a052   ; a la rutina
vuelve_al_basic:
	pop hl			;a053   ; por donde sigue el programa
	and a			;a054   ; sin acarreo: atendida
	ret			;a055
recoge_parametros:		; Lo que va entre parentesis: valores hasta el punto y coma, y desde ahi las variables donde dejar los resultados. Dos bytes cada uno, en 0xE800
	dec hl			;a056   ; un caracter atras
	rst 10h			;a057   ; CHRGTR: el siguiente que no sea un espacio
	ret z			;a058   ; no lleva parametros
	ld ix,0e800h		;a059   ; ahi se dejan
	rst 8			;a05d   ; SYNCHR: tiene que venir un "("

; ----------------------------------------------------------------------
; DATOS parentesis: La letra "(" que comprueba el rst 8 de 0xA054
;   0xa05e..0xa05f  (1 bytes)
DATA_parentesis:
	defb 028h	; a05e

; ======================================================================
; CODIGO 0xa05f..0xa09b  (60 bytes)
; ======================================================================


parametro:
	cp 03bh		;a05f   ; un ";"?
	jr z,parametro_variables		;a061
	cp 029h		;a063   ; o el final?
	jr z,parametros_fin		;a065
parametro_valor:
	call 0542fh		;a067   ; FRMQNT de la ROM del BASIC: calcula la expresion, y la da entera en DE
	ld (ix+000h),e		;a06a   ; guardada
	ld (ix+001h),d		;a06d   ; y el byte alto
	inc ix		;a070
	inc ix		;a072
	ld a,(hl)			;a074
	cp 02ch		;a075   ; otro mas?
	jr nz,parametro		;a077   ; no: a ver que hay
	rst 10h			;a079   ; se salta la coma
	jr parametro_valor		;a07a   ; al siguiente
parametro_variables:
	rst 10h			;a07c   ; se salta el punto y coma
parametro_variable:
	cp 029h		;a07d   ; el final?
	jr z,parametros_fin		;a07f
parametro_direccion:
	call 05ea4h		;a081   ; PTRGET de la ROM del BASIC: donde esta la variable
	ld (ix+000h),e		;a084   ; su direccion
	ld (ix+001h),d		;a087   ; y el byte alto
	inc ix		;a08a
	inc ix		;a08c
	ld a,(hl)			;a08e
	cp 02ch		;a08f   ; otra mas?
	jr nz,parametro_variable		;a091   ; no: a ver que hay
	rst 10h			;a093   ; se salta la coma
	jr parametro_direccion		;a094   ; a la siguiente
parametros_fin:
	rst 10h			;a096   ; lo que hay detras del ")"
	ret z			;a097   ; nada mas: bien
	jp 04055h		;a098   ; sobra algo: "Syntax error"

; ----------------------------------------------------------------------
; DATOS n_ordenes: Los catorce nombres, acabados en 0: SYSI, AAA, SHOT, DDD,
;   PLACEQ, SCRTCH, POCKET, CLRBL, SCRI, BBB, JOY, TRIG, CCC y RES
;   0xa09b..0xa0e2  (71 bytes)
DATA_n_ordenes:
	defb 053h,059h,053h,049h,000h,041h,041h,041h,000h,053h,048h,04fh,054h,000h,044h,044h	; a09b  SYSI.AAA.SHOT.DD
	defb 044h,000h,050h,04ch,041h,043h,045h,051h,000h,053h,043h,052h,054h,043h,048h,000h	; a0ab  D.PLACEQ.SCRTCH.
	defb 050h,04fh,043h,04bh,045h,054h,000h,043h,04ch,052h,042h,04ch,000h,053h,043h,052h	; a0bb  POCKET.CLRBL.SCR
	defb 049h,000h,042h,042h,042h,000h,04ah,04fh,059h,000h,054h,052h,049h,047h,000h,043h	; a0cb  I.BBB.JOY.TRIG.C
	defb 043h,043h,000h,052h,045h,053h,000h	; a0db

; ----------------------------------------------------------------------
; DATOS n_final: Un FF: no lo mira nadie
;   0xa0e2..0xa0e3  (1 bytes)
DATA_n_final:
	defb 0ffh	; a0e2

; ----------------------------------------------------------------------
; DATOS t_ordenes: Y sus rutinas, en el mismo orden. La de RES es 0000:
;   reiniciar el ordenador
;   0xa0e3..0xa0ff  (28 bytes)
DATA_t_ordenes:
	defw 0a67ch,0a73ch,0a11ch,0a153h,0a177h,0a4b6h,0a0ffh	; a0e3
	defw 0a1aah,0a77bh,0a105h,0a189h,0a19ah,0a670h,00000h	; a0f1

; ======================================================================
; CODIGO 0xa0ff..0xa3a4  (677 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA PUERTA DE CADA ORDEN: de los parametros a las variables, y vuelta =====
; ----------------------------------------------------------------------
c_pocket:		; CMD POCKET(n): marca la tronera de la suerte, de 1 a 6; con 0, la quita
	ld a,(0e800h)		;a0ff   ; el numero
	jp marca_tronera		;a102
c_strset:		; CMD BBB(mando, demostracion; fuerza)
	ld a,(0e800h)		;a105   ; el mando que juega
	ld (0e822h),a		;a108   ; 0xE822
	ld a,(0e802h)		;a10b   ; juega solo?
	ld (0e821h),a		;a10e   ; 0xE821
	call elige_fuerza		;a111   ; hasta que se pulsa
	ld hl,(0e804h)		;a114   ; la variable
	ld (hl),c			;a117   ; la fuerza
	inc hl			;a118   ; el byte alto
	ld (hl),000h		;a119   ; un entero de dos bytes
	ret			;a11b
c_shot:		; CMD SHOT(vx, vy, rozamiento, demostracion; B(0), mando): el tiro entero. Vuelve cuando se paran todas, y en B(0)-B(6) deja como ha quedado cada bola
	ld a,(0e800h)		;a11c   ; la velocidad de la blanca, a lo ancho
	ld (0e849h),a		;a11f   ; 0xE849: a lo ancho, un byte con signo
	ld a,(0e802h)		;a122   ; y a lo alto
	ld (0e851h),a		;a125   ; 0xE851: a lo alto
	ld a,(0e804h)		;a128   ; el rozamiento
	ld (0e866h),a		;a12b   ; 0xE866
	ld a,(0e806h)		;a12e   ; juega solo?
	ld (0e821h),a		;a131   ; 0xE821
	call tira		;a134   ; el tiro
	ld hl,(0e808h)		;a137   ; B(0)
	ld de,0e859h		;a13a   ; como han quedado
	ld b,007h		;a13d   ; siete bolas
c_shot_bola:
	ld a,(de)			;a13f   ; una
	ld (hl),a			;a140   ; 255 en la mesa, o la tronera
	inc de			;a141
	inc hl			;a142   ; de dos bytes
	ld (hl),000h		;a143   ; el byte alto
	inc hl			;a145
	djnz c_shot_bola		;a146   ; hasta la 6
	ld hl,(0e80ah)		;a148   ; la ultima variable
	ld a,(0e822h)		;a14b   ; en la demostracion, el mando que se ha pulsado; o 255
	ld (hl),a			;a14e
	inc hl			;a14f
	ld (hl),000h		;a150   ; el byte alto
	ret			;a152
c_target:		; CMD DDD(mando, demostracion; dx, dy): la mira. Devuelve cuanto hay de la blanca a la mira
	ld a,(0e800h)		;a153   ; el mando que juega
	ld (0e822h),a		;a156   ; 0xE822
	ld a,(0e802h)		;a159   ; juega solo?
	ld (0e821h),a		;a15c   ; 0xE821
	call apunta		;a15f   ; hasta que se pulsa
	ld de,(0e868h)		;a162   ; a lo ancho
	ld hl,(0e804h)		;a166   ; su variable
	ld (hl),e			;a169
	inc hl			;a16a
	ld (hl),d			;a16b
	ld de,(0e86ah)		;a16c   ; y a lo alto
	ld hl,(0e806h)		;a170   ; la suya
	ld (hl),e			;a173
	inc hl			;a174
	ld (hl),d			;a175
	ret			;a176
c_placeq:		; CMD PLACEQ(x, y; vale): pone la blanca. Con x = 0, y es el mando y la pone el que juega
	ld de,0e868h		;a177   ; los dos parametros, a la posicion
	ld bc,00004h		;a17a   ; cuatro bytes
	ldir		;a17d   ; de 0xE800 a 0xE868
	call pon_blanca		;a17f   ; la pone
	ld hl,(0e804h)		;a182   ; -1 si vale, 0 si estorba
	ld (hl),e			;a185
	inc hl			;a186
	ld (hl),d			;a187
	ret			;a188
c_joy:		; CMD JOY(mando; direccion): solo cuando cambia
	ld a,(0e800h)		;a189   ; el mando
	ld (0e822h),a		;a18c   ; 0xE822
	call lee_rumbo_una_vez		;a18f   ; de 0 a 8
	ld hl,(0e802h)		;a192   ; la variable
	ld (hl),a			;a195
	inc hl			;a196
	ld (hl),000h		;a197   ; el byte alto
	ret			;a199
c_trig:		; CMD TRIG(mando; pulsado): solo cuando se acaba de pulsar
	ld a,(0e800h)		;a19a   ; el mando
	ld (0e822h),a		;a19d   ; 0xE822
	call lee_boton		;a1a0   ; 0 o 255
	ld hl,(0e802h)		;a1a3   ; la variable
	ld (hl),a			;a1a6
	inc hl			;a1a7
	ld (hl),a			;a1a8   ; repetido en los dos bytes: 0 o -1
	ret			;a1a9
c_clrbl:		; CMD CLRBL(; quedan): olvida las que han caido en este tiro. -1 si aun quedan bolas en la mesa
	call olvida_caidas		;a1aa   ; las caidas en este tiro
	ld hl,(0e800h)		;a1ad   ; la variable
	ld (hl),c			;a1b0
	inc hl			;a1b1
	ld (hl),c			;a1b2   ; los dos bytes
	ret			;a1b3

; ----------------------------------------------------------------------
; ===== EL TIRO =====
; ----------------------------------------------------------------------
tira:
	call espera_dos		;a1b4   ; dos cuadros
	ld hl,(0f3c3h)		;a1b7   ; T32ATR: los sprites
	ld de,00025h		;a1ba   ; la x del taco, el plano 9
	add hl,de			;a1bd   ; a la x del plano 9
	push hl			;a1be
	call 0004ah		;a1bf   ; BIOS RDVRM - Reads the content of VRAM | RDVRM: hasta donde se ha echado atras
	ld e,a			;a1c2
	sub 035h		;a1c3   ; lo que lo separa de la bola
	srl a		;a1c5   ; un cuarto por paso
	srl a		;a1c7   ; entre cuatro
	jr nz,tira_paso		;a1c9   ; y si no llega a uno
	inc a			;a1cb   ; uno al menos
tira_paso:
	ld d,a			;a1cc   ; lo que anda por paso
tira_taco:
	call espera_cuadro		;a1cd   ; un cuadro
	ld a,e			;a1d0
	sub d			;a1d1   ; mas cerca
	cp 035h		;a1d2   ; ha llegado a la bola?
	jr nc,tira_dibuja		;a1d4   ; todavia no
	ld a,035h		;a1d6   ; no la pasa
tira_dibuja:
	ld e,a			;a1d8
	pop hl			;a1d9
	push hl			;a1da
	call 0004dh		;a1db   ; BIOS WRTVRM - Writes data in VRAM | WRTVRM: la mitad de la punta
	inc hl			;a1de
	inc hl			;a1df
	inc hl			;a1e0
	inc hl			;a1e1
	add a,010h		;a1e2   ; 16 puntos mas alla
	call 0004dh		;a1e4   ; BIOS WRTVRM - Writes data in VRAM | WRTVRM: la otra
	ld a,e			;a1e7
	cp 035h		;a1e8   ; ha dado?
	jr nz,tira_taco		;a1ea   ; no: otro paso
	ld c,000h		;a1ec   ; la mira
	call quita_sprite		;a1ee   ; fuera
	call suena_taco		;a1f1   ; el golpe
tira_cuadro:		; Un paso de la fisica por cuadro, mientras se mueva alguna
	xor a			;a1f4   ; cero
	ld (0e820h),a		;a1f5   ; ninguna se mueve, de momento
	call fisica		;a1f8   ; las siete bolas
	call espera_cuadro		;a1fb   ; el cuadro siguiente
	call pon_bolas		;a1fe   ; y a sus sprites
	ld a,(0fc9bh)		;a201   ; INTFLG
	cp 003h		;a204   ; CTRL+STOP?
	jr z,tira_fin		;a206   ; si: fuera
	ld a,(0e820h)		;a208   ; se mueve alguna?
	and a			;a20b
	jr z,tira_fin		;a20c   ; ninguna: se acabo el tiro
	ld a,(0e821h)		;a20e   ; juega solo?
	and a			;a211
	jr z,tira_cuadro		;a212   ; no: otro cuadro
	ld hl,0e822h		;a214   ; si: mira los cuatro mandos
	ld (hl),003h		;a217   ; del 3 al 0
tira_mira_boton:
	ld a,(hl)			;a219   ; el mando que toca
	call lee_boton		;a21a   ; su boton?
	and a			;a21d
	jr nz,tira_fin		;a21e   ; si: se acaba
	ld hl,0e822h		;a220
	dec (hl)			;a223   ; del 3 al 0
	jp p,tira_mira_boton		;a224   ; el anterior
	jr tira_cuadro		;a227   ; ninguno: 0xE822 se queda en 255
tira_fin:
	call espera_dos		;a229   ; dos cuadros
	pop hl			;a22c   ; el taco
	dec hl			;a22d   ; a la y del plano 9
	ld bc,00009h		;a22e   ; nueve bytes: dos sprites y la y del tercero
	ld a,0c0h		;a231   ; fuera de la pantalla
	call 00056h		;a233   ; BIOS FILVRM - Fills VRAM with value | FILVRM
pon_bolas:		; Las siete, de su posicion a su sprite
	ld c,007h		;a236   ; de la 7 a la 1
pon_bola:
	push bc			;a238
	ld a,c			;a239
	dec a			;a23a   ; las bolas van de 0 a 6
	call pos1		;a23b   ; donde esta
	call a_puntos_1		;a23e   ; en puntos
	pop bc			;a241
	ld b,000h		;a242
	ld hl,0e858h		;a244   ; como esta
	add hl,bc			;a247
	ld a,(hl)			;a248
	and a			;a249
	jp p,pon_bola_otra		;a24a   ; en la mesa: se dibuja
	call pon_sprite		;a24d   ; el plano es uno mas
pon_bola_otra:
	dec c			;a250
	jr nz,pon_bola		;a251   ; hasta la blanca
	ret			;a253

; ----------------------------------------------------------------------
; ===== LA MIRA =====
; ----------------------------------------------------------------------
apunta:		; Mueve la mira hasta que se pulsa
	ld a,(0e821h)		;a254   ; juega solo?
	and a			;a257
	jr nz,apunta_solo		;a258   ; si
	xor a			;a25a   ; desde la blanca
	ld c,000h		;a25b   ; el plano de la mira
	ld de,0a45fh		;a25d   ; hasta donde puede ir
	call mueve		;a260   ; la mueve quien juega
	jr apunta_fin		;a263   ; y a restar
apunta_solo:		; La demostracion apunta siempre a la bola de numero mas bajo que quede
	xor a			;a265   ; la blanca
	call pos1		;a266   ; la blanca
	call a_puntos_1		;a269   ; en puntos
	call guarda_pareja1		;a26c   ; guardada
	xor a			;a26f
	ld c,a			;a270
	call pon_dibujo_sprite		;a271   ; la mira, otra vez el dibujo 0
	ld e,006h		;a274   ; desde la 6: la primera que se mira es la 1
	call bola_en_mesa		;a276   ; una que este en la mesa
	ld a,e			;a279   ; cual
	call pos2		;a27a   ; donde esta
	call a_puntos_2		;a27d   ; y en puntos
apunta_solo_paso:		; La lleva punto a punto
	ld c,000h		;a280   ; el plano 0
	call pon_sprite		;a282   ; la mira, dibujada
	ld hl,(0e86ch)		;a285   ; la bola
	ld de,(0e868h)		;a288   ; la mira
	and a			;a28c
	sbc hl,de		;a28d   ; cuanto falta a lo ancho
	push de			;a28f
	push af			;a290
	ld hl,(0e86eh)		;a291   ; y a lo alto
	ld de,(0e86ah)		;a294
	and a			;a298
	sbc hl,de		;a299   ; ya esta a su altura
	jr z,apunta_solo_x		;a29b   ; clavada
	jr c,$+4		;a29d   ; el salto cae en medio de una instruccion: ahi hay un `dec de`
	inc de			;a29f   ; un punto arriba
	jr c,$+29		;a2a0   ; nunca salta: su segundo byte es el `dec de`
	ld (0e86ah),de		;a2a2   ; un punto abajo o arriba
	pop af			;a2a6
	pop de			;a2a7
	jr z,apunta_solo_pon		;a2a8   ; a lo ancho ya esta
	jr apunta_solo_x_paso		;a2aa   ; y a lo ancho
apunta_solo_x:
	pop af			;a2ac
	pop de			;a2ad
	jr z,apunta_solo_ya		;a2ae   ; ya esta en la bola
apunta_solo_x_paso:
	jr c,$+4		;a2b0   ; lo mismo: a un `dec de` escondido
	inc de			;a2b2   ; un punto a la derecha
	jr c,$+29		;a2b3   ; nunca salta
apunta_solo_pon:
	ld (0e868h),de		;a2b5   ; su sitio nuevo
	ld hl,0a45fh		;a2b9   ; los limites de la mira
	call sin_salirse		;a2bc   ; sin salirse
	call espera_cuadro		;a2bf   ; un punto por cuadro
	jr apunta_solo_paso		;a2c2   ; otro punto
apunta_solo_ya:
	inc de			;a2c4   ; dos puntos a la derecha
	inc de			;a2c5
	ld (0e868h),de		;a2c6   ; asi la distancia no sale cero
	ld hl,(0e86ah)		;a2ca
	inc hl			;a2cd   ; y dos arriba
	inc hl			;a2ce
	ld (0e86ah),hl		;a2cf
	ld c,000h		;a2d2   ; el plano 0
	call pon_sprite		;a2d4   ; dibujada
	call pareja2_de_guardada		;a2d7   ; la blanca, para restar
apunta_fin:
	jp resta		;a2da   ; de la blanca a la mira

; ----------------------------------------------------------------------
; ===== PONER LA BLANCA =====
; ----------------------------------------------------------------------
pon_blanca:
	ld a,(0e868h)		;a2dd   ; x = 0: la pone el que juega
	and a			;a2e0
	jr nz,pon_blanca_mira		;a2e1   ; no: ya viene dada
	ld a,(0e86ah)		;a2e3   ; y el segundo parametro es su mando
	ld (0e822h),a		;a2e6   ; 0xE822
	ld a,(0e829h)		;a2e9   ; ya estaba en algun sitio?
	and a			;a2ec
	jr nz,pon_blanca_mueve		;a2ed   ; si: desde ahi
	ld hl,059c0h		;a2ef   ; no: en x = 179
	ld (0e829h),hl		;a2f2   ; la x de la blanca
	ld hl,039c0h		;a2f5   ; y = 115
	ld (0e839h),hl		;a2f8   ; y su y
pon_blanca_mueve:
	xor a			;a2fb   ; desde donde este la blanca
	ld c,004h		;a2fc   ; con el dibujo de una bola
	ld de,0a467h		;a2fe   ; solo en su zona
	call mueve		;a301   ; hasta que se pulsa
pon_blanca_mira:
	call pareja2_de_1		;a304   ; donde se quiere poner
	ld b,006h		;a307   ; contra las otras seis
pon_blanca_choca:
	push bc			;a309
	ld a,b			;a30a
	call pos1		;a30b   ; su posicion
	call se_tocan		;a30e   ; se tocan?
	pop bc			;a311
	jr c,pon_blanca_no		;a312   ; si: no vale
	djnz pon_blanca_choca		;a314   ; otra
	call pareja1_de_2		;a316   ; no toca ninguna
	ld c,000h		;a319   ; el plano 0
	call quita_sprite		;a31b   ; la mira, fuera
	ld c,001h		;a31e   ; el 1
	call pon_sprite		;a320   ; la blanca, en su sprite
	call a_medida		;a323   ; de puntos a su medida
	xor a			;a326   ; la bola 0
	call guarda_pos1		;a327   ; guardada
	ld a,0ffh		;a32a   ; en la mesa
	ld (0e859h),a		;a32c   ; 0xE859
	ld e,a			;a32f   ; -1: vale
	ld d,a			;a330
	ret			;a331
pon_blanca_no:
	call pareja1_de_2		;a332   ; lo que se queria
	call a_medida		;a335   ; a su medida
	xor a			;a338   ; la bola 0
	call guarda_pos1		;a339   ; se guarda igual, para empezar desde ahi la vez siguiente
	ld de,00000h		;a33c   ; 0: no vale
	ret			;a33f
bola_en_mesa:		; La siguiente a E que este en la mesa
	inc e			;a340
	ld a,e			;a341   ; de 1 a 6
	cp 007h		;a342   ; hay seis
	jr c,bola_en_mesa_mira		;a344   ; cabe
	ld e,001h		;a346   ; y vuelve a la 1
bola_en_mesa_mira:
	ld d,000h		;a348
	ld hl,0e859h		;a34a   ; como han quedado
	add hl,de			;a34d
	ld a,(hl)			;a34e   ; la suya
	and a			;a34f   ; esta
	ret m			;a350   ; no esta: otra
	jr bola_en_mesa		;a351   ; a por otra

; ----------------------------------------------------------------------
; ===== LA FUERZA =====
; ----------------------------------------------------------------------
elige_fuerza:		; El taco va y viene hasta que se pulsa. En C, de 15 a 127
	call espera_dos		;a353   ; dos cuadros
	ld hl,(0f3c3h)		;a356   ; T32ATR
	ld de,00024h		;a359   ; el plano 9
	add hl,de			;a35c
	push hl			;a35d
	ex de,hl			;a35e
	ld hl,0a3a4h		;a35f   ; el taco y la bola
	ld bc,0000ch		;a362   ; doce bytes: tres sprites
	call 0005ch		;a365   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM
	pop hl			;a368
	inc hl			;a369
	push hl			;a36a   ; de cuatro en cuatro, desde 15
	ld bc,0040fh		;a36b   ; B = 4, C = 15
elige_fuerza_paso:
	call espera_dos		;a36e   ; dos cuadros
	ld a,c			;a371
	add a,b			;a372   ; mas o menos
	ld c,a			;a373   ; la fuerza
	srl a		;a374   ; un punto por cada cuatro
	srl a		;a376   ; entre cuatro
	add a,035h		;a378   ; pegado a la bola
	pop hl			;a37a
	push hl			;a37b
	call 0004dh		;a37c   ; BIOS WRTVRM - Writes data in VRAM | WRTVRM
	inc hl			;a37f
	inc hl			;a380
	inc hl			;a381
	inc hl			;a382
	add a,010h		;a383   ; la otra mitad
	call 0004dh		;a385   ; BIOS WRTVRM - Writes data in VRAM | WRTVRM
	ld a,c			;a388
	cp 010h		;a389   ; ha llegado abajo?
	jr c,elige_fuerza_vuelve		;a38b   ; si
	cp 07fh		;a38d   ; o arriba?
	jr c,elige_fuerza_boton		;a38f   ; no
	ld a,(0e821h)		;a391   ; juega solo?
	and a			;a394
	jr nz,elige_fuerza_fin		;a395   ; si: al primer tope, con toda la fuerza
elige_fuerza_vuelve:
	xor a			;a397
	sub b			;a398   ; al reves
	ld b,a			;a399   ; a restar en vez de sumar, o al reves
elige_fuerza_boton:
	push bc			;a39a
	call lee_boton		;a39b   ; pulsado?
	pop bc			;a39e
	and a			;a39f
	jr z,elige_fuerza_paso		;a3a0   ; no: sigue
elige_fuerza_fin:
	pop hl			;a3a2
	ret			;a3a3

; ----------------------------------------------------------------------
; DATOS s_taco: Los tres sprites de abajo: las dos mitades del taco, rojo
;   oscuro, y la bola
;   0xa3a4..0xa3b0  (12 bytes)
DATA_s_taco:
	defb 098h,038h,008h,006h	; a3a4
	defb 098h,048h,00ch,006h	; a3a8
	defb 098h,02ah,004h,00eh	; a3ac

; ======================================================================
; CODIGO 0xa3b0..0xa44d  (157 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== MOVER ALGO POR LA MESA =====
; ----------------------------------------------------------------------
mueve:		; La mira o la blanca: el dibujo C, desde donde estuviera la bola A y sin salirse de DE, hasta que se pulsa
	push de			;a3b0
	push bc			;a3b1
	call pos1		;a3b2   ; donde esta
	call a_puntos_1		;a3b5   ; en puntos
	call pareja2_de_1		;a3b8   ; guardado
	pop bc			;a3bb
	ld a,c			;a3bc   ; el dibujo
	ld c,000h		;a3bd   ; el plano 0
	call pon_dibujo_sprite		;a3bf   ; su dibujo, en el plano 0
mueve_paso:
	ld c,000h		;a3c2   ; el plano 0
	call pon_sprite		;a3c4   ; en su sitio
	call lee_boton		;a3c7   ; el boton?
	and a			;a3ca   ; no
	jr z,mueve_lee		;a3cb
	pop hl			;a3cd   ; si: ahi se queda
	ret			;a3ce
mueve_lee:
	ld a,(0e822h)		;a3cf   ; el mando 3 es la bola del puerto 2
	cp 003h		;a3d2
	jr z,mueve_lee_bola		;a3d4   ; la bola
	call lee_rumbo		;a3d6   ; de 0 a 8
	add a,a			;a3d9   ; dos bytes
	ld e,a			;a3da
	ld d,000h		;a3db
	ld hl,0a44dh		;a3dd   ; cuanto se mueve
	add hl,de			;a3e0   ; su pareja
	ld c,(hl)			;a3e1   ; a lo ancho
	inc hl			;a3e2
	ld e,(hl)			;a3e3   ; a lo alto
	jr mueve_suma		;a3e4   ; a sumar
mueve_lee_bola:
	call lee_bola		;a3e6   ; lo que ha rodado
mueve_suma:
	ld hl,(0e868h)		;a3e9   ; la x
	ld a,c			;a3ec
	rlca			;a3ed   ; con signo
	sbc a,a			;a3ee   ; 00 o FF
	ld b,a			;a3ef
	add hl,bc			;a3f0   ; sumada
	ld (0e868h),hl		;a3f1   ; a lo ancho
	ld hl,(0e86ah)		;a3f4   ; la y
	ld a,e			;a3f7
	rlca			;a3f8   ; con signo
	sbc a,a			;a3f9
	ld d,a			;a3fa
	add hl,de			;a3fb   ; sumada
	ld (0e86ah),hl		;a3fc   ; y a lo alto
	pop hl			;a3ff
	push hl			;a400
	call sin_salirse		;a401   ; sin salirse
	jr mueve_paso		;a404   ; otra vez
sin_salirse:		; La tabla HL: x mas grande y mas pequena, y mas grande y mas pequena
	ld c,(hl)			;a406
	inc hl			;a407
	ld b,(hl)			;a408
	inc hl			;a409
	ex de,hl			;a40a
	ld hl,(0e868h)		;a40b   ; la x
	and a			;a40e
	sbc hl,bc		;a40f   ; se pasa por la derecha?
	jr c,sin_salirse_izquierda		;a411   ; no
	ld (0e868h),bc		;a413   ; en el borde
sin_salirse_izquierda:
	ex de,hl			;a417
	ld c,(hl)			;a418
	inc hl			;a419
	ld b,(hl)			;a41a
	inc hl			;a41b
	ex de,hl			;a41c
	ld hl,(0e868h)		;a41d   ; la x
	and a			;a420   ; o por la izquierda?
	sbc hl,bc		;a421   ; menos el borde
	jr nc,sin_salirse_arriba		;a423   ; no
	ld (0e868h),bc		;a425   ; en el borde
sin_salirse_arriba:
	ex de,hl			;a429
	ld c,(hl)			;a42a
	inc hl			;a42b
	ld b,(hl)			;a42c
	inc hl			;a42d
	ex de,hl			;a42e
	ld hl,(0e86ah)		;a42f   ; la y
	and a			;a432   ; o por arriba?
	sbc hl,bc		;a433   ; menos el borde
	jr c,sin_salirse_abajo		;a435   ; no
	ld (0e86ah),bc		;a437   ; en el borde
sin_salirse_abajo:
	ex de,hl			;a43b
	ld c,(hl)			;a43c
	inc hl			;a43d
	ld b,(hl)			;a43e
	inc hl			;a43f
	ex de,hl			;a440
	ld hl,(0e86ah)		;a441   ; la y
	and a			;a444   ; o por abajo?
	sbc hl,bc		;a445   ; menos el borde
	ret nc			;a447   ; no
	ld (0e86ah),bc		;a448   ; en el borde
	ret			;a44c

; ----------------------------------------------------------------------
; DATOS t_rumbos: Por cada direccion de GTSTCK, x e y: un punto. La y crece
;   hacia arriba
;   0xa44d..0xa45f  (18 bytes)
DATA_t_rumbos:
	defb 000h,000h	; a44d
	defb 000h,001h	; a44f
	defb 001h,001h	; a451
	defb 001h,000h	; a453
	defb 001h,0ffh	; a455
	defb 000h,0ffh	; a457
	defb 0ffh,0ffh	; a459
	defb 0ffh,000h	; a45b
	defb 0ffh,001h	; a45d

; ----------------------------------------------------------------------
; DATOS limites_mira: Hasta donde llega la mira: x de 23 a 232, y de 55 a 176
;   0xa45f..0xa467  (8 bytes)
DATA_limites_mira:
	defw 000e8h,00017h,000b0h,00037h	; a45f

; ----------------------------------------------------------------------
; DATOS limites_blanca: Y la blanca al ponerla: x de 179 a 226, y de 61 a 170
;   0xa467..0xa46f  (8 bytes)
DATA_limites_blanca:
	defw 000e2h,000b3h,000aah,0003dh	; a467

; ======================================================================
; CODIGO 0xa46f..0xa54d  (222 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA BOLA DEL PUERTO 2 (el mando) =====
; ----------------------------------------------------------------------
lee_bola:		; Lo que ha rodado: C a lo ancho, E a lo alto
	push af			;a46f
	ld a,00fh		;a470   ; registro 15 del PSG
	ld e,0cfh		;a472   ; puerto 2, con la patilla 8 a cero
	call 00093h		;a474   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	call lee_bola_eje		;a477   ; el primer eje
	ld c,a			;a47a   ; a lo ancho
	ld a,00fh		;a47b
	ld e,0efh		;a47d   ; y a uno
	call 00093h		;a47f   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	call lee_bola_eje		;a482   ; el otro
	neg		;a485   ; la y crece hacia arriba
	ld e,a			;a487   ; a lo alto
	push de			;a488
	ld a,00fh		;a489   ; registro 15
	ld e,0cfh		;a48b   ; la patilla 8 a cero
	call 00093h		;a48d   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG: otra vez a cero
	pop de			;a490
	pop af			;a491
	ret			;a492
lee_bola_eje:		; De -8 a 7
	ld a,00eh		;a493   ; registro 14
	call 00096h		;a495   ; BIOS RDPSG - Reads value from PSG-register | RDPSG
	and 00fh		;a498   ; las cuatro lineas de direccion
	xor 008h		;a49a   ; viene con 8 de mas
	bit 3,a		;a49c   ; negativo?
	ret z			;a49e   ; no
	or 0f0h		;a49f   ; con signo
	ret			;a4a1

; ----------------------------------------------------------------------
; ===== LAS BOLAS CAIDAS =====
; ----------------------------------------------------------------------
olvida_caidas:		; C = FF si queda alguna de las seis en la mesa
	ld hl,0e85ah		;a4a2   ; la bola 1
	ld b,006h		;a4a5   ; seis
	ld c,000h		;a4a7   ; ninguna, de momento
olvida_caida:
	ld a,(hl)			;a4a9
	and a			;a4aa
	jp m,olvida_caida_otra		;a4ab   ; esta en la mesa
	xor a			;a4ae
	ld (hl),a			;a4af   ; caida, y ya contada: 0
olvida_caida_otra:
	inc hl			;a4b0
	or c			;a4b1   ; se juntan todas
	ld c,a			;a4b2
	djnz olvida_caida		;a4b3
	ret			;a4b5
c_scrtch:		; CMD SCRTCH: se ha colado la blanca. Las que han caido en este mismo tiro vuelven a la mesa
	ld hl,0004bh		;a4b6   ; a su punto: x = 75
	ld (0e86ch),hl		;a4b9   ; 0xE86C
	ld hl,00073h		;a4bc   ; y = 115
	ld (0e86eh),hl		;a4bf   ; 0xE86E
	ld hl,0e85ah		;a4c2   ; desde la bola 1
	ld b,001h		;a4c5   ; su numero
repone:
	ld a,(hl)			;a4c7   ; como esta
	and a			;a4c8
	jr z,repone_siguiente		;a4c9   ; cayo antes: no vuelve
	jp m,repone_siguiente		;a4cb   ; esta en la mesa
	push hl			;a4ce
repone_mira:
	ld c,006h		;a4cf   ; contra todas las demas
repone_choca:
	ld a,c			;a4d1
	cp b			;a4d2   ; consigo misma, no
	jr z,repone_otra		;a4d3   ; si
	push bc			;a4d5
	call pos1		;a4d6   ; donde esta la otra
	call se_tocan		;a4d9   ; se tocan?
	jr nc,repone_no_choca		;a4dc   ; no
	ld hl,(0e86ch)		;a4de   ; si: un punto a la izquierda
	dec hl			;a4e1
	pop bc			;a4e2
	call repone_fila		;a4e3   ; o mas arriba, si no cabe
	jr repone_mira		;a4e6   ; y otra vez contra todas
repone_no_choca:
	pop bc			;a4e8
repone_otra:
	dec c			;a4e9
	jp p,repone_choca		;a4ea   ; hasta la blanca
	call pareja1_de_2		;a4ed   ; a la primera pareja
	push bc			;a4f0   ; su plano es uno mas
	ld c,b			;a4f1
	inc c			;a4f2
	call pon_sprite		;a4f3   ; dibujada
	call a_medida		;a4f6   ; de puntos a su medida
	pop bc			;a4f9
	pop hl			;a4fa
	push hl			;a4fb
	push bc			;a4fc
	ld (hl),0ffh		;a4fd   ; en la mesa
	ld a,b			;a4ff   ; su numero
	call guarda_pos1		;a500   ; guardada
	ld hl,(0e86ch)		;a503   ; la x
	ld de,0fff4h		;a506   ; la siguiente, 12 puntos a la izquierda
	add hl,de			;a509   ; menos 12
	call repone_fila		;a50a   ; si cabe
	pop bc			;a50d
	pop hl			;a50e
repone_siguiente:
	inc hl			;a50f
	inc b			;a510
	ld a,b			;a511
	cp 007h		;a512   ; las seis
	jr nz,repone		;a514   ; falta alguna
	ret			;a516
repone_fila:
	ld (0e86ch),hl		;a517   ; la x que se quiere
	ld de,0001dh		;a51a   ; x menor que 29?
	ex de,hl			;a51d
	and a			;a51e
	sbc hl,de		;a51f   ; 29 menos la x
	ret c			;a521   ; cabe
	ld hl,0004bh		;a522   ; no: vuelve a 75
	ld (0e86ch),hl		;a525   ; otra vez a la derecha
	ld hl,(0e86eh)		;a528   ; la y
	ld de,0fff4h		;a52b   ; y 12 puntos mas abajo
	add hl,de			;a52e   ; menos 12
	ld (0e86eh),hl		;a52f
	ret			;a532
marca_tronera:		; La tronera A, en el plano 12
	add a,a			;a533   ; cuatro bytes
	add a,a			;a534
	ld c,a			;a535   ; el numero, por cuatro
	ld b,000h		;a536
	call espera_dos		;a538   ; dos cuadros
	ld de,00030h		;a53b   ; el plano 12
	ld hl,(0f3c3h)		;a53e   ; T32ATR
	add hl,de			;a541
	ex de,hl			;a542
	ld hl,0a54dh		;a543
	add hl,bc			;a546   ; la suya
	ld bc,00004h		;a547   ; un sprite
	jp 0005ch		;a54a   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM

; ----------------------------------------------------------------------
; DATOS s_troneras: La mano que senala cada tronera: y, x, dibujo y color. La
;   0 es "ninguna"
;   0xa54d..0xa569  (28 bytes)
DATA_s_troneras:
	defb 0c0h,000h,000h,000h	; a54d
	defb 000h,010h,010h,00fh	; a551
	defb 000h,078h,010h,00fh	; a555
	defb 000h,0e0h,010h,00fh	; a559
	defb 088h,010h,014h,00fh	; a55d
	defb 088h,078h,014h,00fh	; a561
	defb 088h,0e0h,014h,00fh	; a565

; ======================================================================
; CODIGO 0xa569..0xa821  (696 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL CUADRO =====
; ----------------------------------------------------------------------
espera_dos:		; Dos cuadros
	call espera_cuadro		;a569   ; uno
espera_cuadro:
	ei			;a56c   ; y otro
	ld a,(0fd9fh)		;a56d   ; H.TIMI
	cp 0c9h		;a570   ; un ret? entonces no hay quien avise
	ret z			;a572
	ld hl,0ed29h		;a573   ; lo pone la interrupcion
espera_cuadro_mira:
	ld a,(hl)			;a576   ; 0xED29
	and a			;a577
	jr z,espera_cuadro_mira		;a578   ; aun no
	ld (hl),000h		;a57a   ; gastado
	ret			;a57c
vdp_mio:		; Apaga la interrupcion del VDP
	push af			;a57d
	push bc			;a57e
	ld a,(0f3e0h)		;a57f   ; RG1SAV
	and 0dfh		;a582   ; sin el bit 5
	ld b,a			;a584
	ld c,001h		;a585   ; registro 1
	call 00047h		;a587   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	pop bc			;a58a
	pop af			;a58b
	di			;a58c   ; y las del Z80
	ret			;a58d   ; y no entra nadie
vdp_suelto:		; Y la vuelve a encender
	push af			;a58e
	push bc			;a58f
	ld a,(0f3e0h)		;a590
	or 020h		;a593   ; con el bit 5
	ld b,a			;a595
	ld c,001h		;a596   ; registro 1
	call 00047h		;a598   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	pop bc			;a59b
	pop af			;a59c
	ei			;a59d   ; ya puede entrar
	ret			;a59e
letra:		; H.CHPU: cada letra que escribe el BASIC, con la interrupcion cortada para que no le pise la direccion de la VRAM
	push af			;a59f
	ld a,(0e828h)		;a5a0   ; esta rutina llama a CHPUT, que vuelve a pasar por aqui
	xor 001h		;a5a3   ; una vez si y otra no
	ld (0e828h),a		;a5a5   ; 0xE828
	jr z,letra_segunda		;a5a8   ; la segunda: nada
	pop af			;a5aa
	call vdp_mio		;a5ab   ; cortada
	call 000a2h		;a5ae   ; BIOS CHPUT - Displays one character | CHPUT
	call vdp_suelto		;a5b1   ; suelta
	pop hl			;a5b4   ; lo que habia guardado CHPUT la primera vez
	pop af			;a5b5
	pop bc			;a5b6
	pop de			;a5b7
	pop hl			;a5b8
	ret			;a5b9   ; y no vuelve a el: la letra ya esta escrita
letra_segunda:
	pop af			;a5ba
	ret			;a5bb

; ----------------------------------------------------------------------
; ===== LOS MANDOS =====
; ----------------------------------------------------------------------
lee_rumbo:		; De 0 a 8. La primera vez que cambia, y desde 30 cuadros despues, en todos
	call espera_cuadro		;a5bc   ; un cuadro
	ld a,(0e822h)		;a5bf   ; el que juega
	call rumbo_mando		;a5c2   ; su palanca
	ld hl,0e823h		;a5c5   ; el tiempo de repeticion
	and a			;a5c8
	jr nz,lee_rumbo_pulsado		;a5c9   ; pulsado?
	ld (hl),0ffh		;a5cb   ; suelto: la proxima es nueva
	ret			;a5cd
lee_rumbo_pulsado:
	ld c,a			;a5ce
	ld a,(hl)			;a5cf
	and a			;a5d0
	jr z,lee_rumbo_vale		;a5d1   ; ya ha pasado la espera
	jp m,lee_rumbo_nuevo		;a5d3   ; acaba de pulsarse
	dec (hl)			;a5d6   ; un cuadro menos
	xor a			;a5d7   ; mientras tanto, nada
	ret			;a5d8
lee_rumbo_nuevo:
	ld (hl),01eh		;a5d9   ; 30 cuadros
lee_rumbo_vale:
	ld a,c			;a5db   ; el rumbo
	ret			;a5dc
lee_rumbo_una_vez:		; Lo mismo, sin repetir
	ld a,(0e822h)		;a5dd   ; el que juega
	call rumbo_mando		;a5e0   ; su palanca
	ld hl,0e823h		;a5e3
	and a			;a5e6
	jr nz,lee_rumbo_una_vez_pulsado		;a5e7   ; pulsado
	ld (hl),0ffh		;a5e9   ; suelto
	ret			;a5eb
lee_rumbo_una_vez_pulsado:
	inc (hl)			;a5ec   ; era nuevo?
	dec (hl)			;a5ed
	ld (hl),000h		;a5ee
	ret nz			;a5f0   ; si: vale
	xor a			;a5f1   ; no: 0
	ret			;a5f2
rumbo_mando:
	cp 003h		;a5f3   ; el 3 es la bola del puerto 2
	jr nz,rumbo_mando_normal		;a5f5   ; los demas, normales
	ld a,(0e825h)		;a5f7   ; hay bola?
	rra			;a5fa
	ret nc			;a5fb   ; no
	call 000d5h		;a5fc   ; BIOS GTSTCK - Returns the joystick status | GTSTCK(0): con la bola, el rumbo lo dan los cursores
	push af			;a5ff
	ld a,004h		;a600   ; 4: el segundo boton del mando 2
	call 000d8h		;a602   ; BIOS GTTRIG - Returns current trigger status | GTTRIG: su segundo boton
	pop bc			;a605
	and a			;a606
	jr z,rumbo_mando_fin		;a607   ; suelto: el de los cursores
	ld b,003h		;a609   ; pulsado: 3, a la derecha
rumbo_mando_fin:
	ld a,b			;a60b
	ret			;a60c
rumbo_mando_normal:
	jp 000d5h		;a60d   ; BIOS GTSTCK - Returns the joystick status | GTSTCK
lee_boton:		; Solo cuando se acaba de pulsar
	ld a,(0e822h)		;a610   ; el que juega
	call boton_mando		;a613   ; el que toque
	ld hl,0e824h		;a616   ; estaba ya pulsado?
	and a			;a619
	jr nz,lee_boton_pulsado		;a61a   ; si
	ld (hl),0ffh		;a61c   ; suelto: el proximo es nuevo
	ret			;a61e
lee_boton_pulsado:
	inc (hl)			;a61f   ; era nuevo?
	dec (hl)			;a620
	ld (hl),000h		;a621
	ret nz			;a623   ; si: vale
	xor a			;a624   ; no: 0
	ret			;a625
boton_mando:
	cp 002h		;a626   ; el teclado y el mando 1
	jr c,boton_mando_lee		;a628   ; si: tal cual
	ld c,a			;a62a
	ld a,(0e825h)		;a62b   ; hay bola?
	rra			;a62e   ; el acarreo
	ld a,c			;a62f
	dec a			;a630   ; mando 2?
	dec a			;a631
	jr z,boton_mando_2		;a632   ; si
	jr c,boton_mando_bola		;a634   ; el 3, con la bola enchufada
	xor a			;a636   ; el 3, sin bola: nadie
	ret			;a637
boton_mando_2:
	ret c			;a638   ; con bola, el mando 2 no contesta
boton_mando_bola:
	ld a,002h		;a639   ; el boton del puerto 2
boton_mando_lee:
	jp 000d8h		;a63b   ; BIOS GTTRIG - Returns current trigger status | GTTRIG

; ----------------------------------------------------------------------
; ===== LOS SPRITES =====
; ----------------------------------------------------------------------
sitio_sprite:		; HL = 0xEC00 + 4 C
	ld l,c			;a63e
	sla l		;a63f   ; por cuatro
	sla l		;a641
	ld h,0ech		;a643   ; 0xEC00
	ret			;a645
pon_dibujo_sprite:		; A, el dibujo del plano C
	call sitio_sprite		;a646   ; donde esta
	inc hl			;a649
	inc hl			;a64a
	ld (hl),a			;a64b   ; el tercer byte
	ret			;a64c
pon_sprite:		; El plano C, en la posicion de puntos
	call sitio_sprite		;a64d   ; donde esta
	ld a,(0e86ah)		;a650   ; la y
	sub 0b9h		;a653   ; la y crece hacia arriba
	neg		;a655
	ld (hl),a			;a657   ; 185 menos y
	inc hl			;a658
	ld a,(0e868h)		;a659   ; la x
	sub 005h		;a65c   ; el centro de la bola
	ld (hl),a			;a65e
	ret			;a65f
quita_sprite:		; El plano C, fuera
	call sitio_sprite		;a660   ; donde esta
	ld (hl),0c0h		;a663   ; y = 192
	ret			;a665
quita_sprites:		; Los ocho
	ld c,007h		;a666   ; del 7 al 0
quita_sprites_uno:
	call quita_sprite		;a668   ; fuera
	dec c			;a66b
	jp p,quita_sprites_uno		;a66c
	ret			;a66f
c_soff:		; CMD CCC: ni sprites ni interrupcion
	call quita_sprites		;a670   ; los ocho, fuera
	call espera_dos		;a673   ; que se vean fuera
	call espera_cuadro		;a676
	jp quita_ganchos		;a679   ; los dos ganchos

; ----------------------------------------------------------------------
; ===== PREPARAR LA MAQUINA =====
; ----------------------------------------------------------------------
c_sysi:		; CMD SYSI: SCREEN 1, sprites, casillas, colores y las tablas de cuentas
	call vdp_mio		;a67c   ; que no le interrumpan
	xor a			;a67f   ; un cero
	ld (0e823h),a		;a680   ; ningun mando pulsado
	ld (0e824h),a		;a683
	inc a			;a686
	ld (0f3eah),a		;a687   ; BAKCLR: fondo negro
	ld (0f3ebh),a		;a68a   ; BDRCLR: borde negro
	ld a,00fh		;a68d
	ld (0f3e9h),a		;a68f   ; FORCLR: blanco
	call 0006fh		;a692   ; BIOS INIT32 - Switches to SCREEN 1 (text screen with 32*24 characters) | INIT32
	ld hl,0f3e0h		;a695   ; RG1SAV
	ld a,(hl)			;a698
	or 002h		;a699   ; sprites de 16x16
	ld (hl),a			;a69b
	call 00069h		;a69c   ; BIOS CLRSPR - Initialises all sprites | CLRSPR
	xor a			;a69f   ; el dibujo 0
	call 00084h		;a6a0   ; BIOS CALPAT - Returns the address of the sprite pattern table | CALPAT: donde van los dibujos
	ex de,hl			;a6a3
	ld hl,0a84fh		;a6a4   ; seis de 32 bytes
	ld bc,000c0h		;a6a7   ; 192 bytes
	call 0005ch		;a6aa   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM
	call quita_sprites		;a6ad   ; los ocho, fuera
	ld hl,0ec00h		;a6b0   ; los ocho de las bolas
	ld de,0a841h		;a6b3   ; sus colores
	ld b,008h		;a6b6   ; ocho
	ld c,004h		;a6b8   ; cuatro casillas por dibujo
sysi_sprite:
	inc hl			;a6ba
	inc hl			;a6bb
	ld (hl),c			;a6bc   ; el dibujo 1: una bola
	inc hl			;a6bd
	ld a,(de)			;a6be
	ld (hl),a			;a6bf   ; su color
	inc hl			;a6c0
	inc de			;a6c1
	djnz sysi_sprite		;a6c2
	ld hl,0a90fh		;a6c4   ; las casillas
sysi_casillas:
	ld a,(hl)			;a6c7
	and a			;a6c8   ; un 0: se acabo
	jr z,sysi_colores		;a6c9   ; a los colores
	push hl			;a6cb
	ld l,a			;a6cc   ; cuantas
	ld h,000h		;a6cd
	add hl,hl			;a6cf   ; por ocho
	add hl,hl			;a6d0
	add hl,hl			;a6d1
	ld c,l			;a6d2
	ld b,h			;a6d3
	pop hl			;a6d4
	inc hl			;a6d5
	push hl			;a6d6
	add hl,bc			;a6d7   ; donde empieza el grupo siguiente
	inc hl			;a6d8
	ex (sp),hl			;a6d9
	ld a,(hl)			;a6da   ; la primera
	push hl			;a6db
	ld l,a			;a6dc
	ld h,000h		;a6dd
	add hl,hl			;a6df
	add hl,hl			;a6e0
	add hl,hl			;a6e1
	ld de,(0f3c1h)		;a6e2   ; T32CGP: los dibujos
	add hl,de			;a6e6
	ex de,hl			;a6e7
	pop hl			;a6e8
	inc hl			;a6e9
	call 0005ch		;a6ea   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM
	pop hl			;a6ed
	jr sysi_casillas		;a6ee   ; otro grupo
sysi_colores:
	ld hl,(0f3bfh)		;a6f0   ; T32COL
	ld de,00010h		;a6f3   ; desde la casilla 80
	add hl,de			;a6f6
	ld de,0a849h		;a6f7   ; los colores
	ld b,006h		;a6fa   ; seis grupos de ocho
sysi_color:
	ld a,(de)			;a6fc
	call 0004dh		;a6fd   ; BIOS WRTVRM - Writes data in VRAM | WRTVRM
	inc de			;a700
	inc hl			;a701
	djnz sysi_color		;a702
	call busca_bola		;a704   ; hay bola en el puerto 2?
	sbc a,a			;a707   ; 1 si la hay
	inc a			;a708
	ld (0e825h),a		;a709   ; 0xE825
	ld c,000h		;a70c   ; los cuadrados de 0 a 255
	ld ix,0e876h		;a70e   ; 0xE876
sysi_cuadrado:
	ld a,c			;a712   ; el numero
	ld d,000h		;a713
	ld e,c			;a715
	call multiplica_a		;a716   ; n por n
	ld (ix+000h),a		;a719   ; el byte bajo
	ld a,l			;a71c
	ld (ix+001h),a		;a71d   ; y el alto
	inc ix		;a720
	inc ix		;a722
	inc c			;a724
	jr nz,sysi_cuadrado		;a725   ; y vuelta a cero
	ld de,0ea76h		;a727   ; la tabla de angulos
	ld hl,0b2eah		;a72a   ; comprimida
sysi_angulos:
	ld a,(hl)			;a72d
	cp 0ffh		;a72e   ; el final
	jp z,vdp_suelto		;a730   ; la interrupcion, suelta
	inc hl			;a733
	ld b,(hl)			;a734   ; cuantas veces
	inc hl			;a735
sysi_angulo:
	ld (de),a			;a736
	inc de			;a737
	djnz sysi_angulo		;a738   ; otra vez el mismo
	jr sysi_angulos		;a73a   ; el siguiente
c_fieldi:		; CMD AAA: la mesa y las siete bolas en su sitio
	call c_scri		;a73c   ; la mesa
	call quita_sprites		;a73f   ; las bolas, fuera
	ld a,(0e866h)		;a742   ; el rozamiento
	sub 081h		;a745   ; 129 menos el rozamiento
	neg		;a747
	ld (0e867h),a		;a749   ; cada cuantos cuadros frena
	ld hl,0a821h		;a74c   ; las posiciones
	ld de,0e829h		;a74f   ; 0xE829
	ld bc,00020h		;a752   ; siete bolas y un hueco
	ldir		;a755   ; y se copian
	ld bc,01810h		;a757   ; 16 ceros y ocho FF
	xor a			;a75a
fieldi_llena:
	ld (de),a			;a75b   ; 0 o FF
	dec c			;a75c
	jr nz,fieldi_llena_otra		;a75d   ; aun ceros
	dec a			;a75f   ; desde aqui, FF: en la mesa
fieldi_llena_otra:
	inc de			;a760
	djnz fieldi_llena		;a761
	ld c,007h		;a763   ; las siete, dibujadas
fieldi_bola:
	push bc			;a765
	ld a,c			;a766
	dec a			;a767
	call pos1		;a768   ; donde esta
	call a_puntos_1		;a76b   ; en puntos
	pop bc			;a76e
	call pon_sprite		;a76f   ; a su sprite
	dec c			;a772
	ld a,c			;a773
	cp 001h		;a774   ; menos la blanca
	jr nz,fieldi_bola		;a776   ; y las demas
	jp pon_ganchos		;a778   ; y los dos ganchos
c_scri:		; CMD SCRI: la mesa, sin bolas
	call vdp_mio		;a77b   ; que no le interrumpan
	ld de,0aa06h		;a77e   ; cuantas veces y que casilla
	ld hl,(0f3bdh)		;a781   ; T32NAM
scri_tramo:
	ld a,(de)			;a784
	and a			;a785   ; un 0: se acabo
	jr z,scri_fin		;a786   ; si
	ld b,a			;a788   ; cuantas
	inc de			;a789
	ld a,(de)			;a78a
scri_casilla:
	call 0004dh		;a78b   ; BIOS WRTVRM - Writes data in VRAM | WRTVRM
	inc hl			;a78e
	djnz scri_casilla		;a78f   ; todas las que diga
	inc de			;a791
	jr scri_tramo		;a792   ; el tramo siguiente
scri_fin:
	call vdp_suelto		;a794
	ret			;a797
busca_bola:		; Sin acarreo si el puerto 2 contesta un 8, lo que da la bola quieta
	push de			;a798
	ld a,00fh		;a799   ; registro 15 del PSG
	ld e,0efh		;a79b   ; puerto 2, con la patilla 8 a uno
	call 00093h		;a79d   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	ld e,0cfh		;a7a0   ; y a cero
	call 00093h		;a7a2   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	ld a,00eh		;a7a5   ; registro 14
	call 00096h		;a7a7   ; BIOS RDPSG - Reads value from PSG-register | RDPSG
	and 00fh		;a7aa
	cp 008h		;a7ac   ; la bola quieta
	pop de			;a7ae
	ret z			;a7af
	scf			;a7b0   ; no hay bola
	ret			;a7b1

; ----------------------------------------------------------------------
; ===== LOS RUIDOS =====
; ----------------------------------------------------------------------
suena_taco:		; El taco. Con todos los que manden mas que el
	ld a,(0e826h)		;a7b2   ; que suena
	or 004h		;a7b5   ; el bit 2
	ld (0e826h),a		;a7b7   ; apuntado
	ld a,012h		;a7ba   ; 18 cuadros
	ld (0e827h),a		;a7bc
	ld hl,0ab4ah		;a7bf   ; sus registros
	jr suena		;a7c2
suena_bolas:		; Dos bolas que chocan
	ld a,(0e826h)		;a7c4   ; que suena
	cp 004h		;a7c7   ; suena uno que manda mas?
	ret nc			;a7c9   ; si: nada
	or 002h		;a7ca   ; el bit 1
	ld (0e826h),a		;a7cc   ; apuntado
	ld a,001h		;a7cf   ; un cuadro
	ld (0e827h),a		;a7d1
	ld hl,0ab52h		;a7d4   ; sus registros
	jr suena		;a7d7
suena_tronera:		; Una bola que cae
	ld a,(0e826h)		;a7d9   ; que suena
	cp 010h		;a7dc   ; solo la calla la blanca
	ret nc			;a7de   ; si: nada
	or 008h		;a7df   ; el bit 3
	ld (0e826h),a		;a7e1   ; apuntado
	ld a,008h		;a7e4   ; ocho cuadros
	ld (0e827h),a		;a7e6
	ld hl,0ab5ah		;a7e9   ; sus registros
	jr suena		;a7ec
suena_colada:		; Cae la blanca. Manda sobre todos
	ld a,(0e826h)		;a7ee   ; que suena
	or 010h		;a7f1   ; el bit 4
	ld (0e826h),a		;a7f3   ; apuntado
	ld a,03bh		;a7f6   ; 59 cuadros
	ld (0e827h),a		;a7f8
	ld hl,0ab62h		;a7fb   ; sus registros
	jr suena		;a7fe
suena_banda:		; Un rebote en la banda, o en el pico de una tronera
	ld a,(0e826h)		;a800   ; que suena
	cp 002h		;a803   ; cualquier otro manda mas
	ret nc			;a805   ; si: nada
	or 001h		;a806   ; el bit 0
	ld (0e826h),a		;a808   ; apuntado
	ld a,001h		;a80b   ; un cuadro
	ld (0e827h),a		;a80d
	ld hl,0ab6ah		;a810   ; sus registros
suena:
	ld bc,0ab41h		;a813   ; a que registros
suena_registro:
	ld a,(bc)			;a816   ; que registro
	and a			;a817   ; el FF del final
	ret m			;a818
	ld e,(hl)			;a819   ; lo que se le pone
	call 00093h		;a81a   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	inc hl			;a81d
	inc bc			;a81e
	jr suena_registro		;a81f   ; el siguiente

; ----------------------------------------------------------------------
; DATOS posiciones: Donde empieza cada bola: ocho x y ocho y, en 128 partes de
;   punto. La primera es la blanca, sin poner
;   0xa821..0xa841  (32 bytes)
DATA_posiciones:
	defw 00000h,025c0h,018c0h,01f40h,018c0h,018c0h,01f40h,00000h	; a821
	defw 00000h,039c0h,039c0h,03dc0h,031c0h,041c0h,035c0h,00000h	; a831

; ----------------------------------------------------------------------
; DATOS colores_bolas: La mira, la blanca (gris) y las seis bolas
;   0xa841..0xa849  (8 bytes)
DATA_colores_bolas:
	defb 004h,00eh,00ah,005h,008h,007h,002h,00dh	; a841  ........

; ----------------------------------------------------------------------
; DATOS colores_casillas: Seis grupos de ocho, desde la casilla 80
;   0xa849..0xa84f  (6 bytes)
DATA_colores_casillas:
	defb 061h,061h,061h,061h,0cfh,0f1h	; a849

; ----------------------------------------------------------------------
; DATOS sprites: Seis dibujos: la mira, la bola, la punta y el mango del taco,
;   y la mano que senala la tronera, hacia abajo y hacia arriba
;   0xa84f..0xa90f  (192 bytes)
DATA_sprites:
	defb 004h,004h,004h,004h,000h,0f1h,000h,004h,004h,004h,004h,000h,000h,000h,000h,000h	; a84f  ................
	defb 000h,000h,000h,000h,000h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a85f  ................
	defb 00eh,03fh,07fh,07fh,0ffh,0ffh,0ffh,07fh,07fh,03fh,00eh,000h,000h,000h,000h,000h	; a86f  .?.......?......
	defb 000h,080h,0c0h,0c0h,0e0h,0e0h,0e0h,0c0h,0c0h,080h,000h,000h,000h,000h,000h,000h	; a87f  ................
	defb 000h,000h,000h,000h,0dfh,0dfh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a88f  ................
	defb 000h,000h,000h,03fh,0ffh,0ffh,03fh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a89f  ...?..?.........
	defb 000h,000h,00fh,0ffh,0ffh,0ffh,0ffh,00fh,000h,000h,000h,000h,000h,000h,000h,000h	; a8af  ................
	defb 000h,000h,0feh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,000h,000h,000h	; a8bf  ................
	defb 007h,00fh,00fh,01eh,01dh,01ch,00fh,000h,006h,006h,006h,006h,006h,006h,006h,004h	; a8cf  ................
	defb 0f8h,07ch,07ch,048h,0b6h,036h,0b6h,030h,0c0h,000h,000h,000h,000h,000h,000h,000h	; a8df  .||H.6.0........
	defb 004h,006h,006h,006h,006h,006h,006h,006h,000h,00fh,01ch,01dh,01eh,00fh,00fh,007h	; a8ef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,0c0h,030h,0b6h,036h,0b6h,048h,07ch,07ch,0f8h	; a8ff  ........0.6.H||.

; ----------------------------------------------------------------------
; DATOS casillas: 25 casillas desde la 80, tres desde la A0 y dos desde la A8,
;   con su cuenta delante
;   0xa90f..0xaa06  (247 bytes)
DATA_casillas:
	defb 019h,080h	; a90f
	defb 0feh,0f8h,0e0h,0c0h,0c0h,080h,080h,000h	; a911  ........
	defb 07fh,01fh,007h,003h,003h,001h,001h,000h	; a919  ........
	defb 000h,001h,001h,003h,003h,007h,01fh,07fh	; a921  ........
	defb 000h,080h,080h,0c0h,0c0h,0e0h,0f8h,0feh	; a929  ........
	defb 000h,000h,080h,0c0h,0feh,0ffh,0ffh,0ffh	; a931  ........
	defb 03fh,01fh,00fh,00fh,00fh,00fh,00fh,007h	; a939  ?.......
	defb 0fch,0f8h,0f0h,0f0h,0f0h,0f0h,0f0h,0e0h	; a941  ........
	defb 000h,000h,001h,003h,07fh,0ffh,0ffh,0ffh	; a949  ........
	defb 0ffh,0ffh,0ffh,07fh,003h,001h,000h,000h	; a951  ........
	defb 0e0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f8h,0fch	; a959  ........
	defb 007h,00fh,00fh,00fh,00fh,00fh,01fh,03fh	; a961  .......?
	defb 0ffh,0ffh,0ffh,0feh,0c0h,080h,000h,000h	; a969  ........
	defb 0ffh,0ffh,0ffh,0f8h,0e0h,0c0h,080h,080h	; a971  ........
	defb 0ffh,0ffh,0ffh,01fh,007h,003h,001h,001h	; a979  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh	; a981  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh	; a989  ........
	defb 0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a991  ........
	defb 07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a999  ........
	defb 080h,080h,0c0h,0e0h,0f8h,0ffh,0ffh,0ffh	; a9a1  ........
	defb 001h,001h,003h,007h,01fh,0ffh,0ffh,0ffh	; a9a9  ........
	defb 00fh,03fh,07fh,07fh,0ffh,0ffh,0ffh,0ffh	; a9b1  .?......
	defb 0f0h,0fch,0feh,0feh,0ffh,0ffh,0ffh,0ffh	; a9b9  ........
	defb 0ffh,0ffh,0ffh,0ffh,0feh,0feh,0fch,0f0h	; a9c1  ........
	defb 0ffh,0ffh,0ffh,0ffh,07fh,07fh,03fh,00fh	; a9c9  ......?.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9d1  ........
	defb 003h,0a0h	; a9d9
	defb 0ffh,0efh,0c7h,0c7h,0c7h,0c7h,0efh,0ffh	; a9db  ........
	defb 0ffh,0ffh,0c7h,083h,083h,0c7h,0ffh,0ffh	; a9e3  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9eb  ........
	defb 002h,0a8h	; a9f3
	defb 000h,000h,000h,010h,038h,010h,000h,000h	; a9f5  ....8...
	defb 000h,000h,000h,010h,038h,010h,000h,000h	; a9fd  ....8...
	defb 000h	; aa05

; ----------------------------------------------------------------------
; DATOS mesa: La pantalla entera: cuantas veces y que casilla
;   0xaa06..0xab41  (315 bytes)
DATA_mesa:
	defb 001h,020h,001h,094h,00dh,098h,001h,08ch,001h,08dh,00dh,098h,001h,095h,002h,020h	; aa06  . ............. 
	defb 001h,098h,001h,080h,001h,020h,001h,085h,001h,0a2h,001h,0a0h,002h,0a2h,001h,0a0h	; aa16  ..... ..........
	defb 002h,0a2h,001h,0a0h,001h,0a2h,001h,08eh,002h,020h,001h,08fh,001h,0a2h,001h,0a0h	; aa26  ......... ......
	defb 002h,0a2h,001h,0a0h,002h,0a2h,001h,0a0h,001h,0a2h,001h,086h,001h,020h,001h,081h	; aa36  ............. ..
	defb 001h,098h,002h,020h,001h,098h,01ch,020h,001h,098h,002h,020h,001h,098h,001h,084h	; aa46  ... ... ... ....
	defb 01ah,020h,001h,087h,001h,098h,002h,020h,001h,098h,001h,0a2h,01ah,020h,001h,0a2h	; aa56  . ..... ..... ..
	defb 001h,098h,002h,020h,001h,098h,001h,0a1h,01ah,020h,001h,0a1h,001h,098h,002h,020h	; aa66  ... ..... ..... 
	defb 001h,098h,001h,0a2h,01ah,020h,001h,0a2h,001h,098h,002h,020h,001h,098h,001h,0a2h	; aa76  ..... ..... ....
	defb 01ah,020h,001h,0a2h,001h,098h,002h,020h,001h,098h,001h,0a2h,01ah,020h,001h,0a2h	; aa86  . ..... ..... ..
	defb 001h,098h,002h,020h,001h,098h,001h,0a1h,006h,020h,001h,0a9h,00ch,020h,001h,0a8h	; aa96  ... ..... ... ..
	defb 006h,020h,001h,0a1h,001h,098h,002h,020h,001h,098h,001h,0a2h,01ah,020h,001h,0a2h	; aaa6  . ..... ..... ..
	defb 001h,098h,002h,020h,001h,098h,001h,0a2h,01ah,020h,001h,0a2h,001h,098h,002h,020h	; aab6  ... ..... ..... 
	defb 001h,098h,001h,0a2h,01ah,020h,001h,0a2h,001h,098h,002h,020h,001h,098h,001h,0a1h	; aac6  ..... ..... ....
	defb 01ah,020h,001h,0a1h,001h,098h,002h,020h,001h,098h,001h,0a2h,01ah,020h,001h,0a2h	; aad6  . ..... ..... ..
	defb 001h,098h,002h,020h,001h,098h,001h,08bh,01ah,020h,001h,088h,001h,098h,002h,020h	; aae6  ... ..... ..... 
	defb 001h,098h,01ch,020h,001h,098h,002h,020h,001h,098h,001h,083h,001h,020h,001h,08ah	; aaf6  ... ... ..... ..
	defb 001h,0a2h,001h,0a0h,002h,0a2h,001h,0a0h,002h,0a2h,001h,0a0h,001h,0a2h,001h,090h	; ab06  ................
	defb 002h,020h,001h,091h,001h,0a2h,001h,0a0h,002h,0a2h,001h,0a0h,002h,0a2h,001h,0a0h	; ab16  . ..............
	defb 001h,0a2h,001h,089h,001h,020h,001h,082h,001h,098h,002h,020h,001h,097h,00dh,098h	; ab26  ..... ..... ....
	defb 001h,092h,001h,093h,00dh,098h,001h,096h,001h,020h,000h	; ab36  ......... .

; ----------------------------------------------------------------------
; DATOS r_ruidos: Los registros del PSG que se escriben, hasta FF
;   0xab41..0xab4a  (9 bytes)
DATA_r_ruidos:
	defb 000h,001h,006h,007h,008h,00bh,00ch,00dh,0ffh	; ab41  .........

; ----------------------------------------------------------------------
; DATOS ruido_taco: Tono, ruido, mezcla, volumen, envolvente (dos) y su forma
;   0xab4a..0xab52  (8 bytes)
DATA_ruido_taco:
	defb 000h,000h,008h,0b7h,010h,000h,009h,009h	; ab4a  ........

; ----------------------------------------------------------------------
; DATOS ruido_bolas: Dos bolas
;   0xab52..0xab5a  (8 bytes)
DATA_ruido_bolas:
	defb 023h,000h,000h,0beh,010h,019h,000h,009h	; ab52  #.......

; ----------------------------------------------------------------------
; DATOS ruido_tronera: Una bola que cae
;   0xab5a..0xab62  (8 bytes)
DATA_ruido_tronera:
	defb 000h,00ch,000h,0beh,010h,000h,014h,009h	; ab5a  ........

; ----------------------------------------------------------------------
; DATOS ruido_colada: La blanca que cae
;   0xab62..0xab6a  (8 bytes)
DATA_ruido_colada:
	defb 000h,00fh,014h,0b6h,010h,000h,01eh,009h	; ab62  ........

; ----------------------------------------------------------------------
; DATOS ruido_banda: La banda
;   0xab6a..0xab72  (8 bytes)
DATA_ruido_banda:
	defb 000h,009h,000h,0beh,010h,063h,000h,009h	; ab6a  .....c..

; ======================================================================
; CODIGO 0xab72..0xaefb  (905 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA FISICA: un paso de las siete bolas =====
; ----------------------------------------------------------------------
fisica:		; Mueve las siete, frena, y mira choques, bandas y troneras
	ld hl,0e867h		;ab72   ; cada cuantos cuadros se frena
	dec (hl)			;ab75   ; uno menos
	jp p,fisica_mueve		;ab76   ; todavia no
	ld a,(0e866h)		;ab79   ; otra vuelta: 129 menos el rozamiento
	sub 081h		;ab7c
	neg		;ab7e   ; 129 menos el
	ld (hl),a			;ab80
fisica_mueve:
	ld a,006h		;ab81   ; de la 6 a la 0
	ld (0e861h),a		;ab83   ; 0xE861: que bola
fisica_bola:
	call vel1_de_i		;ab86   ; su velocidad
	ld a,(0e868h)		;ab89   ; a lo ancho
	ld hl,0e86ah		;ab8c
	or (hl)			;ab8f   ; las dos a cero?
	jr z,fisica_otra		;ab90   ; parada
	call signo_1		;ab92   ; con signo, a 16 bits
	call guarda_pareja1		;ab95   ; guardada
	call por_4		;ab98   ; por cuatro
	call pos2_de_i		;ab9b   ; donde estaba
	call suma		;ab9e   ; sumadas
	call guarda_pos1_i		;aba1   ; y guardada
	ld hl,0e820h		;aba4   ; algo se mueve
	inc (hl)			;aba7   ; 0xE820

; ----------------------------------------------------------------------
; -- El rozamiento: quita siempre lo mismo, vaya a la velocidad que vaya
; ----------------------------------------------------------------------
	call pareja1_de_guardada		;aba8   ; la velocidad
	call sin_signo		;abab   ; sin signo
	call cuadrados		;abae   ; al cuadrado
	call suma_xy		;abb1   ; y sumadas
	ld hl,(0e868h)		;abb4
	ld de,00024h		;abb7   ; menos de 36?
	xor a			;abba
	sbc hl,de		;abbb
	jr nc,fisica_frena		;abbd   ; no: sigue
	ld (0e868h),a		;abbf   ; casi parada: del todo
	ld (0e86ah),a		;abc2
	jr fisica_guarda		;abc5   ; parada
fisica_frena:
	ld a,(0e867h)		;abc7   ; toca frenar?
	and a			;abca
	jr nz,fisica_otra		;abcb   ; no
	call pareja1_de_guardada		;abcd   ; la velocidad
	call angulo		;abd0   ; hacia donde va
	ld (0e864h),a		;abd3   ; guardado
	call coseno		;abd6   ; su coseno
	call x2_de_y1		;abd9   ; a lo ancho
	ld a,(0e864h)		;abdc   ; el angulo
	call seno		;abdf   ; su seno
	call y2_de_y1		;abe2   ; y a lo alto
	ld b,006h		;abe5   ; entre 64: hasta tres unidades
	call entre_2		;abe7   ; seis veces entre dos
	call pareja1_de_guardada		;abea   ; la velocidad
	call resta		;abed   ; menos eso
fisica_guarda:
	call guarda_vel1_i		;abf0   ; la nueva
fisica_otra:
	ld hl,0e861h		;abf3
	dec (hl)			;abf6
	jp p,fisica_bola		;abf7   ; otra bola

; ----------------------------------------------------------------------
; -- Los choques entre bolas: cada una con las de numero menor
; ----------------------------------------------------------------------
	ld a,006h		;abfa   ; desde la 6
	ld (0e861h),a		;abfc
choques:
	ld a,(0e861h)		;abff
	ld e,a			;ac02
	ld d,000h		;ac03   ; como esta
	ld hl,0e859h		;ac05
	add hl,de			;ac08
	ld a,(hl)			;ac09
	and a			;ac0a   ; caida
	jp p,bandas_otra		;ac0b   ; no choca con nadie
	dec e			;ac0e   ; desde la anterior
	ld a,e			;ac0f
	ld (0e862h),a		;ac10   ; 0xE862: la otra
	call pos1_de_i		;ac13   ; donde esta
	call a_puntos_1		;ac16   ; en puntos
	call guarda_pareja1		;ac19   ; guardado
choques_pareja:
	ld a,(0e862h)		;ac1c
	ld e,a			;ac1f
	ld d,000h		;ac20   ; como esta la otra
	ld hl,0e859h		;ac22
	add hl,de			;ac25
	ld a,(hl)			;ac26
	and a			;ac27   ; caida
	jp p,choques_otra		;ac28   ; otra
	call pareja1_de_guardada		;ac2b   ; la primera
	call pos2_de_j		;ac2e   ; la segunda
	call a_puntos_2		;ac31   ; en puntos
	call resta		;ac34   ; lo que las separa
	call sin_signo		;ac37   ; sin signo
	ld hl,(0e868h)		;ac3a
	ld de,0000bh		;ac3d   ; 11 puntos
	and a			;ac40
	sbc hl,de		;ac41   ; menos once
	jp nc,choques_otra		;ac43   ; lejos, a lo ancho
	ld hl,(0e86ah)		;ac46
	and a			;ac49
	sbc hl,de		;ac4a   ; menos once
	jp nc,choques_otra		;ac4c   ; lejos, a lo alto
	call mas_cerca_de_12		;ac4f   ; y de verdad, en diagonal?
	jp nc,choques_otra		;ac52   ; no llegan a tocarse
	call pos1_de_j		;ac55   ; si: otra vez las dos posiciones, enteras
	call pos2_de_i		;ac58   ; la posicion de la primera
	call L_B07C		;ac5b   ; en puntos y su fraccion
	call rebote		;ac5e   ; chocan
	jp choques_otra		;ac61   ; hecho
rebote:		; Dos bolas iguales que chocan se cambian la parte de la velocidad que va en la linea de sus centros
	call resta		;ac64   ; la linea de los centros
	call angulo		;ac67   ; su angulo
	ld (0e864h),a		;ac6a   ; 0xE864: el de los centros
	call vel1_de_j		;ac6d   ; la velocidad de la segunda
	call vel2_de_i		;ac70   ; y la de la primera
	call L_B053		;ac73   ; con signo, las cuatro
	call resta		;ac76   ; una respecto a la otra
	call angulo		;ac79   ; hacia donde
	ld (0e865h),a		;ac7c   ; 0xE865: el de la velocidad
	ld hl,0e864h		;ac7f
	sub (hl)			;ac82   ; contra la linea de los centros
	sub 040h		;ac83   ; un cuarto de vuelta
	cp 080h		;ac85   ; mas de media: ya se separan
	ret nc			;ac87   ; no hay choque
	call vel1_de_j		;ac88   ; la de la segunda
	call vel2_de_i		;ac8b   ; y la de la primera
	call L_B053		;ac8e   ; con signo, las cuatro
	call resta		;ac91   ; otra vez la diferencia
	call modulo		;ac94   ; cuanto vale
	ld a,(0e864h)		;ac97
	ld hl,0e865h		;ac9a   ; el angulo entre las dos
	sub (hl)			;ac9d   ; la diferencia
	call coseno		;ac9e   ; su coseno
	call sin_signo		;aca1   ; sin signo
	call multiplica		;aca4   ; la parte que va en la linea
	call y2_de_x1		;aca7   ; guardada
	ld a,(0e864h)		;acaa   ; el de los centros
	add a,080h		;acad   ; media vuelta mas
	push af			;acaf
	call coseno		;acb0   ; su coseno
	call multiplica		;acb3   ; por esa parte
	call x2_de_x1		;acb6   ; a lo ancho
	call x1_de_y2		;acb9   ; la parte
	pop af			;acbc
	call seno		;acbd   ; su seno
	call multiplica		;acc0   ; por esa parte
	call y2_de_x1		;acc3   ; y a lo alto
	call vel1_de_i		;acc6   ; la primera
	call signo_1		;acc9   ; con signo
	call suma		;accc   ; la gana
	call guarda_vel1_i		;accf   ; guardada
	call vel1_de_j		;acd2   ; la segunda
	call resta		;acd5   ; la pierde
	call guarda_vel1_j		;acd8   ; guardada
	call vel2_de_i		;acdb   ; la que tenia la primera
	ld hl,0e868h		;acde   ; ha cambiado algo?
	xor a			;ace1
	ld b,004h		;ace2   ; las dos parejas
rebote_mira:
	or (hl)			;ace4
	inc hl			;ace5
	inc hl			;ace6
	djnz rebote_mira		;ace7   ; las cuatro
	ret z			;ace9   ; nada: ni suena
	ld a,(0e862h)		;acea
	cp 007h		;aced   ; contra un pico de tronera?
	jp nz,suena_bolas		;acef   ; no: dos bolas
	jp suena_banda		;acf2   ; si: como la banda
choques_otra:
	ld hl,0e862h		;acf5
	dec (hl)			;acf8
	jp p,choques_pareja		;acf9   ; la siguiente

; ----------------------------------------------------------------------
; -- Las bandas y las troneras
; ----------------------------------------------------------------------
bandas:
	call pos1_de_i		;acfc   ; la bola
	call a_puntos_1		;acff   ; en puntos
	call guarda_pareja1		;ad02   ; guardado
	call vel2_de_i		;ad05   ; y su velocidad
	ld hl,(0e868h)		;ad08
	ld de,000e2h		;ad0b   ; x = 226
	and a			;ad0e
	sbc hl,de		;ad0f   ; menos 226
	jr c,bandas_izquierda		;ad11   ; no llega a la banda derecha
	ld a,(0e86ah)		;ad13   ; a que altura
	cp 043h		;ad16   ; 67: por debajo esta la tronera de la esquina
	jr c,bandas_derecha_hueco		;ad18   ; en la tronera de abajo
	cp 0a4h		;ad1a   ; 164: y por encima, la otra
	jr nc,bandas_derecha_hueco		;ad1c   ; en la de arriba
	ld a,(0e86ch)		;ad1e   ; a donde va
	and a			;ad21
	jp p,bandas_rebota_x		;ad22   ; va hacia la derecha: rebota
	jr bandas_y		;ad25   ; ya vuelve
bandas_derecha_hueco:
	ld hl,(0e868h)		;ad27
	ld de,000e8h		;ad2a   ; x = 232
	and a			;ad2d
	sbc hl,de		;ad2e   ; menos 232
	jp nc,dentro		;ad30   ; ha pasado el hueco: dentro
	xor a			;ad33   ; desde el principio de la tabla
	call picos		;ad34   ; choca con sus picos?
	jr bandas_y		;ad37   ; a lo alto
bandas_izquierda:
	ld hl,(0e868h)		;ad39
	ld de,0001dh		;ad3c   ; x = 29
	and a			;ad3f
	sbc hl,de		;ad40   ; menos 29
	jr nc,bandas_y		;ad42   ; no llega
	ld a,(0e86ah)		;ad44
	cp 043h		;ad47   ; 67
	jr c,bandas_izquierda_hueco		;ad49   ; en la tronera de abajo
	cp 0a4h		;ad4b   ; 164
	jr nc,bandas_izquierda_hueco		;ad4d   ; en la de arriba
	ld a,(0e86ch)		;ad4f   ; a donde va
	and a			;ad52
	jp p,bandas_y		;ad53   ; ya vuelve
bandas_rebota_x:
	ld a,(0e86ch)		;ad56
	neg		;ad59   ; al reves, a lo ancho
	ld (0e86ch),a		;ad5b   ; cambiada
	call nz,suena_banda		;ad5e   ; si se movia, suena
	call guarda_vel2_i		;ad61   ; guardada
	jr bandas_y		;ad64   ; a lo alto
bandas_izquierda_hueco:
	ld hl,(0e868h)		;ad66
	ld de,00017h		;ad69   ; x = 23
	and a			;ad6c
	sbc hl,de		;ad6d   ; menos 23
	jp c,dentro		;ad6f   ; dentro
	ld a,00ah		;ad72   ; los picos de la izquierda
	call picos		;ad74
bandas_y:
	call pareja1_de_guardada		;ad77   ; la posicion
	ld a,(0e86ah)		;ad7a
	cp 0aah		;ad7d   ; y = 170
	jr c,bandas_abajo		;ad7f   ; no llega a la banda de arriba
	ld hl,(0e868h)		;ad81   ; y la x
	ld b,h			;ad84
	ld c,l			;ad85
	ld de,00023h		;ad86   ; x = 35: la tronera de la esquina
	and a			;ad89
	sbc hl,de		;ad8a
	jr c,bandas_arriba_hueco		;ad8c   ; en ella
	ld h,b			;ad8e
	ld l,c			;ad8f
	ld de,000dch		;ad90   ; x = 220: la otra
	sbc hl,de		;ad93
	jr nc,bandas_arriba_hueco		;ad95   ; en ella
	ld h,b			;ad97
	ld l,c			;ad98
	ld de,00077h		;ad99   ; x = 119
	and a			;ad9c
	sbc hl,de		;ad9d
	jr c,bandas_arriba		;ad9f   ; antes de la del medio
	ld h,b			;ada1
	ld l,c			;ada2
	ld de,00088h		;ada3   ; x = 136
	sbc hl,de		;ada6   ; menos 136
	jr c,bandas_arriba_hueco		;ada8   ; en la del medio
bandas_arriba:
	ld a,(0e86eh)		;adaa   ; a donde va
	and a			;adad
	jp p,bandas_rebota_y		;adae   ; sube: rebota
	jr bandas_sigue		;adb1
bandas_arriba_hueco:
	ld a,(0e86ah)		;adb3
	cp 0b0h		;adb6   ; y = 176: dentro
	jr nc,dentro		;adb8   ; dentro
	ld a,014h		;adba   ; los picos de arriba
	call picos		;adbc   ; si choca, rebota
	jr bandas_sigue		;adbf
bandas_abajo:
	cp 03dh		;adc1   ; y = 61
	jr nc,bandas_sigue		;adc3   ; no llega a la de abajo
	ld hl,(0e868h)		;adc5
	ld b,h			;adc8
	ld c,l			;adc9
	ld de,00023h		;adca   ; las mismas tres troneras
	and a			;adcd
	sbc hl,de		;adce
	jr c,bandas_abajo_hueco		;add0   ; en ella
	ld h,b			;add2
	ld l,c			;add3
	ld de,000dch		;add4   ; x = 220
	sbc hl,de		;add7
	jr nc,bandas_abajo_hueco		;add9   ; en ella
	ld h,b			;addb
	ld l,c			;addc
	ld de,00077h		;addd   ; x = 119
	and a			;ade0
	sbc hl,de		;ade1
	jr c,bandas_abajo_rebota		;ade3   ; antes
	ld h,b			;ade5
	ld l,c			;ade6
	ld de,00088h		;ade7   ; x = 136
	sbc hl,de		;adea
	jr c,bandas_abajo_hueco		;adec   ; en ella
bandas_abajo_rebota:
	ld a,(0e86eh)		;adee   ; a donde va
	and a			;adf1
	jp p,bandas_otra		;adf2   ; ya sube
bandas_rebota_y:
	neg		;adf5   ; al reves, a lo alto
	ld (0e86eh),a		;adf7   ; cambiada
	call nz,suena_banda		;adfa   ; si se movia, suena
	call guarda_vel2_i		;adfd   ; guardada
bandas_sigue:
	jr bandas_otra		;ae00
bandas_abajo_hueco:
	ld a,(0e86ah)		;ae02
	cp 037h		;ae05   ; y = 55: dentro
	jr c,dentro		;ae07   ; dentro
	ld a,026h		;ae09   ; los picos de abajo
	call picos		;ae0b   ; si choca, rebota
	jr bandas_otra		;ae0e
dentro:		; La bola cae en una tronera
	ld a,001h		;ae10   ; la 1, la de la izquierda
	ld bc,(0e868h)		;ae12   ; la x
	ld hl,0af38h		;ae16   ; hasta donde llega cada una: 75, 179 y lo demas
dentro_columna:
	ld d,(hl)			;ae19
	dec hl			;ae1a
	ld e,(hl)			;ae1b
	ex de,hl			;ae1c
	sbc hl,bc		;ae1d   ; es de esta
	jr nc,dentro_fila		;ae1f   ; esta
	inc a			;ae21   ; la siguiente, a la derecha
	ex de,hl			;ae22
	dec hl			;ae23
	jr dentro_columna		;ae24   ; a mirarla
dentro_fila:
	ld b,a			;ae26
	ld a,(0e86ah)		;ae27
	cp 073h		;ae2a   ; y = 115: la mitad de la mesa
	ld a,b			;ae2c
	jr nc,dentro_apunta		;ae2d   ; arriba: de la 1 a la 3
	add a,003h		;ae2f   ; abajo: de la 4 a la 6
dentro_apunta:
	ld hl,0e861h		;ae31   ; que bola
	ld c,(hl)			;ae34
	push bc			;ae35
	ld b,000h		;ae36
	ld hl,0e859h		;ae38
	add hl,bc			;ae3b   ; la suya
	ld (hl),a			;ae3c   ; en que tronera ha caido
	ld l,b			;ae3d
	ld h,b			;ae3e
	ld (0e86ch),hl		;ae3f   ; parada
	ld (0e86eh),hl		;ae42   ; las dos velocidades
	call guarda_pos2_i		;ae45   ; en el sitio de siempre
	call guarda_vel2_i		;ae48   ; y su velocidad
	pop bc			;ae4b
	inc c			;ae4c
	call quita_sprite		;ae4d   ; su sprite, fuera
	dec c			;ae50
	jr nz,dentro_suena		;ae51   ; es la blanca?
	call suena_colada		;ae53   ; si: su ruido
	jr bandas_otra		;ae56
dentro_suena:
	call suena_tronera		;ae58   ; su ruido
bandas_otra:
	ld hl,0e861h		;ae5b
	dec (hl)			;ae5e
	ret m			;ae5f   ; ya estan todas
	jp nz,choques		;ae60   ; otra vez choques y bandas
	ld a,(0e859h)		;ae63   ; y la blanca, solo con las bandas
	and a			;ae66
	ret p			;ae67   ; si no ha caido
	jp bandas		;ae68   ; a sus bandas
picos:		; Los dos (o cuatro) picos de la tronera, uno a uno, como si fueran bolas quietas
	ld (0e863h),a		;ae6b   ; cual es la primera de la tabla
	ld a,007h		;ae6e   ; el hueco 7 hace de segunda bola
	ld (0e862h),a		;ae70   ; 0xE862
picos_otro:
	ld hl,0aefbh		;ae73
	ld d,000h		;ae76   ; la tabla
	ld a,(0e863h)		;ae78
	ld e,a			;ae7b
	add hl,de			;ae7c   ; el que toca
	ld c,(hl)			;ae7d
	inc hl			;ae7e
	ld b,(hl)			;ae7f
	inc hl			;ae80
	ld e,(hl)			;ae81
	inc hl			;ae82
	ld d,(hl)			;ae83
	ld (0e86ch),bc		;ae84   ; su x
	ld (0e86eh),de		;ae88   ; y su y
	ld a,0ffh		;ae8c
	cp c			;ae8e   ; FF: ya no hay mas
	ret z			;ae8f   ; hecho
	call pareja1_de_guardada		;ae90   ; la bola
	call resta		;ae93   ; lo que las separa
	call sin_signo		;ae96   ; sin signo
	ld hl,(0e868h)		;ae99
	ld de,00006h		;ae9c   ; seis puntos: el pico no tiene grosor
	and a			;ae9f
	sbc hl,de		;aea0   ; menos seis
	jr nc,picos_siguiente		;aea2   ; lejos
	ld hl,(0e86ah)		;aea4
	and a			;aea7
	sbc hl,de		;aea8   ; menos seis
	jr nc,picos_siguiente		;aeaa   ; lejos
	call cuadrados		;aeac   ; en diagonal
	call suma_xy		;aeaf   ; sumados
	jr c,picos_siguiente		;aeb2   ; no cabe: lejos
	ld hl,(0e868h)		;aeb4
	ld de,0001ah		;aeb7   ; mas de 26: lejos
	sbc hl,de		;aeba
	jr nc,picos_siguiente		;aebc
	call pareja1_de_2		;aebe   ; el pico
	call suma		;aec1   ; y otra vez el pico: el centro de la bola imaginaria, detras de el
	call pareja2_de_guardada		;aec4   ; menos la bola
	call resta		;aec7   ; restada
	call guarda_pos1_j		;aeca   ; es la posicion de la segunda
	call vel1_de_i		;aecd   ; la velocidad de la bola
	ld a,(0e868h)		;aed0
	neg		;aed3   ; la mitad, al reves
	sra a		;aed5   ; entre dos
	ld (0e868h),a		;aed7
	ld a,(0e86ah)		;aeda
	neg		;aedd
	sra a		;aedf   ; entre dos
	ld (0e86ah),a		;aee1
	call guarda_vel1_j		;aee4   ; es la de la segunda: asi rebota sin moverla
	call pos1_de_j		;aee7   ; las dos posiciones
	call pareja2_de_guardada		;aeea
	call rebote		;aeed   ; chocan
picos_siguiente:
	ld a,(0e863h)		;aef0
	add a,004h		;aef3   ; cuatro bytes por pico
	ld (0e863h),a		;aef5
	jp picos_otro		;aef8   ; a por el

; ----------------------------------------------------------------------
; DATOS t_picos: Los picos de las troneras, x e y, y FFFF al final de cada
;   grupo: derecha, izquierda, arriba y abajo
;   0xaefb..0xaf35  (58 bytes)
DATA_t_picos:
	defw 000e8h,00043h	; aefb
	defw 000e8h,000a4h	; aeff
	defw 0ffffh	; af03
	defw 00017h,00043h	; af05
	defw 00017h,000a4h	; af09
	defw 0ffffh	; af0d
	defw 00023h,000b0h,00077h,000b0h	; af0f
	defw 00088h,000b0h,000dch,000b0h	; af17
	defw 0ffffh	; af1f
	defw 00023h,00037h,00077h,00037h	; af21
	defw 00088h,00037h,000dch,00037h	; af29
	defw 0ffffh	; af31
	defw 0ffffh	; af33

; ----------------------------------------------------------------------
; DATOS t_columnas: Hasta que x llega cada columna de troneras, leido hacia
;   atras: 75, 179 y todo lo demas (el FFFF de antes)
;   0xaf35..0xaf39  (4 bytes)
DATA_t_columnas:
	defw 000b3h,0004bh	; af35

; ======================================================================
; CODIGO 0xaf39..0xb2ea  (945 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== COGER Y GUARDAR =====
; ----------------------------------------------------------------------
pos1_de_i:		; La posicion de la primera bola, a la primera pareja
	ld a,(0e861h)		;af39
	jr pos1		;af3c
pos1_de_j:		; La de la segunda, a la primera
	ld a,(0e862h)		;af3e
	jr pos1		;af41   ; el destino cae dentro de la rutina que empieza con otro indice
pos2_de_i:		; A la segunda pareja
	ld a,(0e861h)		;af43
	jr pos2		;af46
pos2_de_j:
	ld a,(0e862h)		;af48
	jr pos2		;af4b
guarda_pos1_i:		; La primera pareja, a la posicion de la primera bola
	ld a,(0e861h)		;af4d
	jr guarda_pos1		;af50
guarda_pos1_j:
	ld a,(0e862h)		;af52
	jr guarda_pos1		;af55
guarda_pos2_i:		; La segunda pareja
	ld a,(0e861h)		;af57
	jr guarda_pos2		;af5a
guarda_pos2_j:		; No la llama nadie
	ld a,(0e862h)		;af5c
	jr guarda_pos2		;af5f
pos1:		; La posicion de la bola A, a 0xE868 y 0xE86A
	ld l,a			;af61
	ld h,000h		;af62
	add hl,hl			;af64   ; dos bytes por bola
	ex de,hl			;af65
	ld hl,0e829h		;af66   ; las x
	add hl,de			;af69   ; la suya
	ld c,(hl)			;af6a
	inc hl			;af6b
	ld b,(hl)			;af6c
	ld (0e868h),bc		;af6d   ; guardada
	ld hl,0e839h		;af71   ; y las y
	add hl,de			;af74
	ld c,(hl)			;af75
	inc hl			;af76
	ld b,(hl)			;af77
	ld (0e86ah),bc		;af78   ; guardada
	ret			;af7c
pos2:		; A 0xE86C y 0xE86E
	ld l,a			;af7d
	ld h,000h		;af7e
	add hl,hl			;af80   ; dos bytes por bola
	ex de,hl			;af81
	ld hl,0e829h		;af82   ; las x
	add hl,de			;af85
	ld c,(hl)			;af86
	inc hl			;af87
	ld b,(hl)			;af88
	ld (0e86ch),bc		;af89   ; guardada
	ld hl,0e839h		;af8d   ; y las y
	add hl,de			;af90
	ld c,(hl)			;af91
	inc hl			;af92
	ld b,(hl)			;af93
	ld (0e86eh),bc		;af94   ; guardada
	ret			;af98
guarda_pos1:		; De 0xE868 y 0xE86A, a la posicion de la bola A
	ld l,a			;af99
	ld h,000h		;af9a
	add hl,hl			;af9c   ; dos bytes por bola
	ex de,hl			;af9d
	ld bc,(0e868h)		;af9e   ; la x
	ld hl,0e829h		;afa2   ; su sitio
	add hl,de			;afa5
	ld (hl),c			;afa6
	inc hl			;afa7
	ld (hl),b			;afa8
	ld bc,(0e86ah)		;afa9   ; la y
	ld hl,0e839h		;afad   ; su sitio
	add hl,de			;afb0
	ld (hl),c			;afb1
	inc hl			;afb2
	ld (hl),b			;afb3
	ret			;afb4
guarda_pos2:		; De 0xE86C y 0xE86E
	ld l,a			;afb5
	ld h,000h		;afb6
	add hl,hl			;afb8   ; dos bytes por bola
	ex de,hl			;afb9
	ld bc,(0e86ch)		;afba   ; la x
	ld hl,0e829h		;afbe   ; su sitio
	add hl,de			;afc1
	ld (hl),c			;afc2
	inc hl			;afc3
	ld (hl),b			;afc4
	ld bc,(0e86eh)		;afc5   ; la y
	ld hl,0e839h		;afc9   ; su sitio
	add hl,de			;afcc
	ld (hl),c			;afcd
	inc hl			;afce
	ld (hl),b			;afcf
	ret			;afd0
vel1_de_i:		; La velocidad de la primera bola, a la primera pareja
	ld a,(0e861h)		;afd1
	jr vel1		;afd4
vel1_de_j:
	ld a,(0e862h)		;afd6
	jr vel1		;afd9
vel2_de_i:
	ld a,(0e861h)		;afdb
	jr vel2		;afde
vel2_de_j:		; No la llama nadie
	ld a,(0e862h)		;afe0
	jr vel2		;afe3
guarda_vel1_i:
	ld a,(0e861h)		;afe5
	jr guarda_vel1		;afe8
guarda_vel1_j:
	ld a,(0e862h)		;afea
	jr guarda_vel1		;afed
guarda_vel2_i:
	ld a,(0e861h)		;afef
	jr guarda_vel2		;aff2
guarda_vel2_j:		; No la llama nadie
	ld a,(0e862h)		;aff4
	jr guarda_vel2		;aff7
vel1:		; La velocidad de la bola A: un byte con signo en cada eje
	ld e,a			;aff9
	ld d,000h		;affa
	ld hl,0e849h		;affc   ; a lo ancho
	add hl,de			;afff
	ld a,(hl)			;b000
	ld (0e868h),a		;b001   ; el byte bajo; el signo, aparte
	ld hl,0e851h		;b004   ; y a lo alto
	add hl,de			;b007
	ld a,(hl)			;b008
	ld (0e86ah),a		;b009   ; lo mismo
	ret			;b00c
vel2:
	ld e,a			;b00d
	ld d,000h		;b00e
	ld hl,0e849h		;b010   ; a lo ancho
	add hl,de			;b013
	ld a,(hl)			;b014
	ld (0e86ch),a		;b015   ; guardada
	ld hl,0e851h		;b018   ; y a lo alto
	add hl,de			;b01b
	ld a,(hl)			;b01c
	ld (0e86eh),a		;b01d   ; guardada
	ret			;b020
guarda_vel1:
	ld e,a			;b021
	ld d,000h		;b022
	ld hl,0e849h		;b024   ; a lo ancho
	add hl,de			;b027
	ld a,(0e868h)		;b028   ; el byte bajo
	ld (hl),a			;b02b
	ld hl,0e851h		;b02c   ; y a lo alto
	add hl,de			;b02f
	ld a,(0e86ah)		;b030   ; el byte bajo
	ld (hl),a			;b033
	ret			;b034
guarda_vel2:
	ld e,a			;b035
	ld d,000h		;b036
	ld hl,0e849h		;b038   ; a lo ancho
	add hl,de			;b03b
	ld a,(0e86ch)		;b03c   ; el byte bajo
	ld (hl),a			;b03f
	ld hl,0e851h		;b040   ; y a lo alto
	add hl,de			;b043
	ld a,(0e86eh)		;b044   ; el byte bajo
	ld (hl),a			;b047
	ret			;b048

; ----------------------------------------------------------------------
; ===== CUENTAS =====
; ----------------------------------------------------------------------
signo_2:		; Pone el signo a los bytes altos de la segunda pareja. No la llama nadie
	ld hl,0e86ch		;b049
	ld b,002h		;b04c   ; dos
	jr signo_uno		;b04e
signo_1:		; A los de la primera
	ld b,002h		;b050   ; dos
	ld de,00406h		;b052   ; el que quiera las cuatro entra por 0xB053: el `ld de` esconde un `ld b,4`
	ld hl,0e868h		;b055
signo_uno:
	ld a,(hl)			;b058
	rla			;b059   ; el bit del signo
	sbc a,a			;b05a   ; 00 o FF
	inc hl			;b05b
	ld (hl),a			;b05c   ; el byte alto
	inc hl			;b05d
	djnz signo_uno		;b05e
	ret			;b060
por_4:		; La primera pareja, por cuatro
	ld hl,(0e868h)		;b061   ; la x
	add hl,hl			;b064   ; por dos
	add hl,hl			;b065   ; y por dos
	ld (0e868h),hl		;b066
	ld hl,(0e86ah)		;b069   ; la y
	add hl,hl			;b06c   ; por dos
	add hl,hl			;b06d   ; y por dos
	ld (0e86ah),hl		;b06e
	ret			;b071
a_puntos_2:		; De la medida de las posiciones a puntos enteros y fraccion: la segunda pareja
	ld hl,0e86dh		;b072
	ld b,002h		;b075   ; dos numeros
	jr a_puntos_uno		;b077
a_puntos_1:		; La primera
	ld b,002h		;b079
	ld de,00406h		;b07b   ; y por 0xB07C, las dos: otro `ld b,4` escondido
	ld hl,0e869h		;b07e
a_puntos_uno:
	ld a,(hl)			;b081   ; el byte alto son puntos, sin el ultimo bit
	dec hl			;b082
	rl (hl)		;b083   ; que es el de arriba del bajo
	ld (hl),a			;b085   ; los puntos, al bajo
	ld a,000h		;b086
	rl (hl)		;b088   ; y el noveno bit
	rla			;b08a
	inc hl			;b08b
	ld (hl),a			;b08c   ; y el noveno bit, al alto
	inc hl			;b08d
	inc hl			;b08e
	djnz a_puntos_uno		;b08f
	ret			;b091
sin_signo:		; El valor absoluto de la primera pareja
	ld hl,(0e868h)		;b092
	ld a,h			;b095
	and a			;b096   ; positiva
	jp p,sin_signo_y		;b097
	ld de,00000h		;b09a   ; cero menos ella
	ex de,hl			;b09d
	sbc hl,de		;b09e   ; cambiada de signo
	ld (0e868h),hl		;b0a0
sin_signo_y:
	ld hl,(0e86ah)		;b0a3
	ld a,h			;b0a6
	and a			;b0a7   ; positiva
	ret p			;b0a8
	ld de,00000h		;b0a9   ; cero menos ella
	ex de,hl			;b0ac
	sbc hl,de		;b0ad   ; cambiada de signo
	ld (0e86ah),hl		;b0af
	ret			;b0b2
cuadrados:		; La primera pareja, al cuadrado, con la tabla de 0xE876
	ld hl,(0e868h)		;b0b3
	ld a,h			;b0b6
	and a			;b0b7
	jr z,cuadrados_x		;b0b8   ; cabe en la tabla
	ld hl,0ffffh		;b0ba   ; no: lo mas grande que hay
	ld (0e868h),hl		;b0bd   ; FFFF
	jr cuadrados_y		;b0c0
cuadrados_x:
	ld de,0e876h		;b0c2
	add hl,hl			;b0c5   ; dos bytes por numero
	add hl,de			;b0c6
	ld a,(hl)			;b0c7
	ld (0e868h),a		;b0c8   ; el cuadrado
	inc hl			;b0cb
	ld a,(hl)			;b0cc
	ld (0e869h),a		;b0cd
cuadrados_y:
	ld hl,(0e86ah)		;b0d0
	ld a,h			;b0d3
	and a			;b0d4
	jr z,cuadrados_y_tabla		;b0d5   ; cabe en la tabla
	ld hl,0ffffh		;b0d7   ; no: lo mas grande que hay
	ld (0e86ah),hl		;b0da   ; FFFF
	ret			;b0dd
cuadrados_y_tabla:
	ld de,0e876h		;b0de
	add hl,hl			;b0e1   ; dos bytes por numero
	add hl,de			;b0e2
	ld a,(hl)			;b0e3
	ld (0e86ah),a		;b0e4   ; el cuadrado
	inc hl			;b0e7
	ld a,(hl)			;b0e8
	ld (0e86bh),a		;b0e9
	ret			;b0ec
raiz:		; La raiz de 0xE868: busca en la misma tabla, partiendo por la mitad
	ld bc,(0e868h)		;b0ed
	ld hl,00080h		;b0f1   ; desde 128
	ld a,l			;b0f4
raiz_paso:
	ex de,hl			;b0f5
	srl a		;b0f6   ; la mitad del salto
	ld (0e874h),a		;b0f8
	ld hl,0e876h		;b0fb   ; su cuadrado
	add hl,de			;b0fe
	add hl,de			;b0ff   ; dos bytes por numero
	ld a,(hl)			;b100
	inc hl			;b101
	ld h,(hl)			;b102
	ld l,a			;b103
	xor a			;b104
	sbc hl,bc		;b105   ; menos lo que se busca
	ld h,a			;b107
	jr z,raiz_fin		;b108   ; justo
	ld a,(0e874h)		;b10a
	ld l,a			;b10d
	jr c,raiz_mas		;b10e   ; se queda corto
	and a			;b110
	jr z,raiz_uno_menos		;b111   ; ya no hay salto
	ex de,hl			;b113
	sbc hl,de		;b114   ; menos
	jr raiz_paso		;b116   ; otra vez
raiz_mas:
	and a			;b118   ; ya no hay salto
	jr z,raiz_fin		;b119
	add hl,de			;b11b   ; mas
	jr raiz_paso		;b11c   ; otra vez
raiz_uno_menos:
	dec de			;b11e
raiz_fin:
	ld (0e868h),de		;b11f   ; de 0 a 255
	ret			;b123
angulo:		; El angulo de la primera pareja: 256 en la vuelta entera
	ld b,000h		;b124   ; los dos signos, en B
	ld a,(0e869h)		;b126
	rla			;b129
	rl b		;b12a   ; el de la x
	ld a,(0e86bh)		;b12c
	rla			;b12f
	rl b		;b130   ; y el de la y
	ld a,b			;b132
	ex af,af'			;b133
	call sin_signo		;b134   ; y sin ellos
	ld hl,(0e868h)		;b137
	ld de,(0e86ah)		;b13a
	xor a			;b13e
	sbc hl,de		;b13f   ; cual es mas grande
	ld hl,(0e868h)		;b141
	jr c,angulo_mitades		;b144   ; la y
	ex de,hl			;b146   ; la x: cambiadas
	dec a			;b147   ; apuntado
angulo_mitades:
	ld (0e875h),a		;b148
	ld a,d			;b14b
	and a			;b14c
	jr z,angulo_divide		;b14d   ; caben en un byte
	srl h		;b14f   ; no: la mitad de las dos
	rr l		;b151   ; y la y
	srl d		;b153
	rr e		;b155
angulo_divide:
	ld a,e			;b157
	and a			;b158
	jr z,angulo_tabla		;b159   ; cero: angulo 0
	cp l			;b15b
	jr nz,angulo_cociente		;b15c   ; no son iguales
	ld a,020h		;b15e   ; iguales: 32, media diagonal
	jr angulo_cuadrante		;b160   ; hecho
angulo_cociente:		; La pequena, entre la grande y por 256
	xor a			;b162
	ld d,a			;b163
	ld c,a			;b164
	ld a,l			;b165
	ld b,008h		;b166   ; ocho bits
angulo_bit:
	add a,a			;b168   ; el siguiente
	jr c,$+7		;b169   ; cae en medio de una instruccion: un `sub e / scf` escondido
	cp e			;b16b   ; cabe?
	jr nc,$+4		;b16c   ; lo mismo
	and a			;b16e   ; no cabe: un cero
	ld hl,03793h		;b16f   ; no se usa: tapa el `sub e / scf`
	rl c		;b172   ; al cociente
	djnz angulo_bit		;b174   ; los ocho
	ld e,c			;b176
angulo_tabla:
	ld hl,0ea76h		;b177
	add hl,de			;b17a   ; el que toca
	ld a,(0e875h)		;b17b
	and a			;b17e
	ld a,(hl)			;b17f   ; de 0 a 32
	jr nz,angulo_cuadrante		;b180   ; la de siempre
	sub 040h		;b182   ; del otro lado de la diagonal
	neg		;b184
angulo_cuadrante:
	ex af,af'			;b186   ; los dos signos
	cp 000h		;b187   ; ninguno: tal cual
	jr z,$+23		;b189   ; cae en un `ld b,0` escondido
	cp 002h		;b18b   ; la x negativa
	jr z,$+9		;b18d   ; cae en un `ld b,80` escondido
	cp 003h		;b18f   ; las dos
	jr z,angulo_media_vuelta		;b191   ; media vuelta mas
	ld b,000h		;b193   ; solo la y
	ld de,08006h		;b195
	ex af,af'			;b198
	sub b			;b199   ; al reves
	neg		;b19a   ; y cambiado
	ret			;b19c
angulo_media_vuelta:
	ld b,080h		;b19d
	ld de,00006h		;b19f
	ex af,af'			;b1a2
	add a,b			;b1a3   ; y media vuelta mas, si toca
	ret			;b1a4
modulo:		; Cuanto vale la velocidad: la raiz de la suma de los cuadrados
	call sin_signo		;b1a5   ; sin signo
	call cuadrados		;b1a8   ; al cuadrado
	call suma_xy		;b1ab   ; sumados
	jp nc,raiz		;b1ae   ; cabe
	ld hl,000ffh		;b1b1   ; no: 255
	ld (0e868h),hl		;b1b4   ; guardado
	ret			;b1b7
entre_2:		; La segunda pareja, entre dos B veces, con su signo
	ld hl,0e86dh		;b1b8
	sra (hl)		;b1bb   ; sin perder el signo
	dec hl			;b1bd
	rr (hl)		;b1be   ; y el bajo
	ld hl,0e86fh		;b1c0
	sra (hl)		;b1c3   ; lo mismo con la y
	dec hl			;b1c5
	rr (hl)		;b1c6
	djnz entre_2		;b1c8   ; otra vez
	ret			;b1ca
a_medida:		; Al reves que a_puntos_1: de puntos a la medida de las posiciones
	ld b,002h		;b1cb
	ld hl,0e869h		;b1cd
a_medida_uno:
	ld a,(hl)			;b1d0   ; el noveno bit
	dec hl			;b1d1
	rra			;b1d2
	ld a,(hl)			;b1d3
	ld (hl),080h		;b1d4   ; medio punto de mas
	rra			;b1d6
	rr (hl)		;b1d7   ; siete bits a la izquierda
	inc hl			;b1d9
	ld (hl),a			;b1da
	inc hl			;b1db
	inc hl			;b1dc
	djnz a_medida_uno		;b1dd
	ret			;b1df
suma:		; La segunda pareja, a la primera
	ld hl,(0e868h)		;b1e0   ; las x
	ld de,(0e86ch)		;b1e3
	add hl,de			;b1e7   ; sumadas
	ld (0e868h),hl		;b1e8
	ld hl,(0e86ah)		;b1eb   ; las y
	ld de,(0e86eh)		;b1ee
	add hl,de			;b1f2   ; sumadas
	ld (0e86ah),hl		;b1f3
	ret			;b1f6
resta:		; La primera menos la segunda
	ld hl,(0e868h)		;b1f7   ; las x
	ld de,(0e86ch)		;b1fa
	and a			;b1fe
	sbc hl,de		;b1ff   ; restadas
	ld (0e868h),hl		;b201
	ld hl,(0e86ah)		;b204   ; las y
	ld de,(0e86eh)		;b207
	and a			;b20b
	sbc hl,de		;b20c   ; restadas
	ld (0e86ah),hl		;b20e
	ret			;b211
suma_xy:		; Las dos de la primera pareja, sumadas
	ld hl,(0e868h)		;b212
	ld de,(0e86ah)		;b215
	add hl,de			;b219   ; una mas otra
	ld (0e868h),hl		;b21a
	ret			;b21d
multiplica:		; Los bytes bajos de la primera pareja
	ld a,(0e868h)		;b21e
	ld de,(0e86ah)		;b221
multiplica_a:		; HL = A por E. Se queda tambien en 0xE868
	ld hl,00000h		;b225
	ld b,008h		;b228   ; ocho bits
multiplica_bit:
	rra			;b22a
	jr nc,multiplica_sigue		;b22b   ; un cero
	add hl,de			;b22d   ; un uno: suma
multiplica_sigue:
	rr h		;b22e
	rr l		;b230   ; todo a la derecha
	djnz multiplica_bit		;b232   ; los ocho
	rra			;b234
	ld (0e868h),hl		;b235   ; guardado
	ld (0e874h),a		;b238
	ret			;b23b
se_tocan_i:		; No la llama nadie: mira la primera bola con la segunda pareja
	call pos1_de_i		;b23c
se_tocan:		; Acarreo si la bola de la primera pareja toca a la de la segunda
	call a_puntos_1		;b23f   ; en puntos
	call resta		;b242   ; lo que las separa
	call sin_signo		;b245
mas_cerca_de_12:
	call cuadrados		;b248   ; al cuadrado
	call suma_xy		;b24b   ; la suma de los cuadrados
	ccf			;b24e
	ret nc			;b24f   ; no cabe: muy lejos
	ld hl,(0e868h)		;b250   ; la suma
	ld de,00090h		;b253   ; 144: doce puntos, lo que mide una bola
	and a			;b256
	sbc hl,de		;b257   ; menos 144
	ret			;b259
coseno:
	add a,040h		;b25a   ; un cuarto de vuelta mas
seno:		; De -255 a 255, a 0xE86A
	ld c,a			;b25c
	and 07fh		;b25d   ; media vuelta
	cp 040h		;b25f   ; el primer cuarto
	jr c,seno_tabla		;b261   ; es ese
	sub 080h		;b263   ; el segundo, igual pero al reves
	neg		;b265   ; desde el final
seno_tabla:
	ld e,a			;b267
	ld d,000h		;b268
	ld hl,0b32dh		;b26a
	add hl,de			;b26d   ; el que toca
	ld l,(hl)			;b26e
	ld h,000h		;b26f
	sla c		;b271   ; media vuelta de mas?
	jr nc,seno_fin		;b273   ; no
	ex de,hl			;b275   ; si: negativo
	ld hl,00000h		;b276
	and a			;b279
	sbc hl,de		;b27a   ; cero menos el
seno_fin:
	ld (0e86ah),hl		;b27c   ; guardado
	ret			;b27f
x1_de_x2:		; Un traje para cada pareja: copia de unas variables a otras
	ld hl,(0e86ch)		;b280
	ld (0e868h),hl		;b283
	ret			;b286
x1_de_y2:
	ld hl,(0e86eh)		;b287
	ld (0e868h),hl		;b28a
	ret			;b28d
x1_de_guardado:
	ld hl,(0e870h)		;b28e
	ld (0e868h),hl		;b291
	ret			;b294
pareja1_de_2:
	call x1_de_x2		;b295
	ld hl,(0e86eh)		;b298
	ld (0e86ah),hl		;b29b
	ret			;b29e
pareja1_de_guardada:
	call x1_de_guardado		;b29f
	ld hl,(0e872h)		;b2a2
	ld (0e86ah),hl		;b2a5
	ret			;b2a8
x2_de_x1:
	ld hl,(0e868h)		;b2a9
	ld (0e86ch),hl		;b2ac
	ret			;b2af
x2_de_y1:
	ld hl,(0e86ah)		;b2b0
	ld (0e86ch),hl		;b2b3
	ret			;b2b6
x2_de_guardado:
	ld hl,(0e870h)		;b2b7
	ld (0e86ch),hl		;b2ba
	ret			;b2bd
y2_de_x1:
	ld hl,(0e868h)		;b2be
	ld (0e86eh),hl		;b2c1
	ret			;b2c4
pareja2_de_1:
	call x2_de_x1		;b2c5
y2_de_y1:
	ld hl,(0e86ah)		;b2c8
	ld (0e86eh),hl		;b2cb
	ret			;b2ce
pareja2_de_guardada:
	call x2_de_guardado		;b2cf
	ld hl,(0e872h)		;b2d2
	ld (0e86eh),hl		;b2d5
	ret			;b2d8
guarda_x1:
	ld hl,(0e868h)		;b2d9
	ld (0e870h),hl		;b2dc
	ret			;b2df
guarda_pareja1:
	call guarda_x1		;b2e0
	ld hl,(0e86ah)		;b2e3
	ld (0e872h),hl		;b2e6
	ret			;b2e9

; ----------------------------------------------------------------------
; DATOS angulos_comprimidos: La tabla de arcotangentes: que angulo y cuantas
;   veces seguidas, hasta FF. Son 256
;   0xb2ea..0xb32d  (67 bytes)
DATA_angulos_comprimidos:
	defb 000h,004h	; b2ea
	defb 001h,006h	; b2ec
	defb 002h,006h	; b2ee
	defb 003h,007h	; b2f0
	defb 004h,006h	; b2f2
	defb 005h,006h	; b2f4
	defb 006h,007h	; b2f6
	defb 007h,006h	; b2f8
	defb 008h,007h	; b2fa
	defb 009h,006h	; b2fc
	defb 00ah,007h	; b2fe
	defb 00bh,007h	; b300
	defb 00ch,007h	; b302
	defb 00dh,007h	; b304
	defb 00eh,007h	; b306
	defb 00fh,007h	; b308
	defb 010h,007h	; b30a
	defb 011h,008h	; b30c
	defb 012h,007h	; b30e
	defb 013h,008h	; b310
	defb 014h,008h	; b312
	defb 015h,009h	; b314
	defb 016h,008h	; b316
	defb 017h,009h	; b318
	defb 018h,009h	; b31a
	defb 019h,00ah	; b31c
	defb 01ah,009h	; b31e
	defb 01bh,00ah	; b320
	defb 01ch,00bh	; b322
	defb 01dh,00bh	; b324
	defb 01eh,00bh	; b326
	defb 01fh,00ch	; b328
	defb 020h,006h	; b32a
	defb 0ffh	; b32c

; ----------------------------------------------------------------------
; DATOS t_senos: Un cuarto de vuelta en 64 pasos: de 0 a 255
;   0xb32d..0xb36e  (65 bytes)
DATA_t_senos:
	defb 000h,006h,00dh,013h,019h,01fh,026h,02ch,032h,038h,03eh,044h,04ah,050h,056h,05ch	; b32d  ......&,28>DJPV\
	defb 062h,068h,06dh,073h,079h,07eh,084h,089h,08eh,093h,098h,09dh,0a2h,0a7h,0ach,0b1h	; b33d  bhmsy~..........
	defb 0b5h,0b9h,0beh,0c2h,0c6h,0cah,0ceh,0d1h,0d5h,0d8h,0dch,0dfh,0e2h,0e5h,0e7h,0eah	; b34d  ................
	defb 0edh,0efh,0f1h,0f3h,0f5h,0f7h,0f8h,0fah,0fbh,0fch,0fdh,0feh,0ffh,0ffh,0ffh,0ffh	; b35d  ................
	defb 0ffh	; b36d

; ======================================================================
; CODIGO 0xb36e..0xb54b  (477 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA INTERRUPCION: ocho sprites donde caben cuatro =====
; ----------------------------------------------------------------------
interrupcion:		; H.TIMI: pone los sprites del cuadro anterior y prepara los del siguiente. El VDP solo pinta cuatro por linea; si hay mas bolas a la misma altura, se turnan las que mas tiempo llevan sin verse
	call vdp_mio		;b36e   ; que no le interrumpan
	ld hl,(0f3c3h)		;b371   ; T32ATR
	ex de,hl			;b374
	ld hl,0ec80h		;b375   ; lo preparado
	ld bc,00024h		;b378   ; nueve sprites
	call 0005ch		;b37b   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM
	call vdp_suelto		;b37e   ; ya puede
	ld hl,0ed29h		;b381   ; ya ha pasado un cuadro
	ld (hl),0ffh		;b384
	ld hl,0fc9bh		;b386   ; INTFLG
	ld a,(hl)			;b389
	cp 003h		;b38a   ; CTRL+STOP?
	jr nz,interrupcion_ruido		;b38c   ; no
	ld a,005h		;b38e   ; si: como si el programa hubiera puesto STOP ON
	ld (0fc6ah),a		;b390   ; TRPTBL, la entrada de STOP
	ld (0fbd8h),a		;b393   ; ONGSBF: hay una trampa que atender
interrupcion_ruido:
	ld (hl),000h		;b396   ; atendido
	ld hl,0e827h		;b398   ; el ruido que suena
	dec (hl)			;b39b
	jr nz,ordena		;b39c   ; aun suena
	xor a			;b39e   ; ha acabado: vale cualquiera
	ld (0e826h),a		;b39f   ; 0xE826

; ----------------------------------------------------------------------
; -- Las ocho bolas, ordenadas por altura
; ----------------------------------------------------------------------
ordena:
	ld hl,0ed18h		;b3a2
	ld b,008h		;b3a5   ; ocho
	xor a			;b3a7
ordena_numeros:
	ld (hl),a			;b3a8   ; donde esta cada una en 0xEC00
	add a,004h		;b3a9
	inc l			;b3ab
	djnz ordena_numeros		;b3ac
	ld l,010h		;b3ae   ; y su altura
	ld de,0ec00h		;b3b0
	ld b,008h		;b3b3   ; ocho
ordena_alturas:
	ld a,(de)			;b3b5
	ld (hl),a			;b3b6
	inc l			;b3b7
	ld a,e			;b3b8
	add a,004h		;b3b9
	ld e,a			;b3bb
	djnz ordena_alturas		;b3bc   ; las ocho
	ld a,(0ed10h)		;b3be   ; la primera ya esta en su sitio
	ld (0ed00h),a		;b3c1
	ld a,(0ed18h)		;b3c4
	ld (0ed08h),a		;b3c7
	ld c,001h		;b3ca   ; y las otras siete, metidas en el suyo
	ld de,0ed11h		;b3cc
ordena_bola:
	ld l,000h		;b3cf
	ld b,c			;b3d1
	ld a,(de)			;b3d2   ; su altura
ordena_busca:
	cp (hl)			;b3d3
	jr c,ordena_hueco		;b3d4   ; va aqui
	inc l			;b3d6
	djnz ordena_busca		;b3d7   ; la siguiente
	jr ordena_pon		;b3d9   ; va al final
ordena_hueco:
	push bc			;b3db
	push de			;b3dc
	ld a,c			;b3dd   ; las que hay que correr
	sub l			;b3de
	ld l,c			;b3df
	dec l			;b3e0
	ld e,c			;b3e1
	push hl			;b3e2
	push de			;b3e3
	ld c,a			;b3e4
	ld b,000h		;b3e5
	push bc			;b3e7
	lddr		;b3e8   ; las alturas, un sitio
	pop bc			;b3ea
	pop de			;b3eb
	inc hl			;b3ec
	ex (sp),hl			;b3ed   ; a los numeros
	ld a,e			;b3ee
	add a,008h		;b3ef
	ld e,a			;b3f1
	ld a,l			;b3f2
	add a,008h		;b3f3
	ld l,a			;b3f5
	lddr		;b3f6   ; y los numeros
	pop hl			;b3f8
	pop de			;b3f9
	pop bc			;b3fa
	ld a,(de)			;b3fb
ordena_pon:
	ld (hl),a			;b3fc
	ld b,e			;b3fd
	ld a,l			;b3fe
	add a,008h		;b3ff
	ld l,a			;b401
	ld a,e			;b402
	add a,008h		;b403
	ld e,a			;b405
	ld a,(de)			;b406   ; el numero
	ld (hl),a			;b407
	ld e,b			;b408
	inc e			;b409
	inc c			;b40a
	ld a,c			;b40b
	cp 008h		;b40c   ; ocho
	jr nz,ordena_bola		;b40e   ; falta alguna

; ----------------------------------------------------------------------
; -- Y a los sprites: los grupos de mas de cuatro, aparte
; ----------------------------------------------------------------------
	ld a,0c0h		;b410   ; los dos sprites de sobra, fuera
	ld (0ec80h),a		;b412   ; el sprite 0, de la mira
	ld (0eca0h),a		;b415   ; y el octavo
	ld bc,0ec84h		;b418   ; desde el segundo
	ld l,008h		;b41b   ; los numeros, por orden
	exx			;b41d
	ld hl,0ed00h		;b41e   ; las alturas, por orden
reparte:
	ld d,h			;b421
	ld e,l			;b422
	ld b,000h		;b423
	ld a,008h		;b425   ; cuantas quedan
	sub l			;b427
	ret z			;b428   ; ninguna: hecho
	ld c,a			;b429
reparte_grupo:
	inc b			;b42a
	inc e			;b42b
	dec c			;b42c
	jr z,reparte_cuantas		;b42d
	ld a,(de)			;b42f   ; la siguiente
	cp 0c0h		;b430   ; ya son las que no se ven
	jr nc,reparte_cuantas		;b432   ; fuera de la mesa
	sub (hl)			;b434
	cp 010h		;b435   ; a menos de 16 lineas de la primera?
	jr c,reparte_grupo		;b437   ; si: comparten linea
reparte_cuantas:
	ld a,b			;b439
	cp 005h		;b43a   ; cinco o mas?
	jr nc,apretadas		;b43c   ; si: no caben
	exx			;b43e
	ld a,(hl)			;b43f   ; el numero 0 es la mira
	and a			;b440
	exx			;b441
	jr nz,reparte_normal		;b442   ; siempre en el primer sprite
	call sprite_mira		;b444   ; a su sitio
	jr reparte_otra		;b447
reparte_normal:
	call sprite_se_ve		;b449   ; al siguiente libre
reparte_otra:
	inc l			;b44c
	jr reparte		;b44d   ; otro grupo
apretadas:
	ld a,c			;b44f
	and a			;b450   ; no hay mas detras
	jr z,elige		;b451   ; no
	push hl			;b453
	ld l,e			;b454
	dec l			;b455
	ld a,(de)			;b456
	sub (hl)			;b457
	cp 010h		;b458
	jr nc,apretadas_fin		;b45a   ; el grupo acaba justo
apretadas_mas:
	ld a,e			;b45c   ; la de cuatro mas arriba
	sub 004h		;b45d
	ld l,a			;b45f
	ld a,(de)			;b460
	sub (hl)			;b461
	cp 010h		;b462   ; a menos de 16?
	jr nc,apretadas_corta		;b464   ; ya no comparten linea
	inc e			;b466   ; una mas en el grupo
	inc b			;b467
	jr apretadas_mas		;b468   ; y la siguiente
apretadas_corta:
	ld l,e			;b46a
	ex de,hl			;b46b
	dec l			;b46c
apretadas_corta_mas:
	inc e			;b46d
	dec c			;b46e
	jr z,apretadas_vuelve		;b46f
	ld a,(de)			;b471
	sub (hl)			;b472
	cp 010h		;b473   ; a menos de 16?
	jr c,apretadas_corta_mas		;b475   ; si: sigue
apretadas_vuelve:
	inc l			;b477
	ex de,hl			;b478
	push hl			;b479
	dec l			;b47a
	ld a,(hl)			;b47b   ; caben las cinco ultimas?
	dec l			;b47c
	dec l			;b47d
	dec l			;b47e
	dec l			;b47f
	sub (hl)			;b480
	cp 010h		;b481   ; comparten linea?
	jr nc,apretadas_todas		;b483   ; no
	pop de			;b485
	pop hl			;b486
	ld a,e			;b487
	sub l			;b488
	ld b,a			;b489
	jr elige		;b48a   ; a elegir
apretadas_todas:
	pop hl			;b48c
apretadas_fin:
	pop hl			;b48d
elige:		; Ordena el grupo por el tiempo que llevan sin verse
	push de			;b48e
	dec b			;b48f
	ld a,l			;b490
	add a,008h		;b491
	ld l,a			;b493
	ex de,hl			;b494
elige_vuelta:
	push de			;b495
	push bc			;b496
	and a			;b497   ; ningun cambio, de momento
	ex af,af'			;b498
	ld h,0edh		;b499   ; 0xED00
elige_pareja:
	ld a,(de)			;b49b   ; la primera
	srl a		;b49c   ; de numero a su sitio en 0xED20
	rrca			;b49e
	or 020h		;b49f
	ld l,a			;b4a1
	ld c,(hl)			;b4a2   ; lo que lleva sin verse
	inc e			;b4a3
	ld a,(de)			;b4a4   ; la segunda
	srl a		;b4a5
	rrca			;b4a7
	or 020h		;b4a8
	ld l,a			;b4aa
	ld a,(hl)			;b4ab
	cp c			;b4ac
	jr nc,elige_sigue		;b4ad   ; ya estan bien
	ex af,af'			;b4af   ; ha habido un cambio
	ex de,hl			;b4b0
	ld a,(hl)			;b4b1   ; los dos numeros, cambiados
	dec l			;b4b2
	ld e,(hl)			;b4b3
	ld (hl),a			;b4b4
	inc l			;b4b5
	ld (hl),e			;b4b6
	ex de,hl			;b4b7
elige_sigue:
	djnz elige_pareja		;b4b8   ; otra pareja
	pop bc			;b4ba
	pop de			;b4bb
	ex af,af'			;b4bc
	jr c,elige_vuelta		;b4bd   ; otra vuelta hasta que no haya cambios
	ld a,b			;b4bf
	sub 003h		;b4c0   ; y una mas, que siempre se queda
	ld c,a			;b4c2
	ld b,004h		;b4c3   ; cuatro se ven
elige_ve:
	call sprite_se_ve		;b4c5   ; al sprite que toca
	djnz elige_ve		;b4c8   ; cuatro
	ld b,c			;b4ca
elige_no_ve:
	exx			;b4cb
	ld a,0c0h		;b4cc   ; las demas, fuera
	ld (bc),a			;b4ce   ; y = 192
	ld a,c			;b4cf
	add a,004h		;b4d0
	ld c,a			;b4d2
	ld a,(hl)			;b4d3
	srl a		;b4d4
	rrca			;b4d6
	or 020h		;b4d7
	ld e,a			;b4d9
	ld d,0edh		;b4da
	xor a			;b4dc   ; y su tiempo, a cero: la proxima vez iran las primeras
	ld (de),a			;b4dd   ; 0xED20 y lo que siga
	inc l			;b4de
	exx			;b4df
	djnz elige_no_ve		;b4e0   ; todas las que sobran
	pop hl			;b4e2
	jp reparte		;b4e3   ; otro grupo
sprite_se_ve:		; Copia la bola al sprite que toca
	exx			;b4e6
	ld e,(hl)			;b4e7   ; su numero
	ld d,0ech		;b4e8
	ld a,(de)			;b4ea   ; y
	ld (bc),a			;b4eb
	inc e			;b4ec
	inc c			;b4ed
	ld a,(de)			;b4ee   ; x
	ld (bc),a			;b4ef
	inc e			;b4f0
	inc c			;b4f1
	ld a,(de)			;b4f2   ; dibujo
	ld (bc),a			;b4f3
	inc e			;b4f4
	inc c			;b4f5
	ld a,(de)			;b4f6   ; color
	ld (bc),a			;b4f7
	inc c			;b4f8
sprite_envejece:
	ld a,(hl)			;b4f9   ; lo que lleva viendose
	srl a		;b4fa   ; su sitio en 0xED20
	rrca			;b4fc
	or 020h		;b4fd
	ld e,a			;b4ff
	ld d,0edh		;b500
	ld a,(de)			;b502
	cp 005h		;b503   ; hasta cinco
	jr nc,sprite_envejece_fin		;b505   ; no pasa de ahi
	inc a			;b507
	ld (de),a			;b508   ; uno mas
sprite_envejece_fin:
	inc l			;b509
	exx			;b50a
	ret			;b50b
sprite_mira:		; La mira, al sprite 0: el que queda encima de todos
	exx			;b50c
	ld e,(hl)			;b50d   ; su numero
	ld d,0ech		;b50e
	push hl			;b510
	ld hl,0ec80h		;b511   ; el primero
	ld a,(de)			;b514   ; y
	ld (hl),a			;b515
	inc e			;b516
	inc l			;b517
	ld a,(de)			;b518   ; x
	ld (hl),a			;b519
	inc e			;b51a
	inc l			;b51b
	ld a,(de)			;b51c   ; dibujo
	ld (hl),a			;b51d
	inc e			;b51e
	inc l			;b51f
	ld a,(de)			;b520   ; color
	ld (hl),a			;b521
	pop hl			;b522
	jr sprite_envejece		;b523   ; y envejece como las demas
pon_ganchos:
	di			;b525
	ld a,0c3h		;b526   ; el codigo de `jp`
	ld (0fd9fh),a		;b528   ; H.TIMI
	ld (0fda4h),a		;b52b   ; H.CHPU
	ld hl,interrupcion		;b52e   ; una vez por cuadro
	ld (0fda0h),hl		;b531   ; 0xFDA0
	ld hl,0a59fh		;b534   ; y en cada letra
	ld (0fda5h),hl		;b537   ; 0xFDA5
	xor a			;b53a
	ld (0e828h),a		;b53b   ; la primera pasada
	ei			;b53e
	ret			;b53f
quita_ganchos:
	di			;b540
	ld a,0c9h		;b541   ; el codigo de `ret`
	ld (0fd9fh),a		;b543   ; H.TIMI
	ld (0fda4h),a		;b546   ; H.CHPU
	ei			;b549
	ret			;b54a

; ----------------------------------------------------------------------
; DATOS sobra: El byte de detras: en el cartucho era un 0, el que va delante
;   del programa en BASIC
;   0xb54b..0xb54c  (1 bytes)
DATA_sobra:
	defb 0a5h	; b54b
