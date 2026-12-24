# Hal Game Collection Vol. 2 - commented disassembly

*(Also [in Spanish](README.es.md).)*

The commented disassembly of **Hal Game Collection Vol. 2** (HAL Laboratory, 1990) for the MSX2, a 720 KB floppy disk with Hole in One Professional, Super Billiards, Roller Ball and the drawing program Eddy II.

- Everything that belongs to this disk is disassembled: the start-up, the two BASIC programs line by line, the title and menu, the billiards, the loaders and the patches. 8,217 bytes of code, **51.5 %** of the instructions commented.
- The whole disk is rebuilt **sector by sector** (`make verify`), with not one of its 737,280 bytes unaccounted for.
- What HAL changed in each program to take it out of its cartridge, including its own copy trap: [THE PROGRAMS](docs/THE-PROGRAMS.md).
- Deleted files, an earlier menu and a piece of HAL's PC directory: [WHAT WAS LEFT](docs/WHAT-WAS-LEFT.md).
- **Not disassembled here:** Eddy II, an application, which is only identified; and [Hole in One Professional](https://github.com/antxiko/HoleInOnePro-disassembly) and [Roller Ball](https://github.com/antxiko/RollerBall-disassembly), which have repositories of their own.

The site: <https://antxiko.github.io/HalGameCollection2-disassembly/>
(in Spanish: <https://antxiko.github.io/HalGameCollection2-disassembly/es/>).

## Rebuilding it

The disk image is not distributed. Put yours in the root as `halcollection2.dsk` (sha1 `ed880b0b...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The programs belong to HAL Laboratory and their rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
