; ==========================================================================
; Hal Game Collection Vol. 2 - HAL Laboratory (1990) - MSX2 - disco de 720 KB - eddy22_carga
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0c000


; ======================================================================
; CODIGO 0xc000..0xc09a  (154 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL CARGADOR =====
; Los ultimos bytes del fichero: deja 8 KB en 0x6000 de una ranura con RAM. Ningun programa del disco lo carga.
; ----------------------------------------------------------------------
busca_ram:		; Las cuatro ranuras, y las subranuras de las que tengan
	ld bc,00400h		;c000   ; cuatro ranuras, desde la 0
	ld de,0fcc1h		;c003   ; EXPTBL: con el bit 7, dividida en subranuras
ranura:
	ld a,(de)			;c006
	and a			;c007
	jp m,subranuras		;c008   ; esta dividida
	call hay_ram		;c00b   ; hay RAM en 0x4000?
	jr z,encontrada		;c00e   ; si
	jr ranura_mas		;c010
subranuras:
	ld a,c			;c012
	or 080h		;c013   ; el bit 7: ranura dividida
	exx			;c015
	ld b,004h		;c016   ; cuatro subranuras
	ld c,a			;c018
subranura:
	call hay_ram		;c019   ; hay RAM en 0x4000?
	jr z,encontrada		;c01c
	ld a,c			;c01e
	add a,004h		;c01f   ; la siguiente
	ld c,a			;c021
	djnz subranura		;c022
	exx			;c024
ranura_mas:
	inc c			;c025
	inc de			;c026
	djnz ranura		;c027
	ret			;c029   ; sin RAM: se vuelve sin mas
encontrada:
	ld a,c			;c02a
	push af			;c02b
	ld hl,04000h		;c02c   ; la RAM, en 0x4000
	call 00024h		;c02f   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld hl,0a000h		;c032   ; lo cargado
	ld de,06000h		;c035   ; a su sitio
	ld bc,02000h		;c038
	ldir		;c03b   ; copiado
	ld hl,(04002h)		;c03d   ; el INIT de su cabecera
	call a_hl		;c040   ; a preparar el programa
	ld a,(0fcc1h)		;c043   ; la ranura 0, otra vez en 0x4000: es el BASIC
	ld hl,04000h		;c046
	call 00024h		;c049   ; BIOS ENASLT - Switches to specified slot and page definitively
	ei			;c04c
	pop af			;c04d
	ld b,a			;c04e   ; SLTATR tiene cuatro bytes por subranura: la ranura, por 16
	and 003h		;c04f
	add a,a			;c051
	add a,a			;c052
	add a,a			;c053
	add a,a			;c054
	ld c,a			;c055
	ld a,b			;c056
	and 00ch		;c057   ; mas la subranura, por 4
	or c			;c059
	ld c,a			;c05a
	ld b,000h		;c05b
	ld hl,0fccah		;c05d   ; SLTATR, la pagina 1
	add hl,bc			;c060
	ld a,(hl)			;c061
	or 020h		;c062   ; el bit 5: ahi hay ordenes de CALL
	ld (hl),a			;c064
	ret			;c065   ; y vuelve al BASIC, que ya entiende _EDDY2
a_hl:		; Un `call (hl)`
	jp (hl)			;c066
hay_ram:		; Z si en la ranura C hay RAM en 0x4000: cambia un byte y lo vuelve a poner
	exx			;c067
	push bc			;c068
	exx			;c069
	push de			;c06a
	call lee		;c06b   ; lo que hay
	cpl			;c06e   ; al reves
	ld e,a			;c06f
	push de			;c070
	call escribe		;c071   ; escrito
	call lee		;c074   ; y leido otra vez
	pop de			;c077
	cp e			;c078   ; es lo mismo?
	push af			;c079
	ld a,e			;c07a
	cpl			;c07b   ; como estaba
	ld e,a			;c07c
	call escribe		;c07d
	pop af			;c080
	pop de			;c081
	exx			;c082
	pop bc			;c083
	exx			;c084
	ret			;c085
lee:		; El byte de 0x4000 de la ranura C
	push bc			;c086
	ld a,c			;c087
	ld hl,04000h		;c088
	call 0000ch		;c08b   ; BIOS RDSLT - Reads the value of an address in another slot
	pop bc			;c08e
	ret			;c08f
escribe:		; E, en 0x4000 de la ranura C
	push bc			;c090
	ld a,c			;c091
	ld hl,04000h		;c092
	call 00014h		;c095   ; BIOS WRSLT - Writes a value to an address in another slot
	pop bc			;c098
	ret			;c099

; ----------------------------------------------------------------------
; DATOS final: Un byte de mas
;   0xc09a..0xc09b  (1 bytes)
DATA_final:
	defb 000h	; c09a
