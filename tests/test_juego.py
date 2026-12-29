"""El juego ejecutado (tools/maquina.py): lo que dice la web, comprobado. Necesita numpy, PIL y la BIOS de un MSX1."""
import os
import sys
import unittest

import numpy as np

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import escenas as E  # noqa: E402
import formatos as F  # noqa: E402
import partida as P  # noqa: E402


def energia2(g, k=0):
    return P.ficha2(g, k)[6]


class Fase1(unittest.TestCase):
    def test_siempre_igual_y_la_solucion(self):
        """Las piezas salen asi se espere lo que se espere en el menu, y con los treinta empujones se acaba"""
        for espera in (0, 41):
            P.BASE.pop(("fase", 1), None)
            P.BASE.pop("puzle", None)
            g = P.menu()
            P.cuadros(g, espera)
            P.guarda(g, "menu")
            g = P.puzle()
            self.assertEqual(tuple(g.mem[P.PIEZAS:P.PIEZAS + 12]), F.BARAJADAS)
        for k in P.SOLUCION:
            P.empuja(g, k)
        self.assertEqual(tuple(g.mem[P.PIEZAS:P.PIEZAS + 12]), F.ORDENADAS)
        self.assertEqual(P.cuadros(g, 200, 0x15A0), 0x15A0)     # la clave

    def test_la_tecla_0_lo_cuelga(self):
        g = P.puzle()
        g.pulsa("0")
        self.assertEqual(P.cuadros(g, 40, 0x0040), 0x0040)
        g.pulsa()
        self.assertIsNone(P.cuadros(g, 500, 0x214C))

    def test_la_arena(self):
        """Cinco minutos y cuarto, y vuelta a barajar"""
        g = P.puzle()
        c = g.cuadros
        self.assertEqual(P.cuadros(g, 60000, 0x1A7E), 0x1A7E)
        self.assertEqual(round((g.cuadros - c) / 50), 317)
        antes = bytes(g.mem[P.PIEZAS:P.PIEZAS + 12])
        P.cuadros(g, 300)
        self.assertNotEqual(bytes(g.mem[P.PIEZAS:P.PIEZAS + 12]), antes)


class Fase2(unittest.TestCase):
    def test_las_claves(self):
        for c, vale in (("EVAMARIASEFUE", True), ("POFAVO", True), ("EVAMARIA", False)):
            g = P.fase(2)
            P.cuadros(g, 60)
            P.escribe(g, c)
            self.assertEqual(P.cuadros(g, 200, 0x3E1E) == 0x3E1E, vale, c)

    def test_el_truco(self):
        """Con POFAVO las nubes no quitan nada; las caidas, si"""
        for clave in ("EVAMARIASEFUE", "POFAVO"):
            g = P.partida(2, clave)
            a = P.FICHAS2
            g.mem[a + 2], g.mem[a + 3], g.mem[a], g.mem[a + 1] = 11, 1, 0x60, 0x38
            P.cuadros(g, 300)
            self.assertEqual(energia2(g) == 0xBF, clave == "POFAVO", clave)
        g = P.partida(2, "POFAVO")
        g.pulsa("P")
        P.cuadros(g, 700)
        self.assertLess(energia2(g), 0xBF)

    def test_la_nube_apaga_la_linterna(self):
        g = E.en(11, 1, 0x60)
        P.cuadros(g, 300)
        self.assertFalse(P.ficha2(g, 0)[9] & 0x20)
        self.assertEqual(g.mem[0x1FDB], 0)

    def test_beber_y_la_botella(self):
        g = E.en(7, 24, 0x02)
        g.mem[P.FICHAS2 + 6] = 40
        P.cuadros(g, 200)
        self.assertGreater(energia2(g), 60)
        g = P.partida(2)
        for k in range(3):
            g.mem[P.FICHAS2 + P.LARGO2 * k + 6] = 0x30
        P.toca(g, "3", luego=30)
        P.toca(g, "N", n=20, luego=20)
        self.assertEqual([energia2(g, k) for k in range(3)], [0x50] * 3)
        g = E.en(5, 24, 0x48, quien=2)
        g.mem[0x1B38] = 0x10
        E.pasos(E.Camara(g), (("P",), 6), (("A",), 200))
        self.assertGreater(g.mem[0x1B38], 0x10)

    def test_la_arana_cae_a_los_catorce(self):
        """Duerme hasta que se toca su tela"""
        g = E.en(9, 4, 0x60)
        self.assertFalse(g.mem[0x9DA0] & 2)
        g.mem[P.FICHAS2 + 6] = 0xBF
        g.pulsa("P")
        P.cuadros(g, 120)
        g.pulsa()
        self.assertTrue(g.mem[0x9DA0] & 2)
        self.assertEqual(g.mem[0x3044], 14)
        for _ in range(40):
            g.mem[P.FICHAS2 + 6] = 0xBF
            P.toca(g, "espacio", n=9, luego=9)
            if not g.mem[0x1785]:
                break
        self.assertEqual(g.mem[0x1785], 0)
        self.assertEqual(g.mem[0x3044], 0)

    def test_grauben_no_dispara(self):
        for quien in range(3):
            g = P.partida(2)
            P.toca(g, str(quien + 1), luego=20)
            P.toca(g, "espacio", n=10, luego=0)
            self.assertEqual(any(g.mem[0x1CA4 + 4 * k] for k in range(4)), quien < 2, quien)

    def test_salir_y_la_clave(self):
        """Uno sale por la 15, 25; a los otros se los da por perdidos, y la clave es la suya"""
        for quien, clave in ((0, b"SMITHS  "), (1, b"POGUES  "), (2, b"SUGAR C ")):
            g = E.en(15, 25, 0x20, quien=quien)
            g.mem[0x21A1] = 7 & ~(1 << quien)
            g.pulsa("P")
            self.assertEqual(P.cuadros(g, 600, 0x3BE3), 0x3BE3)
            P.cuadros(g, 40)
            g.pulsa()
            P.cuadros(g, 60)
            for _ in range(3):
                P.toca(g, "espacio", n=10, luego=60)
            self.assertEqual(g.mem[0x21A0], 1 << quien)
            self.assertEqual(bytes(g.mem[0x3DDC:0x3DE4]), clave)

    def test_las_salas_dibujadas_son_las_del_juego(self):
        """Los puntos de treinta salas, contra el bufer donde el juego las monta"""
        todas = sorted(F.cueva())
        for c, r in todas[::8]:
            g = P.partida(2)
            g.mem[P.SALA], g.mem[P.SALA + 1] = 255, 255
            a = P.FICHAS2
            g.mem[a + 2], g.mem[a + 3] = c, r
            self.assertEqual(P.cuadros(g, 200, 0x22AF), 0x22AF)
            b = np.unpackbits(np.frombuffer(bytes(g.mem[0xA4D0:0xB4D0]), np.uint8).reshape(128, 32), axis=1)[:, 16:240]
            n = F.sala(c, r)
            p = np.vstack([np.hstack([np.vstack([np.hstack([self.puntos(F.F2[0x7834 + 4 * F.F2[0x70C4 + 8 * n + 4 * f + k] + 2 * y + x]) for x in range(2)]) for y in range(2)]) for k in range(4)]) for f in range(2)])
            self.assertTrue((b == p[:, 16:240]).all() or (b[:, :208] == p[:, :208]).all(), (c, r))

    @staticmethod
    def puntos(n):
        a = 0x46FC + 144 * (n & 127)
        i = F.bits(F.F2[a:a + 128], 4)
        return i[::-1] if n & 128 else i


class Fase3(unittest.TestCase):
    def test_las_claves(self):
        """Quien viene con cada una: Axel, Lidenbrock y Grauben"""
        for c, vivos in (("SMITHS", (0, 1, 0)), ("POGUES", (1, 0, 0)), ("GODFATH", (1, 1, 0)), ("SUGAR C", (0, 0, 1)), ("REM", (0, 1, 1)), ("SISTER", (1, 0, 1)), ("LOU REED", (1, 1, 1)), ("POFAVO", (1, 1, 1))):
            g = P.partida(3, c)
            self.assertEqual(tuple(int(P.ficha3(g, k)[6] > 0) for k in range(3)), vivos, c)
            self.assertEqual(g.mem[0x2CA8] == 0xC9, c == "POFAVO", c)

    def test_los_tres_arcos(self):
        for x, pantalla in ((0x50, 0x01), (0x90, 0x23), (0xD0, 0x44)):
            g = E.camino(0, x)
            g.pulsa("Q")
            P.cuadros(g, 60)
            self.assertEqual(P.ficha3(g, 0)[1], pantalla)

    def test_la_cura(self):
        g = P.partida(3, "LOU REED")
        for k in range(3):
            a = P.FICHAS3 + P.LARGO3 * k
            g.mem[a], g.mem[a + 6] = 0x90, 5
        g.mem[P.MANDAS3] = 2
        g.pulsa("N")
        P.cuadros(g, 500)
        self.assertEqual([P.ficha3(g, k)[6] for k in range(3)], [32] * 3)

    def test_las_playas(self):
        """Cada camino acaba en la suya, y con el ultimo vivo se acaba el juego"""
        for sitio in (0x2100, 0x4280, 0x6340):
            g = E.camino(2, sitio, "SUGAR C")
            g.pulsa("P")
            self.assertEqual(P.cuadros(g, 300, 0x3176), 0x3176, hex(sitio))
            P.cuadros(g, 100)
            g.pulsa()
            P.cuadros(g, 60)
            g.pulsa("espacio")
            self.assertEqual(P.cuadros(g, 400, 0x30EE), 0x30EE, hex(sitio))
            g.pulsa()

    def test_el_tiranosaurio_cae(self):
        g = E.camino(0, 0x0CF0)
        self.assertEqual([g.mem[0x3007 + 13 * k + 8] for k in range(9)], [30, 15, 30, 10, 15, 30, 10, 6, 8])
        self.assertTrue(E.pegado(g, 7, lambda n: P.cuadros(g, n)))

    def test_el_lodo_y_el_coletazo(self):
        g = E.camino(0, 0x02A8)
        self.assertEqual(P.cuadros(g, 700, 0x250E), 0x250E)      # se hunde y muere
        g = E.camino(0, 0x0560)
        P.cuadros(g, 700)
        self.assertLess(P.ficha3(g, 0)[6], 32)


if __name__ == "__main__":
    unittest.main()
