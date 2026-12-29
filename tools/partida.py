"""El juego en el emulador: el menu y las tres fases."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from maquina import INICIO, LEE, Maquina  # noqa: E402

BASE = {}
FIJA_FASE, OPCION = 0x1001, 0x1000
ARRANQUE = {1: 0x18AC, 2: 0x201A, 3: 0x1A19}


def cuadros(g, n, *pcs):
    for _ in range(n):
        p = g.un_cuadro(*pcs)
        if p is not None and p in pcs:
            return p
    return None


def toca(g, *t, n=8, luego=8):
    g.pulsa(*t)
    cuadros(g, n)
    g.pulsa()
    cuadros(g, luego)


def pon(k):
    g = BASE["g"].vuelve(BASE[k][0])
    g.cinta, g.bloque, g.leidos = BASE[k][1:]
    g.pulsa()
    return g


def guarda(g, k):
    BASE["g"] = g
    BASE[k] = g.guarda(), g.cinta, g.bloque, g.leidos


def menu():
    if "menu" not in BASE:
        g = Maquina().carga(INICIO)
        cuadros(g, 100)
        toca(g, "espacio", luego=150)                         # la pantalla de carga espera una tecla
        toca(g, "espacio", luego=60)                          # y los creditos, otra
        guarda(g, "menu")
    return pon("menu")


def fase(n):
    """La fase n recien cargada, en su arranque. La lee el propio menu"""
    k = "fase", n
    if k not in BASE:
        g = menu()
        for _ in range(n - 1):
            toca(g, "3")
        assert g.mem[FIJA_FASE] == n - 1
        g.pulsa("0")
        cuadros(g, 20)
        g.pulsa()
        cuadros(g, 40)
        toca(g, "espacio")                                    # PULSA UNA TECLA
        g.sigue(ARRANQUE[n])
        guarda(g, k)
    return pon(k)


CLAVE2, TRUCO = "EVAMARIASEFUE", "POFAVO"


def escribe(g, t):
    """Con el teclado; el SPACE de las claves de la fase 3 es un espacio de verdad"""
    for c in t:
        toca(g, "espacio" if c == " " else c, n=10, luego=10)
    toca(g, "RETURN", n=10, luego=10)


def partida(n, clave=None):
    """La fase n empezada: la 1, en el puzle; la 2 y la 3, con su clave"""
    k = "partida", n, clave
    if k not in BASE:
        g = fase(n)
        cuadros(g, 60)
        if n > 1:
            escribe(g, clave or (CLAVE2 if n == 2 else "SUGAR C"))
            cuadros(g, 100)
            toca(g, "espacio", luego=100)
        guarda(g, k)
    return pon(k)


# ---- fase 1
PIEZAS, MANO = 0x2AF7, 0x1856
SOLUCION = (7, 6, 5, 1, 2, 6, 5, 4, 8, 9, 10, 6, 5, 4, 8, 9, 10, 11, 7, 3, 2, 1, 5, 6, 7, 3, 2, 6, 10, 11)   # el hueco de la pieza que se empuja


def puzle():
    if "puzle" not in BASE:
        g = fase(1)
        assert cuadros(g, 9000, 0x214C) == 0x214C
        guarda(g, "puzle")
    return pon("puzle")


def empuja(g, k, cuadro=None):
    """La mano hasta la pieza del hueco k, y disparo"""
    cuadro = cuadro or (lambda n: cuadros(g, n))
    x, y = 0x20 + 32 * (k % 4), 0x40 + 32 * (k // 4)
    for _ in range(200):
        dx, dy = g.mem[MANO] - x, g.mem[MANO + 1] - y
        t = (["P"] if dx <= -8 else ["O"] if dx >= 8 else []) + (["A"] if dy <= -8 else ["Q"] if dy >= 8 else [])
        if not t:
            break
        g.pulsa(*t)
        cuadro(2)
    antes = bytes(g.mem[PIEZAS:PIEZAS + 12])
    g.pulsa("espacio")
    for _ in range(20):
        cuadro(2)
        if bytes(g.mem[PIEZAS:PIEZAS + 12]) != antes:
            break
    g.pulsa()


# ---- fase 2
FICHAS2, LARGO2, MANDAS2, SALA = 0x1DE6, 13, 0x1FD2, 0x1FE0


def ficha2(g, k):
    return g.mem[FICHAS2 + LARGO2 * k:FICHAS2 + LARGO2 * (k + 1)]


# ---- fase 3
FICHAS3, LARGO3, MANDAS3 = 0x2359, 8, 0x2354


def ficha3(g, k):
    return g.mem[FICHAS3 + LARGO3 * k:FICHAS3 + LARGO3 * (k + 1)]
