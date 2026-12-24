"""Lo que se afirma del disco, comprobado contra sus bytes y sus listados. Sin numpy ni PIL: lo ejecuta tambien el gate."""

import hashlib
import os
import re
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import basic  # noqa: E402
import disco as D  # noqa: E402
import formatos as F  # noqa: E402
import notas_datos as N  # noqa: E402


def instrucciones(parte):
    r = {}
    with open(os.path.join(RAIZ, "src", "hal2_%s.asm" % parte), encoding="utf-8") as f:
        for ln in f:
            g = re.match(r"^\t(\S.*?)\s*;([0-9a-f]{4})", ln)
            if g and not g.group(1).startswith("def"):
                r[int(g.group(2), 16)] = re.sub(r"\s+", " ", g.group(1)).strip()
    return r


T, B = instrucciones("title"), instrucciones("bill")
fichero = lambda n: D.lee(D.fichero(n)[0])                              # noqa: E731
sha1 = lambda b: hashlib.sha1(b).hexdigest()                            # noqa: E731
TITLE_VIEJO = b"".join(D.disco()[D.sitio(c):D.sitio(c) + 1024] for c in range(114, 125))[:10245]


class ElDisco(unittest.TestCase):
    def test_es_el_volcado(self):
        self.assertEqual(sha1(D.disco()), "ed880b0b199694a7039f58611315d962904c5556")

    def test_cada_byte_una_vez(self):
        self.assertEqual(sum(D.cuenta().values()), 737280)

    def test_las_dos_fat_son_iguales(self):
        self.assertEqual(D.disco()[512:2048], D.disco()[2048:3584])

    def test_los_ficheros(self):
        v = [x for x in D.directorio() if not x[5]]
        self.assertEqual(len(v), 11)
        self.assertEqual(sum(len(D.cadena(x[3])) for x in v), 103)
        self.assertEqual([x[0] for x in v if x[2][0] == 2069], [x[0] for x in v if x[1] == 0])

    def test_las_cabeceras_dicen_lo_que_ocupan(self):
        for n in ("HP1.BIN", "HP2.BIN", "BALL.BIN", "BILL.BIN", "EDDY2.BIN", "EDDY22.BIN"):
            b = fichero(n)
            self.assertEqual((b[3] | b[4] << 8) - (b[1] | b[2] << 8) + 8, len(b), n)
        b = fichero("TITLE.BIN")
        self.assertEqual((b[3] | b[4] << 8) + 1 - (0xA000 + len(b) - 7), 368)

    def test_el_arranque_va_al_basic(self):
        i = instrucciones("arranque")
        self.assertEqual((i[0xC01E], i[0xC01F]), ("ret nc", "jp 04022h"))


class LosProgramas(unittest.TestCase):
    def test_hole_in_one_deshaciendo_los_cambios_es_el_cartucho(self):
        b = bytearray(fichero("HP1.BIN")[7:0x4007] + fichero("HP2.BIN")[7:0x4007])
        self.assertEqual((bytes(b[:2]), bytes(b[0x35:0x38])), (b"\0\0", b"\0\0\0"))
        b[:2], b[0x35:0x38] = b"AB", b"\xCD\x24\x00"
        self.assertEqual(sha1(b), "bb75492c6ebbbf1827b3695f70e481d65487da44")

    def test_roller_ball_deshaciendo_los_cambios_es_el_cartucho(self):
        b = bytearray(b"AB\x10\x80" + bytes(12) + fichero("BALL.BIN")[7:0x3FF7])
        for a, aqui, alli in ((0x89EE, "c300c0", "d9ed53"), (0x999C, "c9", "11"), (0xA5B4, "004ad8", "fe1d9b"), (0xA5E1, "00eada", "18a59b")):
            n = len(aqui) // 2
            self.assertEqual(b[a - 0x8000:a - 0x8000 + n].hex(), aqui)
            b[a - 0x8000:a - 0x8000 + n] = bytes.fromhex(alli)
        self.assertEqual(sha1(b), "44baa180f6c9e0f140ac1f0afae75c412cb06b9e")

    def test_las_dos_escrituras_repiten_la_linea_de_arriba(self):
        b = fichero("BALL.BIN")[7:]
        for a in (0xA5B4, 0xA5E1):
            self.assertEqual(b[a - 0x8010:a - 0x800D], b[a - 0x8013:a - 0x8010])

    def test_el_parche_repone_lo_que_habia(self):
        b = fichero("BALL.BIN")[7:]
        self.assertEqual(b[0x4008:0x4028], b[0xA1A9 - 0x8010:0xA1C9 - 0x8010])
        self.assertEqual(b[0x3FF0 + 0x18:0x3FF0 + 0x38], b[0x4008:0x4028])

    def test_eddy22_es_la_segunda_mitad_de_eddy2(self):
        self.assertEqual(fichero("EDDY2.BIN")[0x2007:0x4007], fichero("EDDY22.BIN")[7:0x2007])
        self.assertFalse(any("EDDY22" in s for n in ("AUTOEXEC.BAS", "BILL.BAS") for *_, s in N.listado(n)))

    def test_lo_que_dice_eddy(self):
        b = fichero("EDDY2.BIN")
        for t in (b"Eddy2 system", b"vertion 1.00", b"Copyright by HAL Laboratory", b"EDDY2\0SPAINT\0SLINE\0SPSET\0LSTYLE\0TRIMMING\0SCOLOR\0"):
            self.assertIn(t, b)

    def test_al_cargador_del_golf_le_falta_el_ret(self):
        h, e = instrucciones("hp1_carga"), instrucciones("eddy2_carga")
        self.assertEqual((h[0xD048], h[0xD049], h[0xD067]), ("ei", "exx", "ret"))
        self.assertEqual((e[0xD04C], e[0xD065]), ("ei", "ret"))


class ElBillar(unittest.TestCase):
    NOMBRES = "SYSI AAA SHOT DDD PLACEQ SCRTCH POCKET CLRBL SCRI BBB JOY TRIG CCC RES".split()
    ALLI = "SYSI FIELDI SHOT TARGET PLACEQ SCRTCH POCKET CLRBL SCRI STRSET JOY TRIG SOFF RES".split()

    def test_los_nombres(self):
        b = fichero("BILL.BIN")[7:]
        self.assertEqual(b[0x9B:0xE3], b"".join(n.encode() + b"\0" for n in self.NOMBRES) + b"\xFF")

    def test_solo_cambian_de_nombre_los_que_llevan_una_palabra_del_basic(self):
        palabras = [p for p in list(basic.T.values()) + list(basic.F2.values()) if len(p) > 1 and p.isalpha()]
        self.assertEqual([any(p in n for p in palabras) for n in self.ALLI], [a != b for a, b in zip(self.ALLI, self.NOMBRES)])

    def test_se_cuelga_de_cmd(self):
        self.assertEqual((B[0xA000], B[0xA003], B[0xA00C], B[0xA00D]), ("ld bc,00005h", "ld de,0fe0dh", "pop af", "jp orden"))

    def test_la_linea_490_y_la_101(self):
        t = {n: s for _, _, n, s in N.listado("BILL.BAS")}
        self.assertTrue(re.search(r'"\+"FNV\$\(BO\) +$', t[490]), t[490])
        self.assertIn(b'"+"FNV$(BO)   \r\n500 ', fichero("BILL.BAK"))
        self.assertIn(b"\r\n101 'ONSTOPGOSUB120:ONERRORGOTO720\r\n", fichero("BILL.BAK"))

    def test_bill_bak_es_lo_mismo_menos_la_101(self):
        t = {n: re.sub(r"\s", "", s) for _, _, n, s in N.listado("BILL.BAS")}
        v = {int(x.split(" ")[0]): re.sub(r"\s", "", x.split(" ", 1)[1]) for x in N.texto_viejo(fichero("BILL.BAK")).split("\r\n") if x}
        self.assertEqual([n for n in sorted(set(t) | set(v)) if t.get(n) != v.get(n)], [101])


class ElMenu(unittest.TestCase):
    def test_los_textos(self):
        self.assertEqual([F.texto(a) for a, _ in F.TEXTOS], ["SELECT GAME", "ホール・イン・ワン", "プロフェッショナル", "スーパービリヤード", "ローラーボール", "EDDY Ⅱ", "NOW LOADING!"])

    def test_devuelve_un_entero_de_1_a_4(self):
        self.assertEqual([T[a] for a in (0xA281, 0xA282, 0xA283, 0xA286, 0xA288, 0xA28A, 0xA28B, 0xA28E)],
                         ["pop af", "inc a", "ld hl,0f663h", "ld (hl),002h", "ld h,000h", "ld l,a", "ld (0f7f8h),hl", "ret"])
        self.assertEqual(T[0xA4B2], "ld de,00003h")

    def test_el_gancho_es_codigo(self):
        self.assertEqual((T[0xA028], T[0xA02E], T[0xB797]), ("ld hl,0c3f1h", "ld hl,0b797h", "di"))

    def test_el_fm_no_se_enciende(self):
        escriben = [a for a, i in T.items() if i == "ld (0c501h),a"]
        self.assertEqual((escriben, T[0xA00F]), ([0xA011], "ld a,0ffh"))
        self.assertEqual([a for a, i in T.items() if i == "ld (0c4fah),a"], [0xA005])

    def test_una_cancion(self):
        self.assertEqual(F.P(0xC4A5) | F.P(0xC4A6) << 8, 0xC4A7)
        self.assertEqual([T[a] for a in (0xA4E0, 0xA4F3, 0xA24D, 0xA038)], ["ld a,080h", "ld a,080h", "ld a,0ffh", "ld a,0ffh"])


class LosRestos(unittest.TestCase):
    def test_los_autoexec_viejos(self):
        v = F.viejo(106, 1024)
        self.assertTrue(v.startswith("10 ON ERROR GOTO 60\n15 ON STOP GOSUB 20\n20 'ｹﾞｰﾑ ｾﾚｸﾀｰ\n"))
        self.assertNotIn("STOP ON", v)
        self.assertIn("30 STOP ON", N.texto_viejo(fichero("AUTOEXEC.BAK")))

    def test_el_tercero_es_el_bueno_renumerado(self):
        ls = [x.split(" ", 1) for x in F.viejo(97, 1024).splitlines() if x]
        nuevo = {int(n): 10 * (i + 1) for i, (n, _) in enumerate(ls)}
        f = lambda s: re.sub(r"\s", "", s)                              # noqa: E731
        s = [f(re.sub(r"(?<=GOTO |OSUB |SUME )[\d,]+|(?<=,)\d+(?=,|$)", lambda m: ",".join(str(nuevo.get(int(k), k)) for k in m[0].split(",")), t)) for _, t in ls]
        self.assertEqual(s, [f(t) for *_, t in N.listado("AUTOEXEC.BAS")])

    def test_el_titulo_anterior(self):
        v = TITLE_VIEJO
        self.assertEqual((v[:7].hex(), len(fichero("TITLE.BIN")) - len(v)), ("fe00a06dc900a0", 12))
        self.assertEqual(v[7 + 0x4A6:7 + 0x4A9].hex(), "110400")         # ld de,4: una opcion de mas
        self.assertEqual(v[7 + 0x27C:7 + 0x281].hex(), "f1c9c300c0")     # pop af / ret / jp C000

    def test_el_titulo_mas_viejo(self):
        t = fichero("TITLE.BIN")
        a, z = D.fichero("EDDY2.BIN")[1][0]
        self.assertEqual(D.disco()[z - 512:z], t[t.index(D.disco()[z - 512:z]):][:512])
        self.assertEqual(t.index(D.disco()[z - 512:z]) - 0x600, 530)
        c = D.disco()[D.sitio(108):D.sitio(109)]
        self.assertEqual(t.index(c) - 0x1000, 530)

    def test_el_pc(self):
        pc = F.directorio_pc()
        self.assertEqual((len(pc), sum(n.startswith("?") for n, *_ in pc)), (15, 13))
        self.assertEqual(pc[0], ("COMMAND.COM", (1986, 10, 13), 24145, False))
        a, z = D.fichero("BILL.BIN")[1][0]
        self.assertTrue(D.disco()[a:z].startswith(b"T RET\r\nALL_END\r\n\x1a"))


if __name__ == "__main__":
    unittest.main()
