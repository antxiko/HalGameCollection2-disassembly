# The programs

They are four cartridges turned into files. A cartridge lives in a ROM, in its own place and unable to change; here each one has to fit in RAM and believe it is still in its ROM. This is what HAL changed, byte by byte.

## Hole in One Professional

`HP1.BIN` and `HP2.BIN` are the two halves of the 32 KB cartridge. Only four bytes change:

| address | cartridge | here | |
|---|---|---|---|
| 0x4000 | 41 42 | 00 00 | the "AB" signature. When switched on, the MSX looks for those two letters: without them, no copy in RAM is taken for a cartridge |
| 0x4035 | CD 24 00 | 00 00 00 | the call that put the cartridge's second half at 0x8000. Here it is already there |

Undoing those changes gives the cartridge, with the same sha1 (`tests/test_listado.py`).

Each file has a loader behind it. The first (`busca_ram`, 0xD000) tries every slot until it finds one with RAM at 0x4000, underneath BASIC, and copies 16 KB there. The second (`arranca`, 0xD000) copies the other 16 to 0x8000, on top of the BASIC program, and jumps to the game.

## Super Billiards

The cartridge was a BASIC program with fourteen new commands in machine code. Here the BASIC is `BILL.BAS` and the code, `BILL.BIN`.

**The code is the same, moved.** What was at 0x80FE is at 0xA0FF, and so on to the end: 269 addresses corrected and not one instruction different. What changes is the front door (`orden`, 0xA011):

- In the cartridge the commands were given with `CALL`, and BASIC only looks for `CALL`s in cartridges. On the disk they are given with `CMD`, a word MSX BASIC has set aside and does not use, but with a hook in RAM. `BILL.BIN` hangs itself on it (`pon_gancho`, 0xA000).
- **Four commands change their names.** After `CMD`, BASIC goes on looking for its own words, and those four have one inside:

| cartridge | contains | disk |
|---|---|---|
| FIELDI | FIELD | AAA |
| TARGET | GET | DDD |
| STRSET | SET | BBB |
| SOFF | OFF | CCC |

None of the other ten contains any. That this is the reason is a deduction, but it fits all fourteen.

**A bug is fixed in the BASIC.** Sinking a ball in the lucky pocket earns 200 points. The cartridge showed them multiplied by the level, and did not multiply them. The disk shows what it adds: on line 490, where it said `*LV`, three spaces are left.

The whole program, line by line, in [THE BASIC](THE-BASIC.html).

## Roller Ball

The cartridge has a trap against copies in RAM ([explained on its site](https://antxiko.github.io/RollerBall-disassembly/SECRETS-AND-BUGS.html)): when it sets up the table it writes to two addresses of its own program. In ROM nothing happens; in RAM, the controls are ruined. And if somebody removes that, a second part notices and turns the game into a demonstration.

HAL had to take its own trap apart:

| address | cartridge | here | |
|---|---|---|---|
| 0xA5B4 | FE 1D 9B | 00 4A D8 | the first treacherous write. Now it repeats the one on the line above, which does no harm |
| 0xA5E1 | 18 A5 9B | 00 EA DA | the second, likewise |
| 0x999C | 11 | C9 | the check: a `ret` at the start, and it is not done |

The other three bytes are there **to fix a bug nobody could see in the cartridge**:

| address | cartridge | here |
|---|---|---|
| 0x89EE | D9 ED 53 | C3 00 C0 |

When it moves the flippers, the game uses the same pointer for two things (0xCCA3). If the left one changes its drawing, the pointer is left pointing at the table of drawings, and the right flipper's data is written on top. In a ROM that write is lost. In RAM, the flippers end up like this:

![without the patch](imagenes/roller_roto.gif)

*The same, without this patch: what the cartridge had at 0x89EE was put back in memory.*

HAL did not fix the pointer: every time it places the flippers it writes the table's 32 bytes again (`parche`, 0xC000). So the patch always runs, to undo damage that happens now and then.

The rest, the 16 KB except the header, is identical.

## Eddy II

**We have not disassembled this program.** It is an application, not a game, and here we only tell how it is loaded. In this site's figures its bytes are counted apart, as somebody else's.

`EDDY2.BIN` is 16 KB, and it was a cartridge too: it begins with a cartridge header, its "AB" signature set to zero. Its loader (`busca_ram`, 0xD000) looks for RAM at 0x4000, like the golf's, copies it and calls its start-up. Then it does something more: it marks that slot as if it held a cartridge with `CALL` commands (0xD05D). That is why `AUTOEXEC.BAS` can call it with `_EDDY2`, which is the same as `CALL EDDY2`.

The program itself says:

    Eddy2 system
    vertion 1.00
    Copyright by HAL Laboratory

It is version 1.00, with that spelling: *vertion*. It adds seven commands to BASIC: `EDDY2`, `SPAINT`, `SLINE`, `SPSET`, `LSTYLE`, `TRIMMING` and `SCOLOR`.

`EDDY22.BIN` is the second half of `EDDY2.BIN`, 8 identical KB, with a loader to leave them at 0x6000. **No program on the disk loads it.** It is dated two days before `EDDY2.BIN`: it looks like an earlier attempt, in two pieces, but that is a guess.
