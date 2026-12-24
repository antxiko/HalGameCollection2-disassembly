# Por dentro

## Rehacer el disco

La imagen no se distribuye. Con la tuya en la raíz como `halcollection2.dsk` (sha1 `ed880b0b199694a7039f58611315d962904c5556`, 737.280 bytes):

    make comprueba    # el sha256 de la imagen
    make              # trazado, listados, el disco rehecho sector a sector y comprobaciones
    make test         # las pruebas
    make imagenes     # las imágenes de la web
    make gif          # los GIF
    make musica       # el MP3
    make web          # las páginas, con Jekyll

Las pruebas que ejecutan el disco, las imágenes y los GIF necesitan PIL, numpy, gcc y **las tres ROM de un MSX2**: la BIOS, la SUB-ROM y la del disco. Se dicen en la variable `MSX2_ROMS`.

`make verify` ensambla los veinte listados y junta el disco. Los tres programas ajenos se toman de tu imagen, tal cual.

## Las cifras

| | bytes |
|---|---|
| lo propio del disco | 30.966 |
| restos: finales de fichero y sectores libres | 31.514 |
| el cartucho Hole in One Professional | 32.768 |
| el cartucho Roller Ball | 16.368 |
| Eddy II | 24.576 |
| vacío, a E5 | 601.088 |
| sin identificar | 0 |

De lo propio y los restos hay listado, byte a byte: 8.217 bytes son código y los demás, datos con nombre. **Eddy II no está desensamblado**, y los dos cartuchos tienen su propia web.

| | |
|---|---|
| instrucciones | 4.271 |
| instrucciones comentadas | 2.199 (51,5 %) |
| rutinas y etiquetas | 503 |

## Las partes

| fichero del disco | listado | corre en |
|---|---|---|
| sector 0 | `hal2_arranque.asm` | 0xC000 |
| sectores 1 a 13 | `hal2_sistema.asm` | |
| `AUTOEXEC.BAS`, `BILL.BAS` | `hal2_autoexec.asm`, `hal2_bill_bas.asm` | 0x8000 |
| `AUTOEXEC.BAK`, `BILL.BAK` | `hal2_autoexec_bak.asm`, `hal2_bill_bak.asm` | |
| `TITLE.BIN` | `hal2_title.asm` | 0xA000 |
| `BILL.BIN` | `hal2_bill.asm` | 0xA000 |
| `HP1.BIN`, `HP2.BIN`, `EDDY2.BIN` | su cabecera y su cargador | 0xD000 |
| `EDDY22.BIN` | su cabecera y su cargador | 0xC000 |
| `BALL.BIN` | su cabecera y su parche | 0xC000 |
| lo que sobra de cada fichero | `hal2_sobras.asm` | |
| los clústeres libres con restos | `hal2_libres.asm` | |

Los comentarios de `hal2_bill.asm` son los del desensamblado del cartucho, llevados a sus direcciones nuevas; la entrada es propia.

## La interrupción del menú

El título se cuelga de H.KEYI de una manera curiosa. No escribe un salto, sino cuatro bytes: `F1 C3 97 B7`, que son `pop af` y `jp 0B797h` (0xA028). El `pop af` tira la dirección de vuelta, y la rutina (`interrupcion`, 0xB797) hace todo el trabajo y devuelve los registros ella misma. La BIOS no llega a mirar el teclado, y por eso CTRL+STOP no hace nada en el menú.

## El resultado

`USR` devuelve lo que haya en DAC. El menú lo escribe a mano: un 2 en VALTYP, que es "entero", y el número en DAC+2 (0xA283).

## Las herramientas

- `tools/disco.py`: qué es cada byte de los 720 KB, y el que vuelve a juntar el disco.
- `tools/maquina.c` y `tools/disco_run.py`: un MSX2 escrito para esto. Ejecuta la BIOS de verdad, y ella arranca el disco.
- `tools/escenas.py`: el jugador, que maneja el menú y los programas con las teclas.
- `tools/formatos.py`: las pantallas, los textos y los restos, leídos del disco.
- `tools/basic.py` y `tools/programa.py`: los programas en BASIC, de tokens a texto, y qué hace cada línea.
- `tools/notas_datos.py`: las notas de las partes que son solo datos.
