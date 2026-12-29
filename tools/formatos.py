"""Los formatos del juego, leidos de los binarios de work/: la calle, el mapa del puzle, la cueva, los tres caminos y las figuras."""
import os

try:
    import numpy as np
except ImportError:                                           # los tests del listado solo leen tablas
    np = None

W = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "work")


def _raw(m):
    with open(os.path.join(W, m + ".raw"), "rb") as f:
        return f.read()


def _mem(m, o):
    t, d = bytearray(65536), _raw(m)
    t[o:o + len(d)] = d
    return t


B, F1, F2, F3 = _mem("base", 0x1000), _mem("fase1", 0x1060), _mem("fase2", 0x1060), _mem("fase3", 0x1060)
COLORES = bytes([1, 4, 6, 13, 12, 5, 10, 14, 1, 4, 6, 8, 2, 7, 11, 15])   # los del Spectrum, en el MSX (0x1536 de la fase 1)


def w(m, a):
    return m[a] | m[a + 1] << 8


def bits(b, n):
    return np.unpackbits(np.frombuffer(bytes(b), np.uint8).reshape(-1, n), axis=1)


def color(p, c):
    """Puntos, y un byte de color del Spectrum por casilla"""
    c = np.asarray(c, np.uint8)
    br = (c >> 3) & 8
    t = np.frombuffer(COLORES, np.uint8)
    tinta, papel = t[c & 7 | br], t[(c >> 3) & 7 | br]
    k = np.ones((8, 8), np.uint8)
    return np.where(p, np.kron(tinta, k), np.kron(papel, k)).astype(np.uint8)


def pieza(m, base, n):
    """32 x 32: 128 de puntos y 16 de colores; con el bit 7, cabeza abajo (fase 2)"""
    a = base + 144 * (n & 127)
    i = color(bits(m[a:a + 128], 4), np.frombuffer(bytes(m[a + 128:a + 144]), np.uint8).reshape(4, 4))
    return i[::-1] if n & 128 else i


# ---- fase 1
def calle(n):
    a = 0x67B3 - 36 * n                                       # se anda hacia atras en la memoria
    return np.vstack([np.hstack([pieza(F1, 0x3EE7, F1[a + 7 * f + c]) for c in range(7)]) for f in range(5)])


# ---- fase 2: 22 x 27 salas de cuatro por dos piezas grandes, de dos por dos piezas
def sala(c, f):
    return F2[0x6E72 + 22 * f + c]


def grande(n):
    a = 0x7834 + 4 * n
    p = [pieza(F2, 0x46FC, F2[a + k]) for k in range(4)]
    return np.vstack([np.hstack(p[:2]), np.hstack(p[2:])])


def dibuja_sala(n):
    a = 0x70C4 + 8 * n
    return np.vstack([np.hstack([grande(F2[a + 4 * f + c]) for c in range(4)]) for f in range(2)])[:, :224]


# ---- fase 3: cien pantallas, en tres caminos
def grande3(n):
    """64 x 64, dos por dos piezas, solo puntos"""
    a = 0x3282 + 4 * n
    p = [bits(F3[0x3696 + 128 * F3[a + k]:][:128], 4) for k in range(4)]
    return np.vstack([np.hstack(p[:2]), np.hstack(p[2:])])


def pantalla3(n):
    a = 0x3376 + 8 * n
    return np.vstack([np.hstack([grande3(F3[a + 4 * f + c]) for c in range(4)]) for f in range(2)])


CAMINOS = ((0x00, 0x22), (0x23, 0x43), (0x44, 0x64))


# ---- figuras: 1 y 0, los puntos; 255, transparente
def figura(m, a, ancho, alto, juntas=False):
    """Mascara y dibujo: en las fases 1 y 2, media linea de cada; en la 3, juntas, byte a byte"""
    d = np.frombuffer(bytes(m[a:a + 2 * ancho * alto]), np.uint8)
    d = d.reshape(alto, ancho, 2).transpose(0, 2, 1) if juntas else d.reshape(alto, 2, ancho)
    k, p = np.unpackbits(d[:, 0], axis=1), np.unpackbits(d[:, 1], axis=1)
    return np.where(p, 1, np.where(k, 255, 0)).astype(np.uint8)


def sin_mascara(m, a, ancho, alto):
    return np.where(bits(m[a:a + ancho * alto], ancho), 1, 255).astype(np.uint8)


FIGURAS2 = {"lidenbrock": [w(F2, 0x1FE2 + 2 * k) for k in range(8)], "axel": [w(F2, 0x2004 + 2 * k) for k in range(8)], "grauben": [w(F2, 0x1FF2 + 2 * k) for k in range(9)]}


def dibujo3(n):
    """El dibujo n de la fase 3; del 109 en adelante no hay"""
    a = 0x9D56 + 4 * n
    return figura(F3, w(F3, a + 2), F3[a + 1], F3[a], True)


def figura3(n):
    """La figura n, montada con sus piezas: columna (16 bits), linea y dibujo; con el bit 7, girado"""
    a = w(F3, 0x1C32 + 2 * n)
    P = []
    for k in range(F3[a]):
        b = a + 1 + 4 * k
        x = w(F3, b)
        d = F3[b + 3]
        i = dibujo3(d & 127)
        P.append(((x - 65536 if x > 32767 else x), (F3[b + 2] + 128 & 255) - 128, i[:, ::-1] if d & 128 else i))
    x0, y0 = min(p[0] for p in P), min(p[1] for p in P)
    o = np.full((max(p[1] + p[2].shape[0] for p in P) - y0, max(p[0] + p[2].shape[1] for p in P) - x0), 255, np.uint8)
    for x, y, i in P:
        z = o[y - y0:y - y0 + i.shape[0], x - x0:x - x0 + i.shape[1]]
        z[i != 255] = i[i != 255]
    return o


def suelo3():
    """La loseta que se pisa en cada treintaidosavo de pantalla: 8 por pantalla, cien pantallas"""
    o = []
    for n in range(100):
        a = 0x3376 + 8 * n + 4
        for c in range(4):
            b = 0x3282 + 4 * F3[a + c]
            o += [F3[b + 2], F3[b + 3]]
    return o


POZO, ESTEGOSAURIO = 0x2F, (0x0B, 0x0D)             # una pieza, y dos piezas grandes


def pantalla_carga():
    d = _raw("pantalla")
    t = np.frombuffer(d[:128], np.uint8)
    c = t[np.frombuffer(d[0x198C:0x1C8C], np.uint8).reshape(24, 32) & 127]
    k = np.ones((8, 8), np.uint8)
    i = np.where(bits(d[0x18C:0x198C], 32), np.kron(c >> 4, k), np.kron(c & 15, k)).astype(np.uint8)
    return np.where(i == 0, 1, i)


def salon():
    """144 lineas de 28 bytes, y sus colores"""
    return color(bits(F1[0x6C57:0x7C17], 28), np.frombuffer(bytes(F1[0x7C17:0x7E0F]), np.uint8).reshape(18, 28))


def mapa(orden):
    """El pergamino con las doce piezas en ese orden"""
    o = np.zeros((128, 160), np.uint8)
    o[0:16], o[112:128] = bits(F1[0x30F7:0x3237], 20), bits(F1[0x33B7:0x34F7], 20)
    o[16:112, 0:16], o[16:112, 144:160] = bits(F1[0x3237:0x32F7], 2), bits(F1[0x32F7:0x33B7], 2)
    for k, p in enumerate(orden):
        o[16 + 32 * (k // 4):48 + 32 * (k // 4), 16 + 32 * (k % 4):48 + 32 * (k % 4)] = bits(F1[0x5F87 + 128 * p:0x6007 + 128 * p], 4)
    return o


BARAJADAS, ORDENADAS = (1, 10, 4, 3, 6, 8, 11, 7, 2, 5, 9, 0), tuple(F1[0x2B03:0x2B0F])


# ---- lo que hay en la cueva: listas de la fase 2, por sala
def _donde(n):
    return [(c, f) for f in range(27) for c in range(22) if sala(c, f) == n]


def _piezas(n):
    return {F2[0x7834 + 4 * F2[0x70C4 + 8 * n + k] + j] & 127 for k in range(8) for j in range(4)}


def cueva():
    """{(columna, fila): que hay}"""
    o = {(c, f): set() for f in range(27) for c in range(22) if sala(c, f) != 0xFF}
    for k in range(6):
        o[F2[0x1C54 + 8 * k], F2[0x1C55 + 8 * k]].add("arana")
        for s in _donde(F2[0x1C8C + 4 * k]):
            o[s].add("cascada")
    for k in range(14):
        for s in _donde(F2[0x1CDD + 3 * k]):
            o[s].add("agua")
    for k in range(5):
        for s in _donde(F2[0x1D62 + 9 * k]):
            o[s].add("suelo")
    for n in (0x97, 0xA8):
        for s in _donde(n):
            o[s].add("serpiente")
    for s in o:
        p = _piezas(sala(*s))
        o[s] |= {q for q, t in (("lava", {0x21, 0x22, 0x23}), ("geiser", {0x24})) if p & t}
    o[10, 0].add("empieza")
    o[15, 25].add("salida")
    return o


def bichos3():
    """[(sitio en el camino, que es)]"""
    o = [(w(F3, a + 10 * k + 4), q) for a, n, q in ((0x27E0, 26, "pterodactilo"), (0x2B86, 29, "pantera")) for k in range(n)]
    for k in range(9):
        a = 0x3007 + 13 * k
        o.append(((w(F3, a) + w(F3, a + 2)) // 2, "tiranosaurio"))
    o += [(256 * n + 64 * c + 32, "estegosaurio") for n in range(100) for c in range(4) if F3[0x3376 + 8 * n + 4 + c] in ESTEGOSAURIO]
    s = suelo3()
    o += [(32 * k, "lodo") for k in range(1, len(s)) if s[k] == POZO and s[k - 1] != POZO]
    return sorted(o)
