; ==========================================================================
; Hal Game Collection Vol. 2 - HAL Laboratory (1990) - MSX2 - disco de 720 KB - eddy22_cabecera
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x09ff9


; ----------------------------------------------------------------------
; DATOS cabecera: FE: para BLOAD. De A000 a C09A, y se ejecuta en C000
;   0x9ff9..0xa000  (7 bytes)

; ----------------------------------------------------------------------
; ===== LA CABECERA DE EDDY22.BIN =====
; ----------------------------------------------------------------------
DATA_cabecera:
	defb 0feh	; 9ff9
	defw 0a000h,0c09ah,0c000h	; 9ffa
