; ==========================================================================
; Hal Game Collection Vol. 2 - HAL Laboratory (1990) - MSX2 - disco de 720 KB - ball_cabecera
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08009


; ----------------------------------------------------------------------
; DATOS cabecera: FE: para BLOAD. De 8010 a C038, y se ejecuta en 8010
;   0x8009..0x8010  (7 bytes)

; ----------------------------------------------------------------------
; ===== LA CABECERA DE BALL.BIN =====
; ----------------------------------------------------------------------
DATA_cabecera:
	defb 0feh	; 8009
	defw 08010h,0c038h,08010h	; 800a
