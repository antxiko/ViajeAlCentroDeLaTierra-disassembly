# Secrets and bugs

## The 0 key hangs the puzzle

In the map puzzle, **the 0 key ruins everything**. The program looks at it on every turn and, if it is down, jumps to an address where there is nothing (0x0040). From there it slides into the routine that reads the tape, and listens to it for ever.

It looks like a test key somebody forgot to take out.

*Checked: you have to switch off and load again.*

## Chance always comes out the same

To shuffle the map, the game gets its numbers by adding up bytes of its own memory, always from the same place. As that memory has just been read from the tape, **the sums always come out the same**, and so does the map.

## Texts you never see

- **"ESTO ES UNA PRUEBA"** (this is a test), in stage 1.
- **"BIEN"** (good) and **"MUY MAL"** (very bad), half erased, in stage 1 too.
- **UN JUGADOR, DOS, TRES** and **CUATRO JUGADORES** (one to four players), in the menu.
- **"PERFIL DE CARRERA"** (race profile) and **"REBOBINA LA CINTA POR LA CARA B"** (rewind the tape on side B), in the menu. They belong to another game; from what they say, a cycling one.

## A routine switched off

There is a routine in the cave that **filled the bottle all at once** as soon as Grauben touched the water. Its first instruction was swapped for a "return" (0x3440) and it no longer does anything. Now you have to make her crouch and wait.

## Each stage, a program of its own

Stages 2 and 3 share almost nothing: not the drawings, nor the way the explorers are stored. Even their order changes: Lidenbrock comes first in one, and Axel in the other.

Two programmers sign the credits, Carlos Arias and Rafayo Gómez. Inside, stages 1 and 2 look like *Tuareg* and *Black Beard*, which are by Arias. It does not say who made each one.

## The intro

![the intro](imagenes/presentacion.gif)
