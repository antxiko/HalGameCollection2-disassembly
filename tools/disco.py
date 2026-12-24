#!/usr/bin/env python3
"""El reparto del disco: que es cada uno de sus 737.280 bytes, y que parte tiene su listado.

PARTES   lo que se desensambla o se describe aqui, con su listado en src/: nombre, donde corre, que bytes del fichero son
AJENO    los tres programas que ya eran otra cosa: dos cartuchos publicados y Eddy II. No llevan listado aqui
RESTOS   lo que quedo en los finales de los ficheros y en los clusteres libres

Uso:  disco.py parte            escribe work/<parte>.bin
      disco.py junta <salida>   el disco, con las partes reensambladas (work/sale/) y lo ajeno tal cual
      disco.py cuenta           el presupuesto de los 720 KB
"""
import os
import struct
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
IMAGEN = os.path.join(RAIZ, "halcollection2.dsk")
SECTOR, CLUSTER, DATOS = 512, 1024, 14 * 512
_d = None


def disco():
    global _d
    if _d is None:
        with open(IMAGEN, "rb") as f:
            _d = f.read()
    return _d


def fat(c):
    f = disco()[SECTOR:4 * SECTOR]
    v = f[c * 3 // 2] | f[c * 3 // 2 + 1] << 8
    return v >> 4 if c & 1 else v & 0xFFF


def sitio(c):
    """Donde empieza el cluster c."""
    return DATOS + (c - 2) * CLUSTER


def directorio():
    """[(nombre, atributo, fecha, cluster, bytes, borrado)] en el orden del disco."""
    r = []
    for i in range(112):
        e = disco()[7 * SECTOR + 32 * i:][:32]
        if e[0] == 0:
            break
        t, f, c, n = struct.unpack("<HHHI", e[22:32])
        r.append((e[:8].decode("latin1").strip() + "." + e[8:11].decode("latin1").strip(), e[11],
                  (1980 + (f >> 9), f >> 5 & 15, f & 31, t >> 11, t >> 5 & 63, (t & 31) * 2), c, n, e[0] == 0xE5))
    return r


def cadena(c):
    r = []
    while 2 <= c < 0xFF0:
        r.append(c)
        c = fat(c)
    return r


def fichero(nombre):
    """(los trozos (inicio, fin) del disco que son el fichero, y los del final sobrante)."""
    c, n = next((x[3], x[4]) for x in directorio() if x[0] == nombre and not x[5])
    trozos, sobra = [], []
    for k in cadena(c):
        a = sitio(k)
        m = min(n, CLUSTER)
        if m:
            trozos.append((a, a + m))
        if m < CLUSTER:
            sobra.append((a + m, a + CLUSTER))
        n -= m
    return trozos, sobra


def lee(trozos):
    return b"".join(disco()[a:b] for a, b in trozos)


def corta(trozos, a, b):
    """Los bytes a a b de un fichero, en trozos del disco."""
    r, p = [], 0
    for x, y in trozos:
        n = y - x
        i, j = max(a - p, 0), min(b - p, n)
        if i < j:
            r.append((x + i, x + j))
        p += n
    return r


# parte: (fichero, desde, hasta, donde corre, que es)
FICHEROS = [
    ("AUTOEXEC.BAS", [("autoexec", 0, 338, 0x8000)], None),
    ("BILL.BAS", [("bill_bas", 0, 2769, 0x8000)], None),
    ("AUTOEXEC.BAK", [("autoexec_bak", 0, 586, 0)], None),
    ("BILL.BAK", [("bill_bak", 0, 3837, 0)], None),
    ("TITLE.BIN", [("title", 0, 10257, 0x9FF9)], None),
    ("BILL.BIN", [("bill", 0, 5459, 0x9FF9)], None),
    ("HP1.BIN", [("hp1_cabecera", 0, 7, 0x8FF9), ("hp1_carga", 0x4007, 16516, 0xD000)], (7, 0x4007, "hole")),
    ("HP2.BIN", [("hp2_cabecera", 0, 7, 0x8FF9), ("hp2_carga", 0x4007, 16416, 0xD000)], (7, 0x4007, "hole")),
    ("BALL.BIN", [("ball_cabecera", 0, 7, 0x8009), ("ball_parche", 0x3FF7, 16432, 0xC000)], (7, 0x3FF7, "ball")),
    ("EDDY2.BIN", [("eddy2_cabecera", 0, 7, 0x8FF9), ("eddy2_carga", 0x4007, 16546, 0xD000)], (7, 0x4007, "eddy")),
    ("EDDY22.BIN", [("eddy22_cabecera", 0, 7, 0x9FF9), ("eddy22_carga", 0x2007, 8354, 0xC000)], (7, 0x2007, "eddy")),
]
LIBRES = [97] + list(range(106, 128))                  # clusteres libres con algo escrito; del 128 al 714, a E5
CODIGO = ["arranque", "title", "bill", "hp1_carga", "hp2_carga", "ball_parche", "eddy2_carga", "eddy22_carga"]


def partes():
    """{parte: (donde corre, [(inicio, fin) en el disco])}, en orden."""
    p = {"arranque": (0xC000, [(0, SECTOR)]), "sistema": (0x0200, [(SECTOR, DATOS)])}
    sobras = []
    for n, ps, _ in FICHEROS:
        t, s = fichero(n)
        for m, a, b, org in ps:
            p[m] = (org, corta(t, a, b))
        sobras += s
    p["sobras"] = (0, sorted(sobras))
    p["libres"] = (0, [(sitio(c), sitio(c) + CLUSTER) for c in LIBRES])
    return p


def ajeno():
    """[(fichero, de quien, trozos)]"""
    return [(n, a[2], corta(fichero(n)[0], a[0], a[1])) for n, _, a in FICHEROS if a]


def vacio():
    return (sitio(128), len(disco()))


def cuenta():
    """Cada byte del disco, una vez: {clase: bytes}. Revienta si algo falta, se repite o el vacio no lo esta."""
    quien = bytearray(len(disco()))
    r = {}

    def marca(clase, trozos):
        for a, b in trozos:
            assert not any(quien[a:b]), "%s pisa %X-%X" % (clase, a, b)
            quien[a:b] = b"\1" * (b - a)
            r[clase] = r.get(clase, 0) + b - a
    for n, (_, t) in partes().items():
        marca("restos" if n in ("sobras", "libres") else "propio", t)
    for _, q, t in ajeno():
        marca(q, t)
    marca("vacio", [vacio()])
    assert set(disco()[vacio()[0]:]) == {0xE5}, "el vacio no esta vacio"
    assert all(quien), "%d bytes sin dueno" % quien.count(0)
    return r


def main():
    w = os.path.join(RAIZ, "work")
    if sys.argv[1] == "parte":
        for n, (_, t) in partes().items():
            with open(os.path.join(w, n + ".bin"), "wb") as f:
                f.write(lee(t))
    elif sys.argv[1] == "org":
        print("0x%04X" % partes()[sys.argv[2]][0])
    elif sys.argv[1] == "nombres":
        print(" ".join(partes()))
    elif sys.argv[1] == "junta":
        s = bytearray(b"\xE5" * len(disco()))
        for n, (_, t) in partes().items():
            with open(os.path.join(w, "sale", "hal2_%s.bin" % n), "rb") as f:
                b = f.read()
            assert len(b) == sum(y - x for x, y in t), n
            for x, y in t:
                s[x:y], b = b[:y - x], b[y - x:]
        for _, _, t in ajeno():
            for x, y in t:
                s[x:y] = disco()[x:y]
        with open(sys.argv[2], "wb") as f:
            f.write(s)
    elif sys.argv[1] == "cuenta":
        r = cuenta()
        for k, v in r.items():
            print("  %-8s %7d bytes  %5.2f %%" % (k, v, 100 * v / len(disco())))
        print("  total    %7d bytes, 0 sin explicar" % sum(r.values()))


if __name__ == "__main__":
    main()
