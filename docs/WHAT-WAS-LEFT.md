# What was left on the disk

A floppy disk keeps more than its files. When one is deleted, its data stays until another one overwrites it, and the end of every file drags along whatever was in memory. This disk has 31 KB of leftovers, and they tell how it was made.

## The earlier AUTOEXECs

There are three whole ones, as text, besides the good one. This is the oldest, in a free sector:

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

*ｹﾞｰﾑ ｾﾚｸﾀｰ, "geemu serekutaa": game selector.*

It already tries not to be stopped, but fails: `STOP ON` is missing, and without it `ON STOP` does nothing. In `AUTOEXEC.BAK`, still in the directory, it is there. In the third they joined the lines and removed the spare ones:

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

The final one is this very program with its line numbers put in order.

## The earlier title

In the free sectors there is **another whole `TITLE.BIN`**, twelve bytes shorter. We put it on a copy of the disk, with the oldest `AUTOEXEC.BAS`, and it works, in its own way:

![the earlier title](imagenes/viejo.gif)

*Down four times, up once, and space.*

- **It has a fifth option that does not exist.** The end of the list was 4 instead of 3, and the hand keeps going down after EDDY II until it leaves the screen. The final one fixes it (`elige`, 0xA4AF).
- **It cannot say what was chosen.** The six instructions at the end that give the number to BASIC are missing (0xA282). Whatever you choose, the program runs straight on and ends in BASIC.
- After the last `ret` there is a `jp 0C000h` nobody reaches. It looks as if there had been another plan: the title itself would jump to the loader. That is a guess.
- It does not silence the music on the way in.

And there are pieces of an even older one, in clusters 105 and 107 to 112. The drawings are the same, but the program in front of them took 518 bytes less than in this one. Nearly all of its beginning is missing, overwritten by `EDDY2.BIN` and an `AUTOEXEC.BAS`, so it cannot be run.

## HAL's computer

The big files were written on a PC. The marks in the directory say so, and so does what slipped in behind `TITLE.BIN`: **a piece of that computer's root directory**, with its deleted files. When a file is deleted the first letter of its name is lost, and here it is shown as `?`.

| on that PC | bytes | date |
|---|---|---|
| `COMMAND.COM` | 24,145 | 1986-10-13 |
| `HAL2` | folder | 1990-01-09 |
| `?IFES.$A$` | 0 | 1990-01-09 |
| `?IFES.$B$` | 0 | 1990-01-09 |
| `?IFES.$C$` | 0 | 1990-01-09 |
| `?ETU.OBJ` | 32,768 | 1990-01-08 |
| `?OLE.OBJ` | 6,144 | 1989-12-06 |
| `?.CHR` | 12,288 | 1989-12-06 |
| `?.VRM` | 12,800 | 1989-12-06 |
| `?IOS.TEX` | 1,042 | 1989-12-06 |
| `?IOS.OBJ` | 155 | 1990-01-08 |
| `?PL.COM` | 256 | 1989-11-17 |
| `?YMDEB.EXE` | 36,538 | 1986-10-13 |
| `?'.BAT` | 198 | 1989-12-06 |
| `?GG2.OBJ` | 32,768 | 1990-01-08 |

`?YMDEB.EXE` is almost certainly `SYMDEB.EXE`, Microsoft's debugger. `HAL2` is the folder where this disk was put together. We do not complete the other names: there is no way to know the letter.

The end of `BILL.BIN` drags along the end of an assembler file:

    T RET
    ALL_END

And in the boot sector, after the FFs, there are 384 bytes of a PC program: Intel 8086 code, not Z80. It is what was in memory when the disk was formatted.

## The dates

| | |
|---|---|
| 6 December 1989 | `BALL.BIN` |
| 12 December | `BILL.BIN`, `BILL.BAK`, `HP2.BIN` and `EDDY22.BIN` |
| 14 December | `EDDY2.BIN` and a deleted `AUTOEXEC.BAK` |
| 27 December | `HP1.BIN` |
| 9 January 1990 | `TITLE.BIN`, the last |
| 9 March 2069 | `AUTOEXEC.BAK`, `BILL.BAS` and `AUTOEXEC.BAS` |

The three from 2069 were saved on an MSX. The MSX counts years from 1980, and 1980 plus 89 is 2069: it looks as if somebody set the clock to "89". That is a guess.
