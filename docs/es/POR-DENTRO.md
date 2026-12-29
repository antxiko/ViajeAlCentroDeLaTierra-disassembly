# Por dentro

## Los números

| | |
|---|---|
| Volcado | sha1 `2b8e873ac1d4534382303bd9bfc64b8a1542618a` |
| Bytes en los listados | 138.569 |
| Código | 22.808 bytes |
| Datos, todos con nombre | 115.761 bytes |
| Instrucciones | 11.793, comentadas 9.811: el 83,2 % |

Al reensamblar los listados sale **la cinta entera, byte a byte**.

Los nombres de las rutinas, las variables y los datos están escritos a mano, y también unos cuarenta comentarios. Los demás los escribe un programa nuestro a partir de esos nombres. Las rutinas que venían de otros juegos de Topo Soft conservan el nombre que les pusimos allí.

## Las piezas

| | |
|---|---|
| `cargador.asm`, `ranuras.asm` | leen la cinta y buscan la RAM |
| `topo.asm` | la presentación de Topo Soft |
| `pantalla.asm` | la pantalla de carga |
| `base.asm` | el menú, la música y el lector de fases |
| `fase1.asm`, `fase2.asm`, `fase3.asm` | las tres fases |

Las tres fases van **en el mismo sitio de la memoria**, encima del menú. Para no borrarse a sí mismo, el programa que las lee se copia antes al final de la memoria.

## Una calle y un salón

![la calle](../imagenes/calle.png)

![el salón](../imagenes/salon.png)

La calle son tres pantallas hechas con 58 piezas.

## 237 salas en 594 bytes

El plano de la cueva es una tabla de 27 filas por 22 columnas, un byte por sala. Cada sala son ocho piezas grandes; cada pieza grande, cuatro pequeñas; y solo hay 70 pequeñas, que también se usan cabeza abajo.

La cueva da unas **seis vueltas por segundo** y la selva, siete.

## Los dibujos de la selva

Las figuras grandes se montan con varias piezas, cada una en su sitio:

![el tiranosaurio cae](../imagenes/tiranosaurio_cae.png)

![el pterodáctilo](../imagenes/pterodactilo.png)

![el estegosaurio](../imagenes/estegosaurio.png)

![los caminantes](../imagenes/caminantes.png)

De la cueva:

![la araña](../imagenes/arana.png)

![la serpiente](../imagenes/serpiente.png)

![el géiser](../imagenes/geiser.png)

![la nube](../imagenes/nube.png)

| En `base.asm` | |
|---|---|
| `lee_la_fase` (0x1085) | leer la fase |

| En `fase1.asm` | |
|---|---|
| `aparece_poco_a_poco` (0x13A6) | aparecer poco a poco |
| `mueve_la_arena` (0x195F) | el reloj de arena, grano a grano |
| `baraja_las_piezas` (0x1FE9) | barajar las piezas |
| `empuja_la_pieza` (0x21C6) | empujar una pieza |

| En `fase2.asm` | |
|---|---|
| `monta_la_sala` (0x21D0) | montar una sala |
| `mueve_a_uno` (0x27FE) | mover a un explorador |
| `le_toca_una_nube` (0x2EFC) | la nube que apaga la linterna |
| `le_quita_energia` (0x2F59) | quitar energía, y lo que apaga el truco |
| `mueve_a_la_arana` (0x3045) | la araña |
| `mira_el_suelo` (0x3475) | pisar, caer o quemarse |
| `mira_la_clave` (0xAE27) | mirar la clave |

| En `fase3.asm` | |
|---|---|
| `monta_el_fondo` (0x115E) | montar el paisaje |
| `pinta_una_figura` (0x1BF8) | pintar una figura de varias piezas |
| `mueve_al_estegosaurio` (0x256B) | el coletazo del estegosaurio |
| `un_tiranosaurio` (0x2DA3) | un tiranosaurio |
| `mira_la_clave` (0xADEC) | mirar la clave |


## Las otras copias

- **Las otras cintas** (la de caja grande y la del recopilatorio *Top by Topo 2*): iguales, bloque a bloque.
- **Un volcado en .cas:** solo cambia la rutina que lee la cinta.
- **Tres disquetes:** el juego repartido en ficheros. Los hemos listado, no comparado por dentro.
- **Edición Extendida** (2017, de aficionados): cambia parte de los datos de las fases y añade más. No la hemos desensamblado.

## Comprobado

- La solución del puzle, la tecla 0 y el reloj de arena.
- Todas las claves, y a quién trae cada una.
- El truco, con un golpe y con una caída.
- La araña, la nube, beber, la botella, la salida y su clave.
- Los tres arcos, las tres playas, la cura, el lodo, el coletazo y la muerte de un tiranosaurio.
- Una de cada ocho salas, punto a punto contra lo que monta el juego.

**Sin comprobar:** no lo hemos probado en un MSX de verdad, ni con joystick. No hemos cruzado la cueva ni la selva enteras seguidas: a las escenas se llega cambiando la memoria. Y nadie ha escuchado la música al lado de la original.

## Rehacerlo

Pon tu cinta en la raíz como `viaje.tsx` y ejecuta `make`. Con la BIOS de un MSX1 en la variable `MSX_BIOS`, `make imagenes`, `make gif`, `make sonidos` y `make test_juego` rehacen lo demás.
