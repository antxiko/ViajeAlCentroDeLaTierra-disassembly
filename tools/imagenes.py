#!/usr/bin/env python3
"""Las imagenes de la web, dibujadas desde los datos de la cinta (tools/formatos.py).

Uso: imagenes.py carpeta
"""
import os
import sys

import numpy as np
from PIL import Image, ImageDraw, ImageFont

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import pantalla  # noqa: E402

GRIS = 14
SENAL = {"empieza": ("*", (90, 255, 90)), "salida": ("S", (90, 255, 90)), "arana": ("A", (255, 90, 90)), "serpiente": ("L", (255, 90, 90)), "cascada": ("C", (90, 200, 255)), "agua": ("+", (90, 200, 255)), "suelo": ("X", (255, 170, 40)), "geiser": ("G", (200, 160, 255)),
         "tiranosaurio": ("T", (255, 90, 90)), "estegosaurio": ("E", (255, 170, 40)), "pantera": ("P", (255, 255, 90)), "pterodactilo": ("V", (90, 200, 255)), "lodo": ("L", (200, 160, 255))}


def dibuja(i, s=1):
    return pantalla.a_imagen(np.asarray(i, np.uint8), s).convert("RGB")


def monta(figs, por_fila, s=3, fondo=GRIS):
    al, an = max(f.shape[0] for f in figs) + 6, max(f.shape[1] for f in figs) + 6
    o = np.full((al * -(-len(figs) // por_fila), an * por_fila), fondo, np.uint8)
    for k, f in enumerate(figs):
        y, x = (k // por_fila + 1) * al - 3 - f.shape[0], k % por_fila * an + 3
        d = o[y:y + f.shape[0], x:x + f.shape[1]]
        d[f != 255] = np.where(f == 1, 1, 15)[f != 255]
    return dibuja(o, s)


def letra(d, x, y, que, f):
    t, c = SENAL[que]
    d.text((x, y), t, fill=c, font=f, anchor="mm", stroke_width=3, stroke_fill=(0, 0, 0))


def plano():
    """Las 22 por 27 salas, a la mitad, con sus senales"""
    o = Image.new("RGB", (22 * 112, 27 * 64), (24, 16, 30))
    d, f = ImageDraw.Draw(o), ImageFont.load_default(24)
    for (c, r), que in F.cueva().items():
        o.paste(dibuja(F.dibuja_sala(F.sala(c, r))).resize((112, 64), Image.LANCZOS), (c * 112, r * 64))
    for (c, r), que in F.cueva().items():
        for k, q in enumerate(sorted(x for x in que if x in SENAL)):
            letra(d, c * 112 + 20 + 24 * k, r * 64 + 18, q, f)
    return o


def camino(k, senales=True, por_fila=9):
    """Un camino de la fase 3, de la salida a la playa"""
    a, b = ((0x01, 0x22), (0x23, 0x43), (0x44, 0x64))[k]
    n = b - a
    o = Image.new("RGB", (256 * por_fila, 144 * -(-n // por_fila)), (24, 16, 30))
    d, f = ImageDraw.Draw(o), ImageFont.load_default(22)
    for i in range(n):
        o.paste(dibuja(np.where(F.pantalla3(a + i), 1, 10)), (i % por_fila * 256, i // por_fila * 144 + 8))
    for s, q in F.bichos3():
        i = (s >> 8) - a
        if senales and 0 <= i < n:
            letra(d, i % por_fila * 256 + (s & 255), i // por_fila * 144 + {"pterodactilo": 24, "pantera": 48}.get(q, 72 if q != "lodo" else 128), q, f)
    return o


def main(d):
    os.makedirs(d, exist_ok=True)

    def pon(n, im):
        im.save(os.path.join(d, n + ".png"), optimize=True)
        if not n.startswith("sala_"):
            print("%-24s %s" % (n, im.size), flush=True)
    pon("pantalla_carga", dibuja(F.pantalla_carga(), 2))
    pon("calle", dibuja(np.hstack([F.calle(2), F.calle(1), F.calle(0)]), 1))
    pon("salon", dibuja(F.salon(), 2))
    for n, orden in (("mapa_barajado", F.BARAJADAS), ("mapa_ordenado", F.ORDENADAS)):
        pon(n, dibuja(np.where(F.mapa(orden), 1, 11), 2))
    im = dibuja(np.where(F.mapa(F.BARAJADAS), 1, 11), 3)
    for k in range(11):
        ImageDraw.Draw(im).text((96 + 96 * (k % 4), 96 + 96 * (k // 4)), str(k + 1), fill=(255, 255, 255), font=ImageFont.load_default(34), anchor="mm", stroke_width=5, stroke_fill=(180, 20, 20))
    pon("mapa_numerado", im)
    p = plano()
    pon("plano", p)
    entero = Image.new("RGB", (22 * 224, 27 * 128), (24, 16, 30))
    for c, r in F.cueva():
        im = dibuja(F.dibuja_sala(F.sala(c, r)))
        entero.paste(im, (c * 224, r * 128))
        pon("sala_%d_%d" % (c, r), im)
    pon("cueva_entera", entero)
    for k in range(3):
        c = camino(k)
        pon("camino_%d" % (k + 1), c)
        pon("camino_%d_peq" % (k + 1), c.resize((c.width // 2, c.height // 2), Image.LANCZOS))
    X = F.FIGURAS2
    pon("exploradores", monta([F.figura(F.F2, X[q][k], 3, 40) for q in ("lidenbrock", "axel", "grauben") for k in (0, 1, 2, 4, 5)], 5))
    pon("arana", monta([F.figura(F.F2, a, 8, 32) for a in (0x979C, 0x999C, 0x9B9C)], 3))
    pon("murcielago", monta([F.figura(F.F2, a, 3, 16) for a in (0x93EC, 0x944C, 0x94AC)], 3, 4))
    pon("nube", dibuja(np.where(F.sin_mascara(F.F2, 0x7A94, 8, 16) == 1, 1, 15), 4))
    pon("serpiente", monta([F.figura(F.F2, 0x950C + 128 * k, 4, 16) for k in range(5)], 5))
    pon("geiser", monta([F.figura(F.F2, a, w, h) for a, w, h in ((0x7B14, 2, 16), (0x7B54, 4, 40), (0x7C94, 4, 32), (0x7D94, 4, 24), (0x7E54, 4, 16))], 5))
    pon("pantera", monta([F.figura3(k) for k in (18, 20, 22, 24, 94, 96, 98, 100, 102)], 5))
    pon("pterodactilo", monta([F.figura3(k) for k in (26, 28, 30, 36)], 4))
    pon("tiranosaurio", monta([F.figura3(k) for k in (42, 64, 66, 70, 74)], 3))
    pon("tiranosaurio_cae", monta([F.figura3(k) for k in (82, 84, 86)], 3))
    pon("caminantes", monta([F.figura3(k) for k in (0, 2, 4, 6, 8, 10, 12, 14, 54, 56, 58, 62)], 6))
    pon("estegosaurio", dibuja(np.where(np.hstack([F.grande3(k) for k in (0x0B, 0x0D, 0x0E, 0x10)]), 1, 10), 2))


if __name__ == "__main__":
    main(sys.argv[1])
