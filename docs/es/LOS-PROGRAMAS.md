# Los programas

Son cuatro cartuchos hechos fichero. Un cartucho vive en una ROM, en su sitio y sin poder cambiar; aquí cada uno tiene que caber en la RAM y creerse que sigue en su ROM. Esto es lo que HAL les cambió, byte a byte.

## Hole in One Professional

`HP1.BIN` y `HP2.BIN` son las dos mitades del cartucho de 32 KB. Solo cambian cuatro bytes:

| dirección | en el cartucho | aquí | |
|---|---|---|---|
| 0x4000 | 41 42 | 00 00 | la firma "AB". Al encender, el MSX busca esas dos letras: quitándolas, ninguna copia en RAM se toma por un cartucho |
| 0x4035 | CD 24 00 | 00 00 00 | la llamada que ponía la segunda mitad del cartucho en 0x8000. Aquí ya está puesta |

Deshaciendo esos cambios sale el cartucho, con su mismo sha1 (`tests/test_listado.py`).

Cada fichero lleva detrás un cargador. El primero (`busca_ram`, 0xD000) prueba todas las ranuras hasta dar con una que tenga RAM en 0x4000, debajo del BASIC, y copia ahí 16 KB. El segundo (`arranca`, 0xD000) copia los otros 16 en 0x8000, encima del programa en BASIC, y salta al juego.

## Super Billiards

El cartucho era un programa en BASIC con catorce órdenes nuevas en código máquina. Aquí el BASIC es `BILL.BAS` y el código, `BILL.BIN`.

**El código es el mismo, movido.** Lo que estaba en 0x80FE está en 0xA0FF, y así hasta el final: 269 direcciones corregidas y ninguna instrucción distinta. Lo que cambia es la puerta de entrada (`orden`, 0xA011):

- En el cartucho las órdenes se daban con `CALL`, y el BASIC solo busca los `CALL` en los cartuchos. En el disco se dan con `CMD`, una palabra que el BASIC del MSX tiene reservada y no usa, pero con un gancho en la RAM. `BILL.BIN` se cuelga de él (`pon_gancho`, 0xA000).
- **Cuatro órdenes cambian de nombre.** Detrás de `CMD` el BASIC sigue buscando sus propias palabras, y esas cuatro llevan una dentro:

| en el cartucho | lleva dentro | en el disco |
|---|---|---|
| FIELDI | FIELD | AAA |
| TARGET | GET | DDD |
| STRSET | SET | BBB |
| SOFF | OFF | CCC |

Ninguna de las otras diez lleva nada dentro. Que el motivo sea ese es una deducción, pero encaja con las catorce.

**En el BASIC hay un fallo corregido.** Al meter una bola en la tronera de la suerte se ganan 200 puntos. El cartucho enseñaba esos puntos multiplicados por el nivel, y no los multiplicaba. El disco enseña lo que suma: en la línea 490, donde ponía `*LV`, han quedado tres espacios.

Todo el programa, línea a línea, en [EL BASIC](EL-BASIC.html).

## Roller Ball

El cartucho lleva una trampa contra las copias en RAM ([la explicamos en su web](https://antxiko.github.io/RollerBall-disassembly/es/SECRETOS-Y-FALLOS.html)): al preparar la mesa escribe en dos direcciones de su propio programa. En la ROM no pasa nada; en la RAM, los mandos se estropean. Y si alguien quita eso, una segunda parte lo nota y convierte la partida en demostración.

HAL tuvo que desmontar su propia trampa:

| dirección | en el cartucho | aquí | |
|---|---|---|---|
| 0xA5B4 | FE 1D 9B | 00 4A D8 | la primera escritura traicionera. Ahora repite la de la línea de arriba, que no hace daño |
| 0xA5E1 | 18 A5 9B | 00 EA DA | la segunda, igual |
| 0x999C | 11 | C9 | la comprobación: un `ret` al principio, y no se hace |

Los otros tres bytes son **para arreglar un fallo que en el cartucho no se veía**:

| dirección | en el cartucho | aquí |
|---|---|---|
| 0x89EE | D9 ED 53 | C3 00 C0 |

Al mover los flippers, el juego usa el mismo puntero para dos cosas (0xCCA3). Si el izquierdo cambia de dibujo, el puntero se queda apuntando a la tabla de dibujos, y los datos del flipper derecho se escriben encima. En una ROM esa escritura se pierde. En la RAM, los flippers acaban así:

![sin el parche](../imagenes/roller_roto.gif)

*Lo mismo, quitando este parche: en la memoria se ha vuelto a poner lo que llevaba el cartucho en 0x89EE.*

HAL no arregló el puntero: cada vez que coloca los flippers vuelve a escribir los 32 bytes de la tabla (`parche`, 0xC000). Así que el parche se ejecuta siempre, para deshacer un destrozo que ocurre de vez en cuando.

Lo demás, los 16 KB menos la cabecera, es idéntico.

## Eddy II

**Este programa no lo hemos desensamblado.** Es una aplicación, no un juego, y aquí solo contamos cómo se carga. En las cifras de esta web sus bytes van aparte, como ajenos.

`EDDY2.BIN` son 16 KB, y también era un cartucho: empieza por una cabecera de cartucho, con la firma "AB" puesta a cero. Su cargador (`busca_ram`, 0xD000) busca RAM en 0x4000, como el del golf, lo copia y llama a su arranque. Después hace algo más: marca esa ranura como si tuviera un cartucho con órdenes de `CALL` (0xD05D). Por eso `AUTOEXEC.BAS` puede llamarlo con `_EDDY2`, que es lo mismo que `CALL EDDY2`.

El propio programa dice:

    Eddy2 system
    vertion 1.00
    Copyright by HAL Laboratory

Es la versión 1.00, con esa falta: *vertion*. Añade al BASIC siete órdenes: `EDDY2`, `SPAINT`, `SLINE`, `SPSET`, `LSTYLE`, `TRIMMING` y `SCOLOR`.

`EDDY22.BIN` es la segunda mitad de `EDDY2.BIN`, 8 KB idénticos, con un cargador para dejarlos en 0x6000. **Ningún programa del disco lo carga.** Lleva fecha de dos días antes que `EDDY2.BIN`: parece un intento anterior, en dos trozos, y eso es una suposición.
