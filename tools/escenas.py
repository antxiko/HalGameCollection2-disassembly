#!/usr/bin/env python3
"""Los GIF: el disco ejecutado (tools/disco_run.py) y manejado con las teclas. Las direcciones de las esperas salen de los listados.

Uso: escenas.py <carpeta> [escena ...]
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from PIL import Image  # noqa: E402

import disco as D  # noqa: E402
from disco_run import Disco  # noqa: E402

TITULO, MENU, ELEGIDO = 0xA193, 0xA4BE, 0xA28E                          # titulo_espera, elige_espera y el `ret` final de TITLE.BIN
# donde empieza cada programa ya cargado: INIT de Hole in One, la linea 110 del billar (la primera CMD POCKET), Roller Ball y Eddy
ARRANQUES = {0: 0x4010, 1: 0xA0FF, 2: 0x8010}


def al_menu(g):
    g.hasta(TITULO)
    g.corre(40)
    g.tecla("espacio")
    g.hasta(MENU)
    g.corre(10)
    g.tecla()
    g.corre(10)


def elige(g, n, suelta=10):
    for _ in range(n):
        g.toca("abajo", n=4, suelta=suelta)


def entra(g, n):
    al_menu(g)
    elige(g, n)
    g.toca("espacio")


def graba(g, cada=4):
    g.fotos, g.cada = [g.foto()], cada


def guarda(g, ruta, final=90, desde=0):
    """Junta los cuadros iguales; cada foto dura lo que duro en el MSX (60 cuadros por segundo)."""
    fs, d = [], []
    for f in g.fotos[desde:]:
        if fs and f.tobytes() == fs[-1].tobytes():
            d[-1] += g.cada
        else:
            fs.append(f)
            d.append(g.cada)
    d[-1] += final
    cs = sorted({c for f in fs for _, c in f.getcolors(65536)})             # los colores justos, los mismos en todas las fotos
    assert len(cs) <= 256
    donde = {c: i for i, c in enumerate(cs)}
    ps = []
    for f in fs:
        p = Image.new("P", f.size)
        p.putpalette([v for c in cs for v in c])
        p.putdata([donde[c] for c in f.getdata()])
        ps.append(p)
    ps[0].save(ruta, save_all=True, append_images=ps[1:], duration=[round(x * 1000 / 60) for x in d], loop=0, optimize=False)
    print("%s: %d fotos, %.1f s" % (os.path.basename(ruta), len(fs), sum(d) / 60))


def arranque(d):
    """Desde que el BASIC saluda hasta el titulo, que parpadea."""
    g = Disco()
    g.corre(350)
    graba(g)
    g.hasta(TITULO)
    g.corre(130)
    guarda(g, d + "arranque.gif")


def menu(d):
    """El menu, con la mano arriba y abajo."""
    g = Disco()
    g.hasta(TITULO)
    g.corre(60)
    graba(g, 2)
    g.toca("espacio")
    g.corre(40)
    for t in ("abajo", "abajo", "abajo", "arriba", "arriba", "arriba"):
        g.toca(t, n=4, suelta=26)
    guarda(g, d + "menu.gif")


def entrada(d, n, nombre, cuadros, cada=6):
    g = Disco()
    al_menu(g)
    elige(g, n)
    graba(g, cada)
    g.corre(24)
    g.toca("espacio")
    g.corre(cuadros)
    guarda(g, d + nombre)


def hole(d):
    entrada(d, 0, "hole.gif", 1100)


def roller(d):
    entrada(d, 2, "roller.gif", 1700)


def eddy(d):
    """Y la mano de Eddy II por sus utiles."""
    g = Disco()
    al_menu(g)
    elige(g, 3)
    graba(g, 4)
    g.corre(24)
    g.toca("espacio")
    g.corre(200)
    for t in ("abajo", "abajo", "der", "arriba"):
        g.tecla(t)
        g.corre(40)
    g.tecla()
    g.corre(20)
    guarda(g, d + "eddy.gif")


def billar(d):
    """La entrada, su menu y un tiro. La mira se lleva con las teclas a la bola amarilla."""
    g = Disco()
    al_menu(g)
    elige(g, 1)
    graba(g, 6)
    g.corre(24)
    g.toca("espacio")
    g.corre(260)
    g.tecla("espacio")                                                   # la demostracion mira el boton durante el tiro
    g.hasta(0xA77B)                                                 # CMD SCRI: la mesa vacia del menu (linea 130)
    g.tecla()
    g.corre(150)
    g.toca("espacio", n=14, suelta=30)
    g.toca("espacio", n=14, suelta=14)
    apunta(g, 74, 115)
    g.tecla()
    g.corre(30)
    while True:                                                          # la fuerza va y viene, de 19 a 127
        g.hasta(0xA39B)
        if g.z.c >= 115:
            break
    g.tecla("espacio")
    g.corre(8)
    g.tecla()
    g.corre(500)
    guarda(g, d + "billar.gif")


def apunta(g, x, y):
    """La mira a x, y (mueve_mira, 0xA3C7: E868 y E86A), y el boton."""
    while True:
        g.hasta(0xA3C7)
        ax, ay = g.lee(0xE868, 2), g.lee(0xE86A, 2)
        ax, ay = ax[0] | ax[1] << 8, ay[0] | ay[1] << 8
        t = (["der"] if ax < x else ["izq"] if ax > x else []) + (["arriba"] if ay < y else ["abajo"] if ay > y else [])
        if not t:
            break
        g.tecla(*t)
        g.corre(1)
    g.tecla("espacio")
    g.corre(8)


def roller_roto(d):
    """Roller Ball sin el parche de 0x89EE: se vuelve a poner lo que habia en el cartucho, y los flippers se estropean."""
    g = Disco()
    entra(g, 2)
    g.hasta(0x8010)
    g.pon(0x89EE, bytes.fromhex("d9ed53a3cc"))
    g.corre(1380)
    graba(g, 6)
    g.corre(900)
    guarda(g, d + "roller_roto.gif")


def con_titulo_viejo():
    """El disco con el TITLE.BIN de los clusteres 114 a 124 en el sitio del bueno, y el AUTOEXEC.BAS del 106."""
    b = bytearray(D.disco())
    v = b"".join(D.disco()[D.sitio(c):D.sitio(c) + 1024] for c in range(114, 125))
    t = [D.sitio(c) for c in D.cadena(5)]
    for i, a in enumerate(t):
        b[a:a + 1024] = v[1024 * i:1024 * (i + 1)]
    a, n = D.sitio(106), D.disco()[D.sitio(106):].index(b"\x1a") + 1
    b[D.sitio(3):D.sitio(3) + 1024] = D.disco()[a:a + 1024]
    k = 7 * 512 + 32 * 10                                                # la entrada de AUTOEXEC.BAS
    b[k + 28:k + 32] = n.to_bytes(4, "little")
    r = os.path.join(D.RAIZ, "work", "viejo.dsk")
    with open(r, "wb") as f:
        f.write(b)
    return r


V_TITULO, V_MENU = 0xA18E, 0xA4B2                                        # lo mismo, en el TITLE.BIN anterior


def viejo(d):
    """El titulo anterior: una quinta opcion que no existe, y al elegir, de vuelta al BASIC."""
    g = Disco(con_titulo_viejo())
    g.hasta(V_TITULO)
    g.corre(40)
    g.tecla("espacio")
    g.hasta(V_MENU)
    g.corre(10)
    g.tecla()
    g.corre(10)
    graba(g, 2)
    g.corre(30)
    for t in ("abajo", "abajo", "abajo", "abajo", "arriba"):
        g.toca(t, n=4, suelta=40)
    g.toca("espacio")
    g.corre(150)
    guarda(g, d + "viejo.gif")


ESCENAS = {f.__name__: f for f in (arranque, menu, hole, billar, roller, eddy, roller_roto, viejo)}

if __name__ == "__main__":
    c = sys.argv[1].rstrip("/") + "/"
    os.makedirs(c, exist_ok=True)
    for n in sys.argv[2:] or ESCENAS:
        ESCENAS[n](c)
