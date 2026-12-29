#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Viaje al Centro de la Tierra'
EDITOR = 'Topo Soft'
ANIO = 1989
REPOSITORIO = 'https://github.com/antxiko/ViajeAlCentroDeLaTierra-disassembly'
SHA1 = '2b8e873ac1d4534382303bd9bfc64b8a1542618a'
TAM = 138569
CODIGO = 22808
DATOS = 115761
RUTINAS = 1333
INSTRUCCIONES = 11793
COMENTARIOS = 9811


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Viaje al Centro de la Tierra</em> es un juego de Topo Soft de 1989 para MSX. Todos los derechos sobre el juego '
       'siguen siendo de sus titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del '
       'original no se distribuye.',
 'en': '<em>Viaje al Centro de la Tierra</em> is a 1989 Topo Soft game for the MSX. All rights in the game remain with their '
       'holders. This is preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Viaje al Centro de la Tierra - desensamblado comentado',
        'claim': 'Un mapa roto, una cueva y una selva con tiranosaurios. Con <b>la cueva entera y sus 237 salas</b>, <b>la '
                 'soluci&oacute;n del puzle</b> y <b>todas las claves</b>.',
        'ficha': ['Topo Soft - <b>1989</b>',
                  '<b>un</b> jugador',
                  '<b>cinta</b>, tres fases',
                  '<b>MSX</b>, 64 KB',
                  'Volcado <b>2b8e873a...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la cinta</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro.'},
 'en': {'titulo': 'Viaje al Centro de la Tierra - commented disassembly',
        'claim': 'A torn map, a cave and a jungle full of tyrannosaurs. With <b>the whole cave and its 237 rooms</b>, <b>the '
                 'solution of the puzzle</b> and <b>every password</b>.',
        'ficha': ['Topo Soft - <b>1989</b>',
                  '<b>one</b> player',
                  '<b>tape</b>, three stages',
                  '<b>MSX</b>, 64 KB',
                  'Dump <b>2b8e873a...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the tape's own "
                 'data</b> or from <b>running it</b> on an emulator of ours.'}}

PAGINAS = [[('THE-GAME.html', 'EL-JUEGO.html', 'The game', 'El juego', 'three stages, three explorers', 'tres fases, tres exploradores'),
  ('THE-CAVE.html', 'LA-CUEVA.html', 'The cave', 'La cueva', '237 rooms, one by one', '237 salas, una a una'),
  ('THE-JUNGLE.html', 'LA-SELVA.html', 'The jungle', 'La selva', 'three paths to the beach', 'tres caminos hasta la playa'),
  ('THE-SOUND.html', 'EL-SONIDO.html', 'The sound', 'El sonido', 'a tune and twelve effects', 'una m&uacute;sica y doce efectos'),
  ('THE-TEXTS.html', 'LOS-TEXTOS.html', 'The texts', 'Los textos', 'everything it says, translated', 'todo lo que dice')],
 [('PASSWORDS-AND-SOLUTION.html',
   'CLAVES-Y-SOLUCION.html',
   'Passwords and solution',
   'Claves y soluci&oacute;n',
   'the puzzle solved, and the cheat',
   'el puzle resuelto, y el truco'),
  ('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'a key that hangs it, and leftovers',
   'una tecla que lo cuelga, y restos')],
 [('UNDER-THE-HOOD.html', 'POR-DENTRO.html', 'Under the hood', 'Por dentro', 'how it is made', 'c&oacute;mo est&aacute; hecho')]]

VIEJAS = {}

LOGOTIPO = 'pantalla_carga.png'
