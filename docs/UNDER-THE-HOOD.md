# Under the hood

## Rebuilding the disk

The image is not distributed. With yours in the root as `halcollection2.dsk` (sha1 `ed880b0b199694a7039f58611315d962904c5556`, 737,280 bytes):

    make comprueba    # the sha256 of the image
    make              # trace, listings, the disk rebuilt sector by sector and checks
    make test         # the tests
    make imagenes     # the pictures on this site
    make gif          # the GIFs
    make musica       # the MP3
    make web          # the pages, with Jekyll

The tests that run the disk, the pictures and the GIFs need PIL, numpy, gcc and **the three ROMs of an MSX2**: the BIOS, the SUB-ROM and the disk ROM. They are given in the `MSX2_ROMS` variable.

`make verify` assembles the twenty listings and joins the disk. The three programs that are not the disk's own are taken from your image, as they are.

## The figures

| | bytes |
|---|---|
| the disk's own | 30,966 |
| leftovers: ends of files and free sectors | 31,514 |
| the Hole in One Professional cartridge | 32,768 |
| the Roller Ball cartridge | 16,368 |
| Eddy II | 24,576 |
| empty, at E5 | 601,088 |
| unidentified | 0 |

The disk's own part and the leftovers are listed byte by byte: 8,217 bytes are code and the rest, named data. **Eddy II is not disassembled**, and the two cartridges have their own sites.

| | |
|---|---|
| instructions | 4,271 |
| commented instructions | 2,199 (51.5%) |
| routines and labels | 503 |

## The parts

| file on the disk | listing | runs at |
|---|---|---|
| sector 0 | `hal2_arranque.asm` | 0xC000 |
| sectors 1 to 13 | `hal2_sistema.asm` | |
| `AUTOEXEC.BAS`, `BILL.BAS` | `hal2_autoexec.asm`, `hal2_bill_bas.asm` | 0x8000 |
| `AUTOEXEC.BAK`, `BILL.BAK` | `hal2_autoexec_bak.asm`, `hal2_bill_bak.asm` | |
| `TITLE.BIN` | `hal2_title.asm` | 0xA000 |
| `BILL.BIN` | `hal2_bill.asm` | 0xA000 |
| `HP1.BIN`, `HP2.BIN`, `EDDY2.BIN` | their header and their loader | 0xD000 |
| `EDDY22.BIN` | its header and its loader | 0xC000 |
| `BALL.BIN` | its header and its patch | 0xC000 |
| what is left behind each file | `hal2_sobras.asm` | |
| the free clusters with leftovers | `hal2_libres.asm` | |

The comments in `hal2_bill.asm` are those of the cartridge's disassembly, taken to their new addresses; the entrance is its own.

## The menu's interrupt

The title hangs itself on H.KEYI in a curious way. It does not write a jump but four bytes: `F1 C3 97 B7`, which are `pop af` and `jp 0B797h` (0xA028). The `pop af` throws the return address away, and the routine (`interrupcion`, 0xB797) does all the work and gives the registers back itself. The BIOS never gets to look at the keyboard, which is why CTRL+STOP does nothing in the menu.

## The result

`USR` returns whatever is in DAC. The menu writes it by hand: a 2 in VALTYP, which means "integer", and the number in DAC+2 (0xA283).

## The tools

- `tools/disco.py`: what each byte of the 720 KB is, and what joins the disk back together.
- `tools/maquina.c` and `tools/disco_run.py`: an MSX2 written for this. It runs the real BIOS, and that boots the disk.
- `tools/escenas.py`: the player, who drives the menu and the programs with the keys.
- `tools/formatos.py`: the screens, the texts and the leftovers, read from the disk.
- `tools/basic.py` and `tools/programa.py`: the BASIC programs, from tokens to text, and what each line does.
- `tools/notas_datos.py`: the notes for the parts that are only data.
