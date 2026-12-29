#!/usr/bin/env python3
"""La cinta (TSX), en las dos direcciones.

  prepara   de los bloques a los binarios que se desensamblan, cada uno en la direccion donde carga y se ejecuta:
              cargador.raw  0xDC60  busca la RAM, lee la presentacion, la pantalla y el menu
              ranuras.raw   0xC350  busca la RAM; una parte se copia a 0xAFC8
              topo.raw      0x9470  la presentacion de Topo Soft
              pantalla.raw  0x9500  la pantalla de carga y lo que la pinta
              base.raw      0x1000  el menu, que lee la fase elegida
              fase1.raw     0x1060  las tres, encima del menu: dos bloques la primera y tres las otras
              fase2.raw     0x1060
              fase3.raw     0x1060
  monta     de lo ensamblado (work/monta/*.bin) y src/cinta.json a la cinta entera, y mira que su sha256 es el de la original
"""
import hashlib
import json
import os
import struct
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
W = os.path.join(RAIZ, "work")
SHA = "f9dfbf2a5dc172aae61457d6f57dfe3f38e1306fb36f9f8176e9c8ba07207f1a"
NOMBRES = {4: b"\xEA" * 10 + b"VIAJE ", 6: b"\xD0" * 10 + b"LOAD  ", 8: b"\xD0" * 10 + b"TEST  ", 13: b"\xff\1\xfe", 16: b"\xff\2\xfd", 20: b"\xff\3\xfc"}      # las cabeceras, y un byte con el numero de fase
BINS = {7: (("cargador",), struct.pack("<HHH", 0xDC60, 0xDDA5, 0xDC60)), 9: (("ranuras",), struct.pack("<HHH", 0xC350, 0xC44C, 0xC350))}
CORTES = {}
BASIC = {5: "autoejecutable.bas"}
BLOQUES = {10: "topo", 11: "pantalla", 12: "base", 14: "fase1", 15: "fase1", 17: "fase2", 18: "fase2", 19: "fase2", 21: "fase3", 22: "fase3", 23: "fase3"}
TROZOS = {14: (0, 0x4000), 15: (0x4000, None), 17: (0, 0x4000), 18: (0x4000, 0x8000), 19: (0x8000, None), 21: (0, 0x4000), 22: (0x4000, 0x8000), 23: (0x8000, None)}      # lo que va en cada bloque
MARCA = {}


def lee(*r):
    with open(os.path.join(*r), "rb") as f:
        return f.read()


def bloques():
    """{numero de bloque del TSX: datos}, los que llevan"""
    return {n: lee(W, "cinta", "block%02d.raw" % n) for n in range(4, 24)}


def cierra(marca, d):
    """Un bloque como los del Spectrum: la marca, los datos y el XOR de todo."""
    x = marca
    for v in d:
        x ^= v
    return bytes([marca]) + d + bytes([x])


def prepara():
    b, sale = bloques(), {}
    for n, x in NOMBRES.items():
        assert b[n] == x, n
    for n, (ms, cab) in BINS.items():
        assert b[n][:6] == cab, ms
        for m in ms:
            x, y = CORTES.get(m, (0, None))
            sale[m] = b[n][6:][x:y]
    for n, m in BLOQUES.items():
        assert b[n] == cierra(MARCA.get(n, 0xFF), b[n][1:-1]), n
        sale[m] = sale.get(m, b"") + b[n][1:-1]
    for m, d in sale.items():
        with open(os.path.join(W, m + ".raw"), "wb") as f:
            f.write(d)


def monta(d):
    def r(m):
        return lee(d, m + ".bin")
    datos = dict(NOMBRES)
    datos.update({n: cab + b"".join(r(m) for m in ms) for n, (ms, cab) in BINS.items()})
    for n, f in BASIC.items():
        with open(os.path.join(RAIZ, "src", f), encoding="ascii") as h:
            datos[n] = (h.read().rstrip("\n").replace("\n", "\r\n").encode("ascii") + b"\r\n").ljust(256, b"\x1A")
    datos.update({n: cierra(MARCA.get(n, 0xFF), r(m)[slice(*TROZOS.get(n, (0, None)))]) for n, m in BLOQUES.items()})
    with open(os.path.join(RAIZ, "src", "cinta.json"), encoding="utf-8") as f:
        man = json.load(f)
    out = bytearray(b"ZXTape!\x1a" + bytes(man["version"]))
    for n, b in enumerate(man["blocks"]):
        head, pay = bytes.fromhex(b["head"]), datos.get(n, b"")
        out.append(b["id"])
        if b["id"] == 0x4B:
            out += struct.pack("<I", len(head) + len(pay))
        elif b["id"] == 0x10:
            head += struct.pack("<H", len(pay))
        out += head + pay
    return bytes(out)


def main():
    if sys.argv[1] == "prepara":
        prepara()
        return 0
    t = monta(sys.argv[2])
    h = hashlib.sha256(t).hexdigest()
    print("  la cinta: %d bytes  %s  %s" % (len(t), h, "IDENTICA a la original" if h == SHA else "DISTINTA"))
    return h != SHA


if __name__ == "__main__":
    sys.exit(main())
