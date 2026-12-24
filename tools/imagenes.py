#!/usr/bin/env python3
"""Las imagenes fijas, dibujadas con los datos del disco: las tres pantallas de TITLE.BIN, sus letras y el mapa de los 1.440 sectores.

Uso: imagenes.py <carpeta>
"""
import os
import sys

from PIL import Image

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import disco as D  # noqa: E402
import formatos as F  # noqa: E402

# la paleta de siempre del MSX2, 0 a 7 por componente
PAL = [(0, 0, 0), (0, 0, 0), (1, 6, 1), (3, 7, 3), (1, 1, 7), (2, 3, 7), (5, 1, 1), (2, 6, 7), (7, 1, 1), (7, 3, 3), (6, 6, 1), (6, 6, 4), (1, 4, 1),
       (6, 2, 5), (5, 5, 5), (7, 7, 7)]
RGB = [tuple(v * 255 // 7 for v in c) for c in PAL]
COLOR = {"sistema": (250, 250, 250), "basic": (255, 200, 60), "title": (90, 170, 255), "bill": (60, 210, 120), "hole": (190, 120, 255), "ball": (255, 110, 110),
         "eddy": (255, 160, 220), "restos": (150, 150, 150), "vacio": (40, 42, 52)}


def imagen(cual):
    im = Image.new("RGB", (256, 192))
    im.putdata([RGB[v] for f in F.puntos(cual) for v in f])
    return im


def letras():
    """Los 42 dibujos del menu."""
    im = Image.new("RGB", (14 * 18 + 2, 3 * 18 + 2), (36, 36, 255))
    for n in range(42):
        for k in range(4):
            for y in range(8):
                b = F.P(0xB257 + 32 * n + 8 * k + y)
                for x in range(8):
                    if b >> (7 - x) & 1:
                        im.putpixel((2 + n % 14 * 18 + (k & 1) * 8 + x, 2 + n // 14 * 18 + (k >> 1) * 8 + y), (255, 255, 255))
    return im


def de_quien():
    """La clase de cada sector: la del fichero que lo ocupa."""
    q = ["vacio"] * 1440
    for s in range(14):
        q[s] = "sistema"
    clase = {"AUTOEXEC.BAS": "basic", "BILL.BAS": "bill", "AUTOEXEC.BAK": "basic", "BILL.BAK": "bill", "TITLE.BIN": "title", "BILL.BIN": "bill",
             "HP1.BIN": "hole", "HP2.BIN": "hole", "BALL.BIN": "ball", "EDDY2.BIN": "eddy", "EDDY22.BIN": "eddy"}
    for n, c in clase.items():
        for k in D.cadena(next(x[3] for x in D.directorio() if x[0] == n and not x[5])):
            q[D.sitio(k) // 512] = q[D.sitio(k) // 512 + 1] = c
    for k in D.LIBRES:
        q[D.sitio(k) // 512] = q[D.sitio(k) // 512 + 1] = "restos"
    return q


def mapa():
    """Un cuadro por sector, 36 por fila: dos pistas."""
    q, t = de_quien(), 14
    im = Image.new("RGB", (36 * t + 2, 40 * t + 2), (0, 0, 0))
    for i, c in enumerate(q):
        x, y = 2 + i % 36 * t, 2 + i // 36 * t
        im.paste(COLOR[c], (x, y, x + t - 2, y + t - 2))
    return im


def main(d):
    d = d.rstrip("/") + "/"
    os.makedirs(d, exist_ok=True)
    for n in ("titulo", "menu", "cargando"):
        imagen(n).resize((512, 384), 0).save(d + n + ".png")
    imagen("titulo").crop((0, 0, 256, 192)).resize((768, 576), 0).save(d + "rotulo.png")
    letras().resize((254 * 3, 56 * 3), 0).save(d + "letras.png")
    mapa().save(d + "mapa.png")
    print("imagenes en", d)


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "docs/imagenes")
