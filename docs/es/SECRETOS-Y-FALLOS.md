# Secretos y fallos

## El 0 cuelga el puzle

En el puzle del mapa, **la tecla 0 lo echa todo a perder**. El programa la mira en cada vuelta y, si está pulsada, salta a una dirección donde no hay nada (0x0040). De ahí resbala hasta la rutina que lee la cinta, y se queda escuchándola para siempre.

Parece una tecla de pruebas que se quedó puesta.

*Comprobado: hay que apagar y volver a cargar.*

## El azar sale siempre igual

Para mezclar el mapa, el juego saca los números sumando bytes de su propia memoria, siempre desde el mismo sitio. Como la memoria acaba de leerse de la cinta, **las sumas salen siempre iguales**, y el mapa también.

## Textos que no se ven

- **«ESTO ES UNA PRUEBA»**, en la fase 1.
- **«BIEN»** y **«MUY MAL»**, a medio borrar, también en la fase 1.
- **UN JUGADOR, DOS, TRES y CUATRO JUGADORES**, en el menú.
- **«PERFIL DE CARRERA»** y **«REBOBINA LA CINTA POR LA CARA B»**, en el menú. Son de otro juego; por lo que dicen, de uno de ciclismo.

## Una rutina apagada

En la cueva hay una rutina que **llenaba la botella de golpe** en cuanto Grauben tocaba el agua. Le cambiaron la primera instrucción por un «vuelve» (0x3440) y ya no hace nada. Ahora hay que agacharla y esperar.

## Cada fase, un programa

La fase 2 y la 3 no comparten casi nada: ni los dibujos, ni cómo se guarda a los exploradores. Hasta cambian de orden, porque en una el primero es Lidenbrock y en la otra, Axel.

En los créditos firman dos programadores, Carlos Arias y Rafayo Gómez. Las fases 1 y 2 se parecen por dentro a *Tuareg* y a *Black Beard*, que son de Arias. No dice quién hizo cada una.

## La presentación

![la presentación](../imagenes/presentacion.gif)
