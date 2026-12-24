; ==========================================================================
; Hal Game Collection Vol. 2 - HAL Laboratory (1990) - MSX2 - disco de 720 KB - eddy2_carga
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0d000


; ======================================================================
; CODIGO 0xd000..0xd09a  (154 bytes)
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
	push af			;d02b
	ld hl,04000h		;d02c   ; la RAM, en 0x4000
	call 00024h		;d02f   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld hl,09000h		;d032   ; lo cargado
	ld de,04000h		;d035   ; a su sitio
	ld bc,04000h		;d038
	ldir		;d03b   ; copiado
	ld hl,(04002h)		;d03d   ; el INIT de su cabecera
	call a_hl		;d040   ; a preparar el programa
	ld a,(0fcc1h)		;d043   ; la ranura 0, otra vez en 0x4000: es el BASIC
	ld hl,04000h		;d046
	call 00024h		;d049   ; BIOS ENASLT - Switches to specified slot and page definitively
	ei			;d04c
	pop af			;d04d
	ld b,a			;d04e   ; SLTATR tiene cuatro bytes por subranura: la ranura, por 16
	and 003h		;d04f
	add a,a			;d051
	add a,a			;d052
	add a,a			;d053
	add a,a			;d054
	ld c,a			;d055
	ld a,b			;d056
	and 00ch		;d057   ; mas la subranura, por 4
	or c			;d059
	ld c,a			;d05a
	ld b,000h		;d05b
	ld hl,0fccah		;d05d   ; SLTATR, la pagina 1
	add hl,bc			;d060
	ld a,(hl)			;d061
	or 020h		;d062   ; el bit 5: ahi hay ordenes de CALL
	ld (hl),a			;d064
	ret			;d065   ; y vuelve al BASIC, que ya entiende _EDDY2
a_hl:		; Un `call (hl)`
	jp (hl)			;d066
hay_ram:		; Z si en la ranura C hay RAM en 0x4000: cambia un byte y lo vuelve a poner
	exx			;d067
	push bc			;d068
	exx			;d069
	push de			;d06a
	call lee		;d06b   ; lo que hay
	cpl			;d06e   ; al reves
	ld e,a			;d06f
	push de			;d070
	call escribe		;d071   ; escrito
	call lee		;d074   ; y leido otra vez
	pop de			;d077
	cp e			;d078   ; es lo mismo?
	push af			;d079
	ld a,e			;d07a
	cpl			;d07b   ; como estaba
	ld e,a			;d07c
	call escribe		;d07d
	pop af			;d080
	pop de			;d081
	exx			;d082
	pop bc			;d083
	exx			;d084
	ret			;d085
lee:		; El byte de 0x4000 de la ranura C
	push bc			;d086
	ld a,c			;d087
	ld hl,04000h		;d088
	call 0000ch		;d08b   ; BIOS RDSLT - Reads the value of an address in another slot
	pop bc			;d08e
	ret			;d08f
escribe:		; E, en 0x4000 de la ranura C
	push bc			;d090
	ld a,c			;d091
	ld hl,04000h		;d092
	call 00014h		;d095   ; BIOS WRSLT - Writes a value to an address in another slot
	pop bc			;d098
	ret			;d099

; ----------------------------------------------------------------------
; DATOS final: Un byte de mas
;   0xd09a..0xd09b  (1 bytes)
DATA_final:
	defb 000h	; d09a
