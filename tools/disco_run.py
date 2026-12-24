#!/usr/bin/env python3
"""El disco, ejecutado entero en tools/maquina.c: se enciende el ordenador, la BIOS arranca del disco y el BASIC hace lo demas.

Hacen falta tres ROM de un MSX2 (BIOS con BASIC, SUB-ROM y disco), que no se distribuyen: la carpeta y los nombres, en MSX2_ROMS
(tres rutas separadas por ;) o las de abajo.

Uso (como modulo):  g = Disco(); g.corre(600); g.foto().save("x.png")
"""
import ctypes as ct
import os
import subprocess
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
FUENTE, DLL = os.path.join(AQUI, "maquina.c"), os.path.join(RAIZ, "work", "maquina.dll")
IMAGEN = os.path.join(RAIZ, "halcollection2.dsk")
GCC = r"C:\msys64\mingw64\bin\gcc.exe"
ROMS = ["hb-f900_basic-bios2.rom", "hb-f900_msx2sub.rom", "hb-f900_disk.rom"]
TECLAS = {"espacio": (8, 0), "izq": (8, 4), "arriba": (8, 5), "abajo": (8, 6), "der": (8, 7), "stop": (7, 4), "ctrl": (6, 1), "shift": (6, 0),
          "return": (7, 7), "graph": (6, 2), "esc": (7, 2), "f1": (6, 5), "f2": (6, 6), "f3": (6, 7), "f4": (7, 0), "f5": (7, 1), "select": (7, 6),
          **{str(n): (n // 8, n % 8) for n in range(10)}, **{chr(97 + i): (2 + (6 + i) // 8, (6 + i) % 8) for i in range(26)}}


def roms():
    v = os.environ.get("MSX2_ROMS")
    if v:
        return v.split(";")
    for c in (os.path.expanduser("~/Documents"), os.path.join(RAIZ, "..", "..", "..")):
        d = os.path.join(c, "openMSX", "share", "systemroms")
        if os.path.exists(os.path.join(d, ROMS[0])):
            return [os.path.join(d, r) for r in ROMS]
    raise SystemExit("hacen falta las tres ROM de un MSX2 (variable MSX2_ROMS)")


class Z(ct.Structure):
    _fields_ = [(n, ct.c_uint16) for n in ("pc", "sp", "ix", "iy")] + [(n, ct.c_uint8) for n in "a f b c d e h l a2 f2 b2 c2 d2 e2 h2 l2 iff im halt r".split()]


class Disco:
    def __init__(self, imagen=None):
        if not os.path.exists(DLL) or os.path.getmtime(DLL) < os.path.getmtime(FUENTE):
            subprocess.check_call([GCC, "-O2", "-shared", "-static", "-o", DLL, FUENTE], env=dict(os.environ, PATH=os.path.dirname(GCC) + os.pathsep + os.environ["PATH"]))
        d = self.d = ct.CDLL(DLL)                                       # una maquina por proceso
        v = lambda n, t: t.in_dll(d, n)                                 # noqa: E731
        self.ram, self.vram, self.vr = v("ram", ct.c_uint8 * 0x20000), v("vram", ct.c_uint8 * 0x20000), v("vr", ct.c_uint8 * 64)
        self.teclas, self.mando, self.pal = v("teclas", ct.c_uint8 * 16), v("mando", ct.c_uint8 * 2), v("pal", ct.c_uint16 * 16)
        self.z, self.px = v("z", Z), v("cuadro_px", ct.c_uint16 * (212 * 512))
        self._paradas, self._np, self._parado, self._mal = v("paradas", ct.c_int * 64), v("n_paradas", ct.c_int), v("parado", ct.c_int), v("desconocida", ct.c_int)
        self._leidos, self._nl = v("leidos", ct.c_uint32 * 4096), v("n_leidos", ct.c_int)
        self._son, self._sont, self._ns = v("sonido", ct.c_uint32 * (1 << 20)), v("sonido_t", ct.c_uint32 * (1 << 20)), v("n_sonido", ct.c_int)
        self.vig, self._esc, self._ne = v("vig", ct.c_uint8 * 65536), v("escrito", ct.c_uint32 * 65536), v("n_escrito", ct.c_int)
        self.fuera = v("fuera", ct.c_int)
        self._cuadro, self.mapa = v("cuadro", ct.c_int64), v("mapa", ct.c_uint8 * 4)
        for n, r in zip(("bios", "subrom", "discorom"), roms()):
            with open(r, "rb") as f:
                b = f.read()
            t = 0x8000 if n == "bios" else 0x4000
            ct.memmove(v(n, ct.c_uint8 * t), b[:t], min(t, len(b)))
        with open(imagen or IMAGEN, "rb") as f:
            ct.memmove(v("disco", ct.c_uint8 * 737280), f.read(), 737280)
        d.prepara()
        self.cada, self.fotos = None, []

    # --- memoria de un programa: la RAM por donde la ve el Z80
    def lee(self, a, n=1):
        r = bytes(self.ram[(self.mapa[(a + i) >> 14 & 3] & 7) << 14 | (a + i & 0x3FFF)] for i in range(n))
        return r[0] if n == 1 else r

    def pon(self, a, v):
        for i, b in enumerate(v if isinstance(v, (bytes, list, tuple)) else [v]):
            self.ram[(self.mapa[(a + i) >> 14] & 7) << 14 | (a + i & 0x3FFF)] = b

    @property
    def cuadro(self):
        return self._cuadro.value

    def _anda(self, n):
        k = self.d.corre(n)
        if self._mal.value >= 0:
            raise RuntimeError("desconocido %X en %04X" % (self._mal.value, self.z.pc))
        return k

    def corre(self, n):
        self._np.value = 0
        while n > 0:
            m = min(n, self.cada or n)
            self._anda(m)
            n -= m
            if self.cada:
                self.fotos.append(self.foto())

    def hasta(self, *pcs, tope=6000):
        for i, p in enumerate(pcs):
            self._paradas[i] = p
        while tope > 0:
            self._np.value = len(pcs)
            tope -= max(1, self._anda(self.cada or 60))
            if self._parado.value:
                self._np.value = 0
                return self._parado.value
            if self.cada:
                self.fotos.append(self.foto())
        raise RuntimeError("no llega a %s; pc %04X" % (["%04X" % p for p in pcs], self.z.pc))

    def tecla(self, *t):
        for i in range(16):
            self.teclas[i] = 255
        for k in t:
            f, b = TECLAS[k]
            self.teclas[f] &= ~(1 << b) & 255

    def toca(self, *t, n=6, suelta=6):
        self.tecla(*t)
        self.corre(n)
        self.tecla()
        self.corre(suelta)

    def foto(self, ancho=256):
        import numpy as np
        from PIL import Image
        a = np.ctypeslib.as_array(self.px).reshape(212, 512)
        if ancho == 256:
            a = a[:, ::2]
        r = np.stack([a >> 3 & 7, a >> 6 & 7, a & 7], -1) * 255 // 7
        return Image.fromarray(r.astype(np.uint8))

    def leidos(self):
        return [(self._leidos[i] >> 8, self._leidos[i] & 255) for i in range(self._nl.value)]

    def sonido(self):
        return [(self._sont[i], self._son[i] >> 8, self._son[i] & 255) for i in range(self._ns.value)]

    def escritos(self):
        return [(self._esc[i] >> 16, self._esc[i] & 0xFFFF) for i in range(self._ne.value)]

    def guarda(self):
        n = self.d.estado(None, 0)
        b = ct.create_string_buffer(n)
        self.d.estado(b, 0)
        return b

    def pone(self, b):
        self.d.estado(b, 1)
