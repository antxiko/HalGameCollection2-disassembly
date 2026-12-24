#!/usr/bin/env python3
"""El unico sonido del menu: el pitido de mover la mano. Se ejecuta el disco, se pulsa abajo y se apunta lo que va al PSG, cuadro a cuadro.

Uso: sonidos.py <carpeta>
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from disco_run import Disco  # noqa: E402
from escenas import al_menu  # noqa: E402

CUADRO = 228 * 262


def captura(cuadros=90):
    g = Disco()
    al_menu(g)
    n, t0 = g._ns.value, None
    g.toca("abajo", n=4, suelta=cuadros)
    r = [[] for _ in range(cuadros + 6)]
    for t, reg, v in g.sonido()[n:]:
        if reg < 14:
            t0 = t if t0 is None else t0
            r[(t - t0) // CUADRO].append((reg, v))
    return r


def main(d):
    import psg_sintesis as ps
    os.makedirs(d, exist_ok=True)
    c = captura()
    ps.a_mp3(ps.sintetiza(c, 60, {7: 0xB8}), os.path.join(d, "pitido.mp3"))
    print("pitido.mp3", len(c) / 60)
    for i, x in enumerate(c[:20]):
        print(i, x)


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "docs/audio")
