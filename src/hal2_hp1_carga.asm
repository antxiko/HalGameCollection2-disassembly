; ==========================================================================
; Hal Game Collection Vol. 2 - HAL Laboratory (1990) - MSX2 - disco de 720 KB - hp1_carga
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0d000


; ======================================================================
; CODIGO 0xd000..0xd07c  (124 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL CARGADOR =====
; Los ultimos bytes del fichero. BLOAD deja 16 KB en 0x9000 y ejecuta esto: busca una ranura con RAM en 0x4000 y los pone ahi, donde los veria un cartucho.
; ----------------------------------------------------------------------
busca_ram:		; Las cuatro ranuras, y las subranuras de las que tengan
	ld bc,00400h		;d000   ; cuatro ranuras, desde la 0
	ld de,0fcc1h		;d003   ; EXPTBL: con el bit 7, dividida en subranuras
ranura:
	ld a,(de)			;d006
	and a			;d007
	jp m,subranuras		;d008   ; esta dividida
	call hay_ram		;d00b   ; hay RAM en 0x4000?
	jr z,encontrada		;d00e   ; si
	jr ranura_mas		;d010
subranuras:
	ld a,c			;d012
	or 080h		;d013   ; el bit 7: ranura dividida
	exx			;d015
	ld b,004h		;d016   ; cuatro subranuras
	ld c,a			;d018
subranura:
	call hay_ram		;d019   ; hay RAM en 0x4000?
	jr z,encontrada		;d01c
	ld a,c			;d01e
	add a,004h		;d01f   ; la siguiente
	ld c,a			;d021
	djnz subranura		;d022
	exx			;d024
ranura_mas:
	inc c			;d025
	inc de			;d026
	djnz ranura		;d027
	ret			;d029   ; sin RAM: se vuelve sin mas
encontrada:
	ld a,c			;d02a
	ld (0e000h),a		;d02b   ; cual es, para HP2.BIN
	ld hl,04000h		;d02e   ; la RAM, en 0x4000
	call 00024h		;d031   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld hl,09000h		;d034   ; los 16 KB
	ld de,04000h		;d037   ; a su sitio
	ld bc,04000h		;d03a
	ldir		;d03d   ; copiados
	ld a,(0fcc1h)		;d03f   ; la ranura 0, otra vez en 0x4000: es el BASIC
	ld hl,04000h		;d042
	call 00024h		;d045   ; BIOS ENASLT - Switches to specified slot and page definitively
	ei			;d048   ; y sin `ret`: entra en la rutina de abajo, que no estropea nada y vuelve al BASIC
hay_ram:		; Z si en la ranura C hay RAM en 0x4000: cambia un byte y lo vuelve a poner
	exx			;d049
	push bc			;d04a
	exx			;d04b
	push de			;d04c
	call lee		;d04d   ; lo que hay
	cpl			;d050   ; al reves
	ld e,a			;d051
	push de			;d052
	call escribe		;d053   ; escrito
	call lee		;d056   ; y leido otra vez
	pop de			;d059
	cp e			;d05a   ; es lo mismo?
	push af			;d05b
	ld a,e			;d05c
	cpl			;d05d   ; como estaba
	ld e,a			;d05e
	call escribe		;d05f
	pop af			;d062
	pop de			;d063
	exx			;d064
	pop bc			;d065
	exx			;d066
	ret			;d067
lee:		; El byte de 0x4000 de la ranura C
	push bc			;d068
	ld a,c			;d069
	ld hl,04000h		;d06a
	call 0000ch		;d06d   ; BIOS RDSLT - Reads the value of an address in another slot
	pop bc			;d070
	ret			;d071
escribe:		; E, en 0x4000 de la ranura C
	push bc			;d072
	ld a,c			;d073
	ld hl,04000h		;d074
	call 00014h		;d077   ; BIOS WRSLT - Writes a value to an address in another slot
	pop bc			;d07a
	ret			;d07b

; ----------------------------------------------------------------------
; DATOS final: Un byte de mas
;   0xd07c..0xd07d  (1 bytes)
DATA_final:
	defb 000h	; d07c
