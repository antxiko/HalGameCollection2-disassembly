# The disk

*Hal Game Collection Vol. 2* is an MSX2 floppy disk with four HAL Laboratory programs that had already come out on cartridge, and a menu to choose between them.

![starting](imagenes/arranque.gif)

*The computer is switched on with the disk in, BASIC finds `AUTOEXEC.BAS` and the title comes up.*

ゲームコレクション, *geemu korekushon*, is "game collection".

## The menu

![the menu](imagenes/menu.gif)

| | |
|---|---|
| space, or the button on joystick 1 | go on, choose |
| up and down | move the hand |

<audio controls src="audio/pitido.mp3"></audio>

*The hand's beep: C, E and G, and two fainter echoes. It is the menu's only sound, taken from running it.*

## What it brings

**Hole in One Professional**, golf. [Its disassembly](https://antxiko.github.io/HoleInOnePro-disassembly/).

![Hole in One Professional](imagenes/hole.gif)

**Super Billiards**. [The cartridge's one](https://antxiko.github.io/SuperBilliards-disassembly/).

![Super Billiards](imagenes/billar.gif)

*Going in, its menu and one shot, played with the keys.*

**Roller Ball**, a pinball table four screens tall. [Its disassembly](https://antxiko.github.io/RollerBall-disassembly/).

![Roller Ball](imagenes/roller.gif)

**Eddy II**, which is not a game: it is a drawing program.

![Eddy II](imagenes/eddy.gif)

The three games play as they do on cartridge. What changes inside is in [THE PROGRAMS](THE-PROGRAMS.html).

## There is no way out

The menu has no way back to BASIC. CTRL+STOP and any error, such as taking the disk out, try the loading again until it works ([THE BASIC](THE-BASIC.html)). The games do not go back to the menu either: you have to reset.

## The files

| file | bytes | date | |
|---|---|---|---|
| `BALL.BIN` | 16,432 | 1989-12-06 | Roller Ball |
| `TITLE.BIN` | 10,257 | 1990-01-09 | the title and the menu |
| `BILL.BIN` | 5,459 | 1989-12-12 | Super Billiards: the machine code |
| `HP1.BIN` | 16,516 | 1989-12-27 | Hole in One Professional, first half |
| `BILL.BAK` | 3,837 | 1989-12-12 | Super Billiards: the earlier BASIC, as text. Not used |
| `EDDY2.BIN` | 16,546 | 1989-12-14 | Eddy II |
| `EDDY22.BIN` | 8,354 | 1989-12-12 | half of Eddy II. Not used |
| `HP2.BIN` | 16,416 | 1989-12-12 | Hole in One Professional, second half |
| `BILL.BAS` | 2,769 | 2069-03-09 | Super Billiards: the BASIC |
| `AUTOEXEC.BAS` | 338 | 2069-03-09 | the start-up |
| `AUTOEXEC.BAK` | 586 | 2069-03-09 | an earlier start-up, as text. Not used |

![the map](imagenes/mapa.png)

*The 1,440 sectors, in order. White, the disk's tables; yellow, the BASIC start-up; blue, the title; green, the billiards; purple, the golf; red, Roller Ball; pink, Eddy II; light grey, free sectors with leftovers; dark, empty.*

The disk is nearly empty: the files take 103 KB of the 720.
