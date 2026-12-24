# Lo que quedó en el disco

Un disquete guarda más que sus ficheros. Al borrar uno, sus datos siguen ahí hasta que otro los pisa, y el final de cada fichero arrastra lo que hubiera en la memoria. En este hay 31 KB de restos, y cuentan cómo se hizo.

## Los AUTOEXEC anteriores

Hay tres enteros, en texto, además del bueno. Este es el más viejo, en un sector libre:

    10 ON ERROR GOTO 60
    15 ON STOP GOSUB 20
    20 'ｹﾞｰﾑ ｾﾚｸﾀｰ
    30 BLOAD "TITLE.BIN":DEFUSR0=&hA000:A=USR0(0)
    40 ON A GOTO 100,200,300,400
    50 END
    60 RESUME 15
    100 ON ERROR GOTO 140
    105 ON STOP GOSUB 110
    110 BLOAD "HP1.BIN",R:BLOAD "HP2.BIN",R
    130 END
    140 RESUME 105
    200 ON ERROR GOTO 230
    205 ON STOP GOSUB 210
    210 RUN "BILL.BAS"
    220 END
    230 RESUME 205
    300 ON ERROR GOTO 330
    305 ON STOP GOSUB 310
    310 BLOAD "BALL.BIN",R
    320 END
    330 RESUME 305
    400 ON ERROR GOTO 450
    405 ON STOP GOSUB 410
    410 CLEAR 400,&HE3FF:BLOAD "EDDY2.BIN",R:_EDDY2
    440 END
    450 RESUME 405

*ｹﾞｰﾑ ｾﾚｸﾀｰ, "geemu serekutaa": selector de juegos.*

Ya quiere impedir que se pare, pero no lo consigue: le falta `STOP ON`, y sin eso `ON STOP` no hace nada. En `AUTOEXEC.BAK`, que sigue en el directorio, ya está puesto. En el tercero han juntado las líneas y quitado las que sobraban:

    10 ON STOP GOSUB 50:ON ERROR GOTO 80:STOP ON
    50 BLOAD "TITLE.BIN":DEFUSR0=&HA000:A=USR0(0):ON A GOTO 90,140,190,240
    80 RESUME 50
    90 ON STOP GOSUB 110:ON ERROR GOTO 130
    110 BLOAD "HP1.BIN",R:BLOAD "HP2.BIN",R
    130 RESUME 110
    140 ON STOP GOSUB 160:ON ERROR GOTO 180
    160 RUN "BILL.BAS"
    180 RESUME 160
    190 ON STOP GOSUB 210:ON ERROR GOTO 230
    210 BLOAD "BALL.BIN",R
    230 RESUME 210
    240 ON STOP GOSUB 260:ON ERROR GOTO 280
    260 CLEAR 400,&HE3FF:BLOAD "EDDY2.BIN",R:_EDDY2
    280 RESUME 260

El definitivo es ese mismo con los números de línea puestos en orden.

## El título anterior

En los sectores libres hay **otro `TITLE.BIN` entero**, doce bytes más corto. Lo hemos puesto en una copia del disco, con el `AUTOEXEC.BAS` más viejo, y funciona, a su manera:

![el título anterior](../imagenes/viejo.gif)

*Abajo cuatro veces, arriba una, y espacio.*

- **Tiene una quinta opción que no existe.** El tope de la lista era 4 en vez de 3, y la mano sigue bajando después de EDDY II, hasta salirse de la pantalla. En el definitivo está corregido (`elige`, 0xA4AF).
- **No sabe decir qué se ha elegido.** Le faltan las seis instrucciones del final que le dan el número al BASIC (0xA282). Elijas lo que elijas, el programa sigue de largo y acaba en el BASIC.
- Detrás del último `ret` lleva un `jp 0C000h` al que no llega nadie. Parece que hubo otro plan: que el propio título saltara al cargador. Eso es una suposición.
- Al entrar no manda callar la música.

Y hay trozos de otro más viejo todavía, en los clústeres 105 y 107 a 112. Los dibujos son los mismos, pero el programa de delante ocupaba 518 bytes menos que en este. Le falta casi todo el principio, que pisaron `EDDY2.BIN` y un `AUTOEXEC.BAS`, así que no se puede poner en marcha.

## El ordenador de HAL

Los ficheros grandes se escribieron en un PC. Lo dicen las marcas del directorio, y lo que se coló detrás de `TITLE.BIN`: **un trozo del directorio raíz de aquel ordenador**, con sus ficheros borrados. Al borrar un fichero se pierde la primera letra de su nombre, y aquí va como `?`.

| en aquel PC | bytes | fecha |
|---|---|---|
| `COMMAND.COM` | 24.145 | 1986-10-13 |
| `HAL2` | carpeta | 1990-01-09 |
| `?IFES.$A$` | 0 | 1990-01-09 |
| `?IFES.$B$` | 0 | 1990-01-09 |
| `?IFES.$C$` | 0 | 1990-01-09 |
| `?ETU.OBJ` | 32.768 | 1990-01-08 |
| `?OLE.OBJ` | 6.144 | 1989-12-06 |
| `?.CHR` | 12.288 | 1989-12-06 |
| `?.VRM` | 12.800 | 1989-12-06 |
| `?IOS.TEX` | 1.042 | 1989-12-06 |
| `?IOS.OBJ` | 155 | 1990-01-08 |
| `?PL.COM` | 256 | 1989-11-17 |
| `?YMDEB.EXE` | 36.538 | 1986-10-13 |
| `?'.BAT` | 198 | 1989-12-06 |
| `?GG2.OBJ` | 32.768 | 1990-01-08 |

`?YMDEB.EXE` es, casi seguro, `SYMDEB.EXE`, el depurador de Microsoft. `HAL2` es la carpeta donde se montaba este disco. Los demás nombres no los completamos: no hay manera de saber la letra.

El final de `BILL.BIN` arrastra el final de un fichero en ensamblador:

    T RET
    ALL_END

Y en el sector de arranque, detrás de los FF, hay 384 bytes de un programa de PC: código de Intel 8086, no de Z80. Es lo que había en la memoria al formatear.

## Las fechas

| | |
|---|---|
| 6 de diciembre de 1989 | `BALL.BIN` |
| 12 de diciembre | `BILL.BIN`, `BILL.BAK`, `HP2.BIN` y `EDDY22.BIN` |
| 14 de diciembre | `EDDY2.BIN` y un `AUTOEXEC.BAK` borrado |
| 27 de diciembre | `HP1.BIN` |
| 9 de enero de 1990 | `TITLE.BIN`, el último |
| 9 de marzo de 2069 | `AUTOEXEC.BAK`, `BILL.BAS` y `AUTOEXEC.BAS` |

Los tres de 2069 se guardaron en un MSX. El MSX cuenta los años desde 1980, y 1980 más 89 son 2069: parece que alguien puso el reloj en "89". Es una suposición.
