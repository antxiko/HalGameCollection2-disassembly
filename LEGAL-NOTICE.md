# Legal notice and attribution

*(Tambien disponible [en castellano](AVISO-LEGAL.md).)*

## Who owns what

**The programs are not ours.** *Hal Game Collection Vol. 2* is a **HAL Laboratory** floppy disk (1990) for the MSX2, with four programs. All rights over them remain with
their holders.

**What is ours** are the tools in this repository, the comments in the listing,
the analysis and the documentation. Those are published under the licence in
`LICENSE`.

## What is in this repository

The files `src/hal2_*.asm` are the commented disassembly of this disk's own part: the start-up, the BASIC programs, the
title and menu, the billiards, the loaders, the patches and the leftovers. They are published for the **preservation, study and documentation** of a title that is
part of the history of MSX software.

The disk image (`.dsk`) is **not** distributed here. Whoever wants to
rebuild the listing has to supply their own, and the `Makefile` checks its
sha256 before doing anything.

## What it rests on

Nobody else's work. Everything stated here comes from reading this binary or from measuring it running on an emulator (ours), and each claim carries its evidence next to it: the instruction that reads a datum, the table that ends exactly where it has to end, or the measurement made in the emulator. What is not settled is said not to be.

## If you are one of the authors

If you worked on *Hal Game Collection Vol. 2* or hold rights over the programs, and you would rather this
material were not published, **say so and it comes down, no argument**. The
intent of this work is the opposite of harming you: it is to put on record how
it was made.
