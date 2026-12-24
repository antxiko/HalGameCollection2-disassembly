#!/usr/bin/env python3
"""Escribe las notas y las trazas de las partes que son solo datos: los programas en BASIC, las FAT y el directorio, las cabeceras de los
ficheros, lo que sobra al final de cada uno y los clusteres libres.  Uso: notas_datos.py"""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import basic  # noqa: E402
import disco as D  # noqa: E402
import programa  # noqa: E402

SRC, WORK = os.path.join(D.RAIZ, "src"), os.path.join(D.RAIZ, "work")


def listado(nombre):
    """[(direccion, fin, numero, texto)] de un programa en BASIC guardado del disco."""
    b = D.lee(D.fichero(nombre)[0])
    basic.INICIO = 0x8000
    return basic.lineas(lambda a, n: b[a - 0x8000:a - 0x8000 + n])


def texto_viejo(b):
    """Un fichero de texto del MSX (JIS de medio ancho), hasta el 1A."""
    return b.split(b"\x1a")[0].decode("shift_jis")


def escribe(parte, org, largo, cab, tramos):
    """tramos: [(desde, hasta, nombre, que, ancho)], sin huecos."""
    p = org
    with open(os.path.join(SRC, parte + ".notes"), "w", encoding="utf-8", newline="\n") as f:
        for c in cab:
            f.write("B 0x%04X %s\n" % (org, c))
        for a, z, n, q, w in tramos:
            assert a == p and z > a, "%s: %04X, y el anterior acaba en %04X" % (parte, a, p)
            f.write("D 0x%04X 0x%04X %s  %s\nF 0x%04X %s\n" % (a, z, n, q, a, w))
            p = z
    assert p == org + largo, "%s acaba en %04X" % (parte, p)
    with open(os.path.join(WORK, parte + ".trace.json"), "w", encoding="utf-8") as f:
        json.dump({"entries": [], "params": [], "blind": [], "blocks": [["d", org, org + largo]]}, f)


# los finales de fichero: que quedo en cada uno (el resto del sector lo pone el ordenador que lo escribio; el sector siguiente es de antes)
SOBRAS = {
    "BALL.BIN": ("La memoria del PC: una tabla de asignacion de 12 bits, y ceros", None),
    "TITLE.BIN": ("La memoria del PC: un trozo de su directorio raiz, con trece ficheros borrados", None),
    "BILL.BIN": ("La memoria del PC: el final de un programa en ensamblador (\"T RET\", \"ALL_END\") y una tabla de asignacion de 12 bits", "A E5: sin escribir"),
    "HP1.BIN": ("Ceros", "De otra copia del mismo fichero, de 0x3A00 en adelante"),
    "HP2.BIN": ("La memoria del PC: su directorio raiz", "Ceros"),
    "BILL.BAK": ("Ceros", None),
    "EDDY2.BIN": ("La memoria del PC: un trozo de su directorio raiz", "De un TITLE.BIN mas viejo, de 0x600 en adelante"),
    "EDDY22.BIN": ("La memoria del PC: un trozo de su directorio raiz", "A E5: sin escribir"),
    "BILL.BAS": ("El MSX repite aqui un trozo del propio programa", None),
    "AUTOEXEC.BAS": ("Texto: dos AUTOEXEC anteriores, uno encima de otro", None),
    "AUTOEXEC.BAK": ("El final del propio texto, repetido", None),
}


def main():
    for parte, nombre, exp in (("autoexec", "AUTOEXEC.BAS", programa.AUTOEXEC), ("bill_bas", "BILL.BAS", programa.BILL)):
        li, n = listado(nombre), D.partes()[parte][1]
        largo = sum(b - a for a, b in n)
        assert [x[2] for x in li] == sorted(exp), nombre
        t = [(0x8000, 0x8001, "marca", "FF: un programa en BASIC, guardado en tokens", 1)]
        for a, z, num, s in li:
            e = exp[num][0]
            t.append((a, z, "l_%d" % num, "%d %s%s" % (num, s, "  --  " + e if e else ""), 20))
        t.append((li[-1][1], 0x8000 + largo, "fin", "0000: se acabo el programa", 20))
        escribe(parte, 0x8000, largo, ["===== %s =====" % nombre, "Cada linea: donde empieza la siguiente, su numero, los tokens y un 0."], t)
    for parte, nombre, q in (("autoexec_bak", "AUTOEXEC.BAK", "un AUTOEXEC.BAS anterior, en texto"), ("bill_bak", "BILL.BAK", "BILL.BAS en texto, antes del ultimo cambio")):
        b = D.lee(D.fichero(nombre)[0])
        t, p = [], 0
        for ln in b.split(b"\x1a")[0].split(b"\r\n"):
            if ln:
                t.append((p, p + len(ln) + 2, "l_%s" % ln.split(b" ")[0].decode(), ln.decode("shift_jis"), 20))
            p += len(ln) + 2
        t.append((t[-1][1], len(b), "fin", "1A: el final del texto", 1))
        escribe(parte, 0, len(b), ["===== %s: %s =====" % (nombre, q)], t)
    # las FAT y el directorio
    t = [(0x200, 0x800, "fat", "La tabla de asignacion: 12 bits por cluster, y dice cual es el siguiente", 24), (0x800, 0xE00, "fat_copia", "La copia, identica", 24)]
    dd = D.directorio()
    for i, (n, at, f, c, tam, borrado) in enumerate(dd):
        t.append((0xE00 + 32 * i, 0xE20 + 32 * i, "e_%02d" % i, "%s%s: %d bytes desde el cluster %d; %d-%02d-%02d %02d:%02d:%02d%s" % (
            n.replace("\xe5", "?"), " (BORRADO)" if borrado else "", tam, c, *f, "; atributo 20: escrito en un PC" if at == 0x20 else "; atributo 0: escrito en un MSX"), 32))
    t.append((0xE00 + 32 * len(dd), 0x1C00, "e_libres", "Entradas sin usar", 32))
    escribe("sistema", 0x200, 0x1A00, ["===== LAS TABLAS DEL DISCO: SECTORES 1 A 13 ====="], t)
    # las cabeceras
    for n, ps, _ in D.FICHEROS:
        for m, a, b, org in ps:
            if m.endswith("_cabecera"):
                h = D.lee(D.partes()[m][1])
                w = [h[k] | h[k + 1] << 8 for k in (1, 3, 5)]
                escribe(m, org, 7, ["===== LA CABECERA DE %s =====" % n], [(org, org + 7, "cabecera", "FE: para BLOAD. De %04X a %04X, y se ejecuta en %04X" % tuple(w), "1,w3")])
    # lo que sobra al final de los ficheros
    de = {}
    for n, _, _ in D.FICHEROS:
        for a, z in D.fichero(n)[1]:
            de[a] = (n, z)
    t, p = [], 0
    for a in sorted(de):
        n, z = de[a]
        corte = min(z, (a + 511) // 512 * 512)
        q1, q2 = SOBRAS[n]
        nom = n.lower().replace(".", "_")
        if q2 and corte < z:
            t.append((p, p + corte - a, "s_" + nom, "%s, el resto de su ultimo sector. %s" % (n, q1), 16))
            t.append((p + corte - a, p + z - a, "s2_" + nom, "%s, el sector siguiente. %s" % (n, q2), 16))
        else:
            t.append((p, p + z - a, "s_" + nom, "%s, hasta el final del cluster. %s" % (n, q1), 16))
        p += z - a
    escribe("sobras", 0, p, ["===== LO QUE HAY DETRAS DE CADA FICHERO =====", "Un fichero ocupa clusteres enteros de 1.024 bytes; esto es lo que queda del ultimo."], t)
    # los clusteres libres
    q = {97: "Un AUTOEXEC.BAS en texto, de los ultimos: ya reintenta la carga. Detras, restos de BILL.BAK", 106: "Un AUTOEXEC.BAS en texto, el mas viejo de los que quedan enteros",
         113: "Ceros, y medio sector de un HP2.BIN", 124: "El final de ese TITLE.BIN, que acaba en el byte 5; a E5, y medio sector de un HP2.BIN",
         125: "El HP2.BIN de siempre, de 0x3800", 126: "El HP2.BIN de siempre, de 0x3C00", 127: "Lo que habia detras de ese HP2.BIN: la memoria del PC, con su directorio raiz"}
    for c in range(107, 113):
        q[c] = "El TITLE.BIN mas viejo, de 0x%X: 530 bytes mas corto antes de los dibujos. Los trozos anteriores los piso EDDY2.BIN" % ((c - 104) * 1024)
    for c in range(114, 124):
        q[c] = "El TITLE.BIN anterior, entero, de 0x%X" % ((c - 114) * 1024)
    escribe("libres", 0, 1024 * len(D.LIBRES), ["===== LOS CLUSTERES LIBRES QUE TIENEN ALGO =====", "Del 128 al 714 estan a E5, como los dejo el formateo."],
            [(1024 * i, 1024 * (i + 1), "c_%d" % c, "Cluster %d. %s" % (c, q[c]), 16) for i, c in enumerate(D.LIBRES)])


if __name__ == "__main__":
    main()
