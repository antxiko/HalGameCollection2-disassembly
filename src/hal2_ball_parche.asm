; ==========================================================================
; Hal Game Collection Vol. 2 - HAL Laboratory (1990) - MSX2 - disco de 720 KB - ball_parche
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0c000


; ======================================================================
; CODIGO 0xc000..0xc018  (24 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL PARCHE DE ROLLER BALL =====
; Los 57 ultimos bytes de BALL.BIN. En el cartucho, 0x89EE es `exx`, `ld (0CCA3h),de`; aqui son `jp C000`, y de aqui se vuelve ya con el `ret`. Hace lo mismo y ademas repone 32 bytes del programa: los dibujos de los flippers (0xA1AA). `mueve_flippers` (0x9075) usa 0xCCA3 de puntero, y al pintar el flipper izquierdo lo deja apuntando ahi; la postura del derecho se escribe encima. En la ROM no pasa nada; en la RAM los estropea.
; ----------------------------------------------------------------------
parche:		; Lo que quitaron de 0x89EE, y los dibujos de los flippers, como nuevos
	exx			;c000   ; lo que habia en 0x89EE: por donde ha quedado el puntero
	ld (0cca3h),de		;c001
	exx			;c005
	push hl			;c006   ; guarda los registros
	push de			;c007
	push bc			;c008
	ld hl,0c018h		;c009   ; los 32 bytes buenos
	ld de,0a1a9h		;c00c   ; 0xA1A9: el ultimo byte de un salto, y los dibujos
	ld bc,00020h		;c00f
	ldir		;c012
	pop bc			;c014   ; y los devuelve como estaban
	pop de			;c015
	pop hl			;c016
	ret			;c017

; ----------------------------------------------------------------------
; DATOS flippers: Lo que tiene que haber de 0xA1A9 a 0xA1C8: un 0 y las
;   casillas de los flippers
;   0xc018..0xc038  (32 bytes)
DATA_flippers:
	defb 000h	; c018
	defb 000h,000h,000h,02bh,02ch,02dh	; c019
	defb 02bh,02ch,02dh,000h,000h,000h	; c01f
	defb 02eh,02fh,030h,031h,032h,000h	; c025
	defb 026h,027h,000h,028h,029h,02ah	; c02b
	defb 000h,000h,000h,03ah,039h,038h	; c031
	defb 03ah	; c037

; ----------------------------------------------------------------------
; DATOS ultimo: Un byte de mas
;   0xc038..0xc039  (1 bytes)
DATA_ultimo:
	defb 03eh	; c038
