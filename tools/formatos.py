#!/usr/bin/env python3
"""Lo que hay dentro de TITLE.BIN y en los ficheros, leido del disco: las pantallas, los textos y los programas en BASIC. Sin numpy."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import disco as D  # noqa: E402

TITLE = D.lee(D.fichero("TITLE.BIN")[0])[7:]
P = lambda a, n=1: TITLE[a - 0xA000] if n == 1 else TITLE[a - 0xA000:a - 0xA000 + n]      # noqa: E731
LETRAS = "ホール・インワプロフェッショナスパビリヤドラボEDYⅡNOWLAING!SCTGM"
# los 42 dibujos de B257, en orden. La N, la G y la I salen dos veces, dibujadas igual
DIBUJOS = ["ホ", "ー", "ル", "・", "イ", "ン", "ワ", "プ", "ロ", "フ", "ェ", "ッ", "シ", "ョ", "ナ", "ス", "パ", "ビ", "リ", "ヤ", "ド", "ラ", "ボ",
           "E", "D", "Y", "Ⅱ", "N", "O", "W", "L", "A", "I", "N", "G", "!", "S", "C", "T", "G", "M", "(mano)"]
# donde empieza cada texto, y su columna y su fila (los dos bytes de detras del call anterior)
TEXTOS = [(0xA1E3, 0xA1DE), (0xA1F7, 0xA1F2), (0xA209, 0xA204), (0xA21B, 0xA216), (0xA22D, 0xA228), (0xA23D, 0xA238), (0xA260, 0xA25B)]


def texto(a):
    s = ""
    while P(a) != 0xFF:
        s += " " if P(a) == 0x3F else DIBUJOS[P(a)]
        a += 1
    return s


def pone_texto(casillas, a, sitio):
    x, y = P(sitio), P(sitio + 1)
    while P(a) != 0xFF:
        n = P(a) * 4 & 0xFF
        for k in range(4):
            casillas[(y + (k >> 1)) * 32 + x + (k & 1)] = (n + k) & 0xFF
        x += 2
        a += 1


def pantalla(cual):
    """(casillas, dibujos, colores) de "titulo", "menu" o "cargando"."""
    if cual == "titulo":
        return bytearray(P(0xAF57, 768)), P(0xA517, 0x520).ljust(2048, b"\0"), P(0xAA37, 0x520).ljust(2048, b"\0")
    c = bytearray(b"\xFF" * 768)
    for t, s in TEXTOS[:6] if cual == "menu" else TEXTOS[6:]:
        pone_texto(c, t, s)
    if cual == "menu":
        n = 0x29 * 4
        for k in range(4):
            c[(5 + (k >> 1)) * 32 + 5 + (k & 1)] = n + k
    return c, P(0xB257, 0x540).ljust(2048, b"\0"), b"\xF0" * 2048


def puntos(cual):
    """192 filas de 256 colores."""
    c, d, k = pantalla(cual)
    r = []
    for y in range(192):
        f = []
        for x in range(32):
            n = c[y // 8 * 32 + x]
            b, q = d[8 * n + y % 8], k[8 * n + y % 8]
            f += [q >> 4 if b >> (7 - i) & 1 else q & 15 for i in range(8)]
        r.append([v or 4 for v in f])                                  # el 0 es transparente: se ve el borde, azul
    return r


def viejo(c0, n):
    """Un texto de los clusteres libres, hasta su 1A."""
    return D.disco()[D.sitio(c0):D.sitio(c0) + n].split(b"\x1a")[0].decode("shift_jis").replace("\r\n", "\n")


def directorio_pc():
    """Lo que se lee del directorio del PC detras de TITLE.BIN: [(nombre, (a, m, d), bytes, es carpeta)]. La letra de un borrado no esta: ?"""
    import struct
    a, z = D.fichero("TITLE.BIN")[1][0]
    b, r = D.disco()[a:z], []
    i = b.index(b"COMMAND ")
    while i + 32 <= len(b) and b[i]:
        e = b[i:i + 32]
        f, _, n = struct.unpack("<HHI", e[24:32])
        r.append((("?" if e[0] == 0xE5 else chr(e[0])) + e[1:8].decode("latin1").rstrip() + ("." + e[8:11].decode("latin1").rstrip() if e[8] != 32 else ""),
                  (1980 + (f >> 9), f >> 5 & 15, f & 31), n, bool(e[11] & 16)))
        i += 32
    return r


if __name__ == "__main__":
    for t, s in TEXTOS:
        print("%04X columna %d, fila %d: %s" % (t, P(s), P(s + 1), texto(t)))
