; ==========================================================================
; Hal Game Collection Vol. 2 - HAL Laboratory (1990) - MSX2 - disco de 720 KB - hp2_carga
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0d000


; ======================================================================
; CODIGO 0xd000..0xd018  (24 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL SEGUNDO CARGADOR, Y EL ARRANQUE =====
; Los ultimos bytes de HP2.BIN. La segunda mitad del cartucho va a 0x8000, donde siempre hay RAM; y ya se puede jugar.
; ----------------------------------------------------------------------
arranca:		; Pone la segunda mitad en su sitio y salta al juego. No vuelve
	ld hl,09000h		;d000   ; los 16 KB
	ld de,08000h		;d003   ; a su sitio: encima del programa en BASIC, que ya no hace falta
	ld bc,04000h		;d006
	ldir		;d009   ; copiados
	ld a,(0e000h)		;d00b   ; la ranura que encontro HP1.BIN
	ld hl,04000h		;d00e   ; la primera mitad, en 0x4000
	call 00024h		;d011   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld hl,(04002h)		;d014   ; el INIT que habia en la cabecera del cartucho
	jp (hl)			;d017   ; a jugar

; ----------------------------------------------------------------------
; DATOS final: Un byte de mas
;   0xd018..0xd019  (1 bytes)
DATA_final:
	defb 050h	; d018
