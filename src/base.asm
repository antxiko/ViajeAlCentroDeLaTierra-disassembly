; ==========================================================================
; VIAJE AL CENTRO DE LA TIERRA - MSX (Topo Soft) - el menu y la musica
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x01000


; ----------------------------------------------------------------------
; DATOS si_se_juega_con_la_palanca: -
;   0x1000..0x1001  (1 bytes)
DATA_si_se_juega_con_la_palanca:
	defb 000h	; 1000

; ----------------------------------------------------------------------
; DATOS fase_elegida: 0, 1 o 2
;   0x1001..0x1002  (1 bytes)
DATA_fase_elegida:
	defb 000h	; 1001

; ----------------------------------------------------------------------
; DATOS teclas_del_juego: Fila y bit de fuego, arriba, abajo, izquierda,
;   derecha y pausa; las leen las tres fases
;   0x1002..0x100e  (12 bytes)
DATA_teclas_del_juego:
	defb 0f8h,001h,0f4h,040h,0f2h,040h,0f4h,010h,0f4h,020h,0f3h,020h	; 1002  ...@.@... . 

; ----------------------------------------------------------------------
; DATOS relleno_100E: Queda libre entre las teclas y el programa
;   0x100e..0x1060  (82 bytes)
DATA_relleno_100E:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 100e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 101e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 102e  ................
	defb 0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 103e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 104e  ................
	defb 000h,000h	; 105e

; ======================================================================
; CODIGO 0x1060..0x10e1  (129 bytes)
; ======================================================================


empieza:		; -
	jp menu		;1060   ; titulo y creditos, y luego las opciones
pide_la_fase:		; Dice que pongas la cinta y se muda a 0xFF00 para leer encima de si mismo
	xor a			;1063   ; A a cero, para borra los puntos y pone el color A
	call pantalla_de_un_color		;1064   ; borra los puntos y pone el color A
	ld ix,010e1h		;1067   ; -
	call escribe_los_textos		;106b   ; columna, linea y texto, hasta un 0xFF
	call espera_a_que_sueltes		;106e   ; todas
	call espera_una_tecla		;1071   ; cualquiera
	call espera_a_que_sueltes		;1074   ; todas
	ld hl,lee_la_fase		;1077   ; la rutina: se ejecuta en 0xFF00
	ld de,0ff00h		;107a
	ld bc,0005ch		;107d   ; 92 bytes
	ldir		;1080   ; copia se ejecuta
	jp 0ff00h		;1082
lee_la_fase:		; Se ejecuta en 0xFF00: el numero, y dos o tres bloques en 0x1060
	ld ix,0fff0h		;1085   ; el numero de fase leido de la cinta
	ld de,00001h		;1089
	ld a,0ffh		;108c
	scf			;108e   ; acarreo: lee_la_fase dice que no
	call 00562h		;108f
	jr nc,lee_la_fase		;1092   ; no: se ejecuta en 0xFF00
	ld a,(0fff0h)		;1094   ; el numero de fase leido de la cinta
	cp 001h		;1097   ; el numero se escribe aqui desde 0x18BA: el largo del ultimo bloque, dentro del ld
	jr nz,lee_la_fase		;1099   ; no: se ejecuta en 0xFF00
	ld ix,empieza		;109b   ; la rutina: -
	push ix		;109f   ; guarda IX: hace falta para otra cosa
	ld de,04000h		;10a1
	ld a,0ffh		;10a4
	scf			;10a6   ; acarreo: lee_la_fase dice que no
	call 00562h		;10a7
	pop ix		;10aa   ; IX otra vez: de fase leido de la cinta
	jr nc,lee_la_fase		;10ac   ; no: se ejecuta en 0xFF00
	ld a,(0fff0h)		;10ae   ; el numero de fase leido de la cinta
	cp 001h		;10b1   ; el numero de fase leido de la cinta: 1?
	jr z,lee_la_fase_1		;10b3   ; si: adelante, a 0x10CA
	ld de,04000h		;10b5
	ld bc,04000h		;10b8   ; 16384: para sumarlo
	add ix,bc		;10bb   ; IX, 16384 mas: a lo que sigue
	ld a,0ffh		;10bd
	scf			;10bf   ; acarreo: lee_la_fase dice que no
	push ix		;10c0   ; guarda IX: hace falta para otra cosa
	call 00562h		;10c2
	pop ix		;10c5   ; IX otra vez, como en 0x10C0
	jp nc,lee_la_fase		;10c7   ; no: se ejecuta en 0xFF00
lee_la_fase_1:
	ld de,00000h		;10ca
	ld bc,04000h		;10cd   ; 16384: para sumarlo
	add ix,bc		;10d0   ; IX, 16384 mas: a lo que sigue
	ld a,0ffh		;10d2
	scf			;10d4   ; acarreo: lee_la_fase dice que no
	push ix		;10d5   ; guarda IX: hace falta para otra cosa
	call 00562h		;10d7
	pop ix		;10da   ; IX otra vez, como en 0x10D5
	jp c,empieza		;10dc   ; si: -
	jr lee_la_fase		;10df   ; se ejecuta en 0xFF00

; ----------------------------------------------------------------------
; DATOS textos_de_poner_la_cinta: -
;   0x10e1..0x111e  (61 bytes)
DATA_textos_de_poner_la_cinta:
	defb 004h,006h,004h,020h,020h,020h,020h,050h,049h,04eh,043h,048h,041h,020h,055h,04eh	; 10e1  ...    PINCHA UN
	defb 041h,020h,054h,045h,043h,04ch,0c1h,008h,008h,004h,020h,020h,020h,020h,020h,020h	; 10f1  A TECL....      
	defb 020h,0d9h,004h,00ah,044h,050h,04fh,04eh,020h,045h,04eh,020h,04dh,041h,052h,043h	; 1101   ...DPON EN MARC
	defb 048h,041h,020h,045h,04ch,020h,043h,041h,053h,045h,054h,0c5h,0ffh	; 1111  HA EL CASET..

; ======================================================================
; CODIGO 0x111e..0x116b  (77 bytes)
; ======================================================================


linea_siguiente_en_la_vram:		; Al acabar una casilla pasa a la de al lado
	inc l			;111e
	ld a,l			;111f
	and 03fh		;1120   ; A: solo los bits de 0x3F
	ret nz			;1122   ; sale de linea_siguiente_en_la_vram si no es cero
	ld a,l			;1123
	sub 040h		;1124   ; A - 0x40
	ld l,a			;1126
	ld a,h			;1127
	add a,008h		;1128   ; A + 8
	ld h,a			;112a
	ret			;112b   ; fin de linea_siguiente_en_la_vram
casilla_a_vram:		; De B y C a HL
	push af			;112c   ; guarda A y banderas: hace falta para otra cosa
	ld a,c			;112d
	and 0f8h		;112e   ; A: solo los bits de 0xF8
	ld l,a			;1130
	ld h,000h		;1131   ; H a cero, para multiplicar solo L
	add hl,hl			;1133   ; HL x 2, y quedan 2
	add hl,hl			;1134   ; HL x 2, y quedan 1
	add hl,hl			;1135   ; HL x 2, y ya esta
	ld a,b			;1136
	and 03fh		;1137   ; A: solo los bits de 0x3F
	or l			;1139
	ld l,a			;113a
	ld a,b			;113b
	and 0c0h		;113c   ; A: solo los bits de 0xC0
	rrca			;113e   ; A: gira a la derecha
	rrca			;113f   ; A: gira a la derecha
	rrca			;1140   ; A: gira a la derecha
	or h			;1141   ; A, junto con H a cero, para multiplicar solo L
	ld h,a			;1142
	pop af			;1143   ; A y banderas otra vez, como en 0x112C
	ret			;1144   ; fin de casilla_a_vram
ensenia_un_dibujo:		; E lineas de D casillas, de la memoria a la VRAM
	di			;1145   ; sin interrupciones mientras: de B y C a HL
	push hl			;1146   ; guarda HL, que saldra en DE
	call casilla_a_vram		;1147   ; de B y C a HL
	ld a,d			;114a
	ld c,e			;114b
	add a,a			;114c   ; las lineas, por dos
	add a,a			;114d   ; por cuatro
	add a,a			;114e   ; ocho rayas por linea de texto
	ld b,a			;114f
	pop de			;1150   ; DE, con lo que habia en HL
ensenia_un_dibujo_1:
	push bc			;1151   ; guarda BC mientras llama a un_byte_a_la_vram y linea_siguiente_en_la_vram
	push hl			;1152   ; guarda HL mientras llama a un_byte_a_la_vram
	ld b,000h		;1153
ensenia_un_dibujo_2:
	push bc			;1155   ; guarda BC mientras llama a un_byte_a_la_vram
	ld a,(de)			;1156   ; lee el byte que toca: -
	call un_byte_a_la_vram		;1157   ; -
	ld c,040h		;115a
	add hl,bc			;115c   ; HL + BC
	inc de			;115d   ; DE al byte siguiente, para la proxima
	pop bc			;115e   ; BC otra vez: al acabar una casilla pasa a la de al lado
	dec c			;115f
	jp nz,ensenia_un_dibujo_2		;1160   ; no: atras, a 0x1155: -
	pop hl			;1163   ; HL otra vez: al acabar una casilla pasa a la de al lado
	call linea_siguiente_en_la_vram		;1164   ; al acabar una casilla pasa a la de al lado
	pop bc			;1167   ; BC otra vez, como en 0x1151
	djnz ensenia_un_dibujo_1		;1168   ; repite desde 0x1151, B vueltas
	ret			;116a   ; fin de ensenia_un_dibujo

; ----------------------------------------------------------------------
; DATOS trozo_116B: Un trozo de programa que nadie ejecuta
;   0x116b..0x11b9  (78 bytes)
DATA_trozo_116B:
	defb 0cdh,02ch,011h,0ebh,0ddh,07eh,000h,0ddh,023h,0feh,0ffh,0c8h,0d5h,06fh,026h,000h	; 116b  .,...~..#....o&.
	defb 001h,072h,013h,0d6h,010h,06fh,029h,029h,029h,029h,025h,025h,009h,006h,008h,07eh	; 117b  .r...o))))%%...~
	defb 012h,014h,023h,07eh,012h,014h,023h,07ah,0e6h,006h,0c2h,0a2h,011h,07bh,0c6h,020h	; 118b  ..#~..#z.....{. 
	defb 05fh,038h,004h,07ah,0d6h,008h,057h,010h,0e6h,0d1h,01ch,018h,0c7h,03ah,000h,010h	; 119b  _8.z..W......:..
	defb 0a7h,028h,003h,0c3h,0e5h,011h,0ddh,021h,002h,010h,01eh,000h,006h,005h	; 11ab  .(.....!......

; ======================================================================
; CODIGO 0x11b9..0x11e5  (44 bytes)
; ======================================================================


una_del_mando:		; De cinco
	call mira_una_tecla		;11b9   ; Z si esta pulsada
	jr nz,una_del_mando_1		;11bc   ; no: adelante, a 0x11C4
	scf			;11be   ; acarreo: una_del_mando dice que no
	rl e		;11bf   ; E: a la izquierda, con el acarreo
	jp una_del_mando_2		;11c1   ; adelante, a 0x11C7: la tecla de pausa
una_del_mando_1:
	and a			;11c4   ; mira si A es cero
	rl e		;11c5   ; E: a la izquierda, con el acarreo
una_del_mando_2:
	inc ix		;11c7   ; IX al byte siguiente: la tecla de pausa
	inc ix		;11c9   ; IX al byte siguiente: la tecla de pausa
	djnz una_del_mando		;11cb   ; repite desde 0x11B9, B vueltas: Z si esta pulsada
	ld ix,0100ch		;11cd   ; la tecla de pausa
	call mira_una_tecla		;11d1   ; Z si esta pulsada
	jr nz,una_del_mando_3		;11d4   ; no: adelante, a 0x11D8
	set 5,e		;11d6   ; pone el bit 5 de E
una_del_mando_3:
	ld a,e			;11d8
	ret			;11d9   ; fin de una_del_mando
mira_una_tecla:		; Z si esta pulsada
	ld a,(ix+000h)		;11da   ; la fila de la tecla
	out (0aah),a		;11dd   ; que fila del teclado
	in a,(0a9h)		;11df   ; la fila del teclado
	and (ix+001h)		;11e1   ; el bit de la tecla
	ret			;11e4   ; fin de mira_una_tecla

; ----------------------------------------------------------------------
; DATOS trozo_11E5: Un trozo de programa que nadie ejecuta
;   0x11e5..0x1212  (45 bytes)
DATA_trozo_11E5:
	defb 03eh,007h,0d3h,0a0h,0dbh,0a2h,0f6h,0c0h,0f5h,03eh,007h,0d3h,0a0h,0f1h,000h,01eh	; 11e5  >........>......
	defb 000h,01fh,038h,002h,0cbh,0dbh,01fh,038h,002h,0cbh,0d3h,01fh,038h,002h,0cbh,0cbh	; 11f5  ..8....8....8...
	defb 01fh,038h,002h,0cbh,0c3h,01fh,038h,002h,0cbh,0e3h,07bh,018h,0bbh	; 1205  .8....8...{..

; ======================================================================
; CODIGO 0x1212..0x121e  (12 bytes)
; ======================================================================


espera_una_tecla:		; Cualquiera
	call hay_tecla		;1212   ; mira las nueve filas
	jr z,espera_una_tecla		;1215   ; si: cualquiera
	ret			;1217   ; fin de espera_una_tecla
espera_a_que_sueltes:		; Todas
	call hay_tecla		;1218   ; mira las nueve filas
	jr nz,espera_a_que_sueltes		;121b   ; no: todas
	ret			;121d   ; fin de espera_a_que_sueltes

; ----------------------------------------------------------------------
; DATOS trozo_121E: Un trozo de programa que nadie ejecuta
;   0x121e..0x122d  (15 bytes)
DATA_trozo_121E:
	defb 0c5h,04fh,0f3h,0dbh,0aah,0e6h,0f0h,081h,0d3h,0aah,0dbh,0a9h,0fbh,0c1h,0c9h	; 121e  .O.............

; ======================================================================
; CODIGO 0x122d..0x1242  (21 bytes)
; ======================================================================


hay_tecla:		; Mira las nueve filas; Z si no hay ninguna
	ld c,000h		;122d
hay_tecla_1:
	in a,(0aah)		;122f   ; que fila del teclado
	and 0f0h		;1231   ; A: solo los bits de 0xF0
	add a,c			;1233
	out (0aah),a		;1234   ; que fila del teclado
	in a,(0a9h)		;1236   ; la fila del teclado
	cp 0ffh		;1238   ; es 0xFF? (la fila del teclado)
	ret nz			;123a   ; sale de hay_tecla si no es igual (la fila del teclado)
	inc c			;123b
	ld a,009h		;123c
	cp c			;123e
	ret z			;123f   ; sale de hay_tecla si es igual
	jr hay_tecla_1		;1240   ; atras, a 0x122F: que fila del teclado

; ----------------------------------------------------------------------
; DATOS letras: De la A a la Z, y las cifras, ocho bytes cada una
;   0x1242..0x1372  (304 bytes)
DATA_letras:
	defb 000h,01eh,03eh,024h,06eh,07eh,0e6h,0ceh,000h,07ch,076h,036h,03ch,066h,06eh,0fch	; 1242  ..>$n~...|v6<fn.
	defb 000h,03ch,076h,0e0h,0e0h,0e0h,0ech,078h,000h,07ch,076h,036h,036h,066h,06eh,0fch	; 1252  .<v....x.|v66fn.
	defb 000h,07eh,076h,030h,03ch,060h,06eh,0feh,000h,07eh,076h,030h,03ch,060h,060h,0f0h	; 1262  .~v0<`n..~v0<``.
	defb 000h,03ch,076h,0e0h,0eeh,0e6h,0ech,07ch,000h,076h,076h,024h,07ch,064h,06eh,0eeh	; 1272  .<v....|.vv$|dn.
	defb 000h,03ch,038h,018h,018h,030h,030h,078h,000h,01eh,01ch,00ch,00ch,06ch,078h,038h	; 1282  .<8..00x.....lx8
	defb 000h,076h,076h,02ch,078h,07ch,06eh,0e6h,000h,078h,070h,030h,030h,060h,066h,0feh	; 1292  .vv,x|n..xp00`f.
	defb 000h,063h,077h,03eh,03eh,06ah,062h,0e7h,000h,076h,074h,03ch,03ch,06ch,064h,0eeh	; 12a2  .cw>>jb..vt<<ld.
	defb 000h,03ch,076h,0e6h,0e6h,0eeh,0ech,078h,000h,07ch,076h,036h,03ch,060h,060h,0e0h	; 12b2  .<v....x.|v6<``.
	defb 000h,03ch,076h,0e6h,0c6h,0d6h,0ech,07ah,000h,07ch,076h,036h,03ch,06ch,066h,0e6h	; 12c2  .<v....z.|v6<lf.
	defb 000h,03ch,076h,0e0h,07ch,00eh,0ech,078h,000h,07eh,05ah,018h,018h,030h,030h,078h	; 12d2  .<v.|..x.~Z..00x
	defb 000h,066h,066h,066h,0ceh,0cch,0fch,070h,000h,066h,066h,0e6h,0eeh,0ech,078h,030h	; 12e2  .fff...p.ff...x0
	defb 000h,066h,066h,0e6h,0c6h,0d6h,0feh,06ch,000h,076h,076h,03ch,018h,03ch,06eh,0e6h	; 12f2  .ff....l.vv<.<n.
	defb 000h,076h,076h,03ch,018h,038h,030h,078h,000h,07eh,04eh,01ch,018h,038h,072h,07eh	; 1302  .vv<.80x.~N..8r~
	defb 000h,000h,000h,000h,000h,00ch,01ch,018h,000h,03ch,076h,0eeh,0f6h,0eeh,0ech,078h	; 1312  .........<v....x
	defb 000h,018h,038h,078h,018h,030h,030h,078h,000h,03ch,07eh,06eh,01ch,038h,072h,07eh	; 1322  ..8x.00x.<~n.8r~
	defb 000h,03ch,06eh,006h,01ch,006h,06eh,03ch,000h,01ch,03ch,06ch,05eh,07eh,018h,03ch	; 1332  .<n...n<..<l^~.<
	defb 000h,07ch,066h,060h,07ch,00eh,0ech,078h,000h,03ch,076h,0e0h,0fch,0ceh,0ech,078h	; 1342  .|f`|..x.<v....x
	defb 000h,07eh,06eh,00ch,01ch,038h,030h,078h,000h,03ch,076h,066h,0fch,0ceh,0ech,078h	; 1352  .~n..80x.<vf...x
	defb 000h,03ch,076h,0e6h,07eh,00eh,0ech,078h,000h,000h,000h,000h,000h,000h,000h,000h	; 1362  .<v.~..x........

; ----------------------------------------------------------------------
; DATOS resto_1372: Nadie lo lee
;   0x1372..0x1422  (176 bytes)
DATA_resto_1372:
	defb 000h,07ch,0bah,0c6h,0c6h,0c6h,0c6h,082h,000h,082h,0c6h,0c6h,0c6h,0c6h,0bah,07ch	; 1372  .|.............|
	defb 000h,000h,010h,030h,030h,030h,030h,010h,000h,010h,030h,030h,030h,030h,010h,000h	; 1382  ...0000...0000..
	defb 000h,07ch,03ah,006h,006h,006h,006h,03ah,07ch,0b8h,0c0h,0c0h,0c0h,0c0h,0b8h,07ch	; 1392  .|:....:|......|
	defb 000h,07ch,03ah,006h,006h,006h,006h,03ah,07ch,03ah,006h,006h,006h,006h,03ah,07ch	; 13a2  .|:....:|:....:|
	defb 000h,000h,082h,0c6h,0c6h,0c6h,0c6h,0bah,07ch,03ah,006h,006h,006h,006h,002h,000h	; 13b2  ........|:......
	defb 000h,07ch,0b8h,0c0h,0c0h,0c0h,0c0h,0b8h,07ch,03ah,006h,006h,006h,006h,03ah,07ch	; 13c2  .|......|:....:|
	defb 000h,07ch,0b8h,0c0h,0c0h,0c0h,0c0h,0b8h,07ch,0bah,0c6h,0c6h,0c6h,0c6h,0bah,07ch	; 13d2  .|......|......|
	defb 000h,07ch,03ah,006h,006h,006h,006h,002h,000h,002h,006h,006h,006h,006h,002h,000h	; 13e2  .|:.............
	defb 000h,07ch,0bah,0c6h,0c6h,0c6h,0c6h,0bah,07ch,0bah,0c6h,0c6h,0c6h,0c6h,0bah,07ch	; 13f2  .|......|......|
	defb 000h,07ch,0bah,0c6h,0c6h,0c6h,0c6h,0bah,07ch,03ah,006h,006h,006h,006h,03ah,07ch	; 1402  .|......|:....:|
	defb 000h,000h,000h,000h,018h,018h,000h,000h,000h,000h,018h,018h,000h,000h,000h,000h	; 1412  ................

; ======================================================================
; CODIGO 0x1422..0x144b  (41 bytes)
; ======================================================================


pantalla_de_un_color:		; Borra los puntos y pone el color A
	call color_del_msx		;1422   ; con la tabla de 0x1700
	ld hl,02000h		;1425
	ld bc,01800h		;1428
	call llena_la_vram		;142b   ; BC bytes de A, desde HL
	ld hl,00000h		;142e
	ld a,h			;1431
	ld bc,01800h		;1432
	call llena_la_vram		;1435   ; BC bytes de A, desde HL
	ret			;1438   ; fin de pantalla_de_un_color
borra_los_letreros:		; La mitad de abajo
	ld ix,0144bh		;1439   ; para borrar
	call escribe_los_textos		;143d   ; columna, linea y texto, hasta un 0xFF
	ld hl,01000h		;1440   ; si se juega con la palanca
	ld bc,00800h		;1443
	ld a,000h		;1446
	jp llena_la_vram		;1448   ; BC bytes de A, desde HL

; ----------------------------------------------------------------------
; DATOS letreros_en_blanco: Para borrar
;   0x144b..0x1554  (265 bytes)
DATA_letreros_en_blanco:
	defb 000h,00ch,000h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 144b  ...             
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 145b                  
	defb 020h,020h,0a0h,000h,00dh,000h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 146b    ....          
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 147b                  
	defb 020h,020h,020h,020h,020h,0a0h,000h,00eh,000h,020h,020h,020h,020h,020h,020h,020h	; 148b       ....       
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 149b                  
	defb 020h,020h,020h,020h,020h,020h,020h,020h,0a0h,000h,00fh,000h,020h,020h,020h,020h	; 14ab          ....    
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 14bb                  
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,0a0h,0ffh,001h,000h,003h	; 14cb             .....
	defb 0c5h,0afh,008h,03ch,028h,03fh,008h,0cdh,043h,015h,0e6h,01fh,0feh,017h,038h,002h	; 14db  ...<(?..C.....8.
	defb 0d6h,008h,047h,087h,087h,087h,087h,06fh,026h,000h,029h,0ebh,0cdh,043h,015h,0e6h	; 14eb  ..G....o&.)..C..
	defb 01fh,0feh,013h,038h,002h,0d6h,00ch,0c6h,000h,04fh,0ebh,059h,016h,000h,019h,011h	; 14fb  ...8.....O.Y....
	defb 000h,058h,019h,07eh,0feh,000h,028h,0cah,0ddh,021h,03eh,015h,0ddh,071h,000h,0ddh	; 150b  .X.~..(..!>..q..
	defb 070h,001h,0cdh,0b7h,015h,0c1h,00bh,078h,0b1h,020h,0b5h,021h,000h,058h,03eh,018h	; 151b  p......x. .!.X>.
	defb 054h,05dh,013h,001h,01fh,000h,036h,000h,0edh,0b0h,001h,001h,000h,009h,03dh,0c2h	; 152b  T]....6.......=.
	defb 02bh,015h,0c9h,008h,006h,000h,0a0h,0ffh,0e5h,02ah,052h,015h,0edh,05fh,00fh,08dh	; 153b  +........*R.._..
	defb 0aeh,06fh,022h,052h,015h,0e1h,0c9h,000h,000h	; 154b  .o"R.....

; ======================================================================
; CODIGO 0x1554..0x1620  (204 bytes)
; ======================================================================


una_letra:		; Sus ocho puntos y su color
	push hl			;1554   ; guarda HL, que saldra en DE
	ld de,0103ah		;1555
	cp 041h		;1558   ; 0x41?
	jr nc,una_letra_1		;155a   ; no: adelante, a 0x1566
	ld de,0126ah		;155c
	cp 020h		;155f   ; 0x20?
	jr z,una_letra_1		;1561   ; si: adelante, a 0x1566
	ld de,0119ah		;1563   ; 4506: para sumarlo
una_letra_1:
	ld l,a			;1566
	ld h,000h		;1567   ; H a cero, para multiplicar solo L
	add hl,hl			;1569   ; HL x 2, y quedan 2
	add hl,hl			;156a   ; HL x 2, y quedan 1
	add hl,hl			;156b   ; HL x 2, y ya esta
	add hl,de			;156c   ; HL + 4506: para sumarlo
	pop de			;156d   ; DE, con lo que habia en HL
	push de			;156e   ; guarda DE, que saldra en HL
	ld bc,00008h		;156f
	call a_la_vram		;1572   ; BC bytes de DE en HL
	exx			;1575   ; cambia al otro juego de registros
	push bc			;1576   ; guarda BC: hace falta para otra cosa
	exx			;1577   ; vuelve a los de antes
	pop bc			;1578   ; BC otra vez, como en 0x1576
	pop hl			;1579   ; HL, con lo que habia en DE
	ld a,h			;157a
	add a,020h		;157b   ; A + 0x20
	ld h,a			;157d
	ld a,c			;157e
	call color_del_msx		;157f   ; con la tabla de 0x1700
	ld bc,00008h		;1582
	call llena_la_vram		;1585   ; BC bytes de A, desde HL
	ret			;1588   ; fin de una_letra
escribe_un_texto:		; El color, y letras hasta la que lleva el bit 7
	call casilla_a_vram		;1589   ; de B y C a HL
	ld a,(de)			;158c   ; lee el byte que toca
	exx			;158d   ; cambia al otro juego de registros
	ld c,a			;158e
	exx			;158f   ; vuelve a los de antes
	inc de			;1590   ; DE al byte siguiente, que es el que toca
escribe_un_texto_1:
	ld a,(de)			;1591   ; lee el byte que toca
	res 7,a		;1592   ; quita el bit 7 de A
	push hl			;1594   ; guarda HL mientras llama a una_letra
	push de			;1595   ; guarda DE mientras llama a una_letra
	call una_letra		;1596   ; sus ocho puntos y su color
	pop de			;1599   ; DE otra vez, como en 0x1595
	pop hl			;159a   ; HL otra vez, como en 0x1594
	ld bc,00040h		;159b   ; 64: para sumarlo
	ld a,h			;159e
	or 007h		;159f   ; A, con los bits de 7 puestos
	add hl,bc			;15a1   ; HL + 64: para sumarlo
	cp h			;15a2   ; A, contra 64: para sumarlo, byte alto
	jr nc,escribe_un_texto_2		;15a3   ; no: adelante, a 0x15B0
	res 6,l		;15a5   ; quita el bit 6 de 64: para sumarlo, byte bajo
	res 7,l		;15a7   ; quita el bit 7 de 64: para sumarlo, byte bajo
	and 018h		;15a9   ; A: solo los bits de 0x18
	ld h,a			;15ab
	ld a,008h		;15ac
	add a,l			;15ae
	ld l,a			;15af
escribe_un_texto_2:
	ld a,(de)			;15b0   ; lee el byte que toca
	inc de			;15b1   ; DE al byte siguiente, para la proxima
	bit 7,a		;15b2   ; bit 7 de A?
	jr z,escribe_un_texto_1		;15b4   ; no: atras, a 0x1591: sus ocho puntos y su color
	ret			;15b6   ; fin de escribe_un_texto
escribe_los_textos:		; Columna, linea y texto, hasta un 0xFF
	ld a,(ix+000h)		;15b7   ; la columna del texto
	cp 0ffh		;15ba   ; es 0xFF? (la columna del texto)
	ret z			;15bc   ; sale de escribe_los_textos si es igual (la columna del texto)
	add a,a			;15bd   ; x 8: la columna del texto
	add a,a			;15be   ; x 8: la columna del texto
	add a,a			;15bf   ; x 8: la columna del texto
	ld c,a			;15c0   ; la columna del texto + la + + la columna del, a C
	ld a,(ix+001h)		;15c1   ; su linea
	add a,a			;15c4   ; x 8: su linea
	add a,a			;15c5   ; x 8: su linea
	add a,a			;15c6   ; x 8: su linea
	ld b,a			;15c7   ; su linea + su linea + su + su linea + su linea +, a B
	push ix		;15c8   ; IX pasa a DE
	pop de			;15ca   ; y ya esta en DE
	inc de			;15cb   ; DE al byte siguiente, para la proxima
	inc de			;15cc   ; DE al byte siguiente, para la proxima
	call escribe_un_texto		;15cd   ; el color, y letras hasta la que lleva el bit 7
	push de			;15d0   ; DE pasa a IX
	pop ix		;15d1   ; y ya esta en IX
	jr escribe_los_textos		;15d3   ; columna, linea y texto, hasta un 0xFF
colores_de_un_dibujo:		; Los del Spectrum, pasados a los del MSX
	push bc			;15d5   ; guarda BC mientras llama a color_del_msx y llena_la_vram
	push de			;15d6   ; guarda DE mientras llama a color_del_msx y llena_la_vram
colores_de_un_dibujo_1:
	push bc			;15d7   ; guarda BC mientras llama a color_del_msx y llena_la_vram
	ld a,(hl)			;15d8   ; lee el byte que toca: con la tabla
	call color_del_msx		;15d9   ; con la tabla de 0x1700
	ex de,hl			;15dc   ; HL pasa a DE: con la tabla
	ld bc,00008h		;15dd
	call llena_la_vram		;15e0   ; BC bytes de A, desde HL
	ld bc,00040h		;15e3   ; 64: para sumarlo
	add hl,bc			;15e6   ; HL + 64: para sumarlo
	ex de,hl			;15e7   ; HL pasa a DE, y al reves
	inc hl			;15e8   ; HL al byte siguiente, para la proxima
	pop bc			;15e9   ; BC otra vez, como en 0x15D7
	dec c			;15ea
	jp nz,colores_de_un_dibujo_1		;15eb   ; no: atras, a 0x15D7: con la tabla
	pop de			;15ee   ; DE otra vez: al acabar una casilla pasa a la de al lado
	ld bc,00007h		;15ef   ; 7: para sumarlo
	ex de,hl			;15f2   ; HL pasa a DE, y al reves
	add hl,bc			;15f3   ; HL + 7: para sumarlo
	call linea_siguiente_en_la_vram		;15f4   ; al acabar una casilla pasa a la de al lado
	ex de,hl			;15f7   ; HL pasa a DE: al acabar una casilla pasa a la de al lado
	pop bc			;15f8   ; BC otra vez, como en 0x15D5
	djnz colores_de_un_dibujo		;15f9   ; repite desde 0x15D5, B vueltas: con la tabla
	ret			;15fb   ; fin de colores_de_un_dibujo
prepara_la_pantalla:		; Registros, puntos, colores y casillas
	call pon_los_registros		;15fc   ; los ocho del VDP
	call borra_los_puntos		;15ff   ; A cero
	call casillas_en_orden		;1602   ; por columnas dentro de cada tercio
	ld b,0f1h		;1605
	call llena_los_colores		;1607   ; con el valor B
	jp enciende_la_pantalla		;160a   ; registro 1
pon_los_registros:		; Los ocho del VDP
	ld c,099h		;160d
	ld hl,01620h		;160f   ; del 7 al 0
	ld b,008h		;1612
pon_los_registros_1:
	outi		;1614
	ld a,b			;1616
	or 080h		;1617   ; A, con los bits de 0x80 puestos
	out (c),a		;1619
	and 07fh		;161b   ; A: solo los bits de 0x7F
	jr nz,pon_los_registros_1		;161d   ; no: atras, a 0x1614
	ret			;161f   ; fin de pon_los_registros

; ----------------------------------------------------------------------
; DATOS valores_del_vdp: Del 7 al 0
;   0x1620..0x1628  (8 bytes)
DATA_valores_del_vdp:
	defb 001h,007h,036h,003h,0ffh,006h,080h,002h	; 1620  ..6.....

; ======================================================================
; CODIGO 0x1628..0x1695  (109 bytes)
; ======================================================================


borra_los_puntos:		; A cero
	ld hl,00000h		;1628
	ld de,04000h		;162b
	ld b,000h		;162e   ; 0 vueltas
	jr llena_los_colores_1		;1630   ; adelante, a 0x1638: HL, la direccion de la VRAM
llena_los_colores:		; Con el valor B
	ld hl,02000h		;1632
	ld de,01800h		;1635
llena_los_colores_1:
	call apunta_para_escribir		;1638   ; HL, la direccion de la VRAM
	ld c,098h		;163b
llena_los_colores_2:
	out (c),b		;163d
	dec de			;163f   ; DE, una vuelta menos
	ld a,d			;1640   ; queda algo en DE?
	or e			;1641   ; cero si los dos bytes de DE lo son
	jr nz,llena_los_colores_2		;1642   ; no: atras, a 0x163D
	ret			;1644   ; fin de llena_los_colores
casillas_en_orden:		; Por columnas dentro de cada tercio
	ld hl,01800h		;1645
	call apunta_para_escribir		;1648   ; HL, la direccion de la VRAM
	ld a,098h		;164b
	ld b,003h		;164d   ; 3 vueltas
casillas_en_orden_1:
	xor a			;164f   ; A a cero, y sin acarreo
casillas_en_orden_2:
	out (c),a		;1650
	add a,008h		;1652   ; A + 8
	jr nc,casillas_en_orden_2		;1654   ; no: atras, a 0x1650
	inc a			;1656
	cp 008h		;1657   ; 8?
	jr nz,casillas_en_orden_2		;1659   ; no: atras, a 0x1650
	djnz casillas_en_orden_1		;165b   ; repite desde 0x164F, 3 vueltas
	ret			;165d   ; fin de casillas_en_orden
enciende_la_pantalla:		; Registro 1
	ld c,099h		;165e
	ld b,0e2h		;1660
	out (c),b		;1662
	ld b,081h		;1664
	out (c),b		;1666
	ret			;1668   ; fin de enciende_la_pantalla
llena_la_vram:		; BC bytes de A, desde HL
	di			;1669   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex af,af'			;166a   ; guarda A en el otro juego: HL, la direccion de la VRAM
	call apunta_para_escribir		;166b   ; HL, la direccion de la VRAM
llena_la_vram_1:
	ex af,af'			;166e   ; recupera el A guardado: a la VRAM
	out (098h),a		;166f   ; a la VRAM
	ex af,af'			;1671   ; guarda A en el otro juego
	dec bc			;1672   ; BC, una vuelta menos
	ld a,b			;1673   ; queda algo en BC?
	or c			;1674   ; cero si los dos bytes de BC lo son
	jr nz,llena_la_vram_1		;1675   ; no: atras, a 0x166E: a la VRAM
	ei			;1677   ; vuelven las interrupciones, y con ellas la musica
	ret			;1678   ; fin de llena_la_vram
un_byte_a_la_vram:		; -
	di			;1679   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex af,af'			;167a   ; guarda A en el otro juego: HL, la direccion de la VRAM
	call apunta_para_escribir		;167b   ; HL, la direccion de la VRAM
	ex af,af'			;167e   ; recupera el A guardado: a la VRAM
	out (098h),a		;167f   ; a la VRAM
	ei			;1681   ; vuelven las interrupciones, y con ellas la musica
	ret			;1682   ; fin de un_byte_a_la_vram
a_la_vram:		; BC bytes de DE en HL
	di			;1683   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex de,hl			;1684   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;1685   ; HL, la direccion de la VRAM
	ex de,hl			;1688   ; HL pasa a DE: HL, la direccion de la VRAM
sigue_subiendo:		; -
	ld a,(hl)			;1689   ; lee el byte que toca: a la VRAM
	out (098h),a		;168a   ; a la VRAM
	inc hl			;168c   ; HL al byte siguiente, para la proxima
	dec bc			;168d   ; BC, una vuelta menos
	ld a,b			;168e   ; queda algo en BC?
	or c			;168f   ; cero si los dos bytes de BC lo son
	jp nz,sigue_subiendo		;1690   ; no: -
	ei			;1693   ; vuelven las interrupciones, y con ellas la musica
	ret			;1694   ; fin de sigue_subiendo

; ----------------------------------------------------------------------
; DATOS trozo_1695: Un trozo de programa que nadie ejecuta
;   0x1695..0x16a6  (17 bytes)
DATA_trozo_1695:
	defb 0f3h,0ebh,0cdh,0a6h,016h,0ebh,07eh,0d3h,098h,023h,00bh,078h,0b1h,0c2h,09bh,016h	; 1695  ......~..#.x....
	defb 0c9h	; 16a5

; ======================================================================
; CODIGO 0x16a6..0x16b3  (13 bytes)
; ======================================================================


apunta_para_escribir:		; HL, la direccion de la VRAM
	ld a,l			;16a6
	out (099h),a		;16a7   ; al VDP
	ld a,h			;16a9
	and 03fh		;16aa   ; solo 14 bits de direccion
	or 040h		;16ac   ; bit 6: es para escribir
	out (099h),a		;16ae   ; al VDP
	ex (sp),hl			;16b0   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;16b1   ; tiempo muerto: el VDP no va mas deprisa
	ret			;16b2   ; fin de apunta_para_escribir

; ----------------------------------------------------------------------
; DATOS trozo_16B3: Un trozo de programa que nadie ejecuta
;   0x16b3..0x16c0  (13 bytes)
DATA_trozo_16B3:
	defb 07bh,0d3h,099h,07ah,0e6h,03fh,0f6h,040h,0d3h,099h,0e3h,0e3h,0c9h	; 16b3  {..z.?.@.....

; ======================================================================
; CODIGO 0x16c0..0x16c9  (9 bytes)
; ======================================================================


color_del_msx:		; Con la tabla de 0x1700
	push hl			;16c0   ; guarda HL: hace falta para otra cosa (el byte de color del MSX para cada uno)
	ld hl,01700h		;16c1   ; el byte de color del MSX para cada uno de los 128
	add a,l			;16c4   ; A + el byte de color del MSX para cada uno
	ld l,a			;16c5
	ld a,(hl)			;16c6   ; lee el byte que toca
	pop hl			;16c7   ; HL otra vez, como en 0x16C0
	ret			;16c8   ; fin de color_del_msx

; ----------------------------------------------------------------------
; DATOS relleno_16C9: Relleno entre rutinas
;   0x16c9..0x1700  (55 bytes)
DATA_relleno_16C9:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 16c9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 16d9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 16e9  ................
	defb 000h,000h,000h,000h,000h,000h,000h	; 16f9

; ----------------------------------------------------------------------
; DATOS colores_del_spectrum: El byte de color del MSX para cada uno de los
;   128
;   0x1700..0x1780  (128 bytes)
DATA_colores_del_spectrum:
	defb 011h,041h,061h,091h,0c1h,071h,081h,0f1h,014h,044h,064h,094h,0c4h,074h,084h,0f4h	; 1700  .Aa..q...Dd..t..
	defb 016h,046h,066h,096h,0c6h,076h,086h,0f6h,019h,049h,069h,099h,0c9h,079h,089h,0f9h	; 1710  .Ff..v...Ii..y..
	defb 01ch,04ch,06ch,09ch,0cch,07ch,08ch,0fch,017h,047h,067h,097h,0c7h,077h,087h,0f7h	; 1720  .Ll..|...Gg..w..
	defb 018h,048h,068h,098h,0c8h,078h,088h,0f8h,01fh,04fh,06fh,09fh,0cfh,07fh,08fh,0ffh	; 1730  .Hh..x...Oo.....
	defb 011h,051h,081h,091h,021h,071h,091h,0f1h,015h,055h,085h,095h,025h,075h,095h,0f5h	; 1740  .Q..!q...U..%u..
	defb 018h,058h,088h,098h,028h,078h,098h,0f8h,019h,059h,089h,099h,029h,079h,099h,0f9h	; 1750  .X..(x...Y..)y..
	defb 012h,052h,082h,092h,022h,072h,092h,0f2h,017h,057h,087h,097h,027h,077h,097h,0f7h	; 1760  .R.."r...W..'w..
	defb 019h,059h,089h,099h,029h,079h,099h,0f9h,01fh,05fh,08fh,09fh,02fh,07fh,09fh,0ffh	; 1770  .Y..)y..._../...

; ======================================================================
; CODIGO 0x1780..0x17c5  (69 bytes)
; ======================================================================


pon_la_interrupcion:		; Un jp a la nuestra en 0x0038
	ld a,0c3h		;1780
	ld hl,interrupcion_del_menu		;1782   ; la rutina: la musica, 50 veces por segundo
	ld (00038h),a		;1785
	ld (00039h),hl		;1788
	im 1		;178b
	call calla_las_tres_voces		;178d   ; las tres, a una partitura vacia
	ei			;1790   ; vuelven las interrupciones, y con ellas la musica
	ret			;1791   ; fin de pon_la_interrupcion
interrupcion_del_menu:		; La musica, 50 veces por segundo
	di			;1792   ; sin interrupciones mientras: al VDP
	push af			;1793   ; guarda A y banderas mientras llama a toca_la_musica
	in a,(099h)		;1794   ; al VDP
	and a			;1796   ; es cero? (al VDP)
	jp p,interrupcion_del_menu_1		;1797   ; no era la del chip de video
	push hl			;179a   ; guarda HL mientras llama a toca_la_musica
	push de			;179b   ; guarda DE mientras llama a toca_la_musica
	push bc			;179c   ; guarda BC mientras llama a toca_la_musica
	exx			;179d   ; cambia al otro juego de registros
	ex af,af'			;179e   ; guarda A en el otro juego
	push af			;179f   ; guarda A y banderas mientras llama a toca_la_musica
	push hl			;17a0   ; guarda HL mientras llama a toca_la_musica
	push de			;17a1   ; guarda DE mientras llama a toca_la_musica
	push bc			;17a2   ; guarda BC mientras llama a toca_la_musica
	push ix		;17a3   ; guarda IX mientras llama a toca_la_musica
	push iy		;17a5   ; guarda IY mientras llama a toca_la_musica
	call toca_la_musica		;17a7   ; las tres voces, la envolvente del ruido y al PSG
	pop iy		;17aa   ; IY otra vez, como en 0x17A5
	pop ix		;17ac   ; IX otra vez, como en 0x17A3
	pop bc			;17ae   ; BC otra vez, como en 0x17A2
	pop de			;17af   ; DE otra vez, como en 0x17A1
	pop hl			;17b0   ; HL otra vez, como en 0x17A0
	pop af			;17b1   ; A y banderas otra vez, como en 0x179F
	ex af,af'			;17b2   ; recupera el A guardado
	exx			;17b3   ; vuelve a los de antes: al VDP
	pop bc			;17b4   ; BC otra vez: al VDP
	pop de			;17b5   ; DE otra vez: al VDP
	pop hl			;17b6   ; HL otra vez: al VDP
	in a,(099h)		;17b7   ; al VDP
	ld a,(017c5h)		;17b9   ; el registro 1 que se quiere
	out (099h),a		;17bc   ; al VDP
	ld a,081h		;17be
	out (099h),a		;17c0   ; al VDP
interrupcion_del_menu_1:
	pop af			;17c2   ; A y banderas otra vez, como en 0x1793
	ei			;17c3   ; vuelven las interrupciones, y con ellas la musica
	ret			;17c4   ; fin de interrupcion_del_menu

; ----------------------------------------------------------------------
; DATOS registro_1: -
;   0x17c5..0x17c6  (1 bytes)
DATA_registro_1:
	defb 0e2h	; 17c5

; ----------------------------------------------------------------------
; DATOS suelto_17C6: 7 bytes que nadie usa
;   0x17c6..0x17cd  (7 bytes)
DATA_suelto_17C6:
	defb 0d3h,099h,03eh,087h,0d3h,099h,0c9h	; 17c6

; ======================================================================
; CODIGO 0x17cd..0x1863  (150 bytes)
; ======================================================================


menu:		; Titulo y creditos, y luego las opciones
	di			;17cd   ; sin interrupciones mientras: A 0x0562, donde nadie lo pisa
	ld sp,00fffh		;17ce
	call muda_el_lector_de_cinta		;17d1   ; A 0x0562, donde nadie lo pisa
	call pon_la_interrupcion		;17d4   ; un jp a la nuestra en 0x0038
	call arranca_la_musica		;17d7   ; si no suena ya
	call prepara_la_pantalla		;17da   ; registros, puntos, colores y casillas
	ld a,000h		;17dd
	call pantalla_de_un_color		;17df   ; borra los puntos y pone el color A
	ld a,047h		;17e2
	call pantalla_de_un_color		;17e4   ; borra los puntos y pone el color A
	ld hl,01b08h		;17e7   ; doce filas de dieciseis casillas
	ld b,000h		;17ea
	ld c,040h		;17ec
	ld d,00ch		;17ee
	ld e,010h		;17f0
	push de			;17f2   ; guarda DE, que saldra en BC
	call ensenia_un_dibujo		;17f3   ; E lineas de D casillas, de la memoria a la VRAM
	pop bc			;17f6   ; BC, con lo que habia en DE
	ld hl,02108h		;17f7   ; como los del Spectrum
	ld de,02200h		;17fa
	call colores_de_un_dibujo		;17fd   ; los del Spectrum, pasados a los del MSX
	ld ix,018c6h		;1800   ; -
	call escribe_los_textos		;1804   ; columna, linea y texto, hasta un 0xFF
	call arranca_la_musica		;1807   ; si no suena ya
	call borra_los_letreros		;180a   ; la mitad de abajo
ensenia_las_opciones:		; Hasta que pasa el tiempo o se pulsa algo
	call escribe_las_opciones		;180d   ; con el mando y la fase que haya puestos
	call espera_a_que_sueltes		;1810   ; todas
	ld hl,00100h		;1813
ensenia_las_opciones_1:
	ld (01863h),hl		;1816   ; guarda lo que falta para volver a los creditos
	ld ix,01936h		;1819
	call escribe_los_textos		;181d   ; columna, linea y texto, hasta un 0xFF
	call lee_las_opciones		;1820   ; E, un bit por tecla
	bit 0,e		;1823   ; bit 0 de E?
	jp nz,empieza_la_fase		;1825   ; si: apunta cual, y cuanto mide su ultimo bloque
	bit 3,e		;1828   ; bit 3 de E?
	jr z,ensenia_las_opciones_2		;182a   ; no: adelante, a 0x1838: si se juega con la palanca
	call borra_los_letreros		;182c   ; la mitad de abajo
	call opcion_de_redefinir		;182f   ; Y deja puesto el teclado
	call borra_los_letreros		;1832   ; la mitad de abajo
	jp ensenia_las_opciones		;1835   ; hasta que pasa el tiempo o se pulsa algo
ensenia_las_opciones_2:
	bit 4,e		;1838   ; bit 4 de E?
	jr z,ensenia_las_opciones_3		;183a   ; no: adelante, a 0x1846: la fase elegida
	ld hl,01000h		;183c   ; si se juega con la palanca
	ld a,(hl)			;183f   ; lee si se juega con la palanca
	inc a			;1840   ; si se juega con la palanca + 1
	and 001h		;1841   ; si se juega con la palanca: solo los bits de 1
	ld (hl),a			;1843   ; lo guarda en si se juega con la palanca
	jr ensenia_las_opciones		;1844   ; hasta que pasa el tiempo o se pulsa algo
ensenia_las_opciones_3:
	bit 2,e		;1846   ; bit 2 de E?
	jr z,ensenia_las_opciones_5		;1848   ; no: adelante, a 0x1857: lo que falta para volver a los creditos
	ld hl,01001h		;184a   ; la fase elegida
	ld a,(hl)			;184d   ; lee la fase elegida
	inc a			;184e   ; la fase elegida + 1
	cp 003h		;184f   ; la fase elegida: 3?
	jr c,ensenia_las_opciones_4		;1851   ; si: adelante, a 0x1854
	xor a			;1853   ; A a cero, y sin acarreo
ensenia_las_opciones_4:
	ld (hl),a			;1854   ; lo guarda en la fase elegida
	jr ensenia_las_opciones		;1855   ; hasta que pasa el tiempo o se pulsa algo
ensenia_las_opciones_5:
	ld hl,(01863h)		;1857   ; lo que falta para volver a los creditos
	dec hl			;185a   ; HL, al byte de antes de lo que falta para volver a los creditos
	ld a,h			;185b   ; queda algo en HL?
	or l			;185c   ; cero si los dos bytes de HL lo son
	jp nz,ensenia_las_opciones_1		;185d   ; no: atras, a 0x1816: lo que falta para volver a los creditos
	jp menu		;1860   ; titulo y creditos, y luego las opciones

; ----------------------------------------------------------------------
; DATOS cuenta_del_menu: Lo que falta para volver a los creditos
;   0x1863..0x1865  (2 bytes)
DATA_cuenta_del_menu:
	defb 000h,000h	; 1863

; ======================================================================
; CODIGO 0x1865..0x18c0  (91 bytes)
; ======================================================================


escribe_las_opciones:		; Con el mando y la fase que haya puestos
	ld a,(01000h)		;1865   ; si se juega con la palanca
	ld hl,019b9h		;1868   ; TECLADO y JOYSTICK, y cuatro que no se ofrecen
	add a,a			;186b   ; x 16: si se juega con la palanca
	add a,a			;186c   ; x 16: si se juega con la palanca
	add a,a			;186d   ; x 16: si se juega con la palanca
	add a,a			;186e   ; x 16: si se juega con la palanca
	add a,l			;186f   ; HL + A, sin tocar otros registros: TECLADO y JOYSTICK, y cuatro que no se ofrecen
	ld l,a			;1870   ; L, ya sumado
	adc a,h			;1871   ; el acarreo pasa a H
	sub l			;1872   ; sin contar L dos veces
	ld h,a			;1873   ; H, ya sumado: HL listo
	ld de,0193ch		;1874   ; el mando, en la linea del menu
	ld bc,00010h		;1877   ; 16 bytes
	ldir		;187a   ; copia BC bytes de HL a DE en: el mando, en la linea del menu
	ld a,(01001h)		;187c   ; la fase elegida
	ld hl,01a19h		;187f   ; -
	ld bc,0000ah		;1882   ; 10: para sumarlo
escribe_las_opciones_1:
	and a			;1885   ; mira si A es cero
	jr z,escribe_las_opciones_2		;1886   ; si: adelante, a 0x188C: la fase, en la linea del menu
	add hl,bc			;1888   ; - + 10: para sumarlo
	dec a			;1889
	jr escribe_las_opciones_1		;188a   ; atras, a 0x1885
escribe_las_opciones_2:
	ld de,0196bh		;188c   ; la fase, en la linea del menu
	ld bc,0000ah		;188f   ; 10 bytes
	ldir		;1892   ; copia - en: la fase, en la linea del menu
	ld ix,01936h		;1894
	call escribe_los_textos		;1898   ; columna, linea y texto, hasta un 0xFF
	ret			;189b   ; fin de escribe_las_opciones
empieza_la_fase:		; Apunta cual, y cuanto mide su ultimo bloque
	call calla_las_tres_voces		;189c   ; las tres, a una partitura vacia
	ld a,047h		;189f
	call pantalla_de_un_color		;18a1   ; borra los puntos y pone el color A
	ld a,(01001h)		;18a4   ; la fase elegida
	push af			;18a7   ; guarda A y banderas: hace falta para otra cosa (lo que mide el ultimo bloque de cada)
	add a,a			;18a8   ; x 2: la fase elegida
	ld hl,018c0h		;18a9   ; lo que mide el ultimo bloque de cada una
	add a,l			;18ac   ; HL + A, sin tocar otros registros: lo que mide el ultimo bloque de cada
	ld l,a			;18ad   ; L, ya sumado
	adc a,h			;18ae   ; el acarreo pasa a H
	sub l			;18af   ; sin contar L dos veces
	ld h,a			;18b0   ; H, ya sumado: HL listo
	ld a,(hl)			;18b1   ; lee el byte que toca
	inc hl			;18b2   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;18b3
	ld l,a			;18b4
	ld (010cbh),hl		;18b5   ; guarda el largo del ultimo bloque, dentro del ld
	pop af			;18b8   ; A y banderas otra vez: el numero de fase, dentro del cp
	inc a			;18b9
	ld (01098h),a		;18ba   ; guarda el numero de fase, dentro del cp
	jp pide_la_fase		;18bd   ; dice que pongas la cinta y se muda a 0xFF00 para leer encima de si mismo

; ----------------------------------------------------------------------
; DATOS largos_de_las_fases: Lo que mide el ultimo bloque de cada una
;   0x18c0..0x18c6  (6 bytes)
DATA_largos_de_las_fases:
	defb 030h,02eh,068h,01fh,068h,01fh	; 18c0

; ----------------------------------------------------------------------
; DATOS creditos: -
;   0x18c6..0x1919  (83 bytes)
DATA_creditos:
	defb 005h,00fh,005h,050h,052h,04fh,047h,052h,041h,04dh,041h,03ah,020h,043h,041h,052h	; 18c6  ...PROGRAMA: CAR
	defb 04ch,04fh,053h,020h,041h,052h,049h,041h,053h,0a0h,005h,010h,005h,020h,020h,020h	; 18d6  LOS ARIAS....   
	defb 020h,020h,020h,020h,020h,020h,020h,052h,041h,046h,041h,059h,04fh,020h,047h,04fh	; 18e6         RAFAYO GO
	defb 04dh,045h,05ah,0a0h,005h,012h,004h,047h,052h,041h,046h,049h,043h,04fh,053h,03ah	; 18f6  MEZ....GRAFICOS:
	defb 020h,041h,046h,0a0h,005h,013h,004h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 1906   AF....         
	defb 020h,054h,04fh	; 1916

; ----------------------------------------------------------------------
; DATOS opciones: -
;   0x1919..0x19b9  (160 bytes)
DATA_opciones:
	defb 050h,04fh,020h,053h,04fh,046h,054h,0a0h,005h,015h,001h,04dh,055h,053h,049h,043h	; 1919  PO SOFT....MUSIC
	defb 041h,03ah,020h,020h,020h,054h,020h,050h,020h,04dh,020h,0a0h,0ffh,007h,00eh,002h	; 1929  A:   T P M .....
	defb 031h,03ah,020h,054h,045h,043h,04ch,041h,044h,04fh,020h,020h,020h,020h,020h,020h	; 1939  1: TECLADO      
	defb 020h,020h,020h,0a0h,007h,010h,006h,032h,03ah,020h,052h,045h,044h,045h,046h,049h	; 1949     ....2: REDEFI
	defb 04eh,045h,020h,054h,045h,043h,04ch,041h,053h,020h,020h,0a0h,007h,012h,004h,033h	; 1959  NE TECLAS  ....3
	defb 03ah,020h,046h,041h,053h,045h,020h,031h,020h,020h,020h,020h,020h,020h,020h,020h	; 1969  : FASE 1        
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 1979                  
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 1989                  
	defb 020h,020h,020h,020h,020h,0a0h,007h,015h,005h,030h,03ah,020h,043h,04fh,04dh,049h	; 1999       ....0: COMI
	defb 045h,04eh,05ah,041h,020h,041h,020h,04ah,055h,047h,041h,052h,020h,020h,0a0h,0ffh	; 19a9  ENZA A JUGAR  ..

; ----------------------------------------------------------------------
; DATOS mandos_posibles: TECLADO y JOYSTICK, y cuatro que no se ofrecen: UN
;   JUGADOR a CUATRO JUGADORES
;   0x19b9..0x1a19  (96 bytes)
DATA_mandos_posibles:
	defb 054h,045h,043h,04ch,041h,044h,04fh,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 19b9  TECLADO         
	defb 04ah,04fh,059h,053h,054h,049h,043h,04bh,020h,020h,020h,020h,020h,020h,020h,020h	; 19c9  JOYSTICK        
	defb 055h,04eh,020h,04ah,055h,047h,041h,044h,04fh,052h,020h,020h,020h,020h,020h,020h	; 19d9  UN JUGADOR      
	defb 044h,04fh,053h,020h,04ah,055h,047h,041h,044h,04fh,052h,045h,053h,020h,020h,020h	; 19e9  DOS JUGADORES   
	defb 054h,052h,045h,053h,020h,04ah,055h,047h,041h,044h,04fh,052h,045h,053h,020h,020h	; 19f9  TRES JUGADORES  
	defb 043h,055h,041h,054h,052h,04fh,020h,04ah,055h,047h,041h,044h,04fh,052h,045h,053h	; 1a09  CUATRO JUGADORES

; ----------------------------------------------------------------------
; DATOS nombres_de_las_fases: -
;   0x1a19..0x1a37  (30 bytes)
DATA_nombres_de_las_fases:
	defb 046h,041h,053h,045h,020h,031h,020h,020h,020h,020h,046h,041h,053h,045h,020h,032h	; 1a19  FASE 1    FASE 2
	defb 020h,020h,020h,020h,046h,041h,053h,045h,020h,033h,020h,020h,020h,020h	; 1a29      FASE 3    

; ----------------------------------------------------------------------
; DATOS textos_de_otro_juego: PERFIL DE CARRERA y REBOBINA LA CINTA POR LA
;   CARA B: aqui nadie los escribe
;   0x1a37..0x1b08  (209 bytes)
DATA_textos_de_otro_juego:
	defb 004h,010h,004h,020h,020h,020h,050h,045h,052h,046h,049h,04ch,020h,044h,045h,020h	; 1a37  ...   PERFIL DE 
	defb 043h,041h,052h,052h,045h,052h,041h,020h,020h,0a0h,001h,015h,002h,052h,045h,042h	; 1a47  CARRERA  ....REB
	defb 04fh,042h,049h,04eh,041h,020h,04ch,041h,020h,043h,049h,04eh,054h,041h,020h,050h	; 1a57  OBINA LA CINTA P
	defb 04fh,052h,020h,04ch,041h,020h,043h,041h,052h,041h,020h,0c2h,004h,016h,006h,020h	; 1a67  OR LA CARA .... 
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,059h,0a0h,004h,017h,007h	; 1a77             Y....
	defb 020h,020h,020h,020h,020h,050h,055h,04ch,053h,041h,020h,055h,04eh,041h,020h,054h	; 1a87       PULSA UNA T
	defb 045h,043h,04ch,041h,020h,020h,020h,020h,0a0h,0ffh,004h,010h,004h,020h,020h,020h	; 1a97  ECLA    .....   
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 1aa7                  
	defb 020h,020h,020h,0a0h,001h,015h,005h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 1ab7     ....         
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 1ac7                  
	defb 020h,020h,020h,020h,020h,0a0h,004h,016h,004h,020h,020h,020h,020h,020h,020h,020h	; 1ad7       ....       
	defb 020h,020h,020h,020h,020h,0a0h,004h,017h,044h,020h,020h,020h,020h,020h,020h,020h	; 1ae7       ...D       
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,0a0h	; 1af7                 .
	defb 0ffh	; 1b07

; ----------------------------------------------------------------------
; DATOS titulo: Doce filas de dieciseis casillas
;   0x1b08..0x2108  (1536 bytes)
DATA_titulo:
	defb 087h,0ffh,0ffh,0ffh,0ffh,00fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1b08  ................
	defb 013h,0ffh,0ffh,0ffh,0feh,087h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1b18  ................
	defb 023h,0ffh,0ffh,0ffh,0feh,027h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1b28  #....'..........
	defb 031h,0ffh,0ffh,0ffh,0fch,067h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh	; 1b38  1....g..........
	defb 049h,0fbh,0ffh,0feh,0fch,087h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh	; 1b48  I...............
	defb 09ah,0fbh,0ffh,0feh,0f8h,0cfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c7h,0ffh,0ffh	; 1b58  ................
	defb 0fdh,073h,0ffh,0feh,071h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c7h,0ffh,0ffh	; 1b68  .s..q...........
	defb 0fdh,083h,0ffh,0feh,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a3h,0ffh,0ffh	; 1b78  ................
	defb 0feh,0c7h,0ffh,0ffh,053h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,001h,0ffh,0ffh	; 1b88  ....S...........
	defb 0feh,0afh,0ffh,0ffh,0a3h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,050h,0ffh,0ffh	; 1b98  .............P..
	defb 0feh,0cfh,0ffh,0ffh,0b3h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ech,0ffh,0ffh	; 1ba8  ................
	defb 0feh,09fh,0ffh,0ffh,0d3h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,0fah,07fh,0ffh	; 1bb8  ................
	defb 0feh,0dfh,0ffh,0ffh,0d3h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,0c5h,07fh,0ffh	; 1bc8  ................
	defb 0feh,09fh,0ffh,0ffh,0c3h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fbh,0bah,03fh,0ffh	; 1bd8  ..............?.
	defb 0feh,0bfh,0ffh,0ffh,0ebh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fbh,07dh,03fh,0ffh	; 1be8  .............}?.
	defb 0feh,0bfh,0ffh,0ffh,0e3h,0cfh,0ffh,0ffh,09fh,0ffh,0ffh,0ffh,0fah,07dh,03fh,0ffh	; 1bf8  .............}?.
	defb 0feh,0bfh,0ffh,0ffh,0e3h,0a7h,0ffh,0ffh,04fh,0ffh,0ffh,0ffh,0f8h,0ffh,09fh,0ffh	; 1c08  ........O.......
	defb 0feh,0bfh,0ffh,0ffh,0e3h,0b7h,0ffh,0ffh,06fh,0ffh,0ffh,0ffh,0fah,0feh,09fh,0ffh	; 1c18  ........o.......
	defb 0feh,0b3h,0ffh,0feh,063h,0dfh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0fch,0feh,09fh,0ffh	; 1c28  ....c...........
	defb 0feh,099h,0ffh,0fch,0c3h,0ffh,0f9h,0ffh,0ffh,0f9h,0ffh,0feh,07dh,07eh,09fh,0ffh	; 1c38  ............}~..
	defb 0feh,009h,0ffh,0fch,0a3h,0feh,0e0h,07bh,0fdh,0e0h,07fh,0f8h,01eh,07eh,09fh,0ffh	; 1c48  .......{.....~..
	defb 0feh,081h,0ffh,0fch,002h,031h,0c2h,03ch,063h,0c2h,03fh,0f4h,08fh,03dh,03fh,0ffh	; 1c58  .....1.<c.?..=?.
	defb 0feh,011h,0ffh,0fdh,003h,003h,087h,01eh,017h,087h,01fh,0e9h,0c7h,09dh,03fh,0ffh	; 1c68  ..............?.
	defb 0feh,051h,0ffh,0fch,013h,043h,087h,01eh,0e7h,087h,01fh,0e1h,0c7h,0c5h,03fh,0ffh	; 1c78  .Q...C........?.
	defb 0feh,0d9h,0ffh,0fdh,01bh,087h,00fh,08fh,04fh,04fh,08fh,0d3h,0e3h,0f7h,07fh,0ffh	; 1c88  ........OO......
	defb 0ffh,06ch,0ffh,0f8h,037h,087h,047h,00fh,06fh,007h,00fh,0d1h,0c3h,0fah,07fh,0ffh	; 1c98  .l..7.G.o.......
	defb 0ffh,0e8h,0ffh,0fah,03fh,0a7h,002h,00fh,04fh,046h,08fh,0c0h,083h,0f8h,0bfh,0ffh	; 1ca8  ....?...OF......
	defb 0ffh,0ech,0ffh,0fah,03fh,097h,047h,04fh,00fh,005h,01fh,0d1h,0c3h,0f4h,09fh,0ffh	; 1cb8  ....?.GO........
	defb 0ffh,0f0h,0ffh,0fah,07fh,0a7h,047h,00fh,04fh,044h,07fh,0d1h,0d3h,0f1h,0cfh,0ffh	; 1cc8  ......G.OD......
	defb 0ffh,0f7h,080h,07ah,07fh,0b7h,077h,04fh,08fh,055h,0ffh,0ddh,0c3h,0ebh,0e7h,0ffh	; 1cd8  ...z..wO.U......
	defb 0feh,07ch,040h,014h,07fh,063h,0afh,066h,0cfh,0abh,0efh,0ebh,0d1h,0e3h,0e7h,0ffh	; 1ce8  .|@..c.f........
	defb 0fdh,073h,00fh,0d4h,0ffh,073h,0beh,0d7h,08fh,0bbh,0cfh,0efh,0b1h,0d7h,0e7h,0ffh	; 1cf8  .s...s..........
	defb 0ffh,02eh,03fh,0f0h,0ffh,07bh,0dbh,0a5h,04fh,05dh,087h,0f6h,028h,0a5h,0cfh,0ffh	; 1d08  ..?..{..O]..(...
	defb 0ffh,054h,07fh,0e8h,0bfh,044h,0a6h,07bh,08eh,026h,027h,0f9h,09ah,00fh,09fh,0ffh	; 1d18  .T...D.{.&'.....
	defb 0ffh,078h,09fh,0c1h,09eh,039h,039h,0f4h,0c8h,0f8h,047h,0feh,07ch,01bh,07fh,0ffh	; 1d28  .x...99...G.|...
	defb 0ffh,071h,04fh,081h,0cfh,0feh,07fh,0ebh,04fh,0ffh,0e7h,0ffh,0ffh,069h,0ffh,0ffh	; 1d38  .qO.....O....i..
	defb 0ffh,0a9h,002h,001h,08fh,0ffh,0ffh,0e7h,08fh,0ffh,04fh,0ffh,0ffh,0ddh,0ffh,0ffh	; 1d48  ..........O.....
	defb 0ffh,0b3h,050h,00bh,047h,0ffh,0ffh,0efh,0cfh,0ffh,09fh,0ffh,0ffh,0d9h,0ffh,0ffh	; 1d58  ..P.G...........
	defb 0ffh,0a3h,068h,003h,087h,0ffh,0feh,03fh,08fh,0ffh,0dfh,0ffh,0ffh,091h,0ffh,0ffh	; 1d68  ..h....?........
	defb 0ffh,0b3h,070h,055h,003h,0ffh,0f8h,04fh,0cfh,0ffh,0ffh,0ffh,0ffh,099h,0ffh,0ffh	; 1d78  ..pU...O........
	defb 0ffh,0a3h,0aah,024h,07dh,0ffh,0f3h,0a7h,0afh,0ffh,0ffh,0ffh,0ffh,0d1h,0ffh,0ffh	; 1d88  ...$}...........
	defb 0ffh,0b3h,0b5h,069h,0ffh,0ffh,0efh,0c3h,0cfh,087h,0ffh,0ffh,0ffh,0c9h,0ffh,0ffh	; 1d98  ...i............
	defb 0ffh,067h,0deh,0dbh,0ffh,0ffh,0efh,069h,0dch,011h,0ffh,0ffh,0ffh,0e7h,0ffh,0ffh	; 1da8  .g.....i........
	defb 0ffh,057h,0ebh,0bfh,0ffh,0ffh,0f7h,0f4h,0f8h,040h,0ffh,0ffh,0ffh,0f1h,0ffh,0ffh	; 1db8  .W.......@......
	defb 0ffh,067h,0f7h,07fh,0ffh,0ffh,0ffh,07ah,059h,09ch,07bh,0ffh,0ffh,0feh,0ffh,0ffh	; 1dc8  .g.....zY.{.....
	defb 0ffh,047h,0f7h,07fh,0ffh,0ffh,0ffh,0bbh,073h,07fh,027h,0ffh,0ffh,0f9h,0ffh,0ffh	; 1dd8  .G......s.'.....
	defb 0ffh,067h,0fah,0ffh,0ffh,0ffh,0ffh,0bdh,036h,0feh,0afh,0ffh,0ffh,0d5h,0ffh,0ffh	; 1de8  .g......6.......
	defb 0ffh,047h,0fah,0ffh,0cfh,0c7h,0feh,09dh,066h,0fch,0bch,0ffh,0ffh,031h,0feh,07fh	; 1df8  .G......f....1..
	defb 0ffh,067h,0fdh,0ffh,003h,0f1h,0fch,04fh,09dh,071h,030h,03fh,0fch,021h,0f8h,01fh	; 1e08  .g.....O.q0?.!..
	defb 0ffh,047h,0fdh,0feh,091h,0f8h,0f8h,060h,033h,00bh,061h,01fh,0fah,061h,0f4h,08fh	; 1e18  .G.....`3.a..a..
	defb 0ffh,067h,0ffh,0fdh,038h,0f8h,078h,072h,0cfh,042h,0c3h,08fh,0f4h,0e9h,0e9h,0c7h	; 1e28  .g..8.xr.B......
	defb 0ffh,043h,0ffh,0fdh,038h,0fah,06ah,07ch,03fh,0a7h,0d3h,08fh,0f0h,0e1h,0e9h,0c7h	; 1e38  .C..8.j|?.......
	defb 0ffh,0a3h,0ffh,0fah,07ch,078h,048h,07fh,0dfh,0a7h,0a7h,0c7h,0e1h,0e9h,0c3h,0e3h	; 1e48  ....|xH.........
	defb 0ffh,0b3h,0ffh,0fah,038h,07ah,01ah,07eh,0bfh,0a7h,0a3h,087h,0e8h,0e9h,0c1h,0c3h	; 1e58  ....8z.~........
	defb 0ffh,0a3h,0ffh,0fah,03ch,07ah,03ah,07eh,01fh,0b7h,0b1h,007h,0e8h,061h,0d1h,0a3h	; 1e68  ....<z:~.....a..
	defb 0ffh,0b3h,0ffh,0fbh,038h,0f8h,078h,07eh,09fh,0a7h,0a3h,0a7h,0ech,0e9h,0d1h,047h	; 1e78  ....8.x~.......G
	defb 0ffh,0a9h,0ffh,0fah,0b1h,0fah,07ah,07eh,01fh,0a7h,0b3h,0a7h,0eah,0e9h,0d5h,01fh	; 1e88  ......z~........
	defb 0ffh,071h,0ffh,0fbh,023h,0fah,07ah,07eh,01fh,0b7h,0bbh,0a7h,0ech,0e9h,0d9h,07fh	; 1e98  .q..#.z~........
	defb 0ffh,078h,09fh,0fdh,0bfh,0fah,07ah,07eh,09fh,063h,0d3h,0cfh,0f6h,0d8h,0edh,0efh	; 1ea8  .x....z~.c......
	defb 0ffh,054h,04fh,0fdh,0dfh,0f6h,0fch,03eh,0bfh,073h,0d9h,04fh,0f7h,054h,0ech,0cfh	; 1eb8  .TO....>.s.O.T..
	defb 0ffh,02ch,037h,0feh,0f2h,074h,0fdh,03dh,03fh,07bh,0edh,01fh,0fah,0beh,0d6h,0a7h	; 1ec8  .,7..t.=?{......
	defb 0fdh,07ah,017h,0f1h,075h,0b6h,0fdh,0bdh,03ah,0c3h,0f0h,03fh,0fch,060h,089h,04fh	; 1ed8  .z..u...:..?.`.O
	defb 0feh,074h,094h,003h,0cah,0f5h,0feh,0bbh,079h,039h,0fch,0ffh,0ffh,01eh,03eh,03fh	; 1ee8  .t......y9....>?
	defb 0ffh,0f3h,02dh,027h,0fch,0f7h,0ffh,075h,07ch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1ef8  ..-'...u|.......
	defb 0ffh,0e9h,0dah,09fh,0f4h,0ffh,00fh,0eah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1f08  ................
	defb 0ffh,0e1h,0ffh,0ffh,0f9h,0fch,041h,0edh,0cfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1f18  ......A.........
	defb 0ffh,0e9h,0ffh,0ffh,0ffh,0f8h,0a0h,03bh,0a7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1f28  .......;........
	defb 0ffh,0e9h,0ffh,0ffh,0ffh,0fbh,054h,08fh,0e7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1f38  ......T.........
	defb 0ffh,0e9h,0ffh,0ffh,0ffh,0f7h,0fbh,043h,0c7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1f48  .......C........
	defb 0ffh,0d1h,0ffh,0ffh,0ffh,0f7h,0feh,0a8h,027h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1f58  ........'.......
	defb 0ffh,0d9h,0ffh,0ffh,0ffh,0ffh,0fbh,0d5h,00fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1f68  ................
	defb 0ffh,0d1h,0ffh,0ffh,0ffh,0fbh,0eeh,0feh,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1f78  ................
	defb 0ffh,0d9h,0ffh,0ffh,0ffh,0f9h,097h,0b7h,0f3h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1f88  ................
	defb 0ffh,0d1h,0ffh,0ffh,0ffh,0fch,02bh,0efh,0e9h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1f98  ......+.........
	defb 0ffh,0d9h,0ffh,0ffh,0ffh,0ffh,01fh,0b7h,0edh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1fa8  ................
	defb 0ffh,0d3h,0ffh,0ffh,0ffh,0ffh,0ffh,0a7h,0f7h,0ffh,0ffh,0feh,00fh,007h,0ffh,0ffh	; 1fb8  ................
	defb 0ffh,0d3h,0ffh,0f9h,0ffh,0ffh,0ffh,097h,0ffh,0feh,07fh,0f8h,074h,03bh,03fh,0ffh	; 1fc8  ............t;?.
	defb 0ffh,0f3h,0ffh,0e0h,07fh,0ffh,0ffh,0a7h,0ffh,0b8h,01fh,084h,0c8h,07ch,00fh,0ffh	; 1fd8  .............|..
	defb 0ffh,0a3h,0ffh,0d2h,03fh,0ffh,0ffh,0a7h,08ch,074h,08fh,0b9h,0c0h,0f8h,047h,0ffh	; 1fe8  ....?....t....G.
	defb 0ffh,0b2h,07fh,0a7h,01fh,0ffh,0ffh,0a7h,0c0h,0e9h,0c7h,0b1h,0d0h,0f0h,0e3h,0ffh	; 1ff8  ................
	defb 0fch,0a3h,01fh,087h,01fh,0ffh,0ffh,087h,0d0h,0e1h,0c7h,0d3h,0e9h,0f0h,0e3h,0ffh	; 2008  ................
	defb 0f3h,0b3h,0cfh,04fh,08fh,0ffh,0ffh,0a7h,0e9h,0c3h,0e3h,0d3h,0e9h,0e9h,0f1h,0ffh	; 2018  ...O............
	defb 0e7h,0b3h,0a7h,047h,00fh,0ffh,0ffh,0a7h,0e9h,0d1h,0c3h,0d3h,0e9h,0e0h,0e1h,0ffh	; 2028  ...G............
	defb 0efh,0a3h,0a7h,002h,00fh,0ffh,0ffh,0a7h,0e9h,0c9h,083h,0d3h,0e9h,0e8h,041h,0ffh	; 2038  ..............A.
	defb 0cfh,0e3h,0d3h,047h,00fh,0ffh,0ffh,0b7h,0e9h,0d1h,007h,0d3h,0edh,0e8h,0e9h,0ffh	; 2048  ...G............
	defb 0cfh,057h,0d3h,047h,04fh,0ffh,0fdh,063h,0edh,0d5h,01fh,0d3h,0e9h,0ech,0e1h,0ffh	; 2058  .W.GO..c........
	defb 0cfh,067h,0dbh,077h,00fh,0ffh,0f7h,053h,0e9h,0d9h,07fh,0dbh,0edh,0eeh,0e9h,0ffh	; 2068  .g.w...S........
	defb 0efh,047h,0d7h,0afh,047h,0ffh,0efh,063h,0dch,0edh,0fbh,0b5h,0dch,0f4h,0ech,0ffh	; 2078  .G..G..c........
	defb 0e6h,08fh,0b7h,0beh,0c7h,0ffh,0dfh,073h,0deh,0eeh,0f3h,0b9h,0dah,0f6h,05ah,0ffh	; 2088  .......s......Z.
	defb 0f1h,01fh,0efh,0d8h,0a7h,0ffh,0deh,0c9h,0deh,0d7h,06bh,0bdh,0dch,0fbh,044h,0ffh	; 2098  ..........k...D.
	defb 0fch,07fh,05fh,0e6h,065h,0ffh,0eeh,031h,0c1h,009h,081h,085h,0c2h,07ch,08ch,0bfh	; 20a8  .._.e..1.....|..
	defb 0ffh,0feh,07fh,0f9h,0f3h,0ffh,0f0h,0fch,09eh,03eh,015h,03eh,09fh,03fh,03eh,07fh	; 20b8  .........>.>.?>.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f5h,0ffh,0ffh,0ffh,0ffh,0ffh	; 20c8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0d1h,0ffh,0ffh,0ffh,0ffh,0ffh	; 20d8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e3h,0ffh,0ffh,0ffh,0ffh,0ffh	; 20e8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 20f8  ................

; ----------------------------------------------------------------------
; DATOS colores_del_titulo: Como los del Spectrum
;   0x2108..0x21c8  (192 bytes)
DATA_colores_del_titulo:
	defb 030h,030h,070h,070h,070h,078h,078h,078h,078h,078h,078h,078h,070h,078h,070h,078h	; 2108  00pppxxxxxxxpxpx
	defb 030h,030h,070h,070h,078h,070h,070h,070h,070h,070h,070h,030h,070h,070h,070h,078h	; 2118  00ppxpppppp0pppx
	defb 078h,030h,070h,070h,078h,070h,030h,070h,070h,070h,070h,030h,070h,070h,070h,078h	; 2128  x0ppxp0pppp0pppx
	defb 078h,030h,070h,070h,078h,070h,030h,070h,070h,070h,070h,030h,078h,070h,070h,078h	; 2138  x0ppxp0pppp0xppx
	defb 078h,070h,070h,070h,070h,078h,078h,070h,070h,070h,070h,078h,070h,070h,070h,070h	; 2148  xppppxxppppxpppp
	defb 078h,070h,030h,070h,070h,070h,070h,070h,070h,078h,070h,070h,070h,070h,070h,070h	; 2158  xp0ppppppxpppppp
	defb 078h,070h,070h,070h,070h,070h,070h,030h,070h,070h,070h,078h,070h,070h,070h,070h	; 2168  xpppppp0pppxpppp
	defb 078h,070h,070h,070h,078h,070h,030h,030h,070h,070h,070h,070h,070h,070h,070h,078h	; 2178  xpppxp00pppppppx
	defb 070h,070h,078h,070h,070h,038h,030h,070h,070h,070h,070h,070h,070h,070h,070h,078h	; 2188  ppxpp80ppppppppx
	defb 070h,070h,070h,070h,078h,030h,038h,070h,070h,078h,078h,070h,070h,070h,078h,070h	; 2198  ppppx08ppxxpppxp
	defb 030h,070h,070h,030h,070h,070h,070h,070h,070h,070h,078h,070h,070h,070h,078h,070h	; 21a8  0pp0ppppppxpppxp
	defb 030h,030h,030h,030h,070h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,078h	; 21b8  0000p0000000000x

; ----------------------------------------------------------------------
; DATOS resto_21C8: Trozos de programa y de dibujos que nadie lee
;   0x21c8..0x43d8  (8720 bytes)
DATA_resto_21C8:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 21c8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 21d8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 21e8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 21f8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2208  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2218  ................
	defb 0ffh,0ffh,0ffh,0f0h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2228  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0eah,01fh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2238  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0d4h	; 2248  ................
	defb 0e3h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2258  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0a8h,0eeh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2268  .......?........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,053h,0efh,0dfh,0ffh,0ffh	; 2278  ...........S....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2288  ................
	defb 0feh,0a7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2298  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,04fh,0efh,0f7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 22a8  .......O........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fah,09fh,0ffh,0fbh	; 22b8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 22c8  ................
	defb 0ffh,0ffh,0e5h,03fh,0efh,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 22d8  ...?............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0d2h,07fh,0efh,0feh,0ffh,0ffh,0ffh,0ffh	; 22e8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a9h,0ffh	; 22f8  ................
	defb 0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2308  ................
	defb 0ffh,0ffh,0ffh,0ffh,091h,0ffh,0efh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2318  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,04dh,0ffh,0efh,0ffh,0cfh,0ffh	; 2328  ..........M.....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh	; 2338  ................
	defb 0afh,0ffh,0ffh,0ffh,077h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2348  ....w...........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,04dh,0ffh,0efh,0ffh,0fbh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2358  ......M.........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f4h,09fh,0ffh,0efh,0ffh	; 2368  ................
	defb 07dh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2378  }...............
	defb 0ffh,0eah,03dh,0ffh,0efh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2388  ..=.............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0d4h,0fdh,0ffh,0ffh,0ffh,07fh,0afh,0ffh,0ffh	; 2398  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a9h,0ffh,0ffh	; 23a8  ................
	defb 0efh,0ffh,0ffh,0d5h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 23b8  ................
	defb 0ffh,0ffh,0feh,053h,0fdh,0ffh,0ffh,0ffh,0ffh,0f2h,051h,0ffh,0ffh,0ffh,0ffh,0ffh	; 23c8  ...S......Q.....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,02fh,0ffh,0ffh,0efh,0ffh,07fh,0f8h	; 23d8  ........./......
	defb 02ah,055h,055h,055h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0eah,09fh	; 23e8  *UUU............
	defb 0fdh,0ffh,0ffh,0ffh,07fh,0fbh,015h,02ah,0aah,0aah,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh	; 23f8  .......*........
	defb 0ffh,0ffh,0ffh,0ffh,0d5h,03fh,0fdh,0ffh,0efh,0ffh,0ffh,0ffh,0f8h,015h,055h,055h	; 2408  .....?........UU
	defb 05fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0a8h,0ffh,0ffh,0ffh,0ffh,0ffh	; 2418  _...............
	defb 07fh,0fbh,0ffh,0d8h,000h,000h,00fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh	; 2428  ................
	defb 053h,0ffh,0fdh,0ffh,0efh,0ffh,0ffh,0fbh,0ffh,0dfh,0feh,0ffh,0efh,0ffh,0ffh,0ffh	; 2438  S...............
	defb 0fdh,055h,03fh,0ffh,0ffh,0f2h,087h,0bfh,0fdh,0ffh,0efh,0ffh,07fh,0ffh,0ffh,0dfh	; 2448  .U?.............
	defb 0ffh,0ffh,0efh,0ffh,0ffh,055h,04ah,0aah,08ah,0bfh,0ffh,0a9h,03fh,0bfh,0ffh,0ffh	; 2458  .....UJ.....?...
	defb 0efh,0ffh,07fh,0fbh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,02ah,0a5h,055h,055h,057h	; 2468  ...........*.UUW
	defb 0fdh,054h,0ffh,0bfh,0fdh,0ffh,0ffh,0ffh,0ffh,0fbh,0ffh,0ffh,0ffh,0ffh,0efh,0ffh	; 2478  .T..............
	defb 0ffh,055h,050h,000h,00ah,0aah,0a8h,0a1h,0ffh,0ffh,0fdh,0ffh,0efh,0ffh,07fh,0ffh	; 2488  .UP.............
	defb 0ffh,0dfh,0feh,0ffh,0efh,0ffh,0ffh,060h,003h,0ffh,0c0h,00dh,054h,007h,0ffh,0bfh	; 2498  .......`....T...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0fbh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,06fh,0fbh,0ffh	; 24a8  .............o..
	defb 0ffh,0c2h,0aah,077h,0ffh,0ffh,0fdh,0ffh,0efh,0ffh,07fh,0ffh,0ffh,0dfh,0ffh,0ffh	; 24b8  ...w............
	defb 0efh,0ffh,0ffh,0efh,0ffh,0ffh,0dfh,0fch,001h,07fh,0ffh,0bfh,0ffh,0ffh,0ffh,0ffh	; 24c8  ................
	defb 0ffh,0fbh,0ffh,0dfh,0ffh,0ffh,0efh,0ffh,0ffh,06fh,0fbh,0ffh,0dfh,0feh,0ffh,0f7h	; 24d8  .........o......
	defb 0ffh,0ffh,0fdh,0ffh,0efh,0ffh,07fh,0fbh,0ffh,0dfh,0feh,0ffh,0ffh,0ffh,0ffh,06fh	; 24e8  ...............o
	defb 0fbh,0ffh,0dfh,0feh,0ffh,0f7h,0ffh,0bfh,0fdh,0ffh,0efh,0ffh,07fh,0ffh,0ffh,0dfh	; 24f8  ................
	defb 0feh,0ffh,0efh,0ffh,0ffh,0efh,0fbh,0ffh,0dfh,0feh,0ffh,0f7h,0ffh,0bfh,0fdh,0ffh	; 2508  ................
	defb 0efh,0ffh,07fh,0fbh,0ffh,0dfh,0feh,0ffh,0efh,0ffh,0ffh,06fh,0ffh,0ffh,0ffh,0ffh	; 2518  ...........o....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0efh,0ffh	; 2528  ................
	defb 0ffh,06fh,0fbh,0ffh,0dfh,0feh,0ffh,0f7h,0ffh,0bfh,0fdh,0ffh,0efh,0ffh,07fh,0fbh	; 2538  .o..............
	defb 0ffh,0dfh,0feh,0ffh,0ffh,0ffh,0ffh,0efh,0fbh,0ffh,0dfh,0feh,0ffh,0f7h,0ffh,0bfh	; 2548  ................
	defb 0fdh,0ffh,0efh,0ffh,07fh,0fbh,0ffh,0dfh,0feh,0ffh,0efh,0ffh,0ffh,0efh,0ffh,0ffh	; 2558  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2568  ................
	defb 0ffh,0ffh,0ffh,0efh,0fbh,0ffh,0dfh,0feh,0ffh,0f7h,0ffh,0bfh,0fdh,0ffh,0efh,0ffh	; 2578  ................
	defb 07fh,0fbh,0ffh,0dfh,0feh,0ffh,0efh,0ffh,0ffh,06fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2588  .........o......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,06fh	; 2598  ...............o
	defb 0fbh,0ffh,0dfh,0feh,0ffh,0f7h,0ffh,0bfh,0fdh,0ffh,0efh,0ffh,07fh,0fbh,0ffh,0dfh	; 25a8  ................
	defb 0feh,0ffh,0ffh,0ffh,0ffh,0efh,0fbh,0ffh,0dfh,0feh,0ffh,0f7h,0ffh,0bfh,0fdh,0ffh	; 25b8  ................
	defb 0efh,0ffh,07fh,0fbh,0ffh,0dfh,0feh,0ffh,0efh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0ffh	; 25c8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0efh,0ffh	; 25d8  ................
	defb 0ffh,06fh,0fbh,0ffh,0dfh,0feh,0ffh,0f7h,0ffh,0bfh,0fdh,0ffh,0efh,0ffh,07fh,0fbh	; 25e8  .o..............
	defb 0ffh,0dfh,0feh,0ffh,0ffh,0ffh,0ffh,06fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 25f8  .......o........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0afh,0fbh,0ffh	; 2608  ................
	defb 0dfh,0feh,0ffh,0f7h,0ffh,0bfh,0fdh,0ffh,0efh,0ffh,07fh,0fbh,0ffh,0dfh,0feh,0ffh	; 2618  ................
	defb 0ffh,0ffh,0ffh,0cfh,0fbh,0ffh,0dfh,0feh,0ffh,0f7h,0ffh,0bfh,0fdh,0ffh,0efh,0ffh	; 2628  ................
	defb 07fh,0fbh,0ffh,0dfh,0feh,0ffh,0efh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,000h	; 2638  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,0ffh,0ffh,0ffh	; 2648  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2658  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f4h,0ffh,067h,0f9h,03fh,0d9h,0feh,04fh,0f4h,0ffh	; 2668  ........g.?..O..
	defb 027h,0fdh,03fh,0c9h,0feh,093h,0f5h,03fh,0ach,0ffh,0ffh,0ffh,0f4h,0ffh,0a7h,0fdh	; 2678  '.?....?........
	defb 03fh,0c9h,0feh,0cfh,0ech,0ffh,0a7h,0f9h,03fh,0c9h,0feh,093h,0f5h,03fh,0b4h,0ffh	; 2688  ?.......?....?..
	defb 0ffh,0ffh,0f4h,0ffh,027h,0f9h,03fh,0e9h,0ffh,04fh,0e4h,0ffh,0a7h,0fbh,03fh,0e9h	; 2698  ....'.?..O....?.
	defb 0feh,093h,0f5h,03fh,0a4h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 26a8  ...?............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 26b8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 26c8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 26d8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 26e8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 26f8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2708  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2718  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2728  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2738  ................
	defb 078h,060h,060h,060h,060h,060h,060h,060h,060h,058h,060h,078h,078h,038h,060h,060h	; 2748  x````````X`xx8``
	defb 060h,060h,060h,078h,078h,078h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h	; 2758  ```xxx``````````
	defb 038h,078h,060h,038h,060h,060h,060h,060h,060h,078h,078h,078h,060h,060h,060h,060h	; 2768  8x`8`````xxx````
	defb 060h,060h,060h,060h,060h,070h,038h,020h,020h,020h,060h,060h,058h,060h,060h,060h	; 2778  `````p8   ``X```
	defb 078h,078h,060h,068h,068h,068h,068h,028h,060h,060h,060h,060h,020h,020h,060h,020h	; 2788  xx`hhhh(````  ` 
	defb 020h,020h,058h,018h,050h,010h,010h,078h,060h,060h,060h,068h,020h,028h,060h,060h	; 2798    X.P..x```h (``
	defb 060h,020h,020h,060h,020h,060h,020h,020h,060h,020h,020h,060h,020h,078h,060h,020h	; 27a8  `  ` `  `  ` x` 
	defb 020h,060h,020h,020h,060h,020h,060h,020h,020h,060h,020h,060h,020h,020h,060h,020h	; 27b8   `  ` `  ` `  ` 
	defb 020h,060h,020h,078h,060h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 27c8   ` x`           
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,060h,060h,028h,068h,028h,068h	; 27d8            ``(h(h
	defb 068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,060h	; 27e8  hhhhhhhhhhhhhhh`
	defb 0f3h,0cdh,0bch,028h,021h,000h,018h,07dh,0d3h,099h,07ch,0e6h,03fh,0f6h,040h,0d3h	; 27f8  ...(!..}..|.?.@.
	defb 099h,0e3h,0e3h,001h,000h,000h,079h,0d3h,098h,003h,078h,0feh,003h,020h,0f7h,021h	; 2808  ......y...x.. .!
	defb 0d8h,028h,011h,000h,000h,001h,000h,018h,0ebh,07dh,0d3h,099h,07ch,0e6h,03fh,0f6h	; 2818  .(.......}..|.?.
	defb 040h,0d3h,099h,0e3h,0e3h,0ebh,07eh,0d3h,098h,023h,00bh,078h,0b1h,020h,0f7h,03eh	; 2828  @.....~..#.x. .>
	defb 001h,047h,00eh,007h,078h,0d3h,099h,079h,0f6h,080h,0d3h,099h,001h,000h,003h,011h	; 2838  .G..x..y........
	defb 000h,020h,021h,0d8h,040h,0c5h,07eh,0a7h,028h,02eh,0e5h,0c5h,047h,0e6h,007h,04fh	; 2848  . !.@.~.(...G..O
	defb 078h,0e6h,078h,00fh,00fh,00fh,06fh,0e6h,008h,0b1h,04fh,07dh,021h,0ach,028h,085h	; 2858  x.x...o...O}!.(.
	defb 06fh,07ch,0ceh,000h,067h,046h,021h,0ach,028h,079h,085h,06fh,07ch,0ceh,000h,067h	; 2868  o|..gF!.(y.o|..g
	defb 07eh,00fh,00fh,00fh,00fh,0b0h,0c1h,0e1h,001h,008h,000h,023h,0ebh,0c5h,0f5h,07dh	; 2878  ~..........#...}
	defb 0d3h,099h,07ch,0e6h,03fh,0f6h,040h,0d3h,099h,0e3h,0e3h,0f1h,004h,0d3h,098h,00dh	; 2888  ..|.?.@.........
	defb 0c2h,095h,028h,005h,0c2h,095h,028h,0c1h,009h,0ebh,0c1h,00bh,078h,0b1h,020h,0a5h	; 2898  ..(...(.....x. .
	defb 0cdh,0c7h,028h,0c9h,001h,004h,006h,00dh,00ch,007h,009h,00eh,001h,004h,006h,008h	; 28a8  ..(.............
	defb 002h,007h,00ah,00fh,0dbh,099h,03eh,0a2h,0d3h,099h,03eh,081h,0d3h,099h,0c9h,0dbh	; 28b8  ......>...>.....
	defb 099h,0a7h,0f2h,0c7h,028h,0dbh,099h,03eh,0e2h,0d3h,099h,03eh,081h,0d3h,099h,0c9h	; 28c8  ....(..>...>....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 28d8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0fch,0f0h,0f0h,0f0h,0ffh,0ffh,0f8h,081h,00fh,07fh,037h,023h	; 28e8  ..............7#
	defb 0ffh,0c7h,003h,0f1h,0f8h,0f8h,0fch,0fch,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,03fh,01fh	; 28f8  ..............?.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2908  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0e7h,0e0h,0c0h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2918  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2928  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0feh,0feh	; 2938  ................
	defb 0ffh,0ffh,0ffh,0f0h,081h,00fh,006h,004h,0ffh,0f8h,000h,03eh,0ffh,0ffh,0ffh,07fh	; 2948  ...........>....
	defb 0ffh,0ffh,07fh,03fh,01fh,00fh,087h,083h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2958  ...?............
	defb 0ffh,0ffh,0e7h,0e1h,0e0h,0e0h,0c0h,0c0h,0ffh,0ffh,0ffh,0ffh,07fh,07fh,07fh,07fh	; 2968  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2978  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2988  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f3h,0f0h,0f0h	; 2998  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 29a8  .......?........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 29b8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 29c8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 29d8  ................
	defb 0f8h,0f9h,0ffh,0ffh,0ffh,0ffh,0feh,0feh,041h,0c0h,080h,080h,000h,000h,000h,000h	; 29e8  ........A.......
	defb 0fch,0f8h,078h,078h,070h,0f0h,0e0h,0c0h,01fh,01fh,01fh,01fh,01fh,03fh,03fh,07fh	; 29f8  ..xxp........??.
	defb 0ffh,0ffh,0fch,0f0h,0f0h,0f0h,0f0h,0f0h,0ffh,0f3h,071h,070h,071h,021h,021h,003h	; 2a08  ..........qpq!!.
	defb 0c1h,0f9h,0ffh,0ffh,08fh,081h,001h,001h,0ffh,0ffh,0ffh,0fch,0e0h,0c0h,0c0h,080h	; 2a18  ................
	defb 0ffh,0ffh,0ffh,03fh,01fh,00fh,00fh,007h,0ffh,0ffh,0ffh,0f1h,0c0h,080h,080h,000h	; 2a28  ...?............
	defb 0ffh,0ffh,0ffh,0ffh,07fh,03fh,01fh,073h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2a38  .....?.s........
	defb 008h,038h,0f0h,0f0h,0e0h,0e0h,0c0h,0c0h,03fh,01fh,00fh,00fh,00fh,01fh,01eh,01eh	; 2a48  .8......?.......
	defb 083h,083h,003h,003h,003h,007h,007h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2a58  ................
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,080h,080h,07fh,0feh,0fch,0f8h,0f8h,0f0h,0f0h,0f0h	; 2a68  ................
	defb 0ffh,0ffh,07fh,01fh,007h,000h,000h,010h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,03fh,03fh	; 2a78  ..............??
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,09fh,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2a88  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fbh,0f1h,0f0h,0f0h,0f0h,0e0h,0e0h,0e0h,0e0h,0e0h	; 2a98  ................
	defb 03fh,03fh,03fh,03fh,07fh,07fh,07fh,07eh,0ffh,0ffh,0ffh,0c3h,080h,000h,000h,000h	; 2aa8  ????...~........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,07fh,03fh,0e7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2ab8  ......?.........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2ac8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2ad8  ................
	defb 0feh,0fch,0fch,0fch,0f8h,0f8h,0f8h,0f0h,001h,001h,000h,001h,003h,003h,003h,003h	; 2ae8  ................
	defb 080h,000h,001h,002h,086h,08ch,0dch,0f8h,041h,080h,000h,000h,004h,00ch,00eh,01eh	; 2af8  ........A.......
	defb 0e0h,0e0h,060h,020h,020h,020h,020h,060h,002h,000h,001h,021h,033h,03fh,03fh,03fh	; 2b08  ..`    `...!3???
	defb 001h,083h,083h,083h,003h,003h,003h,003h,080h,081h,081h,001h,003h,003h,003h,083h	; 2b18  ................
	defb 087h,09eh,0feh,0feh,0fch,0fch,0fch,0f0h,000h,001h,001h,003h,003h,003h,007h,007h	; 2b28  ................
	defb 0c3h,003h,001h,001h,043h,0c3h,0c3h,087h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2b38  ....C...........
	defb 0c0h,080h,080h,080h,000h,000h,000h,000h,03eh,03ch,03ch,03ch,078h,078h,070h,060h	; 2b48  ........><<<xxp`
	defb 00fh,00eh,01ch,018h,038h,030h,070h,070h,007h,003h,001h,000h,010h,030h,038h,079h	; 2b58  ....80pp.....08y
	defb 081h,081h,081h,081h,081h,001h,001h,001h,0e0h,0e0h,0e0h,0c0h,0c0h,0c1h,0c1h,0c1h	; 2b68  ................
	defb 030h,070h,070h,0f2h,0e0h,0e4h,0e4h,0c4h,03eh,03eh,01ch,01ch,018h,010h,004h,00ch	; 2b78  0pp.....>>......
	defb 003h,003h,000h,004h,00ch,00ch,018h,018h,0cfh,00fh,00fh,00fh,00fh,00eh,00eh,01eh	; 2b88  ................
	defb 0e0h,0c0h,080h,000h,001h,001h,003h,003h,0e0h,060h,020h,0c0h,0c0h,0c0h,0c0h,0c0h	; 2b98  .........` .....
	defb 07eh,07ch,07ch,078h,0f8h,0f0h,0f0h,0e0h,001h,002h,002h,006h,006h,007h,00fh,00fh	; 2ba8  ~||x............
	defb 087h,007h,003h,003h,087h,087h,087h,00fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2bb8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2bc8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2bd8  ................
	defb 0f0h,0f0h,0e0h,0e0h,0e0h,0c0h,0f0h,0fch,003h,007h,007h,007h,007h,007h,00fh,00fh	; 2be8  ................
	defb 0f8h,0f8h,0f0h,0f0h,0f0h,0f8h,0fch,0feh,018h,003h,00fh,01fh,03fh,03ch,000h,003h	; 2bf8  ............?<..
	defb 0e0h,0c0h,0c0h,080h,020h,060h,0e0h,0e0h,03fh,07eh,07eh,07eh,07eh,07eh,07fh,07fh	; 2c08  .... `..?~~~~~..
	defb 007h,007h,007h,007h,007h,007h,087h,0e7h,081h,081h,0c0h,0c0h,0e0h,0e0h,0f0h,0f8h	; 2c18  ................
	defb 0f2h,0e6h,0c6h,00eh,00fh,01fh,01fh,03fh,007h,003h,002h,000h,000h,000h,080h,0e3h	; 2c28  .......?........
	defb 087h,00fh,00fh,01fh,03fh,07fh,0ffh,0ffh,0ffh,0feh,0feh,0feh,0feh,0feh,0feh,0ffh	; 2c38  ....?...........
	defb 000h,000h,000h,000h,000h,000h,000h,080h,060h,0c0h,081h,083h,003h,007h,00fh,01fh	; 2c48  ........`.......
	defb 0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0f0h,0f8h,063h,00fh,03fh,07eh,0fch,0f1h,003h,00fh	; 2c58  ........c.?~....
	defb 003h,003h,003h,003h,003h,003h,003h,082h,0c3h,0c3h,083h,091h,098h,03fh,07fh,07fh	; 2c68  .............?..
	defb 0c8h,088h,098h,038h,070h,0f0h,0e0h,0e0h,01ch,018h,038h,038h,038h,038h,078h,078h	; 2c78  ...8p.....8888xx
	defb 038h,030h,070h,070h,060h,002h,002h,006h,01ch,01ch,01ch,01ch,018h,018h,010h,004h	; 2c88  80pp`...........
	defb 007h,007h,00fh,00fh,00fh,00fh,006h,004h,080h,080h,080h,0a0h,020h,060h,060h,0e0h	; 2c98  ............ ``.
	defb 0e4h,0cch,0cch,09ch,01eh,03eh,03fh,07fh,00fh,006h,004h,000h,000h,000h,001h,0c7h	; 2ca8  .....>?.........
	defb 00fh,01fh,01fh,03fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2cb8  ...?............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2cc8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e2h,0f1h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,08bh,017h	; 2cd8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e2h,0d1h,00fh,0cfh,0efh,0ffh,0ffh,0ffh,0f0h,079h	; 2ce8  ...............y
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0b0h,079h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0beh,07fh	; 2cf8  .......y........
	defb 0f8h,0feh,0ffh,0ffh,0ffh,0ffh,017h,02fh,07fh,07fh,0ffh,0ffh,0ffh,0ffh,0e0h,0ceh	; 2d08  ......./........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0b8h,05bh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,005h,035h	; 2d18  .......[.......5
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2d28  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2d38  ................
	defb 0e0h,0f8h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2d48  ........?.......
	defb 0fch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2d58  ................
	defb 0e0h,0f9h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0f8h,0f1h,0e3h,0e1h,0f0h,0f8h,0feh	; 2d68  ................
	defb 040h,040h,080h,081h,001h,003h,007h,00fh,07ch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2d78  @@......|.......
	defb 006h,00fh,0cfh,0ffh,0ffh,0ffh,0ffh,0ffh,00eh,09eh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2d88  ................
	defb 000h,001h,083h,0e7h,0ffh,0ffh,0ffh,0ffh,0f0h,0f8h,0feh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2d98  ................
	defb 07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2da8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2db8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2dc8  ................
	defb 0f0h,0e2h,0ffh,0ffh,0ffh,0ffh,0feh,0fch,057h,08bh,0ffh,0ffh,08bh,045h,002h,0f1h	; 2dd8  ........W....E..
	defb 080h,03ch,0ffh,0ffh,0e2h,0f1h,0f0h,062h,0b9h,050h,0ffh,0ffh,08bh,017h,057h,08bh	; 2de8  .<.....b.P....W.
	defb 079h,0b0h,0ffh,0ffh,0e2h,0d1h,080h,03ch,097h,016h,0ffh,0ffh,0f0h,079h,0b8h,051h	; 2df8  y......<.....y.Q
	defb 032h,002h,0ffh,0ffh,02eh,09fh,02fh,096h,0ceh,0e0h,0ffh,0ffh,016h,02fh,02fh,016h	; 2e08  2...../......//.
	defb 05fh,0beh,0ffh,0ffh,017h,02fh,032h,002h,03fh,00bh,0ffh,0ffh,0c2h,0e5h,0e6h,0c0h	; 2e18  _..../2.?.......
	defb 0ffh,0ffh,0ffh,0ffh,0fch,0f9h,059h,05ch,0ffh,0ffh,0ffh,0ffh,017h,0cbh,0cbh,017h	; 2e28  ......Y\........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2e38  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2e48  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2e58  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,055h,0aah,055h,0aeh,077h	; 2e68  ...........U.U.w
	defb 0ffh,0ffh,0ffh,08fh,0c7h,07bh,0efh,057h,0ffh,0ffh,0ffh,080h,012h,049h,002h,015h	; 2e78  .....{.W.....I..
	defb 0ffh,0ffh,0ffh,000h,000h,020h,041h,002h,0ffh,0ffh,0ffh,097h,03fh,07fh,05fh,0bfh	; 2e88  ..... A.....?._.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2e98  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f9h,0f9h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2ea8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,0fah,0fch,0fah,0f4h	; 2eb8  ................
	defb 0ffh,0ffh,0ffh,028h,01eh,04fh,008h,014h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2ec8  ...(.O..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2ed8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2ee8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2ef8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2f08  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2f18  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2f28  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2f38  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2f48  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2f58  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0abh,055h,0abh,075h,0bah,055h,0eah,075h	; 2f68  .........U.u.U.u
	defb 0eah,07fh,0dbh,07eh,0fdh,0deh,0bfh,0ddh,082h,065h,0cah,084h,040h,0edh,0f8h,0f8h	; 2f78  ...~.....e..@...
	defb 081h,002h,019h,082h,085h,023h,005h,00ah,07fh,0ffh,07fh,0ffh,0ffh,07fh,0ffh,0ffh	; 2f88  .....#..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0efh,0efh,0dfh	; 2f98  ................
	defb 0f1h,0f3h,0f3h,0e7h,0e7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2fa8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e8h,0f0h,0e8h,0f0h,0e8h,0d0h,0e2h,0d0h	; 2fb8  ................
	defb 03fh,03fh,016h,059h,00fh,01fh,014h,0adh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2fc8  ??.Y............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,038h,048h,03ch,07ah	; 2fd8  ............8H<z
	defb 000h,000h,000h,000h,000h,000h,0c0h,090h,000h,000h,000h,000h,000h,000h,000h,000h	; 2fe8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2ff8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3008  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h	; 3018  ................
	defb 000h,000h,000h,000h,000h,003h,004h,007h,000h,000h,000h,000h,0ddh,02fh,0dfh,0ffh	; 3028  ............./..
	defb 000h,000h,000h,002h,077h,0ffh,0ffh,0ffh,000h,000h,000h,040h,000h,0c0h,099h,0ffh	; 3038  ....w......@....
	defb 000h,000h,000h,000h,000h,000h,080h,098h,000h,000h,000h,000h,000h,000h,000h,000h	; 3048  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3058  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,075h,0eah,0d7h,0fah,075h,0eah,03dh	; 3068  .........u...u.=
	defb 0aah,057h,0fah,0ddh,0abh,075h,0bah,057h,0eeh,0ffh,0deh,0f7h,0efh,0d9h,0b7h,05dh	; 3078  .W...u.W.......]
	defb 085h,00bh,087h,08bh,097h,04bh,017h,0afh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3088  .....K..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,0cfh,08fh,0dfh,0bfh,0bch,0fch,0fch,0f9h	; 3098  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 30a8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e4h,0d0h,0e8h,0f1h,0e0h,0d4h,0e8h,0d0h	; 30b8  ................
	defb 070h,07dh,03eh,009h,01fh,029h,010h,02bh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 30c8  p}>..).+........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0b9h,0ffh,0ffh,0c8h,000h,000h,000h	; 30d8  ................
	defb 068h,0beh,0ffh,0fah,080h,022h,014h,000h,000h,000h,060h,094h,000h,000h,000h,000h	; 30e8  h...."....`.....
	defb 000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 30f8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3108  ................
	defb 00ch,043h,000h,000h,000h,006h,01bh,077h,089h,054h,000h,000h,000h,000h,000h,080h	; 3118  .C.....w.T......
	defb 09fh,04fh,06bh,01eh,003h,000h,000h,000h,0ebh,0f7h,07dh,0aah,010h,000h,003h,000h	; 3128  .Ok.......}.....
	defb 0d7h,0eah,056h,089h,030h,00ah,004h,000h,0ffh,0e7h,046h,001h,000h,000h,080h,000h	; 3138  ..V.0.....F.....
	defb 0ffh,0efh,06bh,080h,000h,000h,000h,000h,080h,0fch,080h,000h,000h,000h,000h,000h	; 3148  ..k.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3158  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0aah,054h,0aah,045h,0a2h,055h,0abh,055h	; 3168  .........T.E.U.U
	defb 0aah,055h,0bah,0d7h,0aah,05fh,0aah,055h,0abh,05eh,0aeh,074h,0b8h,0dfh,0fch,0bch	; 3178  .U..._.U.^.t....
	defb 097h,02fh,0dfh,02fh,0dfh,0afh,057h,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3188  ././..W.........
	defb 0fdh,0fah,0fch,0f9h,0f9h,0fdh,0fbh,0fbh,0f9h,0f9h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3198  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0f0h,0f2h,0fah	; 31a8  ................
	defb 0ffh,0ffh,09fh,00fh,04fh,027h,023h,00bh,0a0h,0d4h,0e0h,0d0h,0e0h,054h,0a0h,0d1h	; 31b8  ....O'#......T..
	defb 01fh,03dh,00fh,07eh,001h,029h,019h,006h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 31c8  .=.~.)..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,040h,034h,002h,000h,000h	; 31d8  ...........@4...
	defb 000h,000h,000h,000h,000h,000h,007h,01fh,000h,000h,000h,000h,040h,0e0h,0f0h,0f0h	; 31e8  ............@...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 31f8  ................
	defb 000h,000h,000h,000h,000h,007h,01fh,01fh,000h,007h,007h,01fh,0feh,0fdh,0feh,0f4h	; 3208  ................
	defb 040h,080h,0a0h,040h,080h,040h,085h,00ah,03fh,01fh,00fh,003h,081h,001h,002h,000h	; 3218  @..@.@..?.......
	defb 000h,000h,000h,000h,080h,0c0h,0c0h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; 3228  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3238  ................
	defb 000h,000h,000h,000h,003h,090h,013h,005h,000h,000h,000h,01bh,035h,0ffh,0ffh,02eh	; 3248  ............5...
	defb 068h,003h,0d1h,066h,0edh,0feh,0f7h,0aah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3258  h..f............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0aah,055h,0eah,0f5h,0eah,0d5h,0aeh,047h	; 3268  .........U.....G
	defb 0abh,055h,0aeh,05dh,0aeh,0dfh,0ach,07fh,009h,0ech,0bch,06eh,0dah,0f8h,0f9h,052h	; 3278  .U.].......n...R
	defb 0dfh,0bfh,05fh,0bfh,07fh,0afh,07fh,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3288  .._.............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0bfh,0bfh,0ffh,0bfh,01fh,03fh,0dfh,0bfh	; 3298  .............?..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f9h,0fch,0fch,0feh,0feh,0ffh,0ffh,0ffh	; 32a8  ................
	defb 03dh,075h,0c8h,090h,0e8h,070h,0e8h,0b5h,0a0h,0d0h,0e0h,0b0h,0ech,050h,060h,0b0h	; 32b8  =u...p.......P`.
	defb 03fh,034h,01bh,00fh,01fh,02fh,01fh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 32c8  ?4.../.?........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,003h,00fh,0ffh,0ffh,0feh	; 32d8  ................
	defb 03fh,0feh,0fdh,0eah,0d5h,0eah,041h,0a6h,0b0h,0f8h,078h,0c4h,082h,0a2h,051h,0e1h	; 32e8  ?.....A...x...Q.
	defb 000h,0f0h,03fh,0aah,050h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,005h	; 32f8  ..?.P...........
	defb 037h,03fh,03eh,07fh,0ffh,0fbh,0ffh,0fdh,0eah,0d5h,0a8h,050h,0a0h,0d0h,0a1h,042h	; 3308  7?>........P...B
	defb 090h,043h,086h,03dh,07eh,09ah,003h,006h,000h,0c0h,020h,0f0h,0c0h,040h,080h,000h	; 3318  .C.=~..... ..@..
	defb 0e0h,0f0h,078h,0bch,05eh,0beh,0deh,0fbh,000h,000h,000h,000h,000h,000h,000h,000h	; 3328  ..x.^...........
	defb 000h,000h,000h,000h,000h,000h,000h,0c3h,000h,001h,002h,014h,03ah,03ch,0f5h,0fah	; 3338  ............:<..
	defb 000h,080h,080h,040h,040h,000h,020h,020h,015h,000h,000h,000h,000h,000h,000h,000h	; 3348  ...@@.  ........
	defb 015h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3358  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a2h,0c5h,0aeh,055h,0aah,075h,0aeh,0d5h	; 3368  ...........U.u..
	defb 0bbh,057h,0bdh,057h,0eeh,05fh,0adh,056h,0c1h,088h,081h,020h,004h,080h,001h,080h	; 3378  .W.W._.V... ....
	defb 07fh,0ffh,07fh,0ffh,07fh,0dfh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3388  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0bfh,0bfh,0ffh,0e7h,0e7h,0e7h,0e7h,0e7h	; 3398  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 33a8  ................
	defb 0f7h,0deh,0f8h,0e0h,0e4h,0f3h,0f0h,0f9h,029h,010h,098h,048h,048h,030h,0e0h,0d0h	; 33b8  ........)..HH0..
	defb 078h,069h,053h,028h,02fh,017h,048h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 33c8  xiS(/.H.........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,0aah,055h,02ah,082h,025h,000h,020h	; 33d8  ..........U*.%. 
	defb 040h,088h,000h,040h,000h,000h,001h,000h,050h,0e8h,074h,0a8h,054h,0bah,05dh,086h	; 33e8  @..@....P.t.T.].
	defb 080h,0c0h,0d0h,0f0h,0fch,0ffh,0ffh,07dh,007h,007h,00fh,00fh,01eh,03fh,07eh,0ffh	; 33f8  .......}.....?~.
	defb 0feh,0fdh,0fah,06dh,0fah,075h,0eah,0d4h,083h,047h,087h,006h,005h,007h,002h,001h	; 3408  ...m.u...G......
	defb 02dh,0f5h,0e5h,06eh,0e1h,03bh,01fh,01eh,002h,001h,002h,081h,0c0h,081h,0f0h,0cch	; 3418  -..n.;..........
	defb 002h,001h,082h,041h,080h,041h,000h,000h,087h,079h,0b5h,05ch,0ach,05ch,0bah,074h	; 3428  ...A.A...y.\.\.t
	defb 0f7h,0fbh,0fdh,07fh,01fh,01fh,007h,003h,0fdh,07ah,0b4h,0fah,0f4h,0eah,0d7h,0efh	; 3438  .........z......
	defb 010h,010h,048h,089h,004h,02fh,07eh,07fh,000h,000h,007h,07fh,0cbh,0bfh,0efh,0ffh	; 3448  ..H../~.........
	defb 000h,02fh,059h,07ah,0dfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3458  ./Yz............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0eah,0d5h,0a3h,0d5h,0eah,0f7h,0ebh,057h	; 3468  ...............W
	defb 0bdh,0eah,0bfh,075h,0efh,0f5h,0fah,0d7h,001h,08ah,050h,0f0h,0f9h,0e8h,0a0h,049h	; 3478  ...u......P....I
	defb 07fh,0bfh,07fh,0bfh,07fh,0bfh,05fh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3488  ......_?........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3498  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 34a8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e8h,0d0h,0e9h,0f0h,0e8h,0f0h,0f8h,0f4h	; 34b8  ................
	defb 094h,00ah,007h,00dh,027h,003h,046h,005h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 34c8  ....'.F.........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,084h,030h,030h,0c8h,000h	; 34d8  ............00..
	defb 001h,008h,000h,020h,050h,020h,054h,0a8h,005h,00ah,007h,003h,001h,003h,001h,000h	; 34e8  ... P T.........
	defb 037h,09fh,07fh,0bfh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh	; 34f8  7...............
	defb 0eah,050h,0a4h,040h,0a9h,0d2h,0a4h,045h,001h,039h,045h,07fh,09eh,012h,013h,035h	; 3508  .P.@...E.9E....5
	defb 04ch,0ech,0d8h,048h,049h,079h,0ach,0bch,0e2h,042h,061h,025h,001h,001h,082h,002h	; 3518  L..HIy...Ba%....
	defb 000h,000h,000h,000h,000h,001h,00ch,07bh,0b8h,060h,0a3h,004h,01fh,0eeh,0ffh,0bfh	; 3528  .......{.`......
	defb 006h,009h,077h,0feh,0ffh,0ffh,0dfh,0ffh,0e7h,0deh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3538  ..w.............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3548  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3558  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0aah,055h,0afh,047h,0aeh,0d5h,0fah,0d5h	; 3568  .........U.G....
	defb 0bfh,0d7h,0aah,055h,02ah,054h,0aah,075h,0ech,04ah,0fah,05fh,0abh,07fh,0afh,0d5h	; 3578  ...U*T.u.J._....
	defb 05fh,02fh,017h,02fh,017h,08bh,005h,08bh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3588  _/./............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3598  ................
	defb 0ffh,0ffh,03fh,03fh,03fh,09fh,09fh,09fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 35a8  ..???...........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fah,0f4h,0fah,0fch,0feh,0fdh,0feh,0fdh	; 35b8  ................
	defb 083h,001h,042h,001h,000h,001h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 35c8  ..B.............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,001h,080h,080h,000h,000h,00bh,0efh,0ffh	; 35d8  ................
	defb 050h,080h,000h,000h,001h,04fh,0bfh,0ffh,001h,00fh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh	; 35e8  P....O....?.....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0fdh,0feh,0feh,0fbh,0fdh,0ffh,07bh,0bdh,07fh,0fdh	; 35f8  ............{...
	defb 0aah,05ah,0b8h,0e8h,05ch,0b4h,052h,0a7h,028h,071h,07ch,020h,085h,009h,002h,08fh	; 3608  .Z..\.R.(q| ....
	defb 0d7h,0b9h,081h,08fh,038h,03fh,0efh,0fbh,00ch,0f9h,06bh,0bfh,0ffh,0f7h,0ffh,0ffh	; 3618  ....8?....k.....
	defb 03fh,0dfh,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3628  ?...............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3638  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3648  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3658  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0eah,055h,0aah,057h,0eah,055h,0aeh,055h	; 3668  .........U.W.U.U
	defb 0aah,05dh,0aah,057h,0bah,075h,0bbh,055h,0abh,05fh,0efh,055h,0aeh,055h,0aah,0ffh	; 3678  .].W.u.U._.U.U..
	defb 0e5h,0e3h,0e5h,0b2h,0f1h,072h,0a1h,0f0h,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,07fh,0bfh	; 3688  .....r..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3698  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 36a8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh	; 36b8  ................
	defb 080h,009h,080h,040h,0a0h,040h,090h,0c0h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 36c8  ...@.@..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 36d8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 36e8  ................
	defb 0fdh,0efh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 36f8  ................
	defb 057h,0fbh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3708  W...............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3718  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3728  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3738  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3748  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3758  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3768  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3778  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3788  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3798  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 37a8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 37b8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 37c8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 37d8  ................
	defb 0aah,055h,08ah,045h,0aeh,07bh,0deh,0f5h,0aah,047h,0aah,055h,08fh,017h,0afh,01dh	; 37e8  .U.E.{...G.U....
	defb 08eh,034h,0c2h,055h,0b2h,0cdh,0fah,054h,06bh,015h,0aah,01dh,0bah,054h,0abh,057h	; 37f8  .4.U...Tk....T.W
	defb 0bfh,05dh,0beh,0f5h,0ffh,0d4h,0bah,0d5h,0ffh,015h,087h,057h,0ffh,075h,07bh,057h	; 3808  .].........W.u{W
	defb 0fah,054h,08bh,0a1h,0d3h,0f1h,093h,04bh,0aah,090h,0c7h,0ffh,0ffh,0ffh,0ffh,0ffh	; 3818  .T.....K........
	defb 042h,0e0h,0ech,0f8h,0edh,0fbh,0fdh,0fdh,0bah,075h,0fbh,0fdh,0ffh,0ffh,0ffh,0ffh	; 3828  B........u......
	defb 07fh,017h,0afh,047h,0e7h,0ddh,0eah,0fdh,0ffh,047h,0a2h,053h,0ffh,0d4h,0eah,075h	; 3838  ...G.....G.S...u
	defb 0ffh,047h,0a3h,053h,0ffh,03bh,09fh,057h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3848  .G.S.;.W........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,001h,001h,003h,001h,0ach,001h,001h,001h	; 3858  ................
	defb 072h,033h,01ah,013h,052h,013h,01eh,03fh,0aah,055h,0aah,055h,0aah,055h,0aah,055h	; 3868  r3..R..?.U.U.U.U
	defb 0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h	; 3878  .U.U.U.U.U.U.U.U
	defb 0aah,055h,08ah,045h,08ah,045h,08ah,045h,0aah,055h,0aah,055h,0aah,055h,0aah,055h	; 3888  .U.E.E.E.U.U.U.U
	defb 0aah,055h,0aah,057h,0bfh,07bh,0ffh,0ffh,0abh,07dh,0feh,0feh,0fdh,0fah,0f5h,0fah	; 3898  .U.W.{...}......
	defb 055h,0eah,0d3h,0a1h,0d6h,0bdh,016h,0adh,056h,0abh,0d6h,0adh,0dah,075h,0fbh,0afh	; 38a8  U.......V....u..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 38b8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 38c8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 38d8  ................
	defb 06fh,07dh,0eah,075h,0eah,0d5h,08ah,057h,0b6h,04dh,0aah,007h,028h,055h,0a8h,055h	; 38e8  o}.u...W.M..(U.U
	defb 0eah,045h,0a9h,054h,0bah,075h,0abh,07fh,0eeh,0fch,0f8h,0f5h,0ebh,0f7h,0aeh,07fh	; 38f8  .E.T.u..........
	defb 0bfh,0f7h,0f6h,0d5h,09fh,050h,0bah,0f5h,0ffh,01ah,0bch,076h,0ebh,051h,0a3h,0d7h	; 3908  .....P.....v.Q..
	defb 09bh,03fh,07bh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3918  .?{.............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3928  ................
	defb 0fah,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,03fh,01dh,08fh,05fh,0b9h,0f5h,0e8h,0f4h	; 3938  ........?.._....
	defb 0ffh,047h,0abh,053h,0ffh,037h,09bh,0d7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3948  .G.S.7..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,03fh,0ffh,0fbh,0f7h,06bh,0f5h,0aah,05dh	; 3958  ........?...k..]
	defb 0d2h,097h,092h,0d3h,0beh,073h,0fah,077h,0aah,055h,0aah,055h,0aah,055h,0aah,055h	; 3968  .....s.w.U.U.U.U
	defb 0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h	; 3978  .U.U.U.U.U.U.U.U
	defb 08ah,045h,08ah,045h,08bh,047h,0afh,05fh,0afh,05dh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3988  .E.E.G._.]......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f5h,0eeh,0dbh,0efh,0d4h,0a9h,0d2h,0a9h	; 3998  ................
	defb 05bh,0adh,0d6h,0a3h,0ceh,007h,0ach,054h,03eh,075h,0bah,077h,0dbh,077h,0abh,0ddh	; 39a8  [......T>u.w.w..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 39b8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 39c8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 39d8  ................
	defb 0aah,075h,0e3h,0c4h,0aeh,05fh,0abh,055h,08bh,017h,0a9h,0d5h,06ah,075h,0ffh,0ffh	; 39e8  .u..._.U....ju..
	defb 0eeh,0ddh,0bah,0fdh,0ebh,0cfh,0aeh,0dch,0beh,073h,0e3h,0d7h,0aeh,0ddh,0bah,0fdh	; 39f8  .........s......
	defb 0ffh,0d1h,0fah,057h,07eh,075h,0f6h,0d5h,0a7h,0cfh,0efh,03fh,09fh,01fh,09fh,03bh	; 3a08  ...W~u.....?...;
	defb 0ffh,0f7h,0afh,07fh,0efh,0dfh,0bdh,07bh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3a18  .......{........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3a28  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0f5h,0feh,0fdh,0fah,0fch,0ffh,0ffh	; 3a38  ................
	defb 0ffh,057h,06bh,077h,03fh,0f7h,0bbh,017h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3a48  .Wkw?...........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0eah,0d5h,0aeh,057h,0eah,055h,0bah,055h	; 3a58  ...........W.U.U
	defb 0beh,057h,0efh,0d5h,0beh,05dh,0bbh,057h,0aah,055h,0aah,0d5h,06ah,0f5h,0eah,0d5h	; 3a68  .W...].W.U..j...
	defb 0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h	; 3a78  .U.U.U.U.U.U.U.U
	defb 0afh,05fh,0afh,05fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3a88  ._._............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fah,0b5h,0dah,0e5h,0d2h,0adh,0dah,0efh	; 3a98  ................
	defb 0abh,0dfh,0abh,0d5h,0aah,055h,0eeh,0dfh,07ah,0edh,0bbh,057h,0beh,0f5h,0fbh,095h	; 3aa8  .....U..z..W....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3ab8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3ac8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3ad8  ................
	defb 0ebh,0d5h,0afh,077h,0bbh,06fh,0fbh,0dfh,03eh,05fh,0bah,073h,0ebh,0d7h,0beh,0ffh	; 3ae8  ...w.o..>_.s....
	defb 0b8h,075h,0fbh,0d7h,0efh,05dh,0feh,075h,0ebh,0cfh,08fh,05dh,0b9h,0f1h,0ebh,0d7h	; 3af8  .u...].u...]....
	defb 09fh,05ch,0bah,05dh,0feh,0ddh,09eh,05fh,0a9h,0f5h,06bh,057h,07eh,05fh,0ffh,0fdh	; 3b08  .\.]..._..kW~_..
	defb 0feh,0f5h,0abh,05fh,0afh,05fh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3b18  ..._._..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0fah,0f5h,0ebh,0f7h,0afh,05fh	; 3b28  ..............._
	defb 0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0feh,0ffh,0ffh,0ffh,0feh,0ffh	; 3b38  ................
	defb 09fh,0d7h,09bh,057h,09fh,0ffh,09bh,0cfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3b48  ...W............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0abh,055h,0aah,0d7h,0bfh,0ddh,0feh,077h	; 3b58  .........U.....w
	defb 0abh,055h,0aah,076h,0ebh,055h,0abh,05fh,0eah,0f5h,0eah,075h,0fah,0f5h,0aah,075h	; 3b68  .U.v.U._...u...u
	defb 0aah,055h,0aah,055h,0aah,055h,0aah,055h,0abh,055h,0aah,055h,0aah,055h,0aah,055h	; 3b78  .U.U.U.U.U.U.U.U
	defb 0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3b88  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0d6h,0fbh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh	; 3b98  ................
	defb 0bbh,0ffh,0ddh,0fbh,0ffh,0bfh,09fh,0fbh,0feh,0fdh,0deh,0ffh,071h,0f9h,0f5h,0cbh	; 3ba8  ............q...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3bb8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3bc8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3bd8  ................
	defb 0aeh,05ch,0bah,077h,0ebh,0f7h,0ffh,05dh,0ffh,0feh,0fbh,0feh,0fah,0f5h,0ffh,0ffh	; 3be8  .\.w...]........
	defb 0e7h,0c7h,0afh,0dch,0b8h,0f5h,0ebh,0f7h,0afh,0fdh,0beh,0f5h,0e7h,0d7h,0afh,05ch	; 3bf8  ...............\
	defb 03eh,0fdh,0fah,0ddh,0bah,0ddh,0bfh,0ffh,0e6h,055h,067h,057h,06fh,05fh,0ffh,0ffh	; 3c08  >........UgWo_..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3c18  ................
	defb 0feh,0fch,0f8h,0ffh,0ffh,0ffh,0ffh,0fch,0bfh,07fh,0ffh,0ffh,0ffh,0ffh,02fh,03ch	; 3c28  ............../<
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh	; 3c38  ................
	defb 00fh,04fh,08bh,04fh,0afh,05bh,0efh,0d7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3c48  .O.O.[..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ebh,0fdh,0fah,05dh,0feh,0fdh,0ffh,077h	; 3c58  ...........]...w
	defb 0bah,055h,0aah,05dh,0beh,055h,0bfh,055h,0dah,0f5h,0eah,075h,0eah,0d5h,0aah,0d5h	; 3c68  .U.].U.U...u....
	defb 0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,057h,0abh,057h,0afh,057h,0afh,057h	; 3c78  .U.U.U.U.W.W.W.W
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0feh,0ffh,0bfh,0bfh,0bfh,0ffh,03fh,05fh,01fh	; 3c88  .............?_.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3c98  ................
	defb 0fdh,0dfh,0bfh,0ddh,0f7h,0dbh,0b5h,0dfh,0ffh,0bbh,05fh,0bfh,057h,0fdh,0b6h,05bh	; 3ca8  .........._.W..[
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3cb8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3cc8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3cd8  ................
	defb 0f9h,075h,0ebh,0d7h,0efh,05dh,0fbh,0f5h,0eah,0fch,0eah,0bdh,0ffh,0ffh,0fah,0ech	; 3ce8  .u...]..........
	defb 0aeh,0fdh,0bfh,0f5h,0e7h,0d7h,0aeh,0ddh,0b8h,075h,0ffh,0f7h,0afh,03fh,03fh,07fh	; 3cf8  .........u...??.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3d08  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f7h,0ebh,0c7h,08fh,01fh	; 3d18  ................
	defb 0f6h,0e3h,0eeh,0feh,0fbh,0fah,0fdh,0fdh,074h,04eh,0cah,06ch,064h,0f8h,03ch,03fh	; 3d28  ........tN.ld.<?
	defb 07fh,07fh,03fh,03fh,07fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0fdh,0ffh,0fdh	; 3d38  ..??............
	defb 0ebh,057h,0a7h,057h,08bh,047h,097h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3d48  .W.W.G..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0beh,07dh,0feh,075h,0beh,06bh,0d7h,0f3h	; 3d58  .........}.u.k..
	defb 0aah,076h,0eah,0d7h,0bbh,0dfh,0afh,0dfh,06ah,075h,0aah,0d5h,0aah,0d5h,0aah,055h	; 3d68  .v......ju.....U
	defb 0aah,055h,0aah,055h,0aah,055h,0aah,055h,0abh,057h,0aah,055h,0abh,055h,0aah,055h	; 3d78  .U.U.U.U.W.U.U.U
	defb 0fdh,07fh,0fch,0fdh,0fdh,0feh,0beh,056h,02fh,0f7h,0c7h,007h,0e7h,0cfh,00fh,00fh	; 3d88  .......V/.......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3d98  ................
	defb 0b5h,0fbh,0d7h,0bdh,0dah,0b7h,0fah,0d5h,0edh,05bh,0aeh,05bh,0adh,057h,0afh,0dah	; 3da8  .........[.[.W..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3db8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3dc8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3dd8  ................
	defb 0fbh,07fh,0afh,07dh,0b9h,071h,0ebh,0d7h,0fah,0edh,0ffh,0ffh,0dah,0fch,0fah,0d5h	; 3de8  ...}.q..........
	defb 0bah,0f5h,0ffh,0d7h,0bfh,0dfh,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3df8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0f8h,0ech,0ffh,0ffh,0ffh,0ffh,0bfh,05fh,079h,0e8h	; 3e08  ............._y.
	defb 0feh,0fch,0f8h,0f1h,0e3h,0ffh,0ffh,0ffh,0bfh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3e18  ................
	defb 0f9h,0f9h,0fch,0fch,0feh,0ffh,0ffh,0ffh,01fh,01fh,03fh,03fh,07fh,0ffh,0ffh,0ffh	; 3e28  ..........??....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,0ffh,0fdh,0fah,0f5h,0eah,0d4h,0bah,055h,0a0h,04ah	; 3e38  .............U.J
	defb 043h,02fh,007h,057h,0abh,07fh,0ffh,05fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3e48  C/.W..._........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0adh,0bfh,0f7h,0e7h,0fdh,07fh,0ffh,0feh	; 3e58  ................
	defb 0feh,0ffh,0feh,0bbh,0f6h,0f3h,0f2h,0dfh,0aah,055h,0aah,055h,0aah,055h,0aah,055h	; 3e68  .........U.U.U.U
	defb 0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h	; 3e78  .U.U.U.U.U.U.U.U
	defb 0afh,056h,0afh,055h,0a3h,045h,0a3h,046h,0cfh,09fh,037h,0ffh,0efh,0dfh,0ffh,0ffh	; 3e88  .V.U.E.F..7.....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3e98  ................
	defb 0bah,0d5h,0fah,0b5h,0dah,0b5h,0dah,0b5h,0afh,05dh,0aeh,056h,0afh,055h,0abh,056h	; 3ea8  .........].V.U.V
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3eb8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3ec8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3ed8  ................
	defb 0efh,07dh,0fbh,075h,0ffh,0d7h,0bfh,05dh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3ee8  .}.u...]........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3ef8  ................
	defb 0c6h,0ddh,0fch,0f6h,0f5h,0fah,0fah,0f2h,09ch,094h,0d8h,0c8h,0f0h,079h,07fh,03fh	; 3f08  .............y.?
	defb 0ffh,07fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3f18  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh	; 3f28  ................
	defb 0fah,0fch,0eah,0d0h,0e8h,052h,086h,051h,085h,02ch,05ah,0b6h,04eh,0e7h,023h,0d5h	; 3f38  .....R.Q.,Z.N.#.
	defb 06bh,01fh,07fh,02fh,013h,02fh,0b7h,0dfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3f48  k.././..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0edh,056h,0adh,05ah,0adh,05ah,0ach,0d1h	; 3f58  .........V.Z.Z..
	defb 052h,093h,01eh,013h,01ah,01bh,032h,0f3h,0aah,055h,0aah,055h,0aah,055h,0aah,055h	; 3f68  R.....2..U.U.U.U
	defb 0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h	; 3f78  .U.U.U.U.U.U.U.U
	defb 0a3h,045h,0a2h,045h,0a2h,045h,0a2h,045h,0ffh,077h,0eah,055h,0eah,055h,0eah,055h	; 3f88  .E.E.E.E.w.U.U.U
	defb 0ffh,0ffh,0ffh,05fh,0afh,05fh,0abh,055h,0ffh,0ffh,0ffh,0ffh,0f7h,0fbh,0efh,055h	; 3f98  ..._._.U.......U
	defb 0feh,0bah,0ddh,0bah,0f5h,0d2h,0b0h,0deh,0aeh,0d7h,06bh,0a3h,00eh,04eh,058h,04fh	; 3fa8  ..........k..NXO
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3fb8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3fc8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3fd8  ................
	defb 0f9h,071h,0ebh,0d7h,0efh,07fh,0bfh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3fe8  .q..............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3ff8  ................
	defb 0f2h,0f8h,0f8h,0fch,0ffh,0c7h,08fh,01fh,03fh,07fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4008  ........?.......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4018  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0fdh,0fbh,0feh,0fdh,0fah,0f4h,0cah,0a1h,051h,0a3h	; 4028  ..............Q.
	defb 037h,01fh,02ch,01ah,0bdh,06ah,0f1h,0d2h,0c3h,0adh,0deh,0ffh,06ch,0fah,039h,0feh	; 4038  7.,..j......l.9.
	defb 0fbh,07fh,09fh,00fh,043h,00fh,0dfh,05fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4048  ....C.._........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0aah,05ch,0a0h,000h,000h,000h,000h,00ch	; 4058  .........\......
	defb 052h,053h,05ah,05fh,012h,053h,01eh,01bh,0aah,055h,0aah,055h,0aah,055h,0aah,055h	; 4068  RSZ_.S...U.U.U.U
	defb 0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h	; 4078  .U.U.U.U.U.U.U.U
	defb 0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h	; 4088  .U.U.U.U.U.U.U.U
	defb 0aah,055h,0aah,055h,0aah,055h,0aah,055h,0abh,055h,0aah,055h,0abh,055h,0aah,055h	; 4098  .U.U.U.U.U.U.U.U
	defb 094h,090h,094h,0b4h,0f4h,09ch,0dch,09eh,0d9h,062h,001h,003h,001h,061h,092h,007h	; 40a8  .........b...a..
	defb 0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 40b8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 40c8  ................
	defb 038h,038h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h	; 40d8  8800000000000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,038h,038h,038h	; 40e8  0000000000000888
	defb 038h,038h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h	; 40f8  8800000000000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,038h,038h,038h	; 4108  0000000000000888
	defb 038h,038h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h	; 4118  88pppppppppppppp
	defb 070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,038h,038h,038h	; 4128  ppppppppppppp888
	defb 078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h	; 4138  xxxxxxxxxxxxxxxx
	defb 078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,038h,038h,038h	; 4148  xxxxxxxxxxxxx888
	defb 038h,038h,078h,078h,078h,070h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h	; 4158  88xxxpxxxxxxxxxx
	defb 078h,078h,078h,038h,078h,078h,078h,078h,078h,078h,030h,030h,030h,038h,038h,038h	; 4168  xxx8xxxxxx000888
	defb 030h,030h,070h,070h,070h,038h,078h,038h,070h,070h,030h,030h,038h,038h,038h,038h	; 4178  00ppp8x8pp008888
	defb 038h,038h,038h,020h,020h,038h,038h,038h,078h,078h,038h,078h,078h,038h,030h,038h	; 4188  888  888xx8xx808
	defb 038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h	; 4198  8888888888888888
	defb 038h,038h,038h,020h,020h,038h,038h,038h,078h,070h,038h,078h,078h,038h,030h,038h	; 41a8  888  888xp8xx808
	defb 038h,06fh,06fh,06fh,06fh,068h,068h,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh	; 41b8  8oooohhooooooooo
	defb 068h,038h,038h,020h,020h,060h,038h,078h,070h,038h,038h,078h,078h,038h,030h,038h	; 41c8  h88  `8xp88xx808
	defb 038h,06fh,06fh,06fh,06fh,06fh,06fh,068h,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh	; 41d8  8oooooohoooooooo
	defb 06fh,038h,038h,020h,020h,060h,038h,078h,070h,038h,038h,068h,068h,038h,030h,038h	; 41e8  o88  `8xp88hh808
	defb 038h,06fh,068h,068h,06fh,068h,068h,068h,078h,07dh,06fh,068h,068h,068h,06fh,06fh	; 41f8  8ohhohhhx}ohhhoo
	defb 06fh,038h,038h,020h,060h,030h,038h,078h,078h,070h,078h,068h,068h,038h,030h,038h	; 4208  o88 `08xxpxhh808
	defb 038h,068h,038h,078h,06fh,068h,068h,078h,070h,078h,06fh,06fh,068h,068h,068h,06fh	; 4218  8h8xohhxpxoohhho
	defb 06fh,038h,038h,020h,060h,038h,078h,078h,078h,038h,078h,078h,028h,038h,030h,038h	; 4228  o88 `8xxx8xx(808
	defb 038h,038h,038h,078h,06fh,068h,078h,078h,070h,078h,078h,078h,078h,068h,068h,068h	; 4238  888xohxxpxxxxhhh
	defb 068h,038h,038h,020h,060h,038h,078h,078h,078h,078h,078h,078h,078h,038h,038h,038h	; 4248  h88 `8xxxxxxx888
	defb 038h,038h,038h,038h,038h,078h,078h,078h,070h,078h,078h,078h,078h,038h,078h,078h	; 4258  88888xxxpxxxx8xx
	defb 078h,038h,038h,020h,060h,060h,038h,078h,070h,070h,038h,078h,078h,038h,038h,038h	; 4268  x88 ``8xpp8xx888
	defb 038h,038h,038h,038h,038h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h	; 4278  88888xxxxxxxxxxx
	defb 078h,038h,038h,020h,020h,060h,038h,078h,070h,070h,078h,078h,078h,078h,038h,038h	; 4288  x88  `8xppxxxx88
	defb 038h,038h,038h,038h,038h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h	; 4298  88888xxxxxxxxxxx
	defb 078h,038h,038h,038h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,038h,038h	; 42a8  x888xxxxxxxxxx88
	defb 038h,038h,020h,020h,020h,020h,030h,030h,060h,070h,060h,070h,070h,030h,030h,038h	; 42b8  88    00`p`pp008
	defb 038h,078h,078h,038h,038h,038h,038h,038h,038h,060h,060h,060h,038h,038h,038h,038h	; 42c8  8xx888888```8888
	defb 038h,038h,020h,020h,020h,030h,030h,070h,060h,038h,038h,038h,070h,070h,030h,038h	; 42d8  88   00p`888pp08
	defb 038h,060h,078h,038h,038h,038h,038h,038h,038h,060h,060h,020h,038h,038h,038h,038h	; 42e8  8`x888888`` 8888
	defb 038h,038h,020h,020h,030h,030h,030h,070h,048h,038h,038h,008h,038h,070h,030h,038h	; 42f8  88  000pH88.8p08
	defb 038h,060h,060h,038h,038h,038h,038h,038h,038h,060h,020h,020h,038h,038h,038h,038h	; 4308  8``888888`  8888
	defb 038h,038h,020h,030h,030h,030h,070h,068h,048h,008h,038h,028h,008h,038h,070h,038h	; 4318  88 000phH.8(.8p8
	defb 038h,060h,060h,038h,038h,038h,038h,038h,038h,060h,020h,020h,038h,038h,038h,038h	; 4328  8``888888`  8888
	defb 038h,038h,030h,028h,030h,030h,030h,068h,038h,038h,038h,038h,030h,038h,070h,038h	; 4338  880(000h888808p8
	defb 038h,020h,060h,038h,038h,038h,030h,030h,038h,038h,038h,038h,038h,038h,038h,038h	; 4348  8 `8880088888888
	defb 038h,038h,030h,028h,030h,030h,038h,038h,038h,038h,038h,038h,030h,038h,038h,038h	; 4358  880(008888880888
	defb 038h,020h,020h,038h,038h,038h,030h,030h,038h,038h,038h,038h,038h,038h,038h,038h	; 4368  8  8880088888888
	defb 038h,038h,030h,028h,030h,038h,030h,030h,038h,038h,038h,030h,030h,038h,030h,038h	; 4378  880(080088800808
	defb 038h,060h,038h,038h,038h,038h,038h,030h,038h,038h,038h,038h,038h,038h,038h,038h	; 4388  8`88888088888888
	defb 038h,038h,030h,030h,038h,038h,030h,030h,038h,038h,038h,038h,038h,030h,030h,038h	; 4398  8800880088888008
	defb 038h,078h,078h,038h,038h,038h,038h,038h,038h,038h,078h,078h,038h,038h,038h,038h	; 43a8  8xx8888888xx8888
	defb 038h,038h,030h,038h,038h,038h,030h,030h,038h,038h,038h,038h,030h,030h,030h,038h	; 43b8  8808880088880008
	defb 038h,078h,078h,038h,038h,038h,038h,038h,038h,038h,078h,078h,038h,038h,038h,038h	; 43c8  8xx8888888xx8888

; ======================================================================
; CODIGO 0x43d8..0x43e4  (12 bytes)
; ======================================================================


muda_el_lector_de_cinta:		; A 0x0562, donde nadie lo pisa
	ld hl,043e4h		;43d8   ; se copia a 0x0562
	ld de,00562h		;43db
	ld bc,000d4h		;43de   ; 212 bytes
	ldir		;43e1   ; copia se copia
	ret			;43e3   ; fin de muda_el_lector_de_cinta

; ----------------------------------------------------------------------
; DATOS lector_de_cinta: Se copia a 0x0562: la LD-BYTES del Spectrum con los
;   puertos del MSX
;   0x43e4..0x44b8  (212 bytes)
DATA_lector_de_cinta:
	defb 021h,01ch,006h,0e5h,0f5h,03eh,008h,0d3h,0abh,03eh,007h,0d3h,0a0h,0dbh,0a2h,032h	; 43e4  !....>...>.....2
	defb 034h,006h,03eh,007h,0d3h,0a0h,03eh,0bfh,0d3h,0a1h,03eh,00eh,0d3h,0a0h,0f1h,014h	; 43f4  4.>...>...>.....
	defb 008h,015h,0f3h,03eh,005h,04fh,0bfh,0cdh,0f9h,005h,030h,0fbh,021h,015h,004h,010h	; 4404  ...>.O....0.!...
	defb 0feh,02bh,07ch,0b5h,020h,0f9h,0cdh,0f5h,005h,030h,0ech,006h,09ch,0cdh,0f5h,005h	; 4414  .+|. ....0......
	defb 030h,0e5h,03eh,0c6h,0b8h,030h,0e0h,024h,020h,0f1h,006h,0c9h,0cdh,0f9h,005h,030h	; 4424  0.>..0.$ ......0
	defb 0d6h,078h,0feh,0d4h,030h,0f4h,0cdh,0f9h,005h,0d0h,026h,000h,006h,0b0h,018h,018h	; 4434  .x..0.....&.....
	defb 008h,020h,005h,0ddh,075h,000h,018h,00ah,0cbh,019h,0adh,0c0h,079h,017h,04fh,013h	; 4444  . ..u.......y.O.
	defb 018h,002h,0ddh,023h,01bh,008h,006h,0b2h,02eh,001h,0cdh,0f5h,005h,0d0h,03eh,0cbh	; 4454  ...#..........>.
	defb 0b8h,0cbh,015h,006h,0b0h,0d2h,0dch,005h,07ch,0adh,067h,07ah,0b3h,020h,0d1h,07ch	; 4464  ........|.gz. .|
	defb 0feh,001h,0c9h,0cdh,0f9h,005h,0d0h,03eh,016h,03dh,020h,0fdh,0a7h,004h,000h,0c8h	; 4474  .......>.= .....
	defb 03eh,000h,0dbh,0a2h,02fh,0a9h,0e6h,080h,0cah,0ffh,005h,079h,02fh,04fh,0edh,05fh	; 4484  >.../......y/O._
	defb 0e6h,00fh,0d3h,099h,03eh,087h,0d3h,099h,037h,0c9h,01eh,013h,03eh,009h,0d3h,0abh	; 4494  ....>...7...>...
	defb 03eh,007h,0d3h,0a0h,03ah,034h,006h,0d3h,0a1h,03eh,001h,0d3h,099h,03eh,087h,0d3h	; 44a4  >...:4...>...>..
	defb 099h,0c9h,000h,0ffh	; 44b4

; ======================================================================
; CODIGO 0x44b8..0x44d4  (28 bytes)
; ======================================================================


opcion_de_redefinir:		; Y deja puesto el teclado
	call redefine_las_teclas		;44b8   ; pausa no
	ld a,000h		;44bb   ; 0, para si se juega con la palanca
	ld (01000h),a		;44bd   ; guarda si se juega con la palanca
	ret			;44c0   ; fin de opcion_de_redefinir
lee_las_opciones:		; E, un bit por tecla
	ld ix,044d4h		;44c1   ; fila y bit
	push hl			;44c5   ; guarda HL mientras llama a una_del_mando
	ld hl,044deh		;44c6   ; el final de la tabla de teclas
	ld (hl),000h		;44c9   ; 0, en el final de la tabla de teclas
	ld e,000h		;44cb
	ld b,005h		;44cd
	call una_del_mando		;44cf   ; de cinco
	pop hl			;44d2   ; HL otra vez, como en 0x44C5
	ret			;44d3   ; fin de lee_las_opciones

; ----------------------------------------------------------------------
; DATOS teclas_del_menu: Fila y bit: 1, 2, 3, 4 y 0
;   0x44d4..0x44de  (10 bytes)
DATA_teclas_del_menu:
	defb 0f0h,002h,0f0h,004h,0f0h,008h,0f0h,010h,0f0h,001h	; 44d4  ..........

; ----------------------------------------------------------------------
; DATOS tope_de_las_teclas: -
;   0x44de..0x44df  (1 bytes)
DATA_tope_de_las_teclas:
	defb 000h	; 44de

; ======================================================================
; CODIGO 0x44df..0x45f6  (279 bytes)
; ======================================================================


redefine_las_teclas:		; Pausa no: fuego, arriba, abajo, izquierda y derecha
	call borra_los_letreros		;44df   ; la mitad de abajo
	call prepara_las_teclas		;44e2   ; ninguna usada aun
	ld b,060h		;44e5
	ld c,040h		;44e7
	call casilla_a_vram		;44e9   ; de B y C a HL
	ld de,045fdh		;44ec
	call escribe_un_texto		;44ef   ; el color, y letras hasta la que lleva el bit 7
	call pide_una_tecla		;44f2   ; que no este ya usada
	ld a,0f1h		;44f5
	ex af,af'			;44f7   ; guarda A en el otro juego: que tecla ha sido
	ld a,(047b0h)		;44f8   ; que tecla ha sido
	ld b,060h		;44fb
	ld c,0a0h		;44fd
	call casilla_a_vram		;44ff   ; de B y C a HL
	cp 024h		;4502   ; 0x24?
	push af			;4504   ; guarda A y banderas mientras llama a escribe_el_nombre
	call c,escribe_el_nombre		;4505   ; las teclas que no son una letra
	pop af			;4508   ; A y banderas otra vez: sus ocho puntos y su color
	jr c,redefine_las_teclas_1		;4509   ; si: adelante, a 0x450E: de B y C a HL
	call una_letra		;450b   ; sus ocho puntos y su color
redefine_las_teclas_1:
	ld b,070h		;450e
	ld c,040h		;4510
	call casilla_a_vram		;4512   ; de B y C a HL
	ld de,04604h		;4515
	call escribe_un_texto		;4518   ; el color, y letras hasta la que lleva el bit 7
	call pide_una_tecla		;451b   ; que no este ya usada
	ld a,0f1h		;451e
	ex af,af'			;4520   ; recupera el A guardado: que tecla ha sido
	ld a,(047b0h)		;4521   ; que tecla ha sido
	ld b,070h		;4524
	ld c,0a0h		;4526
	call casilla_a_vram		;4528   ; de B y C a HL
	cp 024h		;452b   ; 0x24?
	push af			;452d   ; guarda A y banderas mientras llama a escribe_el_nombre
	call c,escribe_el_nombre		;452e   ; las teclas que no son una letra
	pop af			;4531   ; A y banderas otra vez: sus ocho puntos y su color
	jr c,redefine_las_teclas_2		;4532   ; si: adelante, a 0x4537: de B y C a HL
	call una_letra		;4534   ; sus ocho puntos y su color
redefine_las_teclas_2:
	ld b,080h		;4537
	ld c,040h		;4539
	call casilla_a_vram		;453b   ; de B y C a HL
	ld de,0460ch		;453e
	call escribe_un_texto		;4541   ; el color, y letras hasta la que lleva el bit 7
	call pide_una_tecla		;4544   ; que no este ya usada
	ld a,0f1h		;4547
	ex af,af'			;4549   ; guarda A en el otro juego: que tecla ha sido
	ld a,(047b0h)		;454a   ; que tecla ha sido
	ld b,080h		;454d
	ld c,0a0h		;454f
	call casilla_a_vram		;4551   ; de B y C a HL
	cp 024h		;4554   ; 0x24?
	push af			;4556   ; guarda A y banderas mientras llama a escribe_el_nombre
	call c,escribe_el_nombre		;4557   ; las teclas que no son una letra
	pop af			;455a   ; A y banderas otra vez: sus ocho puntos y su color
	jr c,redefine_las_teclas_3		;455b   ; si: adelante, a 0x4560: de B y C a HL
	call una_letra		;455d   ; sus ocho puntos y su color
redefine_las_teclas_3:
	ld b,090h		;4560
	ld c,040h		;4562
	call casilla_a_vram		;4564   ; de B y C a HL
	ld de,04614h		;4567
	call escribe_un_texto		;456a   ; el color, y letras hasta la que lleva el bit 7
	call pide_una_tecla		;456d   ; que no este ya usada
	ld a,0f1h		;4570
	ex af,af'			;4572   ; recupera el A guardado: que tecla ha sido
	ld a,(047b0h)		;4573   ; que tecla ha sido
	ld b,090h		;4576   ; 144 vueltas
	ld c,0a0h		;4578
	call casilla_a_vram		;457a   ; de B y C a HL
	cp 024h		;457d   ; 0x24?
	push af			;457f   ; guarda A y banderas mientras llama a escribe_el_nombre
	call c,escribe_el_nombre		;4580   ; las teclas que no son una letra
	pop af			;4583   ; A y banderas otra vez: sus ocho puntos y su color
	jr c,redefine_las_teclas_4		;4584   ; si: adelante, a 0x4589: 160 vueltas
	call una_letra		;4586   ; sus ocho puntos y su color
redefine_las_teclas_4:
	ld b,0a0h		;4589   ; 160 vueltas
	ld c,040h		;458b
	call casilla_a_vram		;458d   ; de B y C a HL
	ld de,0461fh		;4590
	call escribe_un_texto		;4593   ; el color, y letras hasta la que lleva el bit 7
	call pide_una_tecla		;4596   ; que no este ya usada
	ld a,0f1h		;4599
	ex af,af'			;459b   ; guarda A en el otro juego: que tecla ha sido
	ld a,(047b0h)		;459c   ; que tecla ha sido
	ld b,0a0h		;459f   ; 160 vueltas
	ld c,0a0h		;45a1
	call casilla_a_vram		;45a3   ; de B y C a HL
	cp 024h		;45a6   ; 0x24?
	push af			;45a8   ; guarda A y banderas mientras llama a escribe_el_nombre
	call c,escribe_el_nombre		;45a9   ; las teclas que no son una letra
	pop af			;45ac   ; A y banderas otra vez: sus ocho puntos y su color
	jr c,redefine_las_teclas_5		;45ad   ; si: adelante, a 0x45B2: 176 vueltas
	call una_letra		;45af   ; sus ocho puntos y su color
redefine_las_teclas_5:
	ld b,0b0h		;45b2   ; 176 vueltas
	ld c,040h		;45b4
	call casilla_a_vram		;45b6   ; de B y C a HL
	ld de,045f6h		;45b9   ; PAUSA, FUEGO, ARRIBA, ABAJO, IZQUIERDA y DERECHA, y las teclas con nombre
	call escribe_un_texto		;45bc   ; el color, y letras hasta la que lleva el bit 7
	call pide_una_tecla		;45bf   ; que no este ya usada
	ld a,0f1h		;45c2
	ex af,af'			;45c4   ; recupera el A guardado: que tecla ha sido
	ld a,(047b0h)		;45c5   ; que tecla ha sido
	ld b,0b0h		;45c8   ; 176 vueltas
	ld c,0a0h		;45ca
	call casilla_a_vram		;45cc   ; de B y C a HL
	cp 024h		;45cf   ; 0x24?
	push af			;45d1   ; guarda A y banderas mientras llama a escribe_el_nombre
	call c,escribe_el_nombre		;45d2   ; las teclas que no son una letra
	pop af			;45d5   ; A y banderas otra vez: sus ocho puntos y su color
	jr c,redefine_las_teclas_6		;45d6   ; si: adelante, a 0x45DB: todas
	call una_letra		;45d8   ; sus ocho puntos y su color
redefine_las_teclas_6:
	call espera_a_que_sueltes		;45db   ; todas
	jp espera_una_tecla		;45de   ; cualquiera
escribe_el_nombre:		; Las teclas que no son una letra
	ld d,000h		;45e1
	push hl			;45e3   ; guarda HL: el bucle lo gasta
	push bc			;45e4   ; guarda BC: el bucle lo gasta
	ld b,a			;45e5
	ld hl,0464ah		;45e6   ; las que no tienen letra
escribe_el_nombre_1:
	ld e,(hl)			;45e9   ; E, de las que no tienen letra
	inc e			;45ea   ; las que no tienen letra + 1
	inc e			;45eb   ; las que no tienen letra + 1
	add hl,de			;45ec   ; las que no tienen letra + DE
	djnz escribe_el_nombre_1		;45ed   ; repite desde 0x45E9, B vueltas
	ex de,hl			;45ef   ; HL pasa a DE: las que no tienen letra
	inc de			;45f0   ; DE al byte siguiente, para la proxima
	pop bc			;45f1   ; BC otra vez, como en 0x45E4
	pop hl			;45f2   ; HL otra vez, como en 0x45E3
	jp escribe_un_texto		;45f3   ; el color, y letras hasta la que lleva el bit 7

; ----------------------------------------------------------------------
; DATOS textos_de_redefinir: PAUSA, FUEGO, ARRIBA, ABAJO, IZQUIERDA y DERECHA,
;   y las teclas con nombre
;   0x45f6..0x464a  (84 bytes)
DATA_textos_de_redefinir:
	defb 004h,050h,041h,055h,053h,041h,0a0h,002h,046h,055h,045h,047h,04fh,0a0h,005h,041h	; 45f6  .PAUSA..FUEGO..A
	defb 052h,052h,049h,042h,041h,0a0h,005h,041h,042h,041h,04ah,04fh,020h,0a0h,005h,049h	; 4606  RRIBA..ABAJO ..I
	defb 05ah,051h,055h,049h,045h,052h,044h,041h,0a0h,005h,044h,045h,052h,045h,043h,048h	; 4616  ZQUIERDA..DERECH
	defb 041h,0a0h,047h,045h,053h,050h,041h,043h,049h,04fh,0a0h,047h,053h,020h,053h,048h	; 4626  A.GESPACIO.GS SH
	defb 049h,046h,054h,0a0h,047h,043h,020h,053h,048h,049h,046h,054h,0a0h,047h,045h,04eh	; 4636  IFT.GC SHIFT.GEN
	defb 054h,045h,052h,0a0h	; 4646

; ----------------------------------------------------------------------
; DATOS nombres_de_teclas: Las que no tienen letra
;   0x464a..0x4714  (202 bytes)
DATA_nombres_de_teclas:
	defb 001h,001h,001h,005h,047h,053h,048h,049h,046h,0d4h,004h,047h,043h,054h,052h,0cch	; 464a  ....GSHIF..GCTR.
	defb 005h,047h,047h,052h,041h,050h,0c8h,004h,047h,043h,041h,050h,0d3h,001h,047h,0a0h	; 465a  .GGRAP..GCAP..G.
	defb 003h,047h,046h,020h,0b1h,003h,047h,046h,020h,0b2h,003h,047h,046h,020h,0b3h,003h	; 466a  .GF ..GF ..GF ..
	defb 047h,046h,020h,0b4h,003h,047h,046h,020h,0b5h,006h,047h,045h,053h,043h,041h,050h	; 467a  GF ..GF ..GESCAP
	defb 0c5h,003h,047h,054h,041h,0c2h,004h,047h,053h,054h,04fh,0d0h,002h,047h,042h,0d3h	; 468a  ..GTA..GSTO..GB.
	defb 006h,047h,053h,045h,04ch,045h,043h,0d4h,005h,047h,045h,04eh,054h,045h,0d2h,007h	; 469a  .GSELEC..GENTE..
	defb 047h,053h,050h,041h,043h,045h,020h,0a0h,004h,047h,048h,04fh,04dh,0c5h,003h,047h	; 46aa  GSPACE ..GHOM..G
	defb 049h,04eh,0d3h,003h,047h,044h,045h,0cch,00bh,047h,043h,055h,052h,053h,04fh,052h	; 46ba  IN..GDE..GCURSOR
	defb 020h,049h,05ah,051h,0a0h,00bh,047h,043h,055h,052h,053h,04fh,052h,020h,041h,052h	; 46ca   IZQ..GCURSOR AR
	defb 052h,0a0h,00bh,047h,043h,055h,052h,053h,04fh,052h,020h,041h,042h,04ah,0a0h,00bh	; 46da  R..GCURSOR ABJ..
	defb 047h,043h,055h,052h,053h,04fh,052h,020h,044h,043h,048h,0a0h,001h,047h,0a0h,001h	; 46ea  GCURSOR DCH..G..
	defb 047h,0a0h,001h,047h,0a0h,001h,047h,0a0h,001h,047h,0a0h,001h,047h,0a0h,001h,047h	; 46fa  G..G..G..G..G..G
	defb 0a0h,001h,047h,0a0h,001h,047h,0a0h,001h,047h,0a0h	; 470a  ..G..G..G.

; ======================================================================
; CODIGO 0x4714..0x4766  (82 bytes)
; ======================================================================


prepara_las_teclas:		; Ninguna usada aun
	ld hl,01002h		;4714   ; las teclas del juego
	ld (047aeh),hl		;4717   ; guarda donde se guarda la tecla que se pide
	ld hl,04766h		;471a   ; la letra de cada tecla
	ld b,048h		;471d   ; 72 vueltas
prepara_las_teclas_1:
	res 7,(hl)		;471f   ; quita el bit 7 de la letra de cada tecla
	inc hl			;4721   ; HL al byte siguiente de la letra de cada tecla
	djnz prepara_las_teclas_1		;4722   ; repite desde 0x471F, 72 vueltas
	ret			;4724   ; fin de prepara_las_teclas
pide_una_tecla:		; Que no este ya usada
	ld hl,(047aeh)		;4725   ; donde se guarda la tecla que se pide
	call espera_a_que_sueltes		;4728   ; todas
busca_tecla_pulsada:		; Recorre las nueve filas del teclado
	ld de,0f000h		;472b
busca_tecla_pulsada_1:
	ld a,d			;472e
	out (0aah),a		;472f   ; que fila del teclado
	in a,(0a9h)		;4731   ; la fila del teclado
	ld b,008h		;4733   ; 8 vueltas
busca_tecla_pulsada_2:
	rrca			;4735   ; A: gira a la derecha
	jr nc,apunta_la_tecla		;4736   ; no: su fila y su bit
	inc e			;4738
	djnz busca_tecla_pulsada_2		;4739   ; repite desde 0x4735, 8 vueltas
	inc d			;473b
	ld a,d			;473c
	cp 0f9h		;473d   ; 0xF9?
	jr nz,busca_tecla_pulsada_1		;473f   ; no: atras, a 0x472E: que fila del teclado
	jr busca_tecla_pulsada		;4741   ; recorre las nueve filas del teclado
apunta_la_tecla:		; Su fila y su bit
	ld a,000h		;4743   ; 0, para guardarlo donde apunta HL
	scf			;4745   ; acarreo: apunta_la_tecla dice que no
apunta_la_tecla_1:
	rra			;4746   ; 0, para guardarlo donde apunta HL: a la derecha: el bit 0 sale al acarreo
	djnz apunta_la_tecla_1		;4747   ; repite desde 0x4746, B vueltas
	ld (hl),d			;4749
	inc hl			;474a   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;474b   ; lo guarda donde apunta HL
	inc hl			;474c   ; HL al byte siguiente, para la proxima
	push hl			;474d   ; guarda HL: hace falta para otra cosa (la letra de cada tecla)
	ld d,000h		;474e   ; D a cero: solo cuenta E
	ld hl,04766h		;4750   ; la letra de cada tecla
	add hl,de			;4753   ; la letra de cada tecla + DE
	ld a,(hl)			;4754   ; lee la letra de cada tecla
	bit 7,a		;4755   ; bit 7 de la letra de cada tecla?
	jr z,apunta_la_tecla_2		;4757   ; no: adelante, a 0x475C: que tecla ha sido
	pop hl			;4759   ; HL otra vez, como en 0x474D
	jr pide_una_tecla		;475a   ; que no este ya usada
apunta_la_tecla_2:
	ld (047b0h),a		;475c   ; guarda que tecla ha sido
	set 7,(hl)		;475f   ; pone el bit 7 de la letra de cada tecla
	pop hl			;4761   ; saca HL, que se guardo antes de llegar aqui
	ld (047aeh),hl		;4762   ; guarda donde se guarda la tecla que se pide
	ret			;4765   ; fin de apunta_la_tecla

; ----------------------------------------------------------------------
; DATOS letras_del_teclado: La letra de cada tecla; el bit 7 dice que ya esta
;   usada
;   0x4766..0x47ae  (72 bytes)
DATA_letras_del_teclado:
	defb 030h,031h,032h,033h,034h,035h,036h,037h,038h,039h,02dh,03dh,05ch,07bh,07dh,03bh	; 4766  0123456789-=\{};
	defb 03ah,020h,02ch,02eh,02fh,05eh,041h,042h,043h,044h,045h,046h,047h,048h,049h,04ah	; 4776  : ,./^ABCDEFGHIJ
	defb 04bh,04ch,04dh,04eh,04fh,050h,051h,052h,053h,054h,055h,056h,057h,058h,059h,05ah	; 4786  KLMNOPQRSTUVWXYZ
	defb 001h,002h,003h,004h,005h,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,00fh,010h	; 4796  ................
	defb 011h,012h,013h,014h,015h,016h,017h,018h	; 47a6  ........

; ----------------------------------------------------------------------
; DATOS tecla_que_se_pide: Donde se guarda, y cual ha sido
;   0x47ae..0x47b1  (3 bytes)
DATA_tecla_que_se_pide:
	defb 000h,000h,000h	; 47ae

; ======================================================================
; CODIGO 0x47b1..0x47dc  (43 bytes)
; ======================================================================


arranca_la_musica:		; Si no suena ya
	ld a,(047dch)		;47b1   ; si la musica ya suena
	and a			;47b4   ; es cero? (si la musica ya suena)
	jr nz,arranca_la_musica_1		;47b5   ; no: adelante, a 0x47D1: si la musica ya suena
	call calla_las_tres_voces		;47b7   ; las tres, a una partitura vacia
	xor a			;47ba   ; A a cero, para la que se pida, o la primera que este callada
	ld de,04fd5h		;47bb   ; la partitura, primera voz
	call toca_en_una_voz_libre		;47be   ; la que se pida, o la primera que este callada
	ld a,001h		;47c1
	ld de,0500ch		;47c3   ; la partitura, segunda voz
	call toca_en_una_voz_libre		;47c6   ; la que se pida, o la primera que este callada
	ld a,002h		;47c9
	ld de,05043h		;47cb   ; la partitura, tercera voz
	call toca_en_una_voz_libre		;47ce   ; la que se pida, o la primera que este callada
arranca_la_musica_1:
	ld a,001h		;47d1   ; 1, para si la musica ya suena
	ld (047dch),a		;47d3   ; guarda si la musica ya suena
arranca_la_musica_2:
	call hay_tecla		;47d6   ; mira las nueve filas
	jr z,arranca_la_musica_2		;47d9   ; si: atras, a 0x47D6: mira las nueve filas
	ret			;47db   ; fin de arranca_la_musica

; ----------------------------------------------------------------------
; DATOS si_ya_suena: -
;   0x47dc..0x47dd  (1 bytes)
DATA_si_ya_suena:
	defb 000h	; 47dc

; ======================================================================
; CODIGO 0x47dd..0x4c1b  (1086 bytes)
; ======================================================================


toca_en_una_voz_libre:		; La que se pida, o la primera que este callada
	push af			;47dd   ; guarda A y banderas: se saca mas adelante, en otra parte
	push de			;47de   ; guarda DE mientras llama a multiplica
	and 07fh		;47df   ; A: solo los bits de 0x7F
	ld de,0002eh		;47e1
	call multiplica		;47e4   ; HL = A por DE
	ld de,04d06h		;47e7   ; las fichas de las voces
	add hl,de			;47ea   ; HL + las fichas de las voces
	push hl			;47eb   ; guarda HL: hace falta para otra cosa
	ld a,(hl)			;47ec   ; lee el byte que toca
	inc hl			;47ed   ; HL al byte siguiente, que es el que toca
	or (hl)			;47ee   ; las fichas de las voces, junto con las fichas de las voces
	jr z,toca_en_una_voz_libre_2		;47ef   ; si: adelante, a 0x4803
	ld d,003h		;47f1
	ld hl,04d06h		;47f3   ; las fichas de las voces
	ld bc,0002eh		;47f6   ; 46: para sumarlo
toca_en_una_voz_libre_1:
	inc hl			;47f9   ; HL al byte siguiente de las fichas de las voces
	ld a,(hl)			;47fa   ; lee las fichas de las voces
	dec hl			;47fb   ; HL, al byte de antes de las fichas de las voces
	or (hl)			;47fc   ; las fichas de las voces, junto con las fichas de las voces
	jr z,toca_en_una_voz_libre_3		;47fd   ; si: adelante, a 0x4806
	add hl,bc			;47ff   ; las fichas de las voces + 46: para sumarlo
	dec d			;4800
	jr nz,toca_en_una_voz_libre_1		;4801   ; no: atras, a 0x47F9
toca_en_una_voz_libre_2:
	pop hl			;4803   ; HL otra vez, como en 0x47EB
	jr prepara_la_voz_1		;4804   ; adelante, a 0x4815: 46 vueltas
toca_en_una_voz_libre_3:
	pop de			;4806   ; DE otra vez, como en 0x47DE
	jr prepara_la_voz_1		;4807   ; adelante, a 0x4815: 46 vueltas
prepara_la_voz:		; Borra la ficha de la voz A y le apunta la partitura DE
	push af			;4809   ; guarda A y banderas mientras llama a multiplica
	push de			;480a   ; guarda DE mientras llama a multiplica
	ld de,0002eh		;480b
	call multiplica		;480e   ; HL = A por DE
	ld de,04d06h		;4811   ; las fichas de las voces
	add hl,de			;4814   ; HL + las fichas de las voces
prepara_la_voz_1:
	push hl			;4815   ; guarda HL: el bucle lo gasta
	xor a			;4816   ; A a cero, y sin acarreo
	ld b,02eh		;4817   ; 46 vueltas
prepara_la_voz_2:
	ld (hl),a			;4819   ; lo guarda donde apunta HL
	inc hl			;481a   ; HL al byte siguiente, para la proxima
	djnz prepara_la_voz_2		;481b   ; repite desde 0x4819, 46 vueltas
	pop hl			;481d   ; HL otra vez, como en 0x4815
	pop de			;481e   ; DE otra vez, como en 0x480A
	ld (hl),e			;481f
	inc hl			;4820   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;4821
	inc hl			;4822   ; HL al byte siguiente, que es el que toca
	ld (hl),e			;4823
	inc hl			;4824   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;4825
	pop af			;4826   ; A y banderas otra vez, como en 0x4809
	ret			;4827   ; fin de prepara_la_voz
toca_la_musica:		; Las tres voces, la envolvente del ruido y al PSG
	push af			;4828   ; guarda A y banderas mientras llama a mezcla_del_canal y elemento_de_la_tabla
	ld b,003h		;4829
	xor a			;482b   ; A a cero, y sin acarreo
	ld ix,04d06h		;482c   ; las fichas de las voces
	ld de,04cfbh		;4830   ; la copia de los registros del PSG
	ld hl,04d03h		;4833   ; la copia de los volumenes
una_voz:		; Descuenta su nota y, si se acaba, lee la siguiente
	push af			;4836   ; guarda A y banderas mientras llama a mezcla_del_canal y elemento_de_la_tabla
	push hl			;4837   ; guarda HL mientras llama a mezcla_del_canal y elemento_de_la_tabla
	push de			;4838   ; guarda DE mientras llama a mezcla_del_canal y elemento_de_la_tabla
	push bc			;4839   ; guarda BC mientras llama a mezcla_del_canal y elemento_de_la_tabla
	ld (04cf9h),a		;483a   ; guarda que voz es
	ld a,(ix+004h)		;483d   ; lo que queda de la nota
	or (ix+005h)		;4840   ; lo que queda, byte alto
	jp nz,sigue_la_nota		;4843   ; no: un cuadro menos de esta nota
	xor a			;4846   ; A a cero, para pone los bits de esta voz en el registro 7
	call mezcla_del_canal		;4847   ; pone los bits de esta voz en el registro 7
	ld c,(ix+002h)		;484a   ; por donde va la partitura
	ld b,(ix+003h)		;484d   ; por donde va, byte alto
	ld a,b			;4850   ; BC es cero? (por donde va, byte alto)
	or c			;4851   ; cero si los dos bytes de BC lo son
	jp z,saca_la_voz		;4852   ; si: volumen y periodo de esta voz, a la copia de los registros
lee_la_partitura:		; Una nota, o una orden si el byte pasa de 0x7F
	ld a,(bc)			;4855
	cp 080h		;4856   ; 0x80?
	jp c,es_una_nota		;4858   ; si: saca su periodo de la tabla, con el transporte de la voz
	sub 080h		;485b   ; A - 0x80
	ld hl,04cdbh		;485d   ; la rutina de cada orden, de 0x80 a 0x8E
	call elemento_de_la_tabla		;4860   ; HL, la palabra A de la tabla HL
	jp (hl)			;4863   ; salta a donde diga HL
es_una_nota:		; Saca su periodo de la tabla, con el transporte de la voz
	push af			;4864   ; guarda A y banderas mientras llama a transporte_de_la_voz
	call transporte_de_la_voz		;4865   ; HL, donde se guarda
	pop af			;4868   ; A y banderas otra vez: el periodo del PSG para cada nota, 96
	add a,(hl)			;4869
	ld hl,04c1bh		;486a   ; el periodo del PSG para cada nota, 96
	call elemento_de_la_tabla		;486d   ; HL, la palabra A de la tabla HL
	ld (ix+00ah),l		;4870   ; guarda el periodo
	ld (ix+00bh),h		;4873   ; guarda el periodo, byte alto
	inc bc			;4876   ; BC, uno mas
empieza_la_nota:		; Enciende el canal y arranca las envolventes
	ld a,(ix+008h)		;4877   ; si hay tono o ruido
	call mezcla_del_canal		;487a   ; pone los bits de esta voz en el registro 7
	call arranca_el_volumen		;487d   ; carga las dos partes de la envolvente de volumen
	ld (ix+02ah),000h		;4880   ; lo que suma la envolvente al volumen, a cero
	call arranca_el_tono		;4884   ; carga las tres partes de la envolvente de tono
	ld (ix+02bh),000h		;4887   ; lo que suma la envolvente al periodo, a cero
	ld (ix+02ch),000h		;488b   ; lo que suma al periodo, byte alto, a cero
deja_la_partitura:		; Guarda por donde va y pone la duracion
	ld (ix+002h),c		;488f   ; guarda por donde va la partitura
	ld (ix+003h),b		;4892   ; guarda por donde va, byte alto
	ld l,(ix+006h)		;4895   ; la duracion de las notas
	ld h,(ix+007h)		;4898   ; la duracion, byte alto
	ld (ix+004h),l		;489b   ; guarda lo que queda de la nota
	ld (ix+005h),h		;489e   ; guarda lo que queda, byte alto
sigue_la_nota:		; Un cuadro menos de esta nota
	ld l,(ix+004h)		;48a1   ; lo que queda de la nota
	ld h,(ix+005h)		;48a4   ; lo que queda, byte alto
	dec hl			;48a7   ; HL, al byte de antes
	ld (ix+004h),l		;48a8   ; guarda lo que queda de la nota
	ld (ix+005h),h		;48ab   ; guarda lo que queda, byte alto
	push ix		;48ae   ; IX pasa a IY
	pop iy		;48b0   ; y ya esta en IY
	ld d,002h		;48b2
	ld c,000h		;48b4
paso_de_volumen:		; Una de las dos partes de la envolvente de volumen
	ld a,(iy+00ch)		;48b6   ; espera del volumen
	or a			;48b9   ; espera del volumen: es cero?
	jr z,paso_de_volumen_1		;48ba   ; si: adelante, a 0x48C3: escalones de volumen que quedan
	dec a			;48bc   ; espera del volumen - 1
	ld (iy+00ch),a		;48bd   ; guarda espera del volumen
	inc c			;48c0
	jr paso_de_volumen_3		;48c1   ; adelante, a 0x48E4: mira el bit 0: que envolventes dan vueltas
paso_de_volumen_1:
	ld a,(iy+00eh)		;48c3   ; escalones de volumen que quedan
	or a			;48c6   ; escalones de volumen que quedan: es cero?
	jr z,paso_de_volumen_2		;48c7   ; si: adelante, a 0x48DF
	dec a			;48c9   ; escalones de volumen que quedan - 1
	ld (iy+00eh),a		;48ca   ; guarda escalones de volumen que quedan
	ld a,(ix+02ah)		;48cd   ; lo que suma la envolvente al volumen
	add a,(iy+01bh)		;48d0   ; lo que suma cada escalon de volumen
	ld (ix+02ah),a		;48d3   ; guarda lo que suma la envolvente al volumen
	ld a,(iy+020h)		;48d6   ; cuadros por escalon de volumen
	ld (iy+00ch),a		;48d9   ; guarda espera del volumen
	inc c			;48dc
	jr paso_de_volumen_3		;48dd   ; adelante, a 0x48E4: mira el bit 0: que envolventes dan vueltas
paso_de_volumen_2:
	inc iy		;48df   ; IY al byte siguiente
	dec d			;48e1
	jr nz,paso_de_volumen		;48e2   ; no: una de las dos partes de la envolvente de volumen
paso_de_volumen_3:
	ld a,c			;48e4
	or a			;48e5   ; A es cero?
	jr nz,paso_de_volumen_4		;48e6   ; no: adelante, a 0x48EF: espera del tono
	bit 0,(ix+02dh)		;48e8   ; mira el bit 0: que envolventes dan vueltas
	call nz,arranca_el_volumen		;48ec   ; carga las dos partes de la envolvente de volumen
paso_de_volumen_4:
	push ix		;48ef   ; IX pasa a IY
	pop iy		;48f1   ; y ya esta en IY
	ld d,003h		;48f3
	ld c,000h		;48f5
paso_de_tono:		; Una de las tres partes de la envolvente de tono
	ld a,(iy+010h)		;48f7   ; espera del tono
	or a			;48fa   ; espera del tono: es cero?
	jr z,paso_de_tono_1		;48fb   ; si: adelante, a 0x4904: escalones de tono que quedan
	dec a			;48fd   ; espera del tono - 1
	ld (iy+010h),a		;48fe   ; guarda espera del tono
	inc c			;4901
	jr paso_de_tono_5		;4902   ; adelante, a 0x494F: mira el bit 1: que envolventes dan vueltas
paso_de_tono_1:
	ld a,(iy+013h)		;4904   ; escalones de tono que quedan
	or a			;4907   ; escalones de tono que quedan: es cero?
	jr z,paso_de_tono_4		;4908   ; si: adelante, a 0x494A
	dec a			;490a   ; escalones de tono que quedan - 1
	ld (iy+013h),a		;490b   ; guarda escalones de tono que quedan
	ld a,(iy+01dh)		;490e   ; lo que suma cada escalon de tono
	or a			;4911   ; lo que suma cada escalon de tono: es cero?
	jp p,paso_de_tono_2		;4912   ; el tono sube
	ld a,(iy+01dh)		;4915   ; lo que suma cada escalon de tono
	cpl			;4918
	inc a			;4919   ; lo que suma cada escalon de tono + 1
	ld e,a			;491a   ; lo que suma cada escalon de tono, a E
	ld a,(ix+02bh)		;491b   ; lo que suma la envolvente al periodo
	sub e			;491e   ; lo que suma la envolvente al periodo - lo que suma cada escalon de tono
	ld (ix+02bh),a		;491f   ; guarda lo que suma la envolvente al periodo
	ld a,(ix+02ch)		;4922   ; lo que suma al periodo, byte alto
	sbc a,000h		;4925   ; lo que suma al periodo, byte alto - 0, con el acarreo
	and 00fh		;4927   ; lo que suma al periodo, byte alto: solo los bits de 0x0F
	ld (ix+02ch),a		;4929   ; guarda lo que suma al periodo, byte alto
	jr paso_de_tono_3		;492c   ; adelante, a 0x4941: cuadros por escalon de tono
paso_de_tono_2:
	ld a,(ix+02bh)		;492e   ; lo que suma la envolvente al periodo
	add a,(iy+01dh)		;4931   ; lo que suma cada escalon de tono
	ld (ix+02bh),a		;4934   ; guarda lo que suma la envolvente al periodo
	ld a,(ix+02ch)		;4937   ; lo que suma al periodo, byte alto
	adc a,000h		;493a   ; lo que suma al periodo, byte alto + 0, con el acarreo
	and 00fh		;493c   ; lo que suma al periodo, byte alto: solo los bits de 0x0F
	ld (ix+02ch),a		;493e   ; guarda lo que suma al periodo, byte alto
paso_de_tono_3:
	ld a,(iy+022h)		;4941   ; cuadros por escalon de tono
	ld (iy+010h),a		;4944   ; guarda espera del tono
	inc c			;4947
	jr paso_de_tono_5		;4948   ; adelante, a 0x494F: mira el bit 1: que envolventes dan vueltas
paso_de_tono_4:
	inc iy		;494a   ; IY al byte siguiente
	dec d			;494c
	jr nz,paso_de_tono		;494d   ; no: una de las tres partes de la envolvente de tono
paso_de_tono_5:
	ld a,c			;494f
	or a			;4950   ; A es cero?
	jr nz,saca_la_voz		;4951   ; no: volumen y periodo de esta voz, a la copia de los registros
	bit 1,(ix+02dh)		;4953   ; mira el bit 1: que envolventes dan vueltas
	call nz,arranca_el_tono		;4957   ; carga las tres partes de la envolvente de tono
saca_la_voz:		; Volumen y periodo de esta voz, a la copia de los registros
	pop bc			;495a   ; BC otra vez: el volumen
	pop de			;495b   ; DE otra vez: el volumen
	pop hl			;495c   ; HL otra vez: el volumen
	ld a,(ix+009h)		;495d   ; el volumen
	add a,(ix+02ah)		;4960   ; lo que suma la envolvente al volumen
	and 00fh		;4963   ; el volumen: solo los bits de 0x0F
	ld (hl),a			;4965   ; lo guarda donde apunta HL: lo que suma la envolvente al volumen
	ld a,(ix+00ah)		;4966   ; el periodo
	add a,(ix+02bh)		;4969   ; lo que suma la envolvente al periodo
	ld (de),a			;496c   ; lo guarda donde apunta DE: lo que suma la envolvente al periodo
	inc de			;496d   ; DE al byte siguiente, que es el que toca
	ld a,(ix+00bh)		;496e   ; el periodo, byte alto
	adc a,(ix+02ch)		;4971   ; lo que suma al periodo, byte alto
	ld (de),a			;4974   ; lo guarda donde apunta DE: lo que suma al periodo, byte alto
	inc de			;4975   ; DE al byte siguiente, para la proxima
	push de			;4976   ; guarda DE: hace falta para otra cosa
	ld de,0002eh		;4977   ; 46: para sumarlo
	add ix,de		;497a   ; IX, 46 mas: a lo que sigue
	pop de			;497c   ; DE otra vez, como en 0x4976
	pop af			;497d   ; A y banderas otra vez, como en 0x4836
	inc a			;497e
	inc hl			;497f   ; HL al byte siguiente, para la proxima
	dec b			;4980
	jp nz,una_voz		;4981   ; no: descuenta su nota y, si se acaba, lee la siguiente
	ld iy,04d90h		;4984   ; las cuentas del ruido
	ld d,002h		;4988
	ld c,000h		;498a
envolvente_del_ruido:		; Mueve el periodo del ruido
	ld a,(iy+000h)		;498c   ; espera del ruido
	or a			;498f   ; espera del ruido: es cero?
	jr z,envolvente_del_ruido_1		;4990   ; si: adelante, a 0x4999: escalones del ruido que quedan
	dec a			;4992   ; espera del ruido - 1
	ld (iy+000h),a		;4993   ; guarda espera del ruido
	inc c			;4996
	jr envolvente_del_ruido_3		;4997   ; adelante, a 0x49BA: que envolventes se repiten
envolvente_del_ruido_1:
	ld a,(iy+002h)		;4999   ; escalones del ruido que quedan
	or a			;499c   ; escalones del ruido que quedan: es cero?
	jr z,envolvente_del_ruido_2		;499d   ; si: adelante, a 0x49B5
	dec a			;499f   ; escalones del ruido que quedan - 1
	ld (iy+002h),a		;49a0   ; guarda escalones del ruido que quedan
	ld a,(04d9ch)		;49a3   ; lo que suma su envolvente
	add a,(iy+006h)		;49a6   ; lo que suma cada escalon de ruido
	ld (04d9ch),a		;49a9   ; guarda lo que suma su envolvente
	ld a,(iy+008h)		;49ac   ; cuadros por escalon de ruido
	ld (iy+000h),a		;49af   ; guarda espera del ruido
	inc c			;49b2
	jr envolvente_del_ruido_3		;49b3   ; adelante, a 0x49BA: que envolventes se repiten
envolvente_del_ruido_2:
	inc iy		;49b5   ; IY al byte siguiente
	dec d			;49b7
	jr nz,envolvente_del_ruido		;49b8   ; no: mueve el periodo del ruido
envolvente_del_ruido_3:
	ld a,c			;49ba
	or a			;49bb   ; A es cero?
	jr nz,envolvente_del_ruido_4		;49bc   ; no: adelante, a 0x49C6: el ruido de base
	ld a,(04d9ah)		;49be   ; que envolventes se repiten
	bit 2,a		;49c1   ; bit 2 de que envolventes se repiten?
	call nz,arranca_el_ruido		;49c3   ; carga las dos partes de la envolvente del ruido
envolvente_del_ruido_4:
	ld a,(04d9bh)		;49c6   ; el ruido de base
	ld e,a			;49c9   ; el ruido de base, a E
	ld a,(04d9ch)		;49ca   ; lo que suma su envolvente
	add a,e			;49cd   ; lo que suma su envolvente + el ruido de base
	ld (04d01h),a		;49ce   ; guarda el periodo del ruido
	call manda_al_psg		;49d1   ; los once primeros registros, de la copia al PSG
	pop af			;49d4   ; A y banderas otra vez, como en 0x4828
	ret			;49d5   ; fin de envolvente_del_ruido
arranca_el_volumen:		; Carga las dos partes de la envolvente de volumen
	push ix		;49d6   ; guarda IX: hace falta para otra cosa (cuadros por escalon de volumen)
	ld d,002h		;49d8
arranca_el_volumen_1:
	ld a,(ix+020h)		;49da   ; cuadros por escalon de volumen
	ld (ix+00ch),a		;49dd   ; guarda espera del volumen
	ld a,(ix+016h)		;49e0   ; cuantos escalones de volumen
	ld (ix+00eh),a		;49e3   ; guarda escalones de volumen que quedan
	inc ix		;49e6   ; IX al byte siguiente
	dec d			;49e8
	jr nz,arranca_el_volumen_1		;49e9   ; no: atras, a 0x49DA: cuadros por escalon de volumen
	pop ix		;49eb   ; IX otra vez, como en 0x49D6
	ret			;49ed   ; fin de arranca_el_volumen
arranca_el_tono:		; Carga las tres partes de la envolvente de tono
	ld d,003h		;49ee
	push ix		;49f0   ; guarda IX: hace falta para otra cosa (cuadros por escalon de tono)
arranca_el_tono_1:
	ld a,(ix+022h)		;49f2   ; cuadros por escalon de tono
	ld (ix+010h),a		;49f5   ; guarda espera del tono
	ld a,(ix+018h)		;49f8   ; cuantos escalones de tono
	ld (ix+013h),a		;49fb   ; guarda escalones de tono que quedan
	inc ix		;49fe   ; IX al byte siguiente
	dec d			;4a00
	jr nz,arranca_el_tono_1		;4a01   ; no: atras, a 0x49F2: cuadros por escalon de tono
	pop ix		;4a03   ; IX otra vez, como en 0x49F0
	ret			;4a05   ; fin de arranca_el_tono
arranca_el_ruido:		; Carga las dos partes de la envolvente del ruido
	ld d,002h		;4a06
	push iy		;4a08   ; guarda IY: hace falta para otra cosa (las cuentas del ruido)
	ld iy,04d90h		;4a0a   ; las cuentas del ruido
arranca_el_ruido_1:
	ld a,(iy+008h)		;4a0e   ; cuadros por escalon de ruido
	ld (iy+000h),a		;4a11   ; guarda espera del ruido
	ld a,(iy+004h)		;4a14   ; cuantos escalones de ruido
	ld (iy+002h),a		;4a17   ; guarda escalones del ruido que quedan
	inc iy		;4a1a   ; IY al byte siguiente
	dec d			;4a1c
	jr nz,arranca_el_ruido_1		;4a1d   ; no: atras, a 0x4A0E: cuadros por escalon de ruido
	pop iy		;4a1f   ; IY otra vez, como en 0x4A08
	ret			;4a21   ; fin de arranca_el_ruido
orden_volumen:		; El byte que sigue es el volumen
	inc bc			;4a22   ; BC, uno mas
	ld a,(bc)			;4a23
	ld (ix+009h),a		;4a24   ; guarda el volumen
	inc bc			;4a27   ; BC, uno mas
	jp lee_la_partitura		;4a28   ; una nota, o una orden si el byte pasa de 0x7F
orden_duracion:		; El byte que sigue es la duracion, por el tempo
	inc bc			;4a2b   ; BC, uno mas
	ld a,(bc)			;4a2c
	ld de,(04cfah)		;4a2d   ; el tempo
	ld d,000h		;4a31
	call multiplica		;4a33   ; HL = A por DE
	ld (ix+006h),l		;4a36   ; guarda la duracion de las notas
	ld (ix+007h),h		;4a39   ; guarda la duracion, byte alto
	inc bc			;4a3c   ; BC, uno mas
	jp lee_la_partitura		;4a3d   ; una nota, o una orden si el byte pasa de 0x7F
orden_mezcla:		; Tono, ruido o los dos
	inc bc			;4a40   ; BC, uno mas
	ld a,(bc)			;4a41
	and 009h		;4a42   ; A: solo los bits de 9
	ld (ix+008h),a		;4a44   ; guarda si hay tono o ruido
	inc bc			;4a47   ; BC, uno mas
	jp lee_la_partitura		;4a48   ; una nota, o una orden si el byte pasa de 0x7F
orden_fin:		; Calla la voz
	push ix		;4a4b   ; IX pasa a HL
	pop hl			;4a4d   ; y ya esta en HL
	xor a			;4a4e   ; A a cero, y sin acarreo
	ld b,02eh		;4a4f   ; 46 vueltas
orden_fin_1:
	ld (hl),a			;4a51   ; lo guarda donde apunta HL
	inc hl			;4a52   ; HL al byte siguiente, para la proxima
	djnz orden_fin_1		;4a53   ; repite desde 0x4A51, 46 vueltas: que voz es
	ld a,(04cf9h)		;4a55   ; que voz es
	ld hl,04d9dh		;4a58   ; que voz lleva el ruido
	xor (hl)			;4a5b   ; que voz es, comparado, bit a bit, con que voz lleva el ruido
	jp nz,saca_la_voz		;4a5c   ; no: volumen y periodo de esta voz, a la copia de los registros
	ld hl,04d90h		;4a5f   ; las cuentas del ruido
	ld de,04d91h		;4a62
	ld bc,0000ah		;4a65   ; 10 bytes
	ld (hl),a			;4a68   ; lo guarda en las cuentas del ruido
	ldir		;4a69   ; copia las cuentas del ruido
	inc de			;4a6b   ; DE al byte siguiente, que es el que toca
	ld (de),a			;4a6c   ; lo guarda donde apunta DE
	jp saca_la_voz		;4a6d   ; volumen y periodo de esta voz, a la copia de los registros
orden_tempo:		; Saca el tempo de una division
	inc bc			;4a70   ; BC, uno mas
	ld a,(bc)			;4a71
	push bc			;4a72   ; guarda BC mientras llama a multiplica y divide
	ld de,00010h		;4a73
	call multiplica		;4a76   ; HL = A por DE
	ld bc,00bb8h		;4a79
	push hl			;4a7c   ; HL pasa a DE
	pop de			;4a7d   ; y ya esta en DE
	call divide		;4a7e   ; BC entre DE
	ld a,c			;4a81
	ld (04cfah),a		;4a82   ; guarda el tempo
	pop bc			;4a85   ; BC otra vez, como en 0x4A72
	inc bc			;4a86   ; BC, uno mas
	jp lee_la_partitura		;4a87   ; una nota, o una orden si el byte pasa de 0x7F
orden_ruido:		; Fija el periodo del ruido
	inc bc			;4a8a   ; BC, uno mas
	ld a,(bc)			;4a8b
	push af			;4a8c   ; guarda A y banderas mientras llama a arranca_el_ruido
	and 01fh		;4a8d   ; A: solo los bits de 0x1F
	ld (04d9bh),a		;4a8f   ; guarda el ruido de base
	call arranca_el_ruido		;4a92   ; carga las dos partes de la envolvente del ruido
	pop af			;4a95   ; A y banderas otra vez: salta
	inc bc			;4a96   ; BC, uno mas
	or a			;4a97   ; sin acarreo
	jp m,lee_la_partitura		;4a98   ; salta: una nota, o una orden si el byte pasa de 0x7F
	jp empieza_la_nota		;4a9b   ; enciende el canal y arranca las envolventes
orden_silencio:		; Espera sin tocar
	inc bc			;4a9e   ; BC, uno mas
	jp deja_la_partitura		;4a9f   ; guarda por donde va y pone la duracion
orden_desde_el_principio:		; Vuelve al comienzo de la partitura
	ld c,(ix+000h)		;4aa2   ; el principio de la partitura
	ld b,(ix+001h)		;4aa5   ; el principio, byte alto
	ld (ix+002h),c		;4aa8   ; guarda por donde va la partitura
	ld (ix+003h),b		;4aab   ; guarda por donde va, byte alto
	jp lee_la_partitura		;4aae   ; una nota, o una orden si el byte pasa de 0x7F
orden_ligadura:		; Suma varias duraciones
	inc bc			;4ab1   ; BC, uno mas
	ld a,(bc)			;4ab2
	inc bc			;4ab3   ; BC, uno mas
	ld de,00000h		;4ab4
orden_ligadura_1:
	push af			;4ab7   ; guarda A y banderas mientras llama a multiplica
	ld a,(bc)			;4ab8
	push de			;4ab9   ; guarda DE mientras llama a multiplica
	ld de,(04cfah)		;4aba   ; el tempo
	ld d,000h		;4abe
	call multiplica		;4ac0   ; HL = A por DE
	pop de			;4ac3   ; DE otra vez, como en 0x4AB9
	add hl,de			;4ac4   ; HL + DE
	ex de,hl			;4ac5   ; HL pasa a DE, y al reves
	inc bc			;4ac6   ; BC, uno mas
	pop af			;4ac7   ; A y banderas otra vez: la duracion de las notas
	dec a			;4ac8
	jr nz,orden_ligadura_1		;4ac9   ; no: atras, a 0x4AB7: el tempo
	ld (ix+006h),l		;4acb   ; guarda la duracion de las notas
	ld (ix+007h),h		;4ace   ; guarda la duracion, byte alto
	jp lee_la_partitura		;4ad1   ; una nota, o una orden si el byte pasa de 0x7F
orden_dan_vueltas:		; Marca que envolventes se repiten
	inc bc			;4ad4   ; BC, uno mas
	ld a,(bc)			;4ad5
	ld e,a			;4ad6
	or (ix+02dh)		;4ad7   ; que envolventes dan vueltas
	ld (ix+02dh),a		;4ada   ; guarda que envolventes dan vueltas
	ld a,(04d9ah)		;4add   ; que envolventes se repiten
	or e			;4ae0   ; que envolventes se repiten, junto con E
	ld (04d9ah),a		;4ae1   ; guarda que envolventes se repiten
	inc bc			;4ae4   ; BC, uno mas
	jp lee_la_partitura		;4ae5   ; una nota, o una orden si el byte pasa de 0x7F
orden_instrumento:		; Copia 15 bytes de la tabla de instrumentos
	inc bc			;4ae8   ; BC, uno mas
	res 0,(ix+02dh)		;4ae9   ; quita el bit 0: que envolventes dan vueltas
	res 1,(ix+02dh)		;4aed   ; quita el bit 1: que envolventes dan vueltas
	ld a,(bc)			;4af1
	ld de,0000fh		;4af2
	call multiplica		;4af5   ; HL = A por DE
	ld de,04da7h		;4af8   ; siete, de quince bytes
	add hl,de			;4afb   ; HL + siete, de quince bytes
	push ix		;4afc   ; guarda IX: hace falta para otra cosa (cuantos escalones de volumen)
	ld d,00fh		;4afe
orden_instrumento_1:
	ld a,(hl)			;4b00   ; lee el byte que toca: cuantos escalones de volumen
	ld (ix+016h),a		;4b01   ; guarda cuantos escalones de volumen
	inc hl			;4b04   ; HL al byte siguiente, para la proxima
	inc ix		;4b05   ; IX al byte siguiente: espera del volumen, a cero
	dec d			;4b07
	jp nz,orden_instrumento_1		;4b08   ; no: atras, a 0x4B00: cuantos escalones de volumen
	pop ix		;4b0b   ; IX otra vez: espera del volumen, a cero
	inc bc			;4b0d   ; BC, uno mas
	ld (ix+00ch),000h		;4b0e   ; espera del volumen, a cero
	ld (ix+00dh),000h		;4b12   ; espera del volumen, parte 2, a cero
	ld (ix+010h),000h		;4b16   ; espera del tono, a cero
	ld (ix+011h),000h		;4b1a   ; espera del tono, parte 2, a cero
	ld (ix+012h),000h		;4b1e   ; espera del tono, parte 3, a cero
	ld (ix+02ah),000h		;4b22   ; lo que suma la envolvente al volumen, a cero
	ld (ix+02bh),000h		;4b26   ; lo que suma la envolvente al periodo, a cero
	ld (ix+02ch),000h		;4b2a   ; lo que suma al periodo, byte alto, a cero
	jp lee_la_partitura		;4b2e   ; una nota, o una orden si el byte pasa de 0x7F
orden_instrumento_de_ruido:		; Copia 6 bytes de la tabla del ruido
	inc bc			;4b31   ; BC, uno mas
	ld a,(04d9ah)		;4b32   ; que envolventes se repiten
	res 2,a		;4b35   ; quita el bit 2 de que envolventes se repiten
	ld (04d9ah),a		;4b37   ; guarda que envolventes se repiten
	ld a,(bc)			;4b3a
	ld de,00006h		;4b3b
	call multiplica		;4b3e   ; HL = A por DE
	ld de,04e10h		;4b41   ; dos, de seis bytes
	add hl,de			;4b44   ; HL + dos, de seis bytes
	ld iy,04d90h		;4b45   ; las cuentas del ruido
	ld (iy+000h),000h		;4b49   ; espera del ruido, a cero
	ld (iy+001h),000h		;4b4d   ; espera del ruido, parte 2, a cero
	ld d,006h		;4b51
orden_instrumento_de_ruido_1:
	ld a,(hl)			;4b53   ; lee el byte que toca: cuantos escalones de ruido
	ld (iy+004h),a		;4b54   ; guarda cuantos escalones de ruido
	inc hl			;4b57   ; HL al byte siguiente, para la proxima
	inc iy		;4b58   ; IY al byte siguiente
	dec d			;4b5a
	jr nz,orden_instrumento_de_ruido_1		;4b5b   ; no: atras, a 0x4B53: cuantos escalones de ruido
	xor a			;4b5d   ; A a cero, para lo que suma su envolvente
	ld (04d9ch),a		;4b5e   ; guarda lo que suma su envolvente
	inc bc			;4b61   ; BC, uno mas
	ld a,(04cf9h)		;4b62   ; que voz es
	ld (04d9dh),a		;4b65   ; guarda que voz lleva el ruido
	jp lee_la_partitura		;4b68   ; una nota, o una orden si el byte pasa de 0x7F
mezcla_del_canal:		; Pone los bits de esta voz en el registro 7
	push de			;4b6b   ; guarda DE: hace falta para otra cosa (que voz es)
	cpl			;4b6c
	ld e,a			;4b6d
	ld d,009h		;4b6e
	ld a,(04cf9h)		;4b70   ; que voz es
mezcla_del_canal_1:
	dec a			;4b73   ; que voz es - 1
	jp m,mezcla_del_canal_2		;4b74   ; ya esta en la voz que toca
	scf			;4b77   ; acarreo: mezcla_del_canal dice que no
	rl e		;4b78   ; E: a la izquierda, con el acarreo
	sla d		;4b7a   ; D: x 2
	jr mezcla_del_canal_1		;4b7c   ; atras, a 0x4B73: ya esta en la voz que toca
mezcla_del_canal_2:
	ld a,(04d02h)		;4b7e   ; la mezcla de los canales
	or d			;4b81   ; la mezcla de los canales, junto con D
	and e			;4b82   ; la mezcla de los canales, solo lo comun con E
	ld (04d02h),a		;4b83   ; guarda la mezcla de los canales
	pop de			;4b86   ; DE otra vez, como en 0x4B6B
	ret			;4b87   ; fin de mezcla_del_canal
orden_frase:		; Salta a una frase y guarda por donde iba
	ld a,(04cf9h)		;4b88   ; que voz es
	inc bc			;4b8b   ; BC, uno mas
	add a,a			;4b8c   ; x 2: que voz es
	ld l,a			;4b8d   ; que voz es + que voz es, a L
	ld h,000h		;4b8e
	ld a,(bc)			;4b90
	inc bc			;4b91   ; BC, uno mas
	ld de,04d9eh		;4b92   ; por donde seguir en cada voz
	add hl,de			;4b95   ; HL + por donde seguir en cada voz
	ld (hl),c			;4b96   ; guarda C en por donde seguir en cada voz
	inc hl			;4b97   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;4b98   ; guarda B en por donde seguir en cada voz
	ld hl,04e1ch		;4b99   ; donde empieza cada una, y sus notas
	call elemento_de_la_tabla		;4b9c   ; HL, la palabra A de la tabla HL
	ld b,h			;4b9f
	ld c,l			;4ba0
	jp lee_la_partitura		;4ba1   ; una nota, o una orden si el byte pasa de 0x7F
orden_fin_de_frase:		; Vuelve a donde estaba
	ld a,(04cf9h)		;4ba4   ; que voz es
	add a,a			;4ba7   ; x 2: que voz es
	ld l,a			;4ba8   ; que voz es + que voz es, a L
	ld h,000h		;4ba9
	ld de,04d9eh		;4bab   ; por donde seguir en cada voz
	add hl,de			;4bae   ; HL + por donde seguir en cada voz
	ld c,(hl)			;4baf   ; C, byte bajo de la direccion leida
	inc hl			;4bb0   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;4bb1   ; B, byte alto de la direccion leida
	jp lee_la_partitura		;4bb2   ; una nota, o una orden si el byte pasa de 0x7F
orden_transporte:		; Sube o baja las notas de esta voz
	inc bc			;4bb5   ; BC, uno mas
	call transporte_de_la_voz		;4bb6   ; HL, donde se guarda
	ld a,(bc)			;4bb9
	inc bc			;4bba   ; BC, uno mas
	ld (hl),a			;4bbb   ; lo guarda donde apunta HL: HL, donde se guarda
	jp lee_la_partitura		;4bbc   ; una nota, o una orden si el byte pasa de 0x7F
transporte_de_la_voz:		; HL, donde se guarda
	ld a,(04cf9h)		;4bbf   ; que voz es
	ld l,a			;4bc2   ; que voz es, a L
	ld h,000h		;4bc3
	ld de,04da4h		;4bc5   ; el transporte de cada voz
	add hl,de			;4bc8   ; HL + el transporte de cada voz
	ret			;4bc9   ; fin de transporte_de_la_voz
multiplica:		; HL = A por DE
	ld hl,00000h		;4bca
	and a			;4bcd   ; mira si A es cero
	ret z			;4bce   ; sale de multiplica si es cero
	push bc			;4bcf   ; guarda BC: el bucle lo gasta
	ld b,008h		;4bd0   ; 8 vueltas
multiplica_1:
	srl a		;4bd2   ; A: entre 2
	jr nc,multiplica_2		;4bd4   ; no: adelante, a 0x4BD7
	add hl,de			;4bd6   ; HL + DE
multiplica_2:
	sla e		;4bd7   ; E: x 2
	rl d		;4bd9   ; D: a la izquierda, con el acarreo
	djnz multiplica_1		;4bdb   ; repite desde 0x4BD2, 8 vueltas
	pop bc			;4bdd   ; BC otra vez, como en 0x4BCF
	ret			;4bde   ; fin de multiplica
divide:		; BC entre DE
	push af			;4bdf   ; guarda A y banderas: el bucle lo gasta
	ld hl,00000h		;4be0
	ld a,b			;4be3
	ld b,010h		;4be4   ; 16 vueltas
divide_1:
	rl c		;4be6   ; C: a la izquierda, con el acarreo
	rla			;4be8   ; A: a la izquierda, con el acarreo
	adc hl,hl		;4be9   ; HL + HL
	sbc hl,de		;4beb   ; HL - DE
	jr nc,divide_2		;4bed   ; no: adelante, a 0x4BF0
	add hl,de			;4bef   ; HL + DE
divide_2:
	ccf			;4bf0   ; el acarreo, del reves: ahora avisa de lo contrario
	djnz divide_1		;4bf1   ; repite desde 0x4BE6, 16 vueltas
	rl c		;4bf3   ; C: a la izquierda, con el acarreo
	rla			;4bf5   ; A: a la izquierda, con el acarreo
	ld b,a			;4bf6
	pop af			;4bf7   ; A y banderas otra vez, como en 0x4BDF
	ret			;4bf8   ; fin de divide
elemento_de_la_tabla:		; HL, la palabra A de la tabla HL
	push af			;4bf9   ; guarda A y banderas: hace falta para otra cosa (dos bytes por palabra)
	add a,a			;4bfa   ; dos bytes por palabra
	add a,l			;4bfb
	ld l,a			;4bfc
	jr nc,elemento_de_la_tabla_1		;4bfd   ; no: adelante, a 0x4C00
	inc h			;4bff
elemento_de_la_tabla_1:
	ld a,(hl)			;4c00   ; lee el byte que toca
	inc hl			;4c01   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;4c02
	ld l,a			;4c03
	pop af			;4c04   ; A y banderas otra vez, como en 0x4BF9
	ret			;4c05   ; fin de elemento_de_la_tabla
manda_al_psg:		; Los once primeros registros, de la copia al PSG
	ld hl,04cfbh		;4c06   ; la copia de los registros del PSG
	ld a,000h		;4c09
	ld d,00bh		;4c0b
manda_al_psg_1:
	push af			;4c0d   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	ld c,(hl)			;4c0e   ; C, de la copia de los registros del PSG
	out (0a0h),a		;4c0f   ; elige el registro del PSG
	ld a,c			;4c11   ; la copia de los registros del PSG, a A
	out (0a1h),a		;4c12   ; su valor
	pop af			;4c14   ; A y banderas otra vez, como en 0x4C0D
	inc a			;4c15
	inc hl			;4c16   ; HL al byte siguiente de la copia de los registros del PSG
	dec d			;4c17
	jr nz,manda_al_psg_1		;4c18   ; no: atras, a 0x4C0D: elige el registro del PSG
	ret			;4c1a   ; fin de manda_al_psg

; ----------------------------------------------------------------------
; DATOS periodos: El periodo del PSG para cada nota, 96
;   0x4c1b..0x4cdb  (192 bytes)
DATA_periodos:
	defb 05dh,00dh,09dh,00ch,0e7h,00bh,03ch,00bh,09bh,00ah,003h,00ah,073h,009h,0ebh,008h	; 4c1b  ].....<.....s...
	defb 06bh,008h,0f2h,007h,080h,007h,014h,007h,0aeh,006h,04eh,006h,0f4h,005h,09eh,005h	; 4c2b  k.........N.....
	defb 04dh,005h,001h,005h,0b9h,004h,075h,004h,035h,004h,0f9h,003h,0c0h,003h,08ah,003h	; 4c3b  M.....u.5.......
	defb 057h,003h,027h,003h,0fah,002h,0cfh,002h,0a7h,002h,081h,002h,05dh,002h,03bh,002h	; 4c4b  W.'.........].;.
	defb 01bh,002h,0fch,001h,0e0h,001h,0c5h,001h,0ach,001h,094h,001h,07dh,001h,068h,001h	; 4c5b  ............}.h.
	defb 053h,001h,040h,001h,02eh,001h,01dh,001h,00dh,001h,0feh,000h,0f0h,000h,0e2h,000h	; 4c6b  S.@.............
	defb 0d6h,000h,0cah,000h,0beh,000h,0b4h,000h,0aah,000h,0a0h,000h,097h,000h,08fh,000h	; 4c7b  ................
	defb 087h,000h,07fh,000h,078h,000h,071h,000h,06bh,000h,065h,000h,05fh,000h,05ah,000h	; 4c8b  ....x.q.k.e._.Z.
	defb 055h,000h,050h,000h,04ch,000h,047h,000h,043h,000h,040h,000h,03ch,000h,039h,000h	; 4c9b  U.P.L.G.C.@.<.9.
	defb 035h,000h,032h,000h,030h,000h,02dh,000h,02ah,000h,028h,000h,026h,000h,024h,000h	; 4cab  5.2.0.-.*.(.&.$.
	defb 022h,000h,020h,000h,01eh,000h,01ch,000h,01bh,000h,019h,000h,018h,000h,016h,000h	; 4cbb  ". .............
	defb 015h,000h,014h,000h,013h,000h,012h,000h,011h,000h,010h,000h,00fh,000h,00eh,000h	; 4ccb  ................

; ----------------------------------------------------------------------
; DATOS ordenes_de_la_musica: La rutina de cada orden, de 0x80 a 0x8E
;   0x4cdb..0x4cf9  (30 bytes)
DATA_ordenes_de_la_musica:
	defb 022h,04ah,040h,04ah,0a2h,04ah,02bh,04ah,09eh,04ah,070h,04ah,0b1h,04ah,0e8h,04ah	; 4cdb  "J@J.J+J.JpJ.J.J
	defb 08ah,04ah,031h,04bh,0d4h,04ah,04bh,04ah,088h,04bh,0a4h,04bh,0b5h,04bh	; 4ceb  .J1K.JKJ.K.K.K

; ----------------------------------------------------------------------
; DATOS estado_de_la_musica: La voz en curso, el tempo, la copia de los
;   registros del PSG y las tres fichas de 46 bytes
;   0x4cf9..0x4d9e  (165 bytes)
DATA_estado_de_la_musica:
	defb 04ah,020h,058h,00eh,0b6h,007h,016h,05fh,0f8h,01ch,0adh,02fh,0c0h,02bh,072h,002h	; 4cf9  J X...._.../.+r.
	defb 010h,03ch,02bh,098h,046h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4d09  .<+.F...........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4d19  ................
	defb 0ffh,0ffh,000h,000h,000h,000h,0feh,0f3h,0f7h,0d7h,0cfh,0feh,0feh,0ffh,0ffh,0f7h	; 4d29  ................
	defb 0ffh,0ffh,0feh,07fh,0bbh,0f3h,0f7h,0fbh,0ffh,0ffh,0ffh,0ffh,0cfh,0ffh,0ffh,0ffh	; 4d39  ................
	defb 0ffh,0ffh,0ffh,0bfh,0ffh,077h,0ffh,0fbh,0dfh,0ffh,0efh,0ffh,0ffh,0fdh,0ffh,0ffh	; 4d49  .....w..........
	defb 0f3h,0dfh,0ffh,0ffh,0ffh,0ffh,0ffh,0b9h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,00fh,00fh	; 4d59  ................
	defb 0edh,0c0h,0f2h,05fh,0ffh,03ch,0a8h,000h,040h,056h,0f0h,0f2h,001h,0fch,0c1h,058h	; 4d69  ..._.<..@V.....X
	defb 03ch,070h,08bh,0f0h,0cbh,000h,0e1h,0c1h,0b6h,081h,053h,00bh,0d9h,088h,0b0h,007h	; 4d79  <p........S.....
	defb 0ffh,010h,0c0h,042h,078h,002h,0ffh,000h,0ffh,0feh,0ffh,000h,0ffh,001h,0ffh,0ffh	; 4d89  ...Bx...........
	defb 0ffh,000h,0ffh,001h,0c3h	; 4d99

; ----------------------------------------------------------------------
; DATOS vueltas_de_la_musica: Por donde seguir tras cada frase, y el
;   transporte de cada voz
;   0x4d9e..0x4da7  (9 bytes)
DATA_vueltas_de_la_musica:
	defb 0c3h,0ffh,080h,0ffh,001h,0adh,0adh,0ffh,080h	; 4d9e  .........

; ----------------------------------------------------------------------
; DATOS instrumentos: Siete, de quince bytes
;   0x4da7..0x4e10  (105 bytes)
DATA_instrumentos:
	defb 007h,000h,000h,000h,000h,0feh,000h,000h,000h,000h,001h,000h,000h,000h,000h,00ah	; 4da7  ................
	defb 000h,000h,000h,000h,0ffh,000h,000h,000h,000h,003h,000h,000h,000h,000h,003h,00ah	; 4db7  ................
	defb 000h,000h,000h,0feh,0ffh,000h,000h,000h,001h,002h,000h,000h,000h,001h,001h,000h	; 4dc7  ................
	defb 000h,000h,004h,0fch,000h,000h,000h,001h,001h,000h,000h,000h,001h,001h,001h,001h	; 4dd7  ................
	defb 000h,004h,0fch,003h,0fdh,000h,001h,001h,001h,001h,000h,001h,001h,014h,001h,000h	; 4de7  ................
	defb 000h,0f1h,000h,000h,000h,003h,001h,000h,000h,000h,002h,001h,000h,000h,000h,0feh	; 4df7  ................
	defb 001h,000h,000h,000h,002h,001h,000h,000h,000h	; 4e07  .........

; ----------------------------------------------------------------------
; DATOS instrumentos_de_ruido: Dos, de seis bytes
;   0x4e10..0x4e1c  (12 bytes)
DATA_instrumentos_de_ruido:
	defb 00ah,000h,000h,000h,001h,000h,01eh,000h,0f7h,000h,001h,000h	; 4e10  ............

; ----------------------------------------------------------------------
; DATOS frases_de_la_musica: Donde empieza cada una, y sus notas
;   0x4e1c..0x4fd5  (441 bytes)
DATA_frases_de_la_musica:
	defb 046h,04eh,05fh,04eh,078h,04eh,089h,04eh,0b1h,04eh,01ah,04fh,053h,04fh,0bch,04fh	; 4e1c  FN_NxN.N.N.OSO.O
	defb 046h,04eh,046h,04eh,046h,04eh,046h,04eh,046h,04eh,046h,04eh,046h,04eh,046h,04eh	; 4e2c  FNFNFNFNFNFNFNFN
	defb 046h,04eh,046h,04eh,046h,04eh,046h,04eh,046h,04eh,087h,001h,081h,001h,080h,00bh	; 4e3c  FNFNFNFNFN......
	defb 083h,00ah,017h,01ch,01fh,01ch,01ah,01fh,023h,01fh,01eh,023h,026h,023h,01ch,021h	; 4e4c  ........#..#&#.!
	defb 025h,021h,08dh,087h,001h,081h,001h,080h,00bh,083h,00ah,01fh,01ch,017h,01ch,023h	; 4e5c  %!.............#
	defb 01fh,01ah,01fh,026h,023h,01eh,023h,025h,021h,01ch,021h,08dh,087h,001h,081h,001h	; 4e6c  ...&#.#%!.!.....
	defb 080h,00eh,083h,014h,017h,017h,01ah,01ah,01eh,01eh,01ch,01ch,08dh,087h,001h,081h	; 4e7c  ................
	defb 001h,080h,00eh,083h,014h,017h,017h,01ah,01ah,01eh,083h,00ah,01ch,01ah,083h,014h	; 4e8c  ................
	defb 01ch,01ah,017h,013h,01ah,083h,00ah,026h,025h,023h,083h,014h,025h,083h,00ah,021h	; 4e9c  .......&%#..%..!
	defb 01ch,083h,01eh,01eh,08dh,087h,001h,081h,001h,080h,00ch,083h,00ah,01dh,021h,024h	; 4eac  ..............!$
	defb 021h,01dh,021h,024h,021h,01dh,023h,026h,023h,01dh,023h,026h,023h,01ch,021h,026h	; 4ebc  !.!$!.#&#.#&#.!&
	defb 021h,01ch,021h,026h,021h,01ch,021h,024h,021h,01ch,021h,024h,021h,01ah,01fh,024h	; 4ecc  !.!&!.!$!.!$!..$
	defb 01fh,01ah,01fh,024h,01fh,01ah,01fh,023h,01fh,01ah,01fh,023h,01fh,018h,01bh,023h	; 4edc  ...$...#...#...#
	defb 01bh,018h,01bh,023h,01bh,018h,01bh,021h,01bh,018h,01bh,021h,01bh,017h,01eh,021h	; 4eec  ...#...!...!...!
	defb 01eh,017h,01eh,021h,01eh,017h,01ch,01eh,01ch,017h,01ch,01eh,01ch,017h,01bh,01eh	; 4efc  ...!............
	defb 01bh,017h,01bh,01eh,01bh,017h,01bh,01eh,01bh,017h,01bh,01eh,01bh,08dh,087h,002h	; 4f0c  ................
	defb 081h,001h,080h,00dh,083h,014h,018h,01dh,018h,01dh,018h,01dh,018h,01dh,017h,01ch	; 4f1c  ................
	defb 017h,01ch,015h,01ch,015h,01ch,013h,01ah,013h,01ah,013h,017h,013h,017h,011h,017h	; 4f2c  ................
	defb 011h,017h,011h,015h,011h,015h,012h,017h,012h,017h,010h,012h,010h,012h,00fh,012h	; 4f3c  ................
	defb 00fh,012h,00fh,012h,00fh,012h,08dh,087h,001h,081h,001h,080h,00bh,083h,00ah,029h	; 4f4c  ...............)
	defb 02dh,030h,02dh,029h,02dh,030h,02dh,029h,02fh,032h,02fh,029h,02fh,032h,02fh,028h	; 4f5c  -0-)-0-)/2/)/2/(
	defb 02dh,032h,02dh,028h,02dh,032h,02dh,028h,02dh,030h,02dh,028h,02dh,030h,02dh,026h	; 4f6c  -2-(-2-(-0-(-0-&
	defb 02bh,030h,02bh,026h,02bh,030h,02bh,026h,02bh,02fh,02bh,026h,02bh,02fh,02bh,024h	; 4f7c  +0+&+0+&+/+&+/+$
	defb 027h,02fh,027h,024h,027h,02fh,027h,024h,027h,02dh,027h,024h,027h,02dh,027h,023h	; 4f8c  '/'$'/'$'-'$'-'#
	defb 02ah,02dh,02ah,023h,02ah,02dh,02ah,023h,028h,02ah,028h,023h,028h,02ah,028h,023h	; 4f9c  *-*#*-*#(*(#(*(#
	defb 027h,02ah,027h,023h,027h,02ah,027h,023h,027h,02ah,027h,023h,027h,02ah,027h,08dh	; 4fac  '*'#'*'#'*'#'*'.
	defb 087h,001h,081h,001h,080h,00eh,083h,00ah,012h,017h,01ah,01eh,017h,01ah,01eh,021h	; 4fbc  ...............!
	defb 01ah,01eh,021h,025h,01eh,021h,025h,028h,08dh	; 4fcc  ..!%.!%(.

; ----------------------------------------------------------------------
; DATOS musica_voz_1: La partitura, primera voz
;   0x4fd5..0x500c  (55 bytes)
DATA_musica_voz_1:
	defb 085h,064h,08eh,00ch,08ch,000h,08ch,000h,08ch,000h,08ch,000h,08ch,000h,08ch,000h	; 4fd5  .d..............
	defb 08ch,000h,08eh,00ch,08ch,004h,08eh,00ch,08ch,000h,08ch,000h,08ch,000h,08ch,000h	; 4fe5  ................
	defb 08ch,000h,08ch,000h,08eh,00ch,08ch,004h,08eh,00ch,08ch,000h,08ch,000h,08ch,000h	; 4ff5  ................
	defb 08ch,000h,08eh,00ch,08ch,004h,082h	; 5005

; ----------------------------------------------------------------------
; DATOS musica_voz_2: La partitura, segunda voz
;   0x500c..0x5043  (55 bytes)
DATA_musica_voz_2:
	defb 085h,064h,08eh,018h,08ch,001h,08ch,001h,08ch,001h,08ch,001h,08ch,001h,08ch,001h	; 500c  .d..............
	defb 08ch,001h,08eh,018h,08ch,006h,08eh,018h,08ch,001h,08ch,001h,08ch,001h,08ch,001h	; 501c  ................
	defb 08ch,001h,08ch,001h,08eh,00ch,08ch,006h,08eh,018h,08ch,001h,08ch,001h,08ch,001h	; 502c  ................
	defb 08ch,001h,08eh,00ch,08ch,006h,082h	; 503c

; ----------------------------------------------------------------------
; DATOS musica_voz_3: La partitura, tercera voz
;   0x5043..0x507e  (59 bytes)
DATA_musica_voz_3:
	defb 085h,064h,08eh,00ch,08ch,002h,08ch,002h,08ch,002h,08eh,00ch,08ch,003h,08eh,018h	; 5043  .d..............
	defb 08ch,003h,08eh,00ch,08ch,005h,08ch,002h,08ch,002h,08eh,00ch,08ch,003h,08eh,018h	; 5053  ................
	defb 08ch,003h,08eh,00ch,08ch,005h,08eh,00ch,08ch,007h,08eh,018h,08ch,007h,08eh,018h	; 5063  ................
	defb 08ch,007h,08eh,024h,08ch,007h,08eh,00ch,08ch,005h,082h	; 5073  ...$.......

; ======================================================================
; CODIGO 0x507e..0x509c  (30 bytes)
; ======================================================================


calla_las_tres_voces:		; Las tres, a una partitura vacia
	ld de,00000h		;507e
	xor a			;5081   ; A a cero, para borra la ficha de la voz A y le apunta
	call prepara_la_voz		;5082   ; borra la ficha de la voz A y le apunta la partitura DE
	ld de,00000h		;5085
	ld a,001h		;5088
	call prepara_la_voz		;508a   ; borra la ficha de la voz A y le apunta la partitura DE
	ld de,00000h		;508d
	ld a,002h		;5090
	call prepara_la_voz		;5092   ; borra la ficha de la voz A y le apunta la partitura DE
	ei			;5095   ; vuelven las interrupciones, y con ellas la musica
	halt			;5096
	halt			;5097
	halt			;5098
	halt			;5099
	halt			;509a
	ret			;509b   ; fin de calla_las_tres_voces

; ----------------------------------------------------------------------
; DATOS resto_509C: Nadie lo lee
;   0x509c..0x50dc  (64 bytes)
DATA_resto_509C:
	defb 0fbh,0c9h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 509c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 50ac  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 50bc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 50cc  ................
