; ==========================================================================
; Hal Game Collection Vol. 2 - HAL Laboratory (1990) - MSX2 - disco de 720 KB - eddy2_cabecera
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08ff9


; ----------------------------------------------------------------------
; DATOS cabecera: FE: para BLOAD. De 9000 a D09A, y se ejecuta en D000
;   0x8ff9..0x9000  (7 bytes)

; ----------------------------------------------------------------------
; ===== LA CABECERA DE EDDY2.BIN =====
; ----------------------------------------------------------------------
DATA_cabecera:
	defb 0feh	; 8ff9
	defw 09000h,0d09ah,0d000h	; 8ffa
