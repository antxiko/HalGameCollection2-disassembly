# Secrets and bugs

## HAL against its own trap

Roller Ball protected itself against copies in RAM, and to put it on a disk you have to copy it to RAM. The disk carries the trap taken apart piece by piece, plus a patch for a bug the cartridge had and that could not be seen in a ROM. It is told in [THE PROGRAMS](THE-PROGRAMS.html).

## The missing `ret`

The loader in `HP1.BIN` ends without a `ret`. After `ei` (0xD048) the program runs on into `hay_ram`, the routine below, which changes a byte of memory, checks whether it changed and puts it back. That one does have a `ret`, and that is how it returns to BASIC. It works by luck.

In `EDDY2.BIN` and `EDDY22.BIN`, which carry the same loader, it does not happen.

## A bonus that lied

The Super Billiards cartridge showed the lucky pocket's bonus multiplied by the level and then added a plain 200. On the disk, line 490 shows what it adds.

## The switched-off line

`BILL.BAK` is `BILL.BAS` before the last change, and they differ in one thing only: line 101, the one for CTRL+STOP and errors, is turned off with an apostrophe. That way the program can be stopped: it would be for testing.

## A music engine for one beep

`TITLE.BIN` carries a complete music engine, about 2,200 bytes of program: ten voices, two tracks, sixteen instruments, vibrato, pitch slides and tremolo, and it also drives **MSX-MUSIC**, Yamaha's FM synthesiser, with its drums (`musica`, 0xB92D). The only thing it plays is the hand's beep (`pitido`, 0xC4A7).

FM is off from the start: 0xC501 is set to FF and nobody changes it. There is also code to move on from one song to the next by itself, up to six (0xB7C4), and it is not used. It looks like another game's engine. That is a guess.

## Keys for nobody

The menu reads SHIFT, ESC and the second button, and does not use them. It also carries, with nobody calling them, routines for joystick 2 and for a second player on the keyboard: F, T, G and V to move, and X and Z as buttons (`mando_2`, 0xA2D3, and `teclado_2`, 0xA336).

## The header that promises too much

`TITLE.BIN` says it reaches 0xC979, and the file ends at 0xC809. The 368 missing bytes are the music's variables, which are cleared at the start. BASIC reads what there is and does not complain.

## Leftovers

An earlier title with a phantom option, three `AUTOEXEC.BAS`, half an Eddy II nobody loads and a piece of a PC's directory: [WHAT WAS LEFT ON THE DISK](WHAT-WAS-LEFT.html).
