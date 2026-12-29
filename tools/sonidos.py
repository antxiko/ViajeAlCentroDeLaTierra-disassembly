#!/usr/bin/env python3
"""La musica y los sonidos: se ejecuta el reproductor del juego (hay tres copias: en el menu, en la fase 2 y en la 3), se apunta lo que escribe en
el PSG y se sintetiza a su ritmo: una vez por interrupcion, 50 por segundo.

Uso: sonidos.py carpeta
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import partida as P  # noqa: E402

HZ = 50
MUSICA = [(0, 0x4FD5), (1, 0x500C), (2, 0x5043)]
#        prepara, reproductor, fichas
MENU, FASE2, FASE3 = (0x4809, 0x4828, 0x4D06), (0x3F93, 0x3FB2, 0x4490), (0x9F41, 0x9F60, 0xA43E)
EFECTOS2 = {"murcielago": 0, "arana_muerta": 1, "fase2_sin_usar_2": 2, "fase2_sin_usar_3": 3, "linterna": 4, "disparo": 5, "fase2_sin_usar_6": 6, "suelo_que_cae": 7}
EFECTOS3 = {"golpe": 0, "ataque": 1, "salto": 2, "fin": 6}


def musica(voces, motor=MENU, tope=50 * 900, una_vez=False):
    """([escrituras de cada paso], por cual vuelve a empezar)"""
    pon, toca, fichas = motor
    g = P.menu() if motor is MENU else P.partida(2) if motor is FASE2 else P.partida(3)
    g.z.iff = 0
    for v in range(3):
        g.llama(pon, a=v, de=0)
    for v, a in voces:
        g.llama(pon, a=v, de=a)
    g.z.iff = 0
    g.al_psg()
    out, vistos = [], {}
    for k in range(tope):
        e = b"".join(bytes(g.mem[fichas + 46 * v + 2:fichas + 46 * v + 46]) for v in range(3))
        e += bytes(g.mem[fichas + 0x98:fichas + 0xA1])        # por donde vuelve cada frase, y el transporte
        if una_vez and k and not any(g.w(fichas + 46 * v + 2) or g.w(fichas + 46 * v + 4) for v in range(3)):
            return out, None
        if e in vistos and not una_vez:
            return out, vistos[e]
        vistos[e] = k
        g.llama(toca)
        out.append([(r, v) for _t, r, v in g.al_psg() if r < 14])
    return out, None


def main(d):
    import numpy as np
    from psg_sintesis import MUESTREO, a_mp3, desarrolla, sintetiza
    os.makedirs(d, exist_ok=True)

    def pon(n, cu, v, fin=None):
        todo, fundido = desarrolla(cu, v, hz=HZ, fundido=4.0)
        w = sintetiza(todo, hz=HZ, psg0={7: 0xB8})
        if len(w) < MUESTREO:
            w = np.concatenate([w, np.zeros(MUESTREO - len(w), np.int16)])
        a_mp3(w, os.path.join(d, n + ".mp3"), fin or fundido, hz=HZ)
        print("%-18s %6.2f s, vuelve a %s, maximo %d" % (n, len(cu) / HZ, v, abs(w).max()))
    pon("musica", *musica(MUSICA), fin=4.0)
    for n, k in EFECTOS2.items():
        pon(n, *musica([(0, F.w(F.F2, 0x1596 + 2 * k))], FASE2, 250, True), fin=.3)
    for n, k in EFECTOS3.items():
        pon(n, *musica([(F.F3[0x9F2C + 3 * k], F.w(F.F3, 0x9F2D + 3 * k))], FASE3, 250, True), fin=.3)


if __name__ == "__main__":
    main(sys.argv[1])
