# Hal Game Collection Vol. 2 - desensamblado comentado

*(También [in English](README.md).)*

El desensamblado comentado de **Hal Game Collection Vol. 2** (HAL Laboratory, 1990) para MSX2, un disquete de 720 KB con Hole in One Professional, Super Billiards, Roller Ball y el programa de dibujo Eddy II.

- Todo lo que es de este disco está desensamblado: el arranque, los dos programas en BASIC línea a línea, el título y el menú, el billar, los cargadores y los parches. 8.217 bytes de código, **51,5 %** de las instrucciones comentadas.
- El disco entero se rehace **sector a sector** (`make verify`), y ninguno de sus 737.280 bytes queda sin explicar.
- Lo que HAL cambió en cada programa para sacarlo de su cartucho, incluida su propia trampa contra las copias: [LOS PROGRAMAS](docs/es/LOS-PROGRAMAS.md).
- Ficheros borrados, un menú anterior y un trozo del directorio del PC de HAL: [LO QUE QUEDÓ](docs/es/LO-QUE-QUEDO.md).
- **Lo que no se desensambla aquí:** Eddy II, una aplicación, que solo se identifica; y [Hole in One Professional](https://github.com/antxiko/HoleInOnePro-disassembly) y [Roller Ball](https://github.com/antxiko/RollerBall-disassembly), que tienen su propio repositorio.

La web: <https://antxiko.github.io/HalGameCollection2-disassembly/es/>
(en inglés: <https://antxiko.github.io/HalGameCollection2-disassembly/>).

## Rehacerlo

La imagen del disco no se distribuye. Pon la tuya en la raíz como `halcollection2.dsk` (sha1 `ed880b0b...`) y ejecuta `make`. Los detalles están en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

Los programas son de HAL Laboratory y de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación. Lee [AVISO-LEGAL.md](AVISO-LEGAL.md).
