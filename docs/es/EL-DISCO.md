# El disco

*Hal Game Collection Vol. 2* es un disquete para MSX2 con cuatro programas de HAL Laboratory que ya habían salido en cartucho, y un menú para elegir entre ellos.

![el arranque](../imagenes/arranque.gif)

*Se enciende el ordenador con el disquete puesto, el BASIC encuentra `AUTOEXEC.BAS` y sale el título.*

ゲームコレクション, *geemu korekushon*, es "colección de juegos".

## El menú

![el menú](../imagenes/menu.gif)

| | |
|---|---|
| espacio, o el botón del mando 1 | seguir, elegir |
| arriba y abajo | mover la mano |

<audio controls src="../audio/pitido.mp3"></audio>

*El pitido de la mano: do, mi y sol, y dos ecos más flojos. Es el único sonido del menú, sacado de ejecutarlo.*

## Lo que trae

**Hole in One Professional**, golf. [Su desensamblado](https://antxiko.github.io/HoleInOnePro-disassembly/es/).

![Hole in One Professional](../imagenes/hole.gif)

**Super Billiards**, billar. [El del cartucho](https://antxiko.github.io/SuperBilliards-disassembly/es/).

![Super Billiards](../imagenes/billar.gif)

*La entrada, su menú y un tiro, jugado con las teclas.*

**Roller Ball**, un pinball de cuatro pantallas. [Su desensamblado](https://antxiko.github.io/RollerBall-disassembly/es/).

![Roller Ball](../imagenes/roller.gif)

**Eddy II**, que no es un juego: es un programa de dibujo.

![Eddy II](../imagenes/eddy.gif)

Los tres juegos se juegan como en el cartucho. Lo que cambia por dentro está en [LOS PROGRAMAS](LOS-PROGRAMAS.html).

## No se puede salir

Desde el menú no hay vuelta al BASIC. CTRL+STOP y cualquier error, como sacar el disquete, vuelven a intentar la carga hasta que sale bien ([EL BASIC](EL-BASIC.html)). Los juegos tampoco vuelven al menú: hay que reiniciar.

## Los ficheros

| fichero | bytes | fecha | |
|---|---|---|---|
| `BALL.BIN` | 16.432 | 1989-12-06 | Roller Ball |
| `TITLE.BIN` | 10.257 | 1990-01-09 | el título y el menú |
| `BILL.BIN` | 5.459 | 1989-12-12 | Super Billiards: el código máquina |
| `HP1.BIN` | 16.516 | 1989-12-27 | Hole in One Professional, primera mitad |
| `BILL.BAK` | 3.837 | 1989-12-12 | Super Billiards: el BASIC anterior, en texto. No se usa |
| `EDDY2.BIN` | 16.546 | 1989-12-14 | Eddy II |
| `EDDY22.BIN` | 8.354 | 1989-12-12 | medio Eddy II. No se usa |
| `HP2.BIN` | 16.416 | 1989-12-12 | Hole in One Professional, segunda mitad |
| `BILL.BAS` | 2.769 | 2069-03-09 | Super Billiards: el BASIC |
| `AUTOEXEC.BAS` | 338 | 2069-03-09 | el arranque |
| `AUTOEXEC.BAK` | 586 | 2069-03-09 | un arranque anterior, en texto. No se usa |

![el mapa](../imagenes/mapa.png)

*Los 1.440 sectores, por orden. Blanco, las tablas del disco; amarillo, el arranque en BASIC; azul, el título; verde, el billar; morado, el golf; rojo, Roller Ball; rosa, Eddy II; gris claro, sectores libres con restos; oscuro, vacío.*

El disco está casi vacío: los ficheros ocupan 103 KB de los 720.
