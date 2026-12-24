"""La web, comprobada contra el listado: las cifras de la portada y de Por dentro, y el barrido de
nombres de otros juegos de la serie."""

import os
import re
import subprocess
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))

TAM = 737280        # el disco: 720 KB
DOCS = os.path.join(RAIZ, "docs")
PARTES = ["arranque", "sistema", "autoexec", "bill_bas", "autoexec_bak", "bill_bak", "title", "bill", "hp1_cabecera", "hp1_carga", "hp2_cabecera",
          "hp2_carga", "ball_cabecera", "ball_parche", "eddy2_cabecera", "eddy2_carga", "eddy22_cabecera", "eddy22_carga", "sobras", "libres"]
ASM = {v: os.path.join(RAIZ, "src", "hal2_" + v + ".asm") for v in PARTES}
FILA = re.compile(r"^\s+def(b|w)\s+([^;]+?)\s*;\s*([0-9a-f]{4})")

OTROS_JUEGOS = (
    "Pachipro", "Tetsuman", "Bomberman", "Dragon Buster", "Oyoide", "Tango", "Balance", "Space Maze", "SpaceMaze", "Super Snake", "Step Up", "Eggerland", "Butamaru", "Pantalon", "Dragon Attack", "Picture Puzzle", "Fruit Search", "Heavy Boxing",
    "Tennis", "Pitfall", "Temptations", "Stardust", "Ale Hop", "Colt 36",
    "Antarctic", "Athletic Land", "Monkey Academy", "F-1 Spirit", "Pippols",
    "Time Pilot", "Frogger", "Super Cobra",
    "Hyper Rally", "Nemesis", "Demonia", "Cabbage", 
    "Casio World Open", "3D Golf", "Konami's Baseball", "Yie Ar Kung-Fu",
    "King's Valley", "Sky Jaguar", "Mopi Ranger", "Descubrimiento",
    "War in Middle Earth", "Ping Pong", "Soccer", "Football", "Road Fighter",
    "Hyper Sports", "Hyper Olympic", "Goonies", "Knightmare", "Twin Bee",
    "Penguin", "Bomber", "Circus Charlie", "Comic Bakery", "Magical Tree",
    "King Kong", "Vampire Killer", "Q*bert", "Qbert", "Quarth", "Metal Gear",
    "Space Manbow", "Salamander", "Parodius", "Usas", "Galious",
    "Goemon", "Hinotori", "Shalom", "Rastan", "Dunk Shot", "Pennant",
    "Game Master", "Synthesizer", "Majutsushi", "Sparkie", "Juno First",
    "Crazy Train", "Pooyan", "Ski Command", "Exciting Baseball", "Exciting Jockey",
    "Car Fighter", "Ice World", "Shindobaddo", "Sindbad", "Simbad",
    "Eagle Fighter", "Exoide", "Iga Ninpouchou", "Ninpouchou", "Mangetsu", "Koneko", "Moai", "Kenja", "Stone of Wisdom", "Seal of Hades", "Hadesu",
    "Alcazar", "Activision", "Lupin", "Cagliostro", "Babylon", "Malaya", "Higemaru", "Golvellius", "Snatcher",
    "Elevator", "Uranai", "Pony Canyon",
    "Bosconian", "Barunba", "Pac-Man", "Pacman", "Zukkoke", "Yajikita", "Ninja Kun", "Ashura", "Koronis", "Rambo",
    "Psycho World", "Kid Wiz", "Gorby", "Puyo", "Eggerland", "XVM", "Disk NG", "SHM", "Douchuuki", "Vaxol", "Choro Q", "Trueno", "Crusader",
    "Tetris", "Mutan Zone", "Nuclear Bowls", "Nyancle", "Quinpl", "Uranai",
    "Mappy", "Rally-X", "Tank Battalion", "Goro", "Dig Dug", "DigDug", "Druaga", "Warp & Warp", "Mini Golf", "Ishtar", "Xevious", "Pac-Mania", "Family Stadium", "Homerun", "Pooka", "Fygar", "Galaga", "Galaxian", "King & Balloon", "King &amp; Balloon", "Balloon",
)


def lee_texto(ruta):
    with open(ruta, encoding="utf-8") as f:
        return f.read()


def bytes_de_datos(v):
    """Cuantos bytes salen en filas defb/defw del listado: los DATOS."""
    n = 0
    for ln in lee_texto(ASM[v]).splitlines():
        m = FILA.match(ln)
        if m:
            toks = [t for t in m.group(2).split(",") if t.strip()]
            n += len(toks) * (1 if m.group(1) == "b" else 2)
    return n


def densidad(v):
    return subprocess.run([sys.executable, os.path.join(RAIZ, "tools", "densidad.py"), ASM[v]],
                          capture_output=True, text=True, check=True).stdout


class LasCifras(unittest.TestCase):
    def setUp(self):
        import contenido_web
        self.w = contenido_web

    def test_el_reparto_es_el_del_disco(self):
        import disco
        self.assertEqual(self.w.REPARTO, disco.cuenta())
        self.assertEqual(sum(self.w.REPARTO.values()), TAM)

    def test_los_datos_son_los_de_los_veinte_listados(self):
        self.assertEqual(self.w.DATOS, sum(bytes_de_datos(v) for v in ASM))
        self.assertEqual(self.w.CODIGO + self.w.DATOS, self.w.REPARTO["propio"] + self.w.REPARTO["restos"])

    def test_la_densidad_es_la_de_los_listados(self):
        import disco
        i = c = r = 0
        for v in disco.CODIGO:
            s = densidad(v)
            m = re.search(r"(\d+) instrucciones, (\d+) comentarios", s)
            i, c, r = i + int(m.group(1)), c + int(m.group(2)), r + int(re.search(r"por debajo del 10 %, de (\d+)", s).group(1))
        self.assertEqual((self.w.INSTRUCCIONES, self.w.COMENTARIOS, self.w.RUTINAS), (i, c, r))

    def test_por_dentro_y_los_readme_dicen_las_cifras(self):
        w = self.w
        mil = lambda n, s: f"{n:,}".replace(",", s)   # noqa: E731
        for fn, s, i, todas in (("docs/es/POR-DENTRO.md", ".", "es", True), ("docs/UNDER-THE-HOOD.md", ",", "en", True),
                                ("README.es.md", ".", "es", False), ("README.md", ",", "en", False)):
            t = lee_texto(os.path.join(RAIZ, *fn.split("/")))
            for n in [w.CODIGO] + ([w.INSTRUCCIONES, w.COMENTARIOS, w.RUTINAS] + list(w.REPARTO.values()) if todas else []):
                self.assertIn(mil(n, s), t, (fn, n))
            self.assertIn(w.densidad(i), t, fn)
            self.assertIn(w.SHA1 if todas else w.SHA1[:8], t, fn)

    def test_se_dice_que_eddy_no_esta_desensamblado(self):
        for fn, q in (("docs/es/POR-DENTRO.md", "**Eddy II no está desensamblado**"), ("docs/UNDER-THE-HOOD.md", "**Eddy II is not disassembled**"),
                      ("docs/es/LOS-PROGRAMAS.md", "**Este programa no lo hemos desensamblado.**"), ("docs/THE-PROGRAMS.md", "**We have not disassembled this program.**")):
            self.assertIn(q, lee_texto(os.path.join(RAIZ, *fn.split("/"))))

    def test_la_ficha_dice_el_volcado(self):
        for idioma in ("es", "en"):
            ficha = " ".join(self.w.PORTADA[idioma]["ficha"])
            for x in (self.w.SHA1[:8], "1990", "720 KB", "MSX2"):
                self.assertIn(x, ficha)
            self.assertNotIn("MSX1", str(self.w.PORTADA[idioma]))


class SinNombresDeOtroJuego(unittest.TestCase):
    def _revisa(self, ruta):
        texto = lee_texto(ruta)
        for juego in OTROS_JUEGOS:
            self.assertNotIn(juego, texto, "%s nombra a %s" % (ruta, juego))

    def test_el_encabezado_de_los_listados(self):
        for v in ASM:
            cabeza = "\n".join(lee_texto(ASM[v]).splitlines()[:30])
            self.assertIn("Hal Game Collection Vol. 2", cabeza)
            for juego in OTROS_JUEGOS:
                self.assertNotIn(juego, cabeza)

    def test_la_licencia_los_avisos_y_los_readme(self):
        for fn in ("LICENSE", "README.md", "README.es.md", "AVISO-LEGAL.md", "LEGAL-NOTICE.md", ".recomp.json"):
            self._revisa(os.path.join(RAIZ, fn))
            self.assertIn("Hal Game Collection Vol. 2", lee_texto(os.path.join(RAIZ, fn)), fn)

    def test_las_herramientas_no_apuntan_a_otra_rom(self):
        for fn in os.listdir(os.path.join(RAIZ, "tools")):
            if fn.endswith((".py", ".sh", ".tcl")):
                texto = lee_texto(os.path.join(RAIZ, "tools", fn)).lower()
                for rom in re.findall(r"['\"/ ](\w+)\.dsk\b(?!\()", texto):
                    self.assertIn(rom, ("halcollection2", "viejo"), "%s: %s.rom" % (fn, rom))

    def test_la_web_no_nombra_otro_juego(self):
        for raiz, _, ficheros in os.walk(DOCS):
            if "_site" in raiz:
                continue
            for fn in ficheros:
                if fn.endswith((".md", ".html")):
                    self._revisa(os.path.join(raiz, fn))


IMG = re.compile(r"!\[[^\]]*\]\(([^)]+)\)|src=\"([^\"]+)\"")


def recursos(ruta):
    return {(a or b).split("/")[-1] for a, b in IMG.findall(lee_texto(ruta))
            if (a or b).endswith((".png", ".gif"))}


PARES = [("THE-DISK.md", "EL-DISCO.md"), ("THE-PROGRAMS.md", "LOS-PROGRAMAS.md"), ("THE-BASIC.md", "EL-BASIC.md"), ("THE-TEXTS.md", "LOS-TEXTOS.md"),
         ("WHAT-WAS-LEFT.md", "LO-QUE-QUEDO.md"), ("SECRETS-AND-BUGS.md", "SECRETOS-Y-FALLOS.md"), ("UNDER-THE-HOOD.md", "POR-DENTRO.md")]


def enlazadas(ruta):
    """Las imagenes enlazadas (las de pinchar para verlas a tamano real)."""
    return {b.split("/")[-1] for _, b in re.findall(r"\]\((\.\./)?imagenes/([^)]+)\)", lee_texto(ruta))}


class LasImagenesYElSonido(unittest.TestCase):
    def test_estan_todas_las_imagenes_que_se_nombran(self):
        for en, es in PARES:
            for ruta in (os.path.join(DOCS, en), os.path.join(DOCS, "es", es)):
                for img in recursos(ruta) | enlazadas(ruta):
                    self.assertTrue(os.path.exists(os.path.join(DOCS, "imagenes", img)), "%s: %s" % (ruta, img))

    def test_los_dos_idiomas_tienen_las_mismas_imagenes(self):
        for en, es in PARES:
            self.assertEqual(recursos(os.path.join(DOCS, en)), recursos(os.path.join(DOCS, "es", es)), en)

    def test_ninguna_imagen_sobra(self):
        usadas = {"rotulo.png"}                       # el logotipo de la portada
        for en, _ in PARES:
            usadas |= recursos(os.path.join(DOCS, en)) | enlazadas(os.path.join(DOCS, en))
        self.assertEqual(set(os.listdir(os.path.join(DOCS, "imagenes"))) - usadas, set())

    def test_los_mp3_estan_y_se_nombran_en_los_dos_idiomas(self):
        mp3 = sorted(f for f in os.listdir(os.path.join(DOCS, "audio")) if f.endswith(".mp3"))
        self.assertEqual(len(mp3), 1)
        for f in mp3:
            self.assertGreater(os.path.getsize(os.path.join(DOCS, "audio", f)), 1000, f)
            for p in (os.path.join(DOCS, "THE-DISK.md"), os.path.join(DOCS, "es", "EL-DISCO.md")):
                self.assertIn(f, lee_texto(p), (p, f))


class LosTextos(unittest.TestCase):
    def _en(self, *paginas):
        return [lee_texto(os.path.join(DOCS, *p.split("/"))) for p in paginas]

    def test_los_textos_del_menu_en_las_dos_paginas(self):
        import formatos as F
        for t in self._en("es/LOS-TEXTOS.md", "THE-TEXTS.md"):
            for a, _ in F.TEXTOS:
                self.assertIn("| 0x%04X | %s |" % (a, F.texto(a)), t)

    def test_cada_linea_del_basic_en_las_dos_paginas(self):
        import notas_datos as N
        for t in self._en("es/EL-BASIC.md", "THE-BASIC.md"):
            self.assertEqual(t.count("| <code>"), sum(len(N.listado(n)) for n in ("AUTOEXEC.BAS", "BILL.BAS")))

    def test_los_autoexec_viejos_y_el_pc_en_las_dos_paginas(self):
        import formatos as F
        for t in self._en("es/LO-QUE-QUEDO.md", "WHAT-WAS-LEFT.md"):
            for c in (97, 106):
                for ln in filter(None, F.viejo(c, 1024).splitlines()):
                    self.assertIn("    " + ln, t)
            for n, *_ in F.directorio_pc():
                self.assertIn("| `%s` |" % n, t)


ETIQUETA = re.compile(r"`([a-z][a-z0-9_]*)`,? \(?(0x[0-9A-F]{4})")


def etiquetas():
    """nombre -> direcciones de cada etiqueta de los listados: los tres cargadores se llaman igual en sitios distintos."""
    out = {}
    for v in ASM:
        filas = lee_texto(ASM[v]).splitlines()
        for i, fila in enumerate(filas):
            m = re.match(r"^(?:DATA_)?([a-z][a-z0-9_]*):", fila)
            if m:
                for sig in filas[i + 1:i + 6]:
                    d = re.search(r";\s?([0-9a-f]{4})\b", sig)
                    if d and not sig.startswith(";"):
                        out.setdefault(m.group(1), set()).add(int(d.group(1), 16))
                        break
    return out


class LasDirecciones(unittest.TestCase):
    def test_cada_rutina_nombrada_esta_donde_dice_la_web(self):
        et = etiquetas()
        vistas = 0
        for raiz, _, ficheros in os.walk(DOCS):
            for fn in ficheros:
                if fn.endswith(".md"):
                    for nombre, dire in ETIQUETA.findall(lee_texto(os.path.join(raiz, fn))):
                        if nombre not in ("mueve_flippers", "ei"):              # esa es del cartucho
                            self.assertIn(nombre, et, fn)
                            vistas += 1
                            self.assertIn(int(dire, 16), et[nombre], "%s: %s %s" % (fn, nombre, dire))
        self.assertGreater(vistas, 20)


if __name__ == "__main__":
    unittest.main()
