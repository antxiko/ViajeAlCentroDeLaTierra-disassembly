#!/usr/bin/env python3
"""Los GIF: el juego ejecutado (tools/maquina.py) y las imagenes que pinta el haz, a su ritmo (50 cuadros por segundo).

En algunas se escribe antes en la memoria para no esperar. TOCADO dice que.
Uso: escenas.py carpeta [escena ...]
"""
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pantalla  # noqa: E402
import partida as P  # noqa: E402

TOCADO = {}


class Camara:
    def __init__(self, g, caja=(0, 0, 256, 192), cada=1):
        self.g, self.im, self.t, self.k, self.caja, self.cada = g, [], [], 0, caja, cada

    def cuadros(self, n, *pcs):
        for _ in range(n):
            r = self.g.un_cuadro(*pcs)
            if r is not None and r in pcs:
                return r
            if self.k % self.cada == 0:
                x, y, z, w = self.caja
                i = np.frombuffer(bytes(self.g.cuadro), np.uint8).reshape(192, 256)[y:w, x:z]
                if not self.im or (i != self.im[-1]).any():
                    self.im.append(i.copy())
                    self.t.append(self.k)
            self.k += 1
        return None

    def guarda(self, ruta, escala=2, cola=1.0):
        """El GIF cuenta en centesimas y un cuadro son dos."""
        t = [2 * k for k in self.t] + [2 * self.k + int(100 * cola)]
        ims = [pantalla.a_imagen(i, escala) for i in self.im]
        ims[0].save(ruta, save_all=True, append_images=ims[1:], duration=[10 * (b - a) for a, b in zip(t, t[1:])], loop=0, disposal=1, optimize=False)
        print("%-24s %5d imagenes %6.1f s %6d KB" % (os.path.basename(ruta), len(ims), t[-1] / 100, os.path.getsize(ruta) // 1024), flush=True)


def graba(nombre, tocado=None):
    def d(f):
        ESCENAS[nombre] = f
        if tocado:
            TOCADO[nombre] = tocado
        return f
    return d


ESCENAS = {}


def pasos(c, *p):
    """[(teclas, cuadros)]"""
    for t, n in p:
        c.g.pulsa(*t)
        c.cuadros(n)
    c.g.pulsa()


# ---- la fase 1
@graba("presentacion")
def presentacion(r):
    P.BASE.clear()
    g = P.Maquina().carga(0x9470)
    c = Camara(g, cada=2)
    c.cuadros(3000, 0xDC77)
    c.guarda(r)
    P.BASE.clear()


@graba("menu")
def menu(r):
    g = P.menu()
    c = Camara(g, cada=2)
    pasos(c, ((), 60), (("3",), 8), ((), 40), (("3",), 8), ((), 40), (("3",), 8), ((), 60))
    c.guarda(r)


@graba("paseo")
def paseo(r):
    g = P.fase(1)
    c = Camara(g, cada=4)
    c.cuadros(9000, 0x18FC)
    c.guarda(r)


@graba("pergamino")
def pergamino(r):
    g = P.fase(1)
    P.cuadros(g, 9000, 0x18FC)
    c = Camara(g, cada=3)
    c.cuadros(3000, 0x214C)
    c.cuadros(40)
    c.guarda(r)


@graba("solucion")
def solucion(r):
    g = P.puzle()
    c = Camara(g, cada=3)
    for k in P.SOLUCION:
        P.empuja(g, k, c.cuadros)
    c.cuadros(250)
    c.guarda(r)


@graba("se_acaba_la_arena", "se deja correr el reloj casi hasta el final")
def se_acaba_la_arena(r):
    g = P.puzle()
    P.cuadros(g, 40000, 0x1A7E)
    c = Camara(g, cada=2)
    c.cuadros(150)
    c.guarda(r)


# ---- la fase 2
def en(c, f, x, y=0x38, quien=0, solo=True):
    """El explorador que se dice, en esa sala; los otros, a la espera donde empiezan"""
    g = P.partida(2)
    a = P.FICHAS2 + P.LARGO2 * quien
    g.mem[a + 2], g.mem[a + 3], g.mem[a], g.mem[a + 1] = c, f, x, y
    g.mem[P.MANDAS2] = 1 << quien
    P.cuadros(g, 30)
    return g


@graba("cueva")
def cueva(r):
    g = P.partida(2)
    c = Camara(g, cada=2)
    pasos(c, ((), 30), (("P",), 90), (("2",), 10), ((), 30), (("P",), 70), (("3",), 10), ((), 30), (("O",), 60), ((), 30))
    c.guarda(r)


@graba("liana", "se puso al lado")
def liana(r):
    g = en(10, 0, 0xA0)
    c = Camara(g, cada=2)
    pasos(c, (("A",), 300), ((), 30))
    c.guarda(r)


@graba("salto")
def salto(r):
    g = P.partida(2)
    c = Camara(g, cada=2)
    pasos(c, (("P",), 20), (("Q", "P"), 60), ((), 30), (("Q", "O"), 60), ((), 40))
    c.guarda(r)


def escena(nombre, c, f, x, *p, quien=0, y=0x38, cada=2, tocado="se puso en esa sala"):
    @graba(nombre, tocado)
    def _(r):
        g = en(c, f, x, y, quien)
        k = Camara(g, cada=cada)
        pasos(k, *p)
        k.guarda(r)


escena("arana", 9, 4, 0x60, ((), 20), (("P",), 120), ((), 100), *[x for _ in range(16) for x in ((("espacio",), 9), ((), 9))], ((), 60))
escena("nube", 11, 1, 0x60, ((), 260))
escena("linterna", 12, 1, 0x20, ((), 40), (("M",), 10), ((), 60), (("P",), 80), (("M",), 10), ((), 60), tocado="se puso en esa sala")
escena("geiser", 12, 1, 0x54, ((), 500))
escena("lava", 12, 11, 0x70, (("O",), 200), ((), 160))
escena("cascada", 10, 5, 0x20, (("P",), 200), ((), 150))
escena("serpiente", 6, 24, 0x30, ((), 20), (("P",), 200), ((), 60))
@graba("beber", "se puso en esa sala, con poca energia")
def beber(r):
    g = en(17, 8, 0x30)
    g.mem[P.FICHAS2 + 6] = 0x28
    P.cuadros(g, 4)
    c = Camara(g, cada=2)
    c.cuadros(260)
    c.guarda(r)


@graba("llena_la_botella", "se puso a Grauben al lado del agua, con la botella casi vacia")
def llena_la_botella(r):
    g = en(5, 24, 0x48, quien=2)
    g.mem[0x1B38] = 0x10
    P.toca(g, "N", n=10, luego=20)
    c = Camara(g, cada=2)
    pasos(c, ((), 20), (("P",), 6), (("A",), 260), ((), 30))
    c.guarda(r)


@graba("botella", "se les puso a los tres con poca energia")
def botella(r):
    g = P.partida(2)
    for k in range(3):
        g.mem[P.FICHAS2 + P.LARGO2 * k + 6] = 0x30
    c = Camara(g, cada=2)
    pasos(c, ((), 50), (("3",), 10), ((), 40), (("N",), 10), ((), 40), (("N",), 10), ((), 40), (("N",), 10), ((), 60))
    c.guarda(r)


escena("suelo_que_cede", 16, 8, 0x20, (("P",), 300), ((), 100))
escena("salida", 15, 25, 0x20, (("P",), 200), ((), 60))


# ---- la fase 3
def camino(quien, sitio, clave="LOU REED"):
    g = P.partida(3, clave)
    a = P.FICHAS3 + P.LARGO3 * quien
    g.mem[a], g.mem[a + 1] = sitio & 255, sitio >> 8
    g.mem[P.MANDAS3] = quien
    P.cuadros(g, 20)
    return g


def escena3(nombre, quien, sitio, *p, cada=2, tocado="se puso en ese punto del camino"):
    @graba(nombre, tocado)
    def _(r):
        g = camino(quien, sitio)
        k = Camara(g, cada=cada)
        pasos(k, *p)
        k.guarda(r)


@graba("tres_arcos")
def tres_arcos(r):
    g = P.partida(3, "LOU REED")
    c = Camara(g, cada=2)
    pasos(c, ((), 40), (("O",), 60), ((), 10), (("Q",), 30), ((), 60))
    c.guarda(r)


escena3("pelea", 0, 0x0480, (("P",), 60), *[x for _ in range(12) for x in ((("espacio",), 16), ((), 8), (("P",), 8))], ((), 40))
escena3("pterodactilos", 0, 0x2380, (("P",), 500))
escena3("tiranosaurio", 0, 0x0CC0, (("P",), 60), (("espacio", "P"), 400))
escena3("pozo", 0, 0x02A8, ((), 330))
escena3("estegosaurio", 0, 0x0560, ((), 300))
escena3("playa", 0, 0x2080, (("P",), 300), ((), 100))


def pegado(g, k, paso):
    """Junto al tiranosaurio k, pegandole hasta que caiga"""
    a, t = P.FICHAS3, 0x3007 + 13 * k
    for _ in range(300):
        s = g.w(t + 4) - 10
        g.mem[a], g.mem[a + 1], g.mem[a + 2], g.mem[a + 5], g.mem[a + 6] = s & 255, s >> 8, 0, 0, 32
        g.pulsa("espacio")
        paso(8)
        g.pulsa()
        paso(4)
        if not g.mem[t + 8]:
            return True
    return False


@graba("tiranosaurio_cae", "se le tuvo pegado a el y sin perder energia")
def tiranosaurio_cae(r):
    g = camino(0, 0x0CF0)
    c = Camara(g, cada=2)
    assert pegado(g, 7, c.cuadros)
    c.cuadros(160)
    c.guarda(r)


@graba("cura", "se les quito energia y se los puso juntos")
def cura(r):
    g = P.partida(3, "LOU REED")
    for k in range(3):
        a = P.FICHAS3 + P.LARGO3 * k
        g.mem[a], g.mem[a + 6] = 0x90, 5
    g.mem[P.MANDAS3] = 2
    P.cuadros(g, 20)
    c = Camara(g, cada=2)
    pasos(c, ((), 30), (("N",), 250), ((), 30))
    c.guarda(r)


@graba("enhorabuena", "quedaba solo Grauben, y se la puso cerca de la playa")
def enhorabuena(r):
    g = P.partida(3, "SUGAR C")
    a = P.FICHAS3 + P.LARGO3 * 2
    g.mem[a], g.mem[a + 1] = 0x80, 0x20
    P.cuadros(g, 20)
    c = Camara(g, cada=2)
    pasos(c, (("P",), 330), ((), 60), (("espacio",), 10), ((), 200))
    c.guarda(r)


if __name__ == "__main__":
    os.makedirs(sys.argv[1], exist_ok=True)
    for e in sys.argv[2:] or ESCENAS:
        ESCENAS[e](os.path.join(sys.argv[1], e + ".gif"))
