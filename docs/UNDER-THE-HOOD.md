# Under the hood

## The numbers

| | |
|---|---|
| Dump | sha1 `2b8e873ac1d4534382303bd9bfc64b8a1542618a` |
| Bytes in the listings | 138,569 |
| Code | 22,808 bytes |
| Data, all of it named | 115,761 bytes |
| Instructions | 11,793, commented 9,811: 83.2% |

Assembling the listings gives back **the whole tape, byte for byte**.

The names of routines, variables and data are written by hand, and so are some forty comments. The rest are written by a program of ours from those names. Routines that came from other Topo Soft games keep the name we gave them there. The listings are in Spanish.

## The pieces

| | |
|---|---|
| `cargador.asm`, `ranuras.asm` | read the tape and look for the RAM |
| `topo.asm` | the Topo Soft intro |
| `pantalla.asm` | the loading screen |
| `base.asm` | the menu, the music and the stage loader |
| `fase1.asm`, `fase2.asm`, `fase3.asm` | the three stages |

The three stages go **in the same place in memory**, on top of the menu. So as not to erase itself, the program that reads them first copies itself to the end of memory.

## A street and a sitting room

![the street](imagenes/calle.png)

![the sitting room](imagenes/salon.png)

The street is three screens made of 58 pieces.

## 237 rooms in 594 bytes

The plan of the cave is a table of 27 rows by 22 columns, one byte per room. Each room is eight big pieces; each big piece, four small ones; and there are only 70 small ones, which are also used upside down.

The cave runs at about **six turns a second** and the jungle at seven.

## The drawings of the jungle

Large figures are put together from several pieces, each in its place:

![the tyrannosaur falls](imagenes/tiranosaurio_cae.png)

![the pterodactyl](imagenes/pterodactilo.png)

![the stegosaur](imagenes/estegosaurio.png)

![the walkers](imagenes/caminantes.png)

From the cave:

![the spider](imagenes/arana.png)

![the serpent](imagenes/serpiente.png)

![the geyser](imagenes/geiser.png)

![the cloud](imagenes/nube.png)

| In `base.asm` | |
|---|---|
| `lee_la_fase` (0x1085) | loading a stage |

| In `fase1.asm` | |
|---|---|
| `aparece_poco_a_poco` (0x13A6) | fading in |
| `mueve_la_arena` (0x195F) | the hourglass, grain by grain |
| `baraja_las_piezas` (0x1FE9) | shuffling the pieces |
| `empuja_la_pieza` (0x21C6) | pushing a piece |

| In `fase2.asm` | |
|---|---|
| `monta_la_sala` (0x21D0) | putting a room together |
| `mueve_a_uno` (0x27FE) | moving an explorer |
| `le_toca_una_nube` (0x2EFC) | the cloud that blows out the lamp |
| `le_quita_energia` (0x2F59) | taking energy, and what the cheat switches off |
| `mueve_a_la_arana` (0x3045) | the spider |
| `mira_el_suelo` (0x3475) | standing, falling or burning |
| `mira_la_clave` (0xAE27) | checking the password |

| In `fase3.asm` | |
|---|---|
| `monta_el_fondo` (0x115E) | putting the landscape together |
| `pinta_una_figura` (0x1BF8) | painting a figure made of pieces |
| `mueve_al_estegosaurio` (0x256B) | the stegosaur's tail |
| `un_tiranosaurio` (0x2DA3) | a tyrannosaur |
| `mira_la_clave` (0xADEC) | checking the password |


## The other copies

- **The other tapes** (the big-box one and the one in the *Top by Topo 2* compilation): the same, block by block.
- **A .cas dump:** only the routine that reads the tape changes.
- **Three disks:** the game split into files. We have listed them, not compared their insides.
- **Edición Extendida** (2017, by fans): it changes part of the data of the stages and adds more. We have not disassembled it.

## Checked

- The solution of the puzzle, the 0 key and the hourglass.
- Every password, and who each one brings.
- The cheat, with a blow and with a fall.
- The spider, the cloud, drinking, the bottle, the way out and its password.
- The three arches, the three beaches, healing, the mud, the tail and the death of a tyrannosaur.
- One room in eight, dot by dot against what the game puts together.

**Not checked:** we have not tried it on a real MSX, or with a joystick. We have not crossed the whole cave or the whole jungle in one go: the scenes are reached by changing the memory. And nobody has listened to the music next to the original.

## Rebuilding it

Put your tape in the root as `viaje.tsx` and run `make`. With an MSX1 BIOS in the `MSX_BIOS` variable, `make imagenes`, `make gif`, `make sonidos` and `make test_juego` rebuild the rest.
