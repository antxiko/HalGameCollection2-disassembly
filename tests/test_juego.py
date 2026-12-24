"""Lo que se cuenta del disco, contra el disco ejecutado en tools/maquina.c. Hacen falta gcc, numpy, PIL y las tres ROM de un MSX2."""

import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import escenas as E  # noqa: E402
import imagenes as I  # noqa: E402
from disco_run import Disco  # noqa: E402


def distintos(g, cual):
    a, b = g.foto().crop((0, 10, 256, 202)), I.imagen(cual)
    return sum(x != y for x, y in zip(a.getdata(), b.getdata()))


class ElMenu(unittest.TestCase):
    def test_las_tres_pantallas_punto_a_punto(self):
        g = Disco()
        g.hasta(E.TITULO)
        g.corre(10)
        self.assertEqual(distintos(g, "titulo"), 0)
        E.al_menu(g)
        self.assertEqual(distintos(g, "menu"), 0)
        g.tecla("espacio")
        g.hasta(E.ELEGIDO)
        g.corre(3)
        self.assertEqual(distintos(g, "cargando"), 0)

    def test_devuelve_lo_elegido(self):
        for n in range(4):
            g = Disco()
            E.al_menu(g)
            E.elige(g, n)
            g.tecla("espacio")
            g.hasta(E.ELEGIDO)
            self.assertEqual((g.lee(0xF663), g.lee(0xF7F8, 2)), (2, bytes((n + 1, 0))))

    def test_control_stop_no_hace_nada_en_el_menu(self):
        g = Disco()
        E.al_menu(g)
        g.tecla("ctrl", "stop")
        g.corre(120)
        g.tecla()
        self.assertEqual(g.hasta(E.MENU), E.MENU)
        self.assertEqual(distintos(g, "menu"), 0)


class LaCarga(unittest.TestCase):
    def test_los_tres_juegos_arrancan(self):
        for n, a in E.ARRANQUES.items():
            g = Disco()
            E.entra(g, n)
            self.assertEqual(g.hasta(a), a)

    def test_eddy_contesta_a_su_call(self):
        g = Disco()
        E.entra(g, 3)
        g.hasta(0x4075)                                                  # la rutina de los CALL de su cabecera
        self.assertEqual(g.lee(0x4004, 2), b"\x75\x40")
        g.corre(120)
        self.assertGreater(len(set(g.foto().getdata())), 4)

    def test_control_stop_y_sin_disco_se_vuelve_a_intentar(self):
        g = Disco()
        E.al_menu(g)
        g.tecla("espacio")
        g.hasta(E.ELEGIDO)
        g.tecla("ctrl", "stop")
        g.corre(20)
        g.tecla()
        self.assertEqual(g.hasta(0x4010), 0x4010)
        self.assertEqual([s for s, _ in g.leidos()].count(94), 2)         # HP1.BIN, dos veces
        g = Disco()
        E.al_menu(g)
        E.elige(g, 2)
        g.tecla("espacio")
        g.hasta(E.ELEGIDO)
        g.tecla()
        g.fuera.value = 1
        g.corre(300)
        self.assertNotIn(196, [s for s, _ in g.leidos()])                 # el final de BALL.BIN, sin leer
        g.fuera.value = 0
        self.assertEqual(g.hasta(0x8010), 0x8010)


class RollerBall(unittest.TestCase):
    def escrituras(self, parche):
        g = Disco()
        E.entra(g, 2)
        g.hasta(0x8010)
        if not parche:
            g.pon(0x89EE, bytes.fromhex("d9ed53a3cc"))
        for a in range(0x8010, 0xC000):
            g.vig[a] = 1
        quien = set()
        for _ in range(125):
            g.corre(20)
            quien |= {(p, a) for a, p in g.escritos()}
            g._ne.value = 0
        return g, quien

    def test_con_el_parche_solo_se_reponen_los_flippers(self):
        g, quien = self.escrituras(True)
        self.assertEqual({p for p, _ in quien}, {0xC012, 0x89DD, 0x89DF, 0x89E3})
        self.assertTrue(all(0xA1A9 <= a <= 0xA1C8 for _, a in quien))
        self.assertEqual(g.lee(0xA1A9, 32), g.lee(0xC018, 32))

    def test_sin_el_parche_se_estropean(self):
        g, quien = self.escrituras(False)
        self.assertEqual({p for p, _ in quien}, {0x89DD, 0x89DF, 0x89E3})
        self.assertNotEqual(g.lee(0xA1A9, 32), g.lee(0xC018, 32))


class ElTituloAnterior(unittest.TestCase):
    def test_la_quinta_opcion_y_lo_que_no_devuelve(self):
        g = Disco(E.con_titulo_viejo())
        g.hasta(E.V_TITULO)
        g.corre(20)
        g.tecla("espacio")
        g.hasta(E.V_MENU)
        g.corre(5)
        g.tecla()
        g.corre(5)
        for k in range(1, 7):
            g.toca("abajo", n=4, suelta=10)
            g.hasta(E.V_MENU)
            self.assertEqual(g.z.d, min(k, 4))
        g.toca("arriba", n=4, suelta=10)
        g.toca("espacio")
        g.corre(150)
        letras = bytes(g.vram[:24 * 40])                                 # SCREEN 0 o 1: el BASIC dice Ok
        self.assertTrue(b"Ok" in letras or b"Ok" in bytes(g.vram[0x1800:0x1B00]))


if __name__ == "__main__":
    unittest.main()
