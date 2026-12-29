; ==========================================================================
; VIAJE AL CENTRO DE LA TIERRA - MSX (Topo Soft) - la fase 2: la cueva
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x01060


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l257fh:	equ 0x0257f

; ======================================================================
; CODIGO 0x1060..0x1085  (37 bytes)
; ======================================================================


empieza:		; -
	jp arranque		;1060   ; pantalla, sonido, la clave y el marcador
carga_la_siguiente:		; Se muda a 0xFF00 para leer encima de si misma
	xor a			;1063   ; A a cero, para borra los puntos y pone el color A
	call pantalla_de_un_color		;1064   ; borra los puntos y pone el color A
	ld ix,010dah		;1067   ; -
	call escribe_los_textos		;106b   ; columna, linea y texto, hasta un 0xFF
	call espera_a_que_sueltes		;106e   ; todas
	call espera_una_tecla		;1071   ; cualquiera
	call espera_a_que_sueltes		;1074   ; todas
	ld hl,01085h		;1077   ; se copia a 0xFF00
	ld de,0ff00h		;107a
	ld bc,00055h		;107d   ; 85 bytes
	ldir		;1080   ; copia se copia
	jp 0ff00h		;1082

; ----------------------------------------------------------------------
; DATOS lector_mudado: Se copia a 0xFF00: lee la fase 3 encima de esta
;   0x1085..0x10da  (85 bytes)
DATA_lector_mudado:
	defb 0ddh,021h,0f0h,0ffh,011h,001h,000h,03eh,0ffh,037h,0cdh,062h,005h,030h,0f1h,03ah	; 1085  .!.....>.7.b.0.:
	defb 0f0h,0ffh,0feh,003h,020h,0eah,0ddh,021h,060h,010h,0ddh,0e5h,011h,000h,040h,03eh	; 1095  .... ..!`.....@>
	defb 0ffh,037h,0cdh,062h,005h,0ddh,0e1h,030h,0d7h,011h,000h,040h,001h,000h,040h,0ddh	; 10a5  .7.b...0...@..@.
	defb 009h,03eh,0ffh,037h,0ddh,0e5h,0cdh,062h,005h,0ddh,0e1h,030h,0c3h,000h,011h,068h	; 10b5  .>.7...b...0...h
	defb 01fh,001h,000h,040h,0ddh,009h,03eh,0ffh,037h,0ddh,0e5h,0cdh,062h,005h,0ddh,0e1h	; 10c5  ...@..>.7...b...
	defb 0dah,060h,010h,018h,0abh	; 10d5

; ----------------------------------------------------------------------
; DATOS textos_de_la_cinta: -
;   0x10da..0x1117  (61 bytes)
DATA_textos_de_la_cinta:
	defb 004h,006h,004h,020h,020h,020h,020h,050h,055h,04ch,053h,041h,020h,055h,04eh,041h	; 10da  ...    PULSA UNA
	defb 020h,054h,045h,043h,04ch,041h,0a0h,008h,008h,004h,020h,020h,020h,020h,020h,020h	; 10ea   TECLA....      
	defb 020h,0d9h,004h,00ah,044h,050h,04fh,04eh,020h,045h,04eh,020h,04dh,041h,052h,043h	; 10fa   ...DPON EN MARC
	defb 048h,041h,020h,045h,04ch,020h,043h,041h,053h,045h,054h,0c5h,0ffh	; 110a  HA EL CASET..

; ======================================================================
; CODIGO 0x1117..0x1138  (33 bytes)
; ======================================================================


repite_o_pasa:		; S, otra vez la fase; N, la siguiente
	xor a			;1117   ; A a cero, para puntos y colores, a cero
	call borra_dos_tercios		;1118   ; puntos y colores, a cero
	ld ix,01138h		;111b   ; S REPITE LA FASE, N PASA A LA SIGUIENTE
	call escribe_los_textos		;111f   ; columna, linea y texto, hasta un 0xFF
repite_o_pasa_1:
	ld a,0f5h		;1122
	out (0aah),a		;1124   ; que fila del teclado
	in a,(0a9h)		;1126   ; la fila del teclado
	and 001h		;1128   ; A: solo los bits de 1
	ret z			;112a   ; sale de repite_o_pasa si es cero: la fila del teclado
	ld a,0f4h		;112b
	out (0aah),a		;112d   ; que fila del teclado
	in a,(0a9h)		;112f   ; la fila del teclado
	and 008h		;1131   ; A: solo los bits de 8
	jp z,carga_la_siguiente		;1133   ; si: se muda a 0xFF00 para leer encima de si misma
	jr repite_o_pasa_1		;1136   ; atras, a 0x1122: que fila del teclado

; ----------------------------------------------------------------------
; DATOS textos_de_elegir: S REPITE LA FASE, N PASA A LA SIGUIENTE
;   0x1138..0x1171  (57 bytes)
DATA_textos_de_elegir:
	defb 000h,002h,005h,050h,055h,04ch,053h,041h,03ah,0a0h,001h,005h,044h,020h,053h,020h	; 1138  ...PULSA:...D S 
	defb 052h,045h,050h,049h,054h,045h,020h,04ch,041h,020h,046h,041h,053h,0c5h,001h,007h	; 1148  REPITE LA FAS...
	defb 042h,020h,04eh,020h,050h,041h,053h,041h,020h,041h,020h,04ch,041h,020h,053h,049h	; 1158  B N PASA A LA SI
	defb 047h,055h,049h,045h,04eh,054h,045h,0a0h,0ffh	; 1168  GUIENTE..

; ======================================================================
; CODIGO 0x1171..0x11ad  (60 bytes)
; ======================================================================


pausa:		; Con la tecla de pausa: espacio, a empezar de cero; otra, sigue
	call lee_el_mando		;1171   ; E
	ld a,e			;1174
	and 020h		;1175   ; A: solo los bits de 0x20
	ret z			;1177   ; sale de pausa si es cero
	call calla_las_tres_voces		;1178   ; las tres, a una partitura vacia
	call espera_a_que_sueltes		;117b   ; todas
	call espera_una_tecla		;117e   ; cualquiera
	call borra_dos_tercios		;1181   ; puntos y colores, a cero
	ld ix,011adh		;1184   ; -
	call escribe_los_textos		;1188   ; columna, linea y texto, hasta un 0xFF
	call espera_a_que_sueltes		;118b   ; todas
	call espera_una_tecla		;118e   ; cualquiera
	ei			;1191   ; vuelven las interrupciones, y con ellas la musica
	ld a,0f8h		;1192
	out (0aah),a		;1194   ; que fila del teclado
	in a,(0a9h)		;1196   ; la fila del teclado
	and 001h		;1198   ; A: solo los bits de 1
	push af			;119a   ; guarda A y banderas mientras llama a borra_dos_tercios
	call borra_dos_tercios		;119b   ; puntos y colores, a cero
	pop af			;119e   ; A y banderas otra vez: quien ha salido, y su clave
	jr nz,pausa_1		;119f   ; no: adelante, a 0x11A7: si hay que repintar la sala
	call acaba_la_fase		;11a1   ; quien ha salido, y su clave
	jp empieza_la_fase		;11a4   ; los tres, con todo
pausa_1:
	ld a,0ffh		;11a7   ; 0xFF, para si hay que repintar la sala
	ld (01250h),a		;11a9   ; guarda si hay que repintar la sala
	ret			;11ac   ; fin de pausa

; ----------------------------------------------------------------------
; DATOS textos_de_la_pausa: -
;   0x11ad..0x11f7  (74 bytes)
DATA_textos_de_la_pausa:
	defb 008h,004h,004h,050h,055h,04ch,053h,041h,03ah,020h,0a0h,008h,006h,042h,045h,053h	; 11ad  ...PULSA: ...BES
	defb 050h,041h,043h,049h,04fh,0a0h,008h,007h,002h,050h,041h,052h,041h,020h,052h,045h	; 11bd  PACIO....PARA RE
	defb 049h,04eh,049h,043h,049h,041h,04ch,049h,05ah,041h,0d2h,008h,009h,044h,04fh,054h	; 11cd  INICIALIZA...DOT
	defb 052h,041h,020h,054h,045h,043h,04ch,0c1h,008h,00ah,004h,050h,041h,052h,041h,020h	; 11dd  RA TECL....PARA 
	defb 043h,04fh,04eh,054h,049h,04eh,055h,041h,0d2h,0ffh	; 11ed  CONTINUA..

; ======================================================================
; CODIGO 0x11f7..0x1212  (27 bytes)
; ======================================================================


linea_del_bufer_en_puntos:		; Igual, con la columna en puntos
	srl c		;11f7   ; C: entre 2
	srl c		;11f9   ; C: entre 2
	srl c		;11fb   ; C: entre 2
linea_del_bufer:		; HL, los puntos de la linea B y la columna C
	ld l,b			;11fd
	ld h,000h		;11fe   ; H a cero, para multiplicar solo L
	add hl,hl			;1200   ; HL x 2, y quedan 4
	add hl,hl			;1201   ; HL x 2, y quedan 3
	add hl,hl			;1202   ; HL x 2, y quedan 2
	add hl,hl			;1203   ; HL x 2, y quedan 1
	add hl,hl			;1204   ; HL x 2, y ya esta
	ld de,0a4d0h		;1205   ; el bufer de puntos
	add hl,de			;1208   ; HL + el bufer de puntos
	ld b,000h		;1209   ; B a cero: solo cuenta C
	add hl,bc			;120b   ; el bufer de puntos + BC
	ret			;120c   ; fin de linea_del_bufer
color_de_una_casilla:		; HL, su byte en el bufer de colores
	ld de,0b4d0h		;120d   ; el bufer de colores
	jr $+5		;1210   ; HL = DE + B x 32 + C

; ----------------------------------------------------------------------
; DATOS suelto_1212: 3 bytes que nadie usa
;   0x1212..0x1215  (3 bytes)
DATA_suelto_1212:
	defb 011h,000h,058h	; 1212

; ======================================================================
; CODIGO 0x1215..0x123a  (37 bytes)
; ======================================================================


fila_de_32:		; HL = DE + B x 32 + C
	ld l,b			;1215
	ld h,000h		;1216   ; H a cero, para multiplicar solo L
	add hl,hl			;1218   ; HL x 2, y quedan 4
	add hl,hl			;1219   ; HL x 2, y quedan 3
	add hl,hl			;121a   ; HL x 2, y quedan 2
	add hl,hl			;121b   ; HL x 2, y quedan 1
	add hl,hl			;121c   ; HL x 2, y ya esta
	add hl,de			;121d   ; HL + el bufer de colores
	ld e,c			;121e
	ld d,000h		;121f   ; D a cero: solo cuenta E
	add hl,de			;1221   ; el bufer de colores + DE
	ret			;1222   ; fin de fila_de_32
punto_a_vram:		; De B y C a HL
	ld a,c			;1223
	and 0f8h		;1224   ; A: solo los bits de 0xF8
	ld l,a			;1226
	ld h,000h		;1227   ; H a cero, para multiplicar solo L
	add hl,hl			;1229   ; HL x 2, y quedan 2
	add hl,hl			;122a   ; HL x 2, y quedan 1
	add hl,hl			;122b   ; HL x 2, y ya esta
	ld a,b			;122c
	and 03fh		;122d   ; A: solo los bits de 0x3F
	or l			;122f
	ld l,a			;1230
	ld a,b			;1231
	and 0c0h		;1232   ; A: solo los bits de 0xC0
	rrca			;1234   ; A: gira a la derecha
	rrca			;1235   ; A: gira a la derecha
	rrca			;1236   ; A: gira a la derecha
	or h			;1237   ; A, junto con H a cero, para multiplicar solo L
	ld h,a			;1238
	ret			;1239   ; fin de punto_a_vram

; ----------------------------------------------------------------------
; DATOS trozo_123A: Un trozo de programa que nadie ejecuta
;   0x123a..0x1250  (22 bytes)
DATA_trozo_123A:
	defb 026h,040h,069h,078h,0cbh,027h,0cbh,027h,0cbh,027h,0cbh,027h,0cbh,027h,0b5h,06fh	; 123a  &@ix.'.'.'.'.'.o
	defb 078h,0e6h,018h,0b4h,067h,0c9h	; 124a

; ----------------------------------------------------------------------
; DATOS si_repinta: -
;   0x1250..0x1251  (1 bytes)
DATA_si_repinta:
	defb 000h	; 1250

; ======================================================================
; CODIGO 0x1251..0x1320  (207 bytes)
; ======================================================================


sube_la_sala:		; Los dos tercios, puntos y colores
	exx			;1251   ; cambia al otro juego de registros: el bufer de colores
	ld hl,0b4d0h		;1252   ; el bufer de colores
	exx			;1255   ; vuelve a los de antes: el bufer de puntos
	ld hl,0a4d0h		;1256   ; el bufer de puntos
	inc hl			;1259   ; HL al byte siguiente de el bufer de puntos
	inc hl			;125a   ; HL al byte siguiente de el bufer de puntos
	exx			;125b   ; cambia al otro juego de registros
	inc hl			;125c   ; HL al byte siguiente, para la proxima
	inc hl			;125d   ; HL al byte siguiente, para la proxima
	exx			;125e   ; vuelve a los de antes
	push hl			;125f   ; guarda HL mientras llama a sube_por_columnas
	exx			;1260   ; cambia al otro juego de registros
	push hl			;1261   ; guarda HL mientras llama a sube_por_columnas
	ld de,02080h		;1262
	exx			;1265   ; vuelve a los de antes: ocho lineas de puntos y sus colores
	ld b,01ch		;1266
	ld de,00080h		;1268
	call sube_por_columnas		;126b   ; ocho lineas de puntos y sus colores
	exx			;126e   ; cambia al otro juego de registros
	pop hl			;126f   ; HL otra vez, como en 0x1261
	ld de,00100h		;1270   ; 256: para sumarlo
	add hl,de			;1273   ; HL + 256: para sumarlo
	ld de,02880h		;1274   ; 10368: para sumarlo
	exx			;1277   ; vuelve a los de antes
	ld b,01ch		;1278
	pop hl			;127a   ; HL otra vez: ocho lineas de puntos y sus colores
	ld de,00800h		;127b   ; 2048: para sumarlo
	add hl,de			;127e   ; HL + 2048: para sumarlo
	ld de,00880h		;127f
	call sube_por_columnas		;1282   ; ocho lineas de puntos y sus colores
	ret			;1285   ; fin de sube_la_sala
sube_por_columnas:		; Ocho lineas de puntos y sus colores
	di			;1286   ; sin interrupciones mientras: HL, la direccion de la VRAM
	push bc			;1287   ; guarda BC mientras llama a apunta_para_escribir
	push de			;1288   ; guarda DE, que saldra en HL
	push hl			;1289   ; guarda HL, que saldra en DE
	ex de,hl			;128a   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;128b   ; HL, la direccion de la VRAM
	ex de,hl			;128e   ; HL pasa a DE: HL, la direccion de la VRAM
	ld bc,00020h		;128f   ; 32: para sumarlo
	ld a,008h		;1292
sube_por_columnas_1:
	ex af,af'			;1294   ; guarda A en el otro juego: a la VRAM
	ld a,(hl)			;1295   ; lee el byte que toca: a la VRAM
	out (098h),a		;1296   ; a la VRAM
	add hl,bc			;1298   ; HL + 32: para sumarlo
	ld a,(hl)			;1299   ; lee el byte que toca: a la VRAM
	out (098h),a		;129a   ; a la VRAM
	add hl,bc			;129c   ; 32: para sumarlo + 32: para sumarlo
	ld a,(hl)			;129d   ; lee el byte que toca: a la VRAM
	out (098h),a		;129e   ; a la VRAM
	add hl,bc			;12a0   ; 32: para sumarlo + 32: para sumarlo
	ld a,(hl)			;12a1   ; lee el byte que toca: a la VRAM
	out (098h),a		;12a2   ; a la VRAM
	add hl,bc			;12a4   ; 32: para sumarlo + 32: para sumarlo
	ld a,(hl)			;12a5   ; lee el byte que toca: a la VRAM
	out (098h),a		;12a6   ; a la VRAM
	add hl,bc			;12a8   ; 32: para sumarlo + 32: para sumarlo
	ld a,(hl)			;12a9   ; lee el byte que toca: a la VRAM
	out (098h),a		;12aa   ; a la VRAM
	add hl,bc			;12ac   ; 32: para sumarlo + 32: para sumarlo
	ld a,(hl)			;12ad   ; lee el byte que toca: a la VRAM
	out (098h),a		;12ae   ; a la VRAM
	add hl,bc			;12b0   ; 32: para sumarlo + 32: para sumarlo
	ld a,(hl)			;12b1   ; lee el byte que toca: a la VRAM
	out (098h),a		;12b2   ; a la VRAM
	add hl,bc			;12b4   ; 32: para sumarlo + 32: para sumarlo
	ex af,af'			;12b5   ; recupera el A guardado
	dec a			;12b6
	jp nz,sube_por_columnas_1		;12b7   ; no: atras, a 0x1294: a la VRAM
	exx			;12ba   ; cambia al otro juego de registros
	push de			;12bb   ; guarda DE, que saldra en HL
	push hl			;12bc   ; guarda HL, que saldra en DE
	ld a,008h		;12bd
	ex de,hl			;12bf   ; HL pasa a DE, y al reves
	di			;12c0   ; sin interrupciones mientras: HL, la direccion de la VRAM
	call apunta_para_escribir		;12c1   ; HL, la direccion de la VRAM
	ex de,hl			;12c4   ; HL pasa a DE: HL, la direccion de la VRAM
	ex af,af'			;12c5   ; guarda A en el otro juego
	ld a,008h		;12c6
	ld d,0b8h		;12c8
	ld bc,00020h		;12ca   ; 32: para sumarlo
sube_por_columnas_2:
	ex af,af'			;12cd   ; recupera el A guardado
	ld e,(hl)			;12ce
	add hl,bc			;12cf   ; HL + 32: para sumarlo
	ld a,(de)			;12d0   ; lee el byte que toca
	ex (sp),hl			;12d1   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;12d2   ; tiempo muerto: el VDP no va mas deprisa
	out (098h),a		;12d3   ; a la VRAM
	nop			;12d5
	nop			;12d6
	nop			;12d7
	nop			;12d8
	out (098h),a		;12d9   ; a la VRAM
	nop			;12db
	nop			;12dc
	nop			;12dd
	nop			;12de
	out (098h),a		;12df   ; a la VRAM
	nop			;12e1
	nop			;12e2
	nop			;12e3
	nop			;12e4
	out (098h),a		;12e5   ; a la VRAM
	nop			;12e7
	nop			;12e8
	nop			;12e9
	nop			;12ea
	out (098h),a		;12eb   ; a la VRAM
	nop			;12ed
	nop			;12ee
	nop			;12ef
	nop			;12f0
	out (098h),a		;12f1   ; a la VRAM
	nop			;12f3
	nop			;12f4
	nop			;12f5
	nop			;12f6
	out (098h),a		;12f7   ; a la VRAM
	nop			;12f9
	nop			;12fa
	nop			;12fb
	nop			;12fc
	out (098h),a		;12fd   ; a la VRAM
	nop			;12ff
	nop			;1300
	nop			;1301
	nop			;1302
	ex af,af'			;1303   ; guarda A en el otro juego
	dec a			;1304
	jp nz,sube_por_columnas_2		;1305   ; no: atras, a 0x12CD
	pop de			;1308   ; DE, con lo que habia en HL
	pop hl			;1309   ; HL, con lo que habia en DE
	ld bc,00040h		;130a   ; 64: para sumarlo
	add hl,bc			;130d   ; HL + 64: para sumarlo
	ex de,hl			;130e   ; HL pasa a DE, y al reves
	inc hl			;130f   ; HL al byte siguiente, para la proxima
	exx			;1310   ; vuelve a los de antes
	pop de			;1311   ; DE, con lo que habia en HL
	pop hl			;1312   ; HL, con lo que habia en DE
	ld bc,00040h		;1313   ; 64: para sumarlo
	add hl,bc			;1316   ; HL + 64: para sumarlo
	ex de,hl			;1317   ; HL pasa a DE, y al reves
	inc hl			;1318   ; HL al byte siguiente, para la proxima
	pop bc			;1319   ; BC otra vez, como en 0x1287
	dec b			;131a
	jp nz,sube_por_columnas		;131b   ; no: ocho lineas de puntos y sus colores
	ei			;131e   ; vuelven las interrupciones, y con ellas la musica
	ret			;131f   ; fin de sube_por_columnas

; ----------------------------------------------------------------------
; DATOS trozo_1320: Un trozo de programa que nadie ejecuta
;   0x1320..0x134e  (46 bytes)
DATA_trozo_1320:
	defb 006h,000h,008h,0e5h,07bh,0d3h,099h,07ah,0d3h,099h,0e3h,0e3h,06eh,026h,000h,0dbh	; 1320  ....{..z....n&..
	defb 098h,0beh,0c2h,046h,013h,0ebh,00eh,008h,009h,0ebh,0e1h,00eh,020h,009h,008h,03dh	; 1330  ...F........ ..=
	defb 0c2h,022h,013h,0c3h,008h,013h,0e1h,0c3h,0bfh,012h,000h,000h,000h,000h	; 1340  ."............

; ======================================================================
; CODIGO 0x134e..0x13bf  (113 bytes)
; ======================================================================


lee_el_mando:		; E: derecha, izquierda, abajo, arriba y fuego
	ld a,(01000h)		;134e   ; si se juega con la palanca
	and a			;1351   ; es cero? (si se juega con la palanca)
	jr z,lee_el_mando_1		;1352   ; si: adelante, a 0x1357: las teclas del juego
	jp lee_la_palanca		;1354   ; E, igual que el teclado
lee_el_mando_1:
	ld ix,01002h		;1357   ; las teclas del juego
	ld e,000h		;135b
	ld b,005h		;135d   ; 5 vueltas
una_del_mando:		; Bit a bit
	call mira_una_tecla		;135f   ; Z si esta pulsada
	jr nz,una_del_mando_1		;1362   ; no: adelante, a 0x136A
	scf			;1364   ; acarreo: una_del_mando dice que no
	rl e		;1365   ; E: a la izquierda, con el acarreo
	jp una_del_mando_2		;1367   ; adelante, a 0x136D: la tecla de pausa
una_del_mando_1:
	and a			;136a   ; mira si A es cero
	rl e		;136b   ; E: a la izquierda, con el acarreo
una_del_mando_2:
	inc ix		;136d   ; IX al byte siguiente: la tecla de pausa
	inc ix		;136f   ; IX al byte siguiente: la tecla de pausa
	djnz una_del_mando		;1371   ; repite desde 0x135F, 5 vueltas: Z si esta pulsada
una_del_mando_3:
	ld ix,0100ch		;1373   ; la tecla de pausa
	call mira_una_tecla		;1377   ; Z si esta pulsada
	jr nz,una_del_mando_4		;137a   ; no: adelante, a 0x137E
	set 5,e		;137c   ; pone el bit 5 de E
una_del_mando_4:
	ld a,e			;137e
	ret			;137f   ; fin de una_del_mando
mira_una_tecla:		; Z si esta pulsada
	ld a,(ix+000h)		;1380   ; la fila de la tecla
	out (0aah),a		;1383   ; que fila del teclado
	in a,(0a9h)		;1385   ; la fila del teclado
	and (ix+001h)		;1387   ; el bit de la tecla
	ret			;138a   ; fin de mira_una_tecla
lee_la_palanca:		; E, igual que el teclado
	ld a,007h		;138b
	out (0a0h),a		;138d   ; elige el registro del PSG
	in a,(0a2h)		;138f   ; lee del PSG
	or 0c0h		;1391   ; A, con los bits de 0xC0 puestos
	push af			;1393   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	ld a,007h		;1394
	out (0a0h),a		;1396   ; elige el registro del PSG
	pop af			;1398   ; A y banderas otra vez: su valor
	out (0a1h),a		;1399   ; su valor
	ld a,00eh		;139b
	out (0a0h),a		;139d   ; elige el registro del PSG
	in a,(0a2h)		;139f   ; lee del PSG
	ld e,000h		;13a1
	rra			;13a3   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,lee_la_palanca_1		;13a4   ; si: adelante, a 0x13A8
	set 3,e		;13a6   ; pone el bit 3 de E
lee_la_palanca_1:
	rra			;13a8   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,lee_la_palanca_2		;13a9   ; si: adelante, a 0x13AD
	set 2,e		;13ab   ; pone el bit 2 de E
lee_la_palanca_2:
	rra			;13ad   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,lee_la_palanca_3		;13ae   ; si: adelante, a 0x13B2
	set 1,e		;13b0   ; pone el bit 1 de E
lee_la_palanca_3:
	rra			;13b2   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,lee_la_palanca_4		;13b3   ; si: adelante, a 0x13B7
	set 0,e		;13b5   ; pone el bit 0 de E
lee_la_palanca_4:
	rra			;13b7   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,lee_la_palanca_5		;13b8   ; si: adelante, a 0x13BC
	set 4,e		;13ba   ; pone el bit 4 de E
lee_la_palanca_5:
	ld a,e			;13bc
	jr una_del_mando_3		;13bd   ; atras, a 0x1373: la tecla de pausa

; ----------------------------------------------------------------------
; DATOS teclas_de_elegir: Fila y bit del 0, el 3, el 2 y el 1
;   0x13bf..0x13c7  (8 bytes)
DATA_teclas_de_elegir:
	defb 0f0h,001h,0f0h,008h,0f0h,004h,0f0h,002h	; 13bf  ........

; ======================================================================
; CODIGO 0x13c7..0x13f8  (49 bytes)
; ======================================================================


colores_de_una_pieza:		; Cuatro por cuatro, al bufer, del derecho o del reves
	push hl			;13c7   ; guarda HL: hace falta para otra cosa (el sitio de antes)
	exx			;13c8   ; cambia al otro juego de registros: el sitio de antes
	ld a,(01fd3h)		;13c9   ; el sitio de antes
	bit 7,a		;13cc   ; bit 7 del sitio de antes?
	ld bc,0001ch		;13ce
	jr z,colores_de_una_pieza_1		;13d1   ; si: adelante, a 0x13DB
	ld hl,00060h		;13d3   ; 0x0060: a lo que se suma
	add hl,de			;13d6   ; 0x0060: a lo que se suma + DE
	ex de,hl			;13d7   ; HL pasa a DE, y al reves
	ld bc,0ffdch		;13d8
colores_de_una_pieza_1:
	pop hl			;13db   ; HL otra vez, como en 0x13C7
	ld a,004h		;13dc
colores_de_una_pieza_2:
	ex af,af'			;13de   ; guarda A en el otro juego
	ld a,(hl)			;13df   ; lee el byte que toca
	ld (de),a			;13e0   ; lo guarda donde apunta DE
	inc hl			;13e1   ; HL al byte siguiente, para la proxima
	inc de			;13e2   ; DE al byte siguiente, que es el que toca
	ld a,(hl)			;13e3   ; lee el byte que toca
	ld (de),a			;13e4   ; lo guarda donde apunta DE
	inc hl			;13e5   ; HL al byte siguiente, para la proxima
	inc de			;13e6   ; DE al byte siguiente, que es el que toca
	ld a,(hl)			;13e7   ; lee el byte que toca
	ld (de),a			;13e8   ; lo guarda donde apunta DE
	inc hl			;13e9   ; HL al byte siguiente, para la proxima
	inc de			;13ea   ; DE al byte siguiente, que es el que toca
	ld a,(hl)			;13eb   ; lee el byte que toca
	ld (de),a			;13ec   ; lo guarda donde apunta DE
	inc hl			;13ed   ; HL al byte siguiente, para la proxima
	inc de			;13ee   ; DE al byte siguiente, para la proxima
	ex af,af'			;13ef   ; recupera el A guardado
	ex de,hl			;13f0   ; HL pasa a DE, y al reves
	add hl,bc			;13f1   ; 0x0060: a lo que se suma + BC
	ex de,hl			;13f2   ; HL pasa a DE, y al reves
	dec a			;13f3
	jr nz,colores_de_una_pieza_2		;13f4   ; no: atras, a 0x13DE
	exx			;13f6   ; vuelve a los de antes
	ret			;13f7   ; fin de colores_de_una_pieza

; ----------------------------------------------------------------------
; DATOS trozo_13F8: Un trozo de programa que nadie ejecuta
;   0x13f8..0x144c  (84 bytes)
DATA_trozo_13F8:
	defb 0e5h,0d9h,0e1h,03eh,002h,0f5h,03ah,03fh,01bh,04fh,07eh,012h,013h,023h,07eh,012h	; 13f8  ...>..:?.O~..#~.
	defb 013h,023h,001h,01eh,000h,0ebh,009h,0ebh,0f1h,03dh,020h,0e9h,0d9h,0c9h,0c5h,0e5h	; 1408  .#.......= .....
	defb 01ah,0a6h,077h,013h,023h,010h,0f9h,0e1h,0c1h,0c5h,0e5h,01ah,0b6h,077h,013h,023h	; 1418  ..w.#........w.#
	defb 010h,0f9h,0e1h,024h,07ch,0e6h,007h,0c2h,03ch,014h,07dh,0c6h,020h,06fh,038h,004h	; 1428  ...$|...<.}. o8.
	defb 07ch,0d6h,008h,067h,0c1h,00dh,020h,0d6h,0c9h,021h,0b8h,050h,001h,003h,010h,01eh	; 1438  |..g.. ..!.P....
	defb 000h,0c3h,06ch,014h	; 1448

; ======================================================================
; CODIGO 0x144c..0x146c  (32 bytes)
; ======================================================================


ensenia_un_dibujo:		; B lineas de C columnas, a la VRAM
	ld a,c			;144c
	ld (01452h),a		;144d   ; guarda cuantas columnas, dentro del ld
ensenia_un_dibujo_1:
	push hl			;1450   ; guarda HL mientras llama a apunta_para_escribir
	ld c,000h		;1451   ; el numero se escribe aqui desde 0x144D
	di			;1453   ; sin interrupciones mientras: HL, la direccion de la VRAM
ensenia_un_dibujo_2:
	call apunta_para_escribir		;1454   ; HL, la direccion de la VRAM
	ld a,(de)			;1457   ; lee el byte que toca
	inc de			;1458   ; DE al byte siguiente, para la proxima
	out (098h),a		;1459   ; a la VRAM
	ld a,l			;145b
	add a,040h		;145c   ; A + 0x40
	ld l,a			;145e
	ld a,000h		;145f
	adc a,h			;1461
	ld h,a			;1462
	dec c			;1463
	jr nz,ensenia_un_dibujo_2		;1464   ; no: atras, a 0x1454: HL, la direccion de la VRAM
	pop hl			;1466   ; HL otra vez, como en 0x1450
	inc l			;1467
	djnz ensenia_un_dibujo_1		;1468   ; repite desde 0x1450, B vueltas: HL, la direccion de la VRAM
	ei			;146a   ; vuelven las interrupciones, y con ellas la musica
	ret			;146b   ; fin de ensenia_un_dibujo

; ----------------------------------------------------------------------
; DATOS trozo_146C: Un trozo de programa que nadie ejecuta
;   0x146c..0x148e  (34 bytes)
DATA_trozo_146C:
	defb 0c5h,07dh,008h,036h,000h,02ch,00dh,0c2h,06fh,014h,008h,06fh,0cdh,07fh,014h,0c1h	; 146c  .}.6.,..o..o....
	defb 010h,0eeh,0c9h,024h,07ch,0e6h,007h,0c0h,07dh,0c6h,020h,06fh,0d8h,07ch,0d6h,008h	; 147c  ...$|...}. o.|..
	defb 067h,0c9h	; 148c

; ======================================================================
; CODIGO 0x148e..0x151b  (141 bytes)
; ======================================================================


ensenia_los_colores:		; B filas de C, pasados a los del MSX
	ld a,c			;148e
	ld (01495h),a		;148f   ; guarda cuantas columnas, dentro del ld
	di			;1492   ; sin interrupciones mientras: HL, la direccion de la VRAM
ensenia_los_colores_1:
	push hl			;1493   ; guarda HL mientras llama a apunta_para_escribir
	ld c,000h		;1494   ; el numero se escribe aqui desde 0x148F
ensenia_los_colores_2:
	call apunta_para_escribir		;1496   ; HL, la direccion de la VRAM
	ld a,(de)			;1499   ; lee el byte que toca
	and 03fh		;149a   ; A: solo los bits de 0x3F
	push hl			;149c   ; guarda HL: hace falta para otra cosa
	ld h,0b8h		;149d
	ld l,a			;149f
	ld a,(hl)			;14a0   ; lee el byte que toca
	pop hl			;14a1   ; HL otra vez: 8 vueltas
	push bc			;14a2   ; guarda BC: el bucle lo gasta
	ld b,008h		;14a3   ; 8 vueltas
ensenia_los_colores_3:
	out (098h),a		;14a5   ; a la VRAM
	nop			;14a7
	nop			;14a8
	nop			;14a9
	nop			;14aa
	nop			;14ab
	nop			;14ac
	nop			;14ad
	nop			;14ae
	djnz ensenia_los_colores_3		;14af   ; repite desde 0x14A5, 8 vueltas: a la VRAM
	pop bc			;14b1   ; BC otra vez, como en 0x14A2
	inc de			;14b2   ; DE al byte siguiente, para la proxima
	ld a,l			;14b3
	add a,040h		;14b4   ; A + 0x40
	ld l,a			;14b6
	ld a,000h		;14b7
	adc a,h			;14b9
	ld h,a			;14ba
	dec c			;14bb
	jr nz,ensenia_los_colores_2		;14bc   ; no: atras, a 0x1496: HL, la direccion de la VRAM
	pop hl			;14be   ; HL otra vez, como en 0x1493
	ld a,l			;14bf
	add a,008h		;14c0   ; A + 8
	ld l,a			;14c2
	djnz ensenia_los_colores_1		;14c3   ; repite desde 0x1493, B vueltas: HL, la direccion de la VRAM
	ei			;14c5   ; vuelven las interrupciones, y con ellas la musica
	ret			;14c6   ; fin de ensenia_los_colores
numero_al_azar:		; Sumando bytes de la memoria de 0x2000 a 0x3FFF
	push hl			;14c7   ; guarda HL: hace falta para otra cosa (por donde va el dado)
	ld hl,(01c52h)		;14c8   ; por donde va el dado
	ld a,h			;14cb   ; por donde va el dado, byte alto, a A
	and 01fh		;14cc   ; por donde va el dado, byte alto: solo los bits de 0x1F
	or 020h		;14ce   ; por donde va el dado, byte alto, con los bits de 0x20 puestos
	ld h,a			;14d0   ; por donde va el dado, byte alto, a H
	ld a,000h		;14d1
	xor (hl)			;14d3
	inc hl			;14d4   ; HL al byte siguiente, que es el que toca
	xor (hl)			;14d5
	inc hl			;14d6   ; HL al byte siguiente, que es el que toca
	xor (hl)			;14d7
	inc hl			;14d8   ; HL al byte siguiente, para la proxima
	add a,h			;14d9   ; A + por donde va el dado, byte alto
	sub l			;14da
	ld (01c52h),hl		;14db   ; guarda por donde va el dado
	pop hl			;14de   ; HL otra vez, como en 0x14C7
	ret			;14df   ; fin de numero_al_azar
pantalla_de_un_color:		; Borra los puntos y pone el color A
	ex af,af'			;14e0   ; guarda A en el otro juego: HL, la direccion de la VRAM
	ld hl,00000h		;14e1
	call apunta_para_escribir		;14e4   ; HL, la direccion de la VRAM
	ld de,01800h		;14e7
	ld bc,00098h		;14ea
pantalla_de_un_color_1:
	out (c),b		;14ed
	nop			;14ef
	nop			;14f0
	nop			;14f1
	nop			;14f2
	nop			;14f3
	nop			;14f4
	nop			;14f5
	nop			;14f6
	dec de			;14f7   ; DE, una vuelta menos
	ld a,d			;14f8   ; queda algo en DE?
	or e			;14f9   ; cero si los dos bytes de DE lo son
	jr nz,pantalla_de_un_color_1		;14fa   ; no: atras, a 0x14ED
	ex af,af'			;14fc   ; recupera el A guardado
	ld h,0b8h		;14fd
	ld l,a			;14ff
	ld a,(hl)			;1500   ; lee el byte que toca
	ld b,a			;1501
	ld hl,02000h		;1502
	call apunta_para_escribir		;1505   ; HL, la direccion de la VRAM
	ld de,01800h		;1508
pantalla_de_un_color_2:
	out (c),b		;150b
	nop			;150d
	nop			;150e
	nop			;150f
	nop			;1510
	nop			;1511
	nop			;1512
	nop			;1513
	nop			;1514
	dec de			;1515   ; DE, una vuelta menos
	ld a,d			;1516   ; queda algo en DE?
	or e			;1517   ; cero si los dos bytes de DE lo son
	jr nz,pantalla_de_un_color_2		;1518   ; no: atras, a 0x150B
	ret			;151a   ; fin de pantalla_de_un_color

; ----------------------------------------------------------------------
; DATOS trozo_151B: Un trozo de programa que nadie ejecuta
;   0x151b..0x1536  (27 bytes)
DATA_trozo_151B:
	defb 021h,0d0h,0a4h,011h,0d1h,0a4h,001h,000h,014h,036h,000h,0edh,0b0h,021h,0d0h,0b4h	; 151b  !........6...!..
	defb 011h,0d1h,0b4h,036h,047h,001h,07fh,002h,0edh,0b0h,0c9h	; 152b  ...6G......

; ======================================================================
; CODIGO 0x1536..0x1591  (91 bytes)
; ======================================================================


interrupcion:		; El efecto pedido y el sonido
	di			;1536   ; sin interrupciones mientras: al VDP
	push af			;1537   ; guarda A y banderas mientras llama a toca_un_efecto y toca_la_musica
	in a,(099h)		;1538   ; al VDP
	and a			;153a   ; es cero? (al VDP)
	jp p,interrupcion_3		;153b   ; no era la del chip de video
	push ix		;153e   ; guarda IX mientras llama a toca_un_efecto y toca_la_musica
	push iy		;1540   ; guarda IY mientras llama a toca_un_efecto y toca_la_musica
	push hl			;1542   ; guarda HL mientras llama a toca_un_efecto y toca_la_musica
	push de			;1543   ; guarda DE mientras llama a toca_un_efecto y toca_la_musica
	push bc			;1544   ; guarda BC mientras llama a toca_un_efecto y toca_la_musica
	exx			;1545   ; cambia al otro juego de registros
	ex af,af'			;1546   ; guarda A en el otro juego
	push af			;1547   ; guarda A y banderas mientras llama a toca_un_efecto y toca_la_musica
	push hl			;1548   ; guarda HL mientras llama a toca_un_efecto y toca_la_musica
	push de			;1549   ; guarda DE mientras llama a toca_un_efecto y toca_la_musica
	push bc			;154a   ; guarda BC mientras llama a toca_un_efecto y toca_la_musica
	ld a,(01591h)		;154b   ; el efecto pedido
	cp 0ffh		;154e   ; es 0xFF? (el efecto pedido)
	jr z,interrupcion_1		;1550   ; si: adelante, a 0x1566: si acaba de haber un cuadro
	add a,a			;1552   ; x 2: el efecto pedido
	ld e,a			;1553   ; el efecto pedido + el efecto pedido, a E
	ld d,000h		;1554   ; D a cero: solo cuenta E
	ld hl,01596h		;1556   ; 0x1596: a lo que se suma
	add hl,de			;1559   ; 0x1596: a lo que se suma + DE
	ld e,(hl)			;155a   ; E, byte bajo: en la primera voz que este callada
	inc hl			;155b   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;155c   ; D, byte alto: en la primera voz que este callada
	xor a			;155d   ; A a cero, para en la primera voz que este callada
	call toca_un_efecto		;155e   ; en la primera voz que este callada
	ld a,0ffh		;1561   ; 0xFF, para el efecto pedido
	ld (01591h),a		;1563   ; guarda el efecto pedido
interrupcion_1:
	ld a,(01594h)		;1566   ; si acaba de haber un cuadro
	and a			;1569   ; es cero? (si acaba de haber un cuadro)
	jr z,interrupcion_2		;156a   ; si: adelante, a 0x1570: las tres voces
	xor a			;156c   ; A a cero, para si acaba de haber un cuadro
	ld (01594h),a		;156d   ; guarda si acaba de haber un cuadro
interrupcion_2:
	call toca_la_musica		;1570   ; las tres voces, la envolvente del ruido y al PSG
	pop bc			;1573   ; BC otra vez, como en 0x154A
	pop de			;1574   ; DE otra vez, como en 0x1549
	pop hl			;1575   ; HL otra vez, como en 0x1548
	pop af			;1576   ; A y banderas otra vez, como en 0x1547
	ex af,af'			;1577   ; recupera el A guardado
	exx			;1578   ; vuelve a los de antes
	pop bc			;1579   ; BC otra vez, como en 0x1544
	pop de			;157a   ; DE otra vez, como en 0x1543
	pop hl			;157b   ; HL otra vez, como en 0x1542
	pop iy		;157c   ; IY otra vez, como en 0x1540
	pop ix		;157e   ; IX otra vez, como en 0x153E
interrupcion_3:
	pop af			;1580   ; A y banderas otra vez, como en 0x1537
	ei			;1581   ; vuelven las interrupciones, y con ellas la musica
	ret			;1582   ; fin de interrupcion
pon_la_interrupcion:		; Un jp a la nuestra en 0x0038
	di			;1583   ; sin interrupciones mientras: la rutina: el efecto pedido y el sonido
	ld a,0c3h		;1584
	ld (00038h),a		;1586
	ld hl,interrupcion		;1589   ; la rutina: el efecto pedido y el sonido
	ld (00039h),hl		;158c
	ei			;158f   ; vuelven las interrupciones, y con ellas la musica
	ret			;1590   ; fin de pon_la_interrupcion

; ----------------------------------------------------------------------
; DATOS efecto_pedido: -
;   0x1591..0x1595  (4 bytes)
DATA_efecto_pedido:
	defb 0ffh,091h,015h,000h	; 1591

; ----------------------------------------------------------------------
; DATOS efectos: Donde esta cada uno
;   0x1595..0x15a6  (17 bytes)
DATA_efectos:
	defb 000h,0c2h,046h,048h,046h,056h,046h,056h,046h,0b0h,046h,0d0h,046h,03bh,046h,09ch	; 1595  ..FHFVFVF.F.F;F.
	defb 046h	; 15a5

; ======================================================================
; CODIGO 0x15a6..0x1636  (144 bytes)
; ======================================================================


escribe_los_textos:		; Columna, linea y texto, hasta un 0xFF
	ld a,(ix+000h)		;15a6   ; la columna del texto
	cp 0ffh		;15a9   ; es 0xFF? (la columna del texto)
	ret z			;15ab   ; sale de escribe_los_textos si es igual (la columna del texto)
	add a,a			;15ac   ; x 8: la columna del texto
	add a,a			;15ad   ; x 8: la columna del texto
	add a,a			;15ae   ; x 8: la columna del texto
	ld c,a			;15af   ; la columna del texto + la + + la columna del, a C
	ld a,(ix+001h)		;15b0   ; su linea
	add a,a			;15b3   ; x 8: su linea
	add a,a			;15b4   ; x 8: su linea
	add a,a			;15b5   ; x 8: su linea
	ld b,a			;15b6   ; su linea + su linea + su + su linea + su linea +, a B
	push ix		;15b7   ; IX pasa a DE
	pop de			;15b9   ; y ya esta en DE
	inc de			;15ba   ; DE al byte siguiente, para la proxima
	inc de			;15bb   ; DE al byte siguiente, para la proxima
	call escribe_un_texto		;15bc   ; el color, y letras hasta la que lleva el bit 7
	push de			;15bf   ; DE pasa a IX
	pop ix		;15c0   ; y ya esta en IX
	jr escribe_los_textos		;15c2   ; columna, linea y texto, hasta un 0xFF
una_letra:		; Sus ocho puntos y su color
	push hl			;15c4   ; guarda HL: hace falta para otra cosa
	ld de,0142eh		;15c5
	cp 041h		;15c8   ; 0x41?
	jr nc,una_letra_1		;15ca   ; no: adelante, a 0x15D6
	ld de,0165eh		;15cc
	cp 020h		;15cf   ; 0x20?
	jr z,una_letra_1		;15d1   ; si: adelante, a 0x15D6
	ld de,0158eh		;15d3   ; 5518: para sumarlo
una_letra_1:
	ld l,a			;15d6
	ld h,000h		;15d7   ; H a cero, para multiplicar solo L
	add hl,hl			;15d9   ; HL x 2, y quedan 2
	add hl,hl			;15da   ; HL x 2, y quedan 1
	add hl,hl			;15db   ; HL x 2, y ya esta
	add hl,de			;15dc   ; HL + 5518: para sumarlo
	ex de,hl			;15dd   ; HL pasa a DE, y al reves
	pop hl			;15de   ; HL otra vez: HL, la direccion de la VRAM
	di			;15df   ; sin interrupciones mientras: HL, la direccion de la VRAM
	call apunta_para_escribir		;15e0   ; HL, la direccion de la VRAM
	ld b,008h		;15e3   ; 8 vueltas
una_letra_2:
	ld a,(de)			;15e5   ; lee el byte que toca: a la VRAM
	out (098h),a		;15e6   ; a la VRAM
	inc de			;15e8   ; DE al byte siguiente, para la proxima
	nop			;15e9
	nop			;15ea
	nop			;15eb
	nop			;15ec
	nop			;15ed
	nop			;15ee
	nop			;15ef
	nop			;15f0
	djnz una_letra_2		;15f1   ; repite desde 0x15E5, 8 vueltas: a la VRAM
	ld de,02000h		;15f3   ; 8192: para sumarlo
	add hl,de			;15f6   ; HL + 8192: para sumarlo
	ex af,af'			;15f7   ; guarda A en el otro juego
	push af			;15f8   ; guarda A y banderas mientras llama a apunta_para_escribir
	push hl			;15f9   ; guarda HL: hace falta para otra cosa
	ld h,0b8h		;15fa
	ld l,a			;15fc
	ld a,(hl)			;15fd   ; lee el byte que toca
	ld c,a			;15fe
	pop hl			;15ff   ; HL otra vez: HL, la direccion de la VRAM
	call apunta_para_escribir		;1600   ; HL, la direccion de la VRAM
	ld a,c			;1603
	ld b,008h		;1604   ; 8 vueltas
una_letra_3:
	out (098h),a		;1606   ; a la VRAM
	nop			;1608
	nop			;1609
	nop			;160a
	nop			;160b
	nop			;160c
	nop			;160d
	nop			;160e
	nop			;160f
	djnz una_letra_3		;1610   ; repite desde 0x1606, 8 vueltas: a la VRAM
	ei			;1612   ; vuelven las interrupciones, y con ellas la musica
	pop af			;1613   ; A y banderas otra vez, como en 0x15F8
	ex af,af'			;1614   ; recupera el A guardado
	ret			;1615   ; fin de una_letra
escribe_un_texto:		; El color, y letras hasta la que lleva el bit 7
	call punto_a_vram		;1616   ; de B y C a HL
	ex af,af'			;1619   ; guarda A en el otro juego
	ld a,(de)			;161a   ; lee el byte que toca
	ex af,af'			;161b   ; recupera el A guardado
	inc de			;161c   ; DE al byte siguiente, que es el que toca
escribe_un_texto_1:
	ld a,(de)			;161d   ; lee el byte que toca
	res 7,a		;161e   ; quita el bit 7 de A
	push hl			;1620   ; guarda HL mientras llama a una_letra
	push de			;1621   ; guarda DE mientras llama a una_letra
	call una_letra		;1622   ; sus ocho puntos y su color
	pop de			;1625   ; DE otra vez, como en 0x1621
	pop hl			;1626   ; HL otra vez, como en 0x1620
	ld a,l			;1627
	add a,040h		;1628   ; A + 0x40
	ld l,a			;162a
	ld a,000h		;162b
	adc a,h			;162d
	ld h,a			;162e
	ld a,(de)			;162f   ; lee el byte que toca
	inc de			;1630   ; DE al byte siguiente, para la proxima
	bit 7,a		;1631   ; bit 7 de A?
	jr z,escribe_un_texto_1		;1633   ; no: atras, a 0x161D: sus ocho puntos y su color
	ret			;1635   ; fin de escribe_un_texto

; ----------------------------------------------------------------------
; DATOS letras: De la A a la Z, y las cifras, ocho bytes cada una
;   0x1636..0x1766  (304 bytes)
DATA_letras:
	defb 000h,01eh,03eh,024h,06eh,07eh,0e6h,0ceh,000h,07ch,076h,036h,03ch,066h,06eh,0fch	; 1636  ..>$n~...|v6<fn.
	defb 000h,03ch,076h,0e0h,0e0h,0e0h,0ech,078h,000h,07ch,076h,036h,036h,066h,06eh,0fch	; 1646  .<v....x.|v66fn.
	defb 000h,07eh,076h,030h,03ch,060h,06eh,0feh,000h,07eh,076h,030h,03ch,060h,060h,0f0h	; 1656  .~v0<`n..~v0<``.
	defb 000h,03ch,076h,0e0h,0eeh,0e6h,0ech,07ch,000h,076h,076h,024h,07ch,064h,06eh,0eeh	; 1666  .<v....|.vv$|dn.
	defb 000h,03ch,038h,018h,018h,030h,030h,078h,000h,01eh,01ch,00ch,00ch,06ch,078h,038h	; 1676  .<8..00x.....lx8
	defb 000h,076h,076h,02ch,078h,07ch,06eh,0e6h,000h,078h,070h,030h,030h,060h,066h,0feh	; 1686  .vv,x|n..xp00`f.
	defb 000h,063h,077h,03eh,03eh,06ah,062h,0e7h,000h,076h,074h,03ch,03ch,06ch,064h,0eeh	; 1696  .cw>>jb..vt<<ld.
	defb 000h,03ch,076h,0e6h,0e6h,0eeh,0ech,078h,000h,07ch,076h,036h,03ch,060h,060h,0e0h	; 16a6  .<v....x.|v6<``.
	defb 000h,03ch,076h,0e6h,0c6h,0d6h,0ech,07ah,000h,07ch,076h,036h,03ch,06ch,066h,0e6h	; 16b6  .<v....z.|v6<lf.
	defb 000h,03ch,076h,0e0h,07ch,00eh,0ech,078h,000h,07eh,05ah,018h,018h,030h,030h,078h	; 16c6  .<v.|..x.~Z..00x
	defb 000h,066h,066h,066h,0ceh,0cch,0fch,070h,000h,066h,066h,0e6h,0eeh,0ech,078h,030h	; 16d6  .fff...p.ff...x0
	defb 000h,066h,066h,0e6h,0c6h,0d6h,0feh,06ch,000h,076h,076h,03ch,018h,03ch,06eh,0e6h	; 16e6  .ff....l.vv<.<n.
	defb 000h,076h,076h,03ch,018h,038h,030h,078h,000h,07eh,04eh,01ch,018h,038h,072h,07eh	; 16f6  .vv<.80x.~N..8r~
	defb 000h,000h,000h,000h,000h,00ch,01ch,018h,000h,03ch,076h,0eeh,0f6h,0eeh,0ech,078h	; 1706  .........<v....x
	defb 000h,018h,038h,078h,018h,030h,030h,078h,000h,03ch,07eh,06eh,01ch,038h,072h,07eh	; 1716  ..8x.00x.<~n.8r~
	defb 000h,03ch,06eh,006h,01ch,006h,06eh,03ch,000h,01ch,03ch,06ch,05eh,07eh,018h,03ch	; 1726  .<n...n<..<l^~.<
	defb 000h,07ch,066h,060h,07ch,00eh,0ech,078h,000h,03ch,076h,0e0h,0fch,0ceh,0ech,078h	; 1736  .|f`|..x.<v....x
	defb 000h,07eh,06eh,00ch,01ch,038h,030h,078h,000h,03ch,076h,066h,0fch,0ceh,0ech,078h	; 1746  .~n..80x.<vf...x
	defb 000h,03ch,076h,0e6h,07eh,00eh,0ech,078h,000h,000h,000h,000h,000h,000h,000h,000h	; 1756  .<v.~..x........

; ======================================================================
; CODIGO 0x1766..0x1785  (31 bytes)
; ======================================================================


borra_dos_tercios:		; Puntos y colores, a cero
	ld hl,02000h		;1766
	call apunta_para_escribir		;1769   ; HL, la direccion de la VRAM
	call borra_4096		;176c   ; A cero, desde donde apunte
	ld hl,00000h		;176f
	call apunta_para_escribir		;1772   ; HL, la direccion de la VRAM
borra_4096:		; A cero, desde donde apunte
	ld bc,01000h		;1775   ; si se juega con la palanca
borra_4096_1:
	xor a			;1778   ; A a cero, y sin acarreo
	out (098h),a		;1779   ; a la VRAM
	nop			;177b
	nop			;177c
	nop			;177d
	nop			;177e
	dec bc			;177f   ; BC, una vuelta menos
	ld a,b			;1780   ; queda algo en BC?
	or c			;1781   ; cero si los dos bytes de BC lo son
	jr nz,borra_4096_1		;1782   ; no: atras, a 0x1778: a la VRAM
	ret			;1784   ; fin de borra_4096

; ----------------------------------------------------------------------
; DATOS si_hay_arana: -
;   0x1785..0x1786  (1 bytes)
DATA_si_hay_arana:
	defb 000h	; 1785

; ----------------------------------------------------------------------
; DATOS posturas: Que color lleva cada casilla de cada postura: punteros y
;   mascaras
;   0x1786..0x1af2  (876 bytes)
DATA_posturas:
	defb 0deh,019h,0f2h,019h,006h,01ah,01ah,01ah,02eh,01ah,042h,01ah,006h,01ah,01ah,01ah	; 1786  ..........B.....
	defb 056h,01ah,06ah,01ah,07eh,01ah,092h,01ah,0deh,019h,042h,01ah,0deh,019h,042h,01ah	; 1796  V.j.~.....B...B.
	defb 0a6h,01ah,0bah,01ah,0feh,017h,012h,018h,026h,018h,03ah,018h,04eh,018h,062h,018h	; 17a6  ........&.:.N.b.
	defb 026h,018h,03ah,018h,076h,018h,08ah,018h,09eh,018h,0b2h,018h,0c6h,018h,0dah,018h	; 17b6  &.:.v...........
	defb 0eeh,018h,002h,019h,016h,019h,02ah,019h,03eh,019h,052h,019h,066h,019h,07ah,019h	; 17c6  ......*.>.R.f.z.
	defb 03eh,019h,052h,019h,08eh,019h,0a2h,019h,0b6h,019h,0cah,019h,016h,019h,02ah,019h	; 17d6  >.R...........*.
	defb 016h,019h,02ah,019h,0ceh,01ah,0f2h,01ah,0ceh,01ah,0f2h,01ah,0ceh,01ah,0f2h,01ah	; 17e6  ..*.............
	defb 0ceh,01ah,0f2h,01ah,016h,01bh,016h,01bh,0ffh,030h,0ffh,0ffh,018h,018h,0ffh,0ffh	; 17f6  .........0......
	defb 0ffh,018h,0ffh,0ffh,0ffh,028h,0ffh,0ffh,0ffh,038h,038h,0ffh,0ffh,030h,0ffh,0ffh	; 1806  .....(...88..0..
	defb 0ffh,018h,018h,0ffh,018h,018h,0ffh,0ffh,0ffh,028h,0ffh,0ffh,038h,038h,0ffh,0ffh	; 1816  .........(..88..
	defb 0ffh,0ffh,030h,0ffh,0ffh,018h,018h,0ffh,0ffh,018h,018h,0ffh,0ffh,028h,028h,0ffh	; 1826  ..0..........((.
	defb 0ffh,0ffh,038h,0ffh,0ffh,030h,0ffh,0ffh,0ffh,018h,018h,0ffh,0ffh,018h,018h,0ffh	; 1836  ..8..0..........
	defb 0ffh,028h,028h,0ffh,0ffh,038h,038h,0ffh,0ffh,030h,0ffh,0ffh,018h,018h,0ffh,0ffh	; 1846  .((..88..0......
	defb 0ffh,018h,0ffh,0ffh,0ffh,028h,028h,0ffh,0ffh,038h,038h,0ffh,0ffh,030h,0ffh,0ffh	; 1856  .....((..88..0..
	defb 0ffh,018h,028h,0ffh,0ffh,018h,0ffh,0ffh,0ffh,028h,0ffh,0ffh,038h,038h,0ffh,0ffh	; 1866  ..(......(..88..
	defb 0ffh,0ffh,0ffh,0ffh,018h,018h,030h,0ffh,018h,018h,0ffh,0ffh,0ffh,018h,018h,0ffh	; 1876  ......0.........
	defb 0ffh,030h,030h,0ffh,0ffh,018h,018h,0ffh,0ffh,018h,018h,0ffh,028h,028h,0ffh,0ffh	; 1886  .00.........((..
	defb 038h,038h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,030h,018h,0ffh,018h,018h,018h,0ffh	; 1896  88.......0......
	defb 0ffh,018h,0ffh,0ffh,028h,028h,028h,0ffh,030h,0ffh,030h,0ffh,018h,018h,018h,0ffh	; 18a6  ....(((.0.0.....
	defb 018h,018h,018h,0ffh,0ffh,028h,0ffh,0ffh,0ffh,038h,038h,0ffh,0ffh,0ffh,0ffh,0ffh	; 18b6  .....(...88.....
	defb 0ffh,030h,0ffh,0ffh,018h,018h,0ffh,0ffh,018h,018h,0ffh,0ffh,0ffh,028h,028h,0ffh	; 18c6  .0...........((.
	defb 0ffh,038h,038h,0ffh,0ffh,030h,018h,0ffh,0ffh,018h,018h,0ffh,0ffh,018h,018h,0ffh	; 18d6  .88..0..........
	defb 028h,028h,0ffh,0ffh,038h,038h,0ffh,0ffh,018h,030h,0ffh,0ffh,018h,018h,0ffh,0ffh	; 18e6  ((..88...0......
	defb 0ffh,018h,0ffh,0ffh,0ffh,028h,028h,0ffh,0ffh,038h,038h,0ffh,0ffh,030h,018h,0ffh	; 18f6  .....((..88..0..
	defb 0ffh,018h,018h,0ffh,0ffh,018h,0ffh,0ffh,028h,028h,0ffh,0ffh,038h,038h,0ffh,0ffh	; 1906  ........((..88..
	defb 0ffh,030h,0ffh,0ffh,028h,038h,0ffh,0ffh,0ffh,038h,0ffh,0ffh,0ffh,030h,0ffh,0ffh	; 1916  .0..(8...8...0..
	defb 0ffh,028h,028h,0ffh,0ffh,030h,0ffh,0ffh,0ffh,038h,028h,0ffh,038h,038h,0ffh,0ffh	; 1926  .((..0...8(.88..
	defb 0ffh,030h,0ffh,0ffh,028h,028h,0ffh,0ffh,0ffh,0ffh,030h,0ffh,0ffh,028h,038h,0ffh	; 1936  .0..((....0..(8.
	defb 0ffh,038h,038h,0ffh,0ffh,030h,030h,0ffh,0ffh,0ffh,028h,0ffh,0ffh,030h,0ffh,0ffh	; 1946  .88..00...(..0..
	defb 0ffh,038h,028h,0ffh,0ffh,038h,038h,0ffh,0ffh,030h,030h,0ffh,0ffh,028h,028h,0ffh	; 1956  .8(..88..00..((.
	defb 0ffh,030h,0ffh,0ffh,028h,038h,0ffh,0ffh,0ffh,038h,0ffh,0ffh,0ffh,030h,030h,0ffh	; 1966  .0..(8...8...00.
	defb 0ffh,028h,028h,0ffh,0ffh,030h,0ffh,0ffh,0ffh,038h,028h,0ffh,0ffh,038h,0ffh,0ffh	; 1976  .((..0...8(..8..
	defb 0ffh,030h,0ffh,0ffh,028h,028h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,028h,030h,0ffh,0ffh	; 1986  .0..((......(0..
	defb 028h,038h,0ffh,0ffh,0ffh,030h,030h,0ffh,0ffh,028h,028h,0ffh,0ffh,0ffh,0ffh,0ffh	; 1996  (8...00..((.....
	defb 0ffh,030h,028h,0ffh,0ffh,038h,028h,0ffh,030h,030h,0ffh,0ffh,028h,028h,0ffh,0ffh	; 19a6  .0(..8(.00..((..
	defb 0ffh,0ffh,0ffh,0ffh,028h,030h,030h,0ffh,028h,038h,038h,0ffh,0ffh,030h,0ffh,0ffh	; 19b6  ....(00.(88..0..
	defb 028h,030h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,030h,030h,028h,0ffh,038h,038h,028h,0ffh	; 19c6  (0......00(.88(.
	defb 0ffh,030h,0ffh,0ffh,0ffh,030h,028h,0ffh,0ffh,030h,0ffh,0ffh,020h,038h,0ffh,0ffh	; 19d6  .0...0(..0.. 8..
	defb 0ffh,038h,0ffh,0ffh,0ffh,030h,0ffh,0ffh,0ffh,020h,020h,0ffh,0ffh,030h,0ffh,0ffh	; 19e6  .8...0...  ..0..
	defb 0ffh,038h,020h,0ffh,038h,038h,0ffh,0ffh,0ffh,030h,0ffh,0ffh,020h,020h,0ffh,0ffh	; 19f6  .8 .88...0..  ..
	defb 0ffh,0ffh,030h,0ffh,0ffh,020h,038h,0ffh,0ffh,038h,038h,0ffh,0ffh,030h,030h,0ffh	; 1a06  ..0.. 8..88..00.
	defb 0ffh,020h,020h,0ffh,0ffh,030h,0ffh,0ffh,0ffh,038h,020h,0ffh,0ffh,038h,038h,0ffh	; 1a16  .  ..0...8 ..88.
	defb 0ffh,030h,030h,0ffh,0ffh,020h,020h,0ffh,0ffh,030h,0ffh,0ffh,020h,038h,0ffh,0ffh	; 1a26  .00..  ..0.. 8..
	defb 0ffh,038h,0ffh,0ffh,0ffh,030h,0ffh,0ffh,020h,020h,020h,0ffh,0ffh,030h,0ffh,0ffh	; 1a36  .8...0..   ..0..
	defb 0ffh,038h,020h,0ffh,0ffh,038h,0ffh,0ffh,0ffh,030h,0ffh,0ffh,0ffh,020h,020h,0ffh	; 1a46  .8 ..8...0...  .
	defb 0ffh,0ffh,0ffh,0ffh,028h,030h,0ffh,0ffh,028h,038h,0ffh,0ffh,0ffh,030h,030h,0ffh	; 1a56  ....(0..(8...00.
	defb 0ffh,028h,028h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,030h,028h,0ffh,0ffh,038h,028h,0ffh	; 1a66  .((......0(..8(.
	defb 030h,030h,0ffh,0ffh,028h,028h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,028h,030h,030h,0ffh	; 1a76  00..((......(00.
	defb 028h,038h,038h,0ffh,0ffh,030h,0ffh,0ffh,028h,030h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1a86  (88..0..(0......
	defb 030h,030h,028h,0ffh,038h,038h,028h,0ffh,0ffh,030h,0ffh,0ffh,0ffh,030h,028h,0ffh	; 1a96  00(.88(..0...0(.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,020h,0ffh,0ffh,038h,038h,030h,0ffh,030h,0ffh,038h,0ffh	; 1aa6  ..... ..880.0.8.
	defb 020h,020h,038h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,020h,0ffh,0ffh,030h,038h,038h,0ffh	; 1ab6    8...... ..088.
	defb 038h,0ffh,030h,0ffh,038h,020h,020h,0ffh,020h,020h,020h,020h,020h,020h,020h,0ffh	; 1ac6  8.0.8  .       .
	defb 0ffh,020h,020h,020h,020h,020h,020h,020h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1ad6  .       ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1ae6  ............

; ----------------------------------------------------------------------
; DATOS mas_posturas: -
;   0x1af2..0x1b38  (70 bytes)
DATA_mas_posturas:
	defb 0ffh,020h,020h,020h,020h,020h,020h,020h,0ffh,0ffh,020h,020h,020h,020h,020h,020h	; 1af2  .       ..      
	defb 020h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1b02   ...............
	defb 0ffh,0ffh,0ffh,0ffh,038h,038h,038h,038h,038h,038h,038h,038h,0ffh,038h,038h,038h	; 1b12  ....88888888.888
	defb 038h,038h,038h,038h,038h,0ffh,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; 1b22  88888.hhhhhhhhhh
	defb 068h,068h,068h,068h,068h,068h	; 1b32

; ----------------------------------------------------------------------
; DATOS estado_de_la_sala: La botella, lo guardado, los geiseres, el agua y el
;   suelo
;   0x1b38..0x1b46  (14 bytes)
DATA_estado_de_la_sala:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1b38  ..............

; ----------------------------------------------------------------------
; DATOS vuelos: Diecisiete recorridos: cuanto, y hacia donde
;   0x1b46..0x1c3c  (246 bytes)
DATA_vuelos:
	defb 003h,004h,000h,004h,004h,0fch,003h,004h,000h,009h,004h,004h,004h,004h,000h,005h	; 1b46  ................
	defb 004h,0fch,004h,004h,000h,0ffh,000h,004h,0fch,0fch,003h,0fch,000h,009h,0fch,004h	; 1b56  ................
	defb 002h,0fch,000h,005h,0fch,0fch,003h,0fch,000h,0ffh,000h,004h,000h,004h,004h,004h	; 1b66  ................
	defb 004h,008h,004h,000h,003h,004h,004h,003h,0fch,004h,00ah,0fch,000h,002h,0fch,004h	; 1b76  ................
	defb 0ffh,004h,000h,0fch,004h,004h,0fch,008h,004h,000h,003h,004h,0fch,003h,0fch,0fch	; 1b86  ................
	defb 00ah,0fch,000h,002h,0fch,0fch,0ffh,006h,004h,0fch,00ch,004h,000h,006h,004h,004h	; 1b96  ................
	defb 008h,004h,000h,0ffh,006h,0fch,0fch,00ch,0fch,000h,006h,0fch,004h,00eh,0fch,000h	; 1ba6  ................
	defb 0ffh,005h,0fch,004h,002h,000h,004h,005h,004h,004h,0ffh,008h,0fch,0fch,008h,004h	; 1bb6  ................
	defb 0fch,006h,000h,0fch,0ffh,006h,004h,004h,00ch,004h,000h,006h,004h,0fch,008h,004h	; 1bc6  ................
	defb 000h,0ffh,006h,0fch,004h,00ch,0fch,000h,006h,0fch,0fch,00eh,0fch,000h,0ffh,005h	; 1bd6  ................
	defb 004h,004h,002h,000h,004h,005h,0fch,004h,0ffh,008h,004h,0fch,008h,0fch,0fch,006h	; 1be6  ................
	defb 000h,0fch,0ffh,004h,0fch,004h,002h,000h,004h,00ah,0fch,000h,006h,0fch,0fch,005h	; 1bf6  ................
	defb 0fch,000h,0ffh,004h,004h,004h,002h,000h,004h,00dh,004h,000h,006h,004h,0fch,009h	; 1c06  ................
	defb 004h,000h,0ffh,004h,004h,0fch,008h,004h,000h,007h,0fch,0fch,005h,0fch,000h,0ffh	; 1c16  ................
	defb 009h,0fch,004h,005h,0fch,000h,008h,0fch,004h,004h,004h,004h,004h,004h,000h,005h	; 1c26  ................
	defb 004h,0fch,009h,004h,000h,0ffh	; 1c36

; ----------------------------------------------------------------------
; DATOS variables_de_pintar: -
;   0x1c3c..0x1c54  (24 bytes)
DATA_variables_de_pintar:
	defb 000h,000h,000h,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1c3c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 1c4c  ........

; ----------------------------------------------------------------------
; DATOS aranas: Seis: sala, sitio, si ha caido y cuanto se mueve
;   0x1c54..0x1c84  (48 bytes)
DATA_aranas:
	defb 012h,008h,0b8h,042h,000h,02ch,00fh,0ffh,009h,004h,0b8h,042h,000h,020h,010h,0ffh	; 1c54  ...B.,.....B. ..
	defb 00ah,008h,0b8h,042h,000h,02ch,010h,0ffh,001h,016h,0b8h,042h,000h,02ch,010h,0ffh	; 1c64  ...B.,.....B.,..
	defb 00bh,019h,0b8h,042h,000h,018h,010h,0ffh,00ch,00bh,0b8h,042h,000h,010h,010h,0ffh	; 1c74  ...B.......B....

; ----------------------------------------------------------------------
; DATOS dibujos_de_la_arana: -
;   0x1c84..0x1c8c  (8 bytes)
DATA_dibujos_de_la_arana:
	defb 09ch,097h,09ch,099h,09ch,09bh,09ch,099h	; 1c84  ........

; ----------------------------------------------------------------------
; DATOS cascadas: Seis: la sala, y de donde a donde
;   0x1c8c..0x1ca4  (24 bytes)
DATA_cascadas:
	defb 01ch,058h,0a0h,037h,080h,008h,090h,037h,0b5h,00ch,094h,037h,0c3h,078h,0e8h,037h	; 1c8c  .X.7...7...7.x.7
	defb 0d5h,060h,0e8h,037h,094h,020h,0e8h,037h	; 1c9c  .`.7. .7

; ----------------------------------------------------------------------
; DATOS balas: Cuatro: de quien, sitio y velocidad
;   0x1ca4..0x1cb7  (19 bytes)
DATA_balas:
	defb 037h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1ca4  7...............
	defb 000h,000h,000h	; 1cb4

; ----------------------------------------------------------------------
; DATOS dibujos_del_geiser: Cinco: donde, dibujo y alto
;   0x1cb7..0x1cd5  (30 bytes)
DATA_dibujos_del_geiser:
	defb 008h,0eah,014h,07bh,002h,010h,000h,0d0h,054h,07bh,004h,028h,000h,0cch,094h,07ch	; 1cb7  ...{....T{.(...|
	defb 004h,020h,000h,0cbh,094h,07dh,004h,018h,000h,0ceh,054h,07eh,004h,010h	; 1cc7  . ...}....T~..

; ----------------------------------------------------------------------
; DATOS dibujos_de_la_lava: -
;   0x1cd5..0x1cdd  (8 bytes)
DATA_dibujos_de_la_lava:
	defb 08ch,059h,01ch,05ah,0ach,05ah,01ch,05ah	; 1cd5  .Y.Z.Z.Z

; ----------------------------------------------------------------------
; DATOS donde_beber: Catorce: la sala, y de donde a donde
;   0x1cdd..0x1d07  (42 bytes)
DATA_donde_beber:
	defb 007h,000h,014h,008h,09ch,0ffh,040h,018h,058h,053h,010h,0d0h,05ah,058h,0d0h,086h	; 1cdd  ......@.XS..ZX..
	defb 018h,0d0h,097h,000h,0ffh,098h,058h,0ffh,09ah,000h,010h,09ah,0d0h,0ffh,09bh,000h	; 1ced  ......X.........
	defb 090h,0a7h,0d8h,0ffh,0a8h,000h,0ffh,0a9h,000h,050h	; 1cfd  .........P

; ----------------------------------------------------------------------
; DATOS estallidos: -
;   0x1d07..0x1d0d  (6 bytes)
DATA_estallidos:
	defb 000h,000h,040h,000h,080h,000h	; 1d07

; ----------------------------------------------------------------------
; DATOS nubes: Catorce: sitio, sala y marcas
;   0x1d0d..0x1d61  (84 bytes)
DATA_nubes:
	defb 0c0h,030h,00bh,001h,000h,000h,080h,030h,005h,003h,000h,000h,080h,030h,009h,004h	; 1d0d  .0.....0.....0..
	defb 000h,000h,080h,030h,002h,005h,000h,000h,080h,030h,001h,007h,000h,000h,080h,030h	; 1d1d  ...0.....0.....0
	defb 009h,008h,000h,000h,080h,030h,002h,009h,000h,000h,080h,030h,007h,00ah,000h,000h	; 1d2d  .....0.....0....
	defb 080h,030h,00dh,00bh,000h,000h,080h,030h,00eh,000h,000h,000h,080h,030h,00fh,00dh	; 1d3d  .0.....0.....0..
	defb 000h,000h,080h,030h,011h,012h,000h,000h,080h,030h,009h,014h,000h,000h,080h,030h	; 1d4d  ...0.....0.....0
	defb 000h,016h,000h,000h	; 1d5d

; ----------------------------------------------------------------------
; DATOS suelos_que_ceden: Cinco: sala, ancho, sitio y aguante
;   0x1d61..0x1d8e  (45 bytes)
DATA_suelos_que_ceden:
	defb 000h,03fh,004h,008h,060h,020h,010h,000h,000h,000h,042h,002h,008h,060h,020h,010h	; 1d61  .?..` ....B..` .
	defb 000h,000h,000h,0a0h,002h,008h,060h,020h,010h,000h,000h,000h,0b2h,002h,008h,040h	; 1d71  ......` .......@
	defb 020h,010h,000h,000h,000h,0b4h,002h,008h,040h,020h,010h,000h,000h	; 1d81   .......@ ...

; ----------------------------------------------------------------------
; DATOS suelos_que_ceden_copia: Para volver a empezar
;   0x1d8e..0x1dbb  (45 bytes)
DATA_suelos_que_ceden_copia:
	defb 000h,03fh,004h,008h,060h,020h,010h,000h,000h,000h,042h,002h,008h,060h,020h,010h	; 1d8e  .?..` ....B..` .
	defb 000h,000h,000h,0a0h,002h,008h,060h,020h,010h,000h,000h,000h,0b2h,002h,008h,040h	; 1d9e  ......` .......@
	defb 020h,010h,000h,000h,000h,0b4h,002h,008h,040h,020h,010h,000h,000h	; 1dae   .......@ ...

; ----------------------------------------------------------------------
; DATOS pasos_del_salto: Cuanto se mueve en cada vuelta
;   0x1dbb..0x1de6  (43 bytes)
DATA_pasos_del_salto:
	defb 000h,000h,004h,008h,0f8h,000h,008h,0fbh,005h,008h,0fdh,005h,008h,0feh,005h,008h	; 1dbb  ................
	defb 0ffh,005h,008h,000h,005h,008h,001h,005h,008h,002h,000h,008h,003h,004h,008h,005h	; 1dcb  ................
	defb 004h,008h,008h,004h,000h,000h,004h,000h,000h,004h,0ffh	; 1ddb  ...........

; ----------------------------------------------------------------------
; DATOS los_tres_exploradores: Lidenbrock, Axel y Grauben, trece bytes cada
;   uno
;   0x1de6..0x1e0d  (39 bytes)
DATA_los_tres_exploradores:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1de6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1df6  ................
	defb 000h,000h,000h,000h,000h,000h,000h	; 1e06

; ----------------------------------------------------------------------
; DATOS murcielagos_copia: Para volver a empezar
;   0x1e0d..0x1ed3  (198 bytes)
DATA_murcielagos_copia:
	defb 000h,000h,000h,000h,040h,00ch,017h,000h,000h,000h,000h,000h,080h,040h,00ah,002h	; 1e0d  ....@........@..
	defb 000h,000h,000h,000h,000h,080h,040h,004h,003h,000h,000h,000h,000h,000h,080h,040h	; 1e1d  ......@........@
	defb 00bh,004h,000h,000h,000h,000h,000h,080h,040h,00eh,004h,000h,000h,000h,000h,000h	; 1e2d  ........@.......
	defb 080h,040h,002h,006h,000h,000h,000h,000h,000h,080h,040h,00ah,008h,000h,000h,000h	; 1e3d  .@........@.....
	defb 000h,000h,080h,040h,00ch,017h,000h,000h,000h,000h,000h,080h,040h,007h,00bh,000h	; 1e4d  ...@........@...
	defb 000h,000h,000h,000h,080h,040h,00dh,00dh,000h,000h,000h,000h,000h,080h,040h,00eh	; 1e5d  .....@........@.
	defb 001h,000h,000h,000h,000h,000h,080h,040h,00dh,00fh,000h,000h,000h,000h,000h,080h	; 1e6d  .......@........
	defb 040h,015h,00fh,000h,000h,000h,000h,000h,080h,040h,001h,011h,000h,000h,000h,000h	; 1e7d  @........@......
	defb 000h,080h,040h,008h,014h,000h,000h,000h,000h,000h,080h,040h,011h,014h,000h,000h	; 1e8d  ..@........@....
	defb 000h,000h,000h,080h,040h,001h,016h,000h,000h,000h,000h,000h,080h,040h,006h,016h	; 1e9d  ....@........@..
	defb 000h,000h,000h,000h,000h,080h,040h,010h,016h,000h,000h,000h,000h,000h,080h,040h	; 1ead  ......@........@
	defb 00bh,017h,000h,000h,000h,000h,000h,080h,040h,007h,018h,000h,000h,000h,000h,000h	; 1ebd  ........@.......
	defb 080h,040h,00ch,019h,000h,000h	; 1ecd

; ----------------------------------------------------------------------
; DATOS murcielagos: Veintidos, nueve bytes cada uno
;   0x1ed3..0x1f99  (198 bytes)
DATA_murcielagos:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1ed3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1ee3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1ef3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f03  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f13  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f23  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f33  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f43  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f53  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f63  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f73  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f83  ................
	defb 000h,000h,000h,000h,0eah,093h	; 1f93

; ----------------------------------------------------------------------
; DATOS dibujos_de_los_murcielagos: -
;   0x1f99..0x1fa1  (8 bytes)
DATA_dibujos_de_los_murcielagos:
	defb 0ech,093h,04ch,094h,0ach,094h,04ch,094h	; 1f99  ..L...L.

; ----------------------------------------------------------------------
; DATOS rumbos_posibles: Que vuelo puede seguir a cada uno
;   0x1fa1..0x1fb1  (16 bytes)
DATA_rumbos_posibles:
	defb 004h,008h,00ah,00bh,005h,009h,006h,007h,006h,00ah,008h,009h,007h,00bh,004h,005h	; 1fa1  ................

; ----------------------------------------------------------------------
; DATOS donde_esta_cada_vuelo: -
;   0x1fb1..0x1fd1  (32 bytes)
DATA_donde_esta_cada_vuelo:
	defb 043h,01bh,05ah,01bh,06eh,01bh,084h,01bh,09ah,01bh,0a7h,01bh,0b4h,01bh,0beh,01bh	; 1fb1  C.Z.n...........
	defb 0c8h,01bh,0d5h,01bh,0e2h,01bh,0ech,01bh,0f6h,01bh,006h,01ch,016h,01ch,023h,01ch	; 1fc1  ..............#.

; ----------------------------------------------------------------------
; DATOS variables_de_la_partida: -
;   0x1fd1..0x1fe2  (17 bytes)
DATA_variables_de_la_partida:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1fd1  ................
	defb 000h	; 1fe1

; ----------------------------------------------------------------------
; DATOS dibujos_de_los_tres: Donde esta cada uno
;   0x1fe2..0x2014  (50 bytes)
DATA_dibujos_de_los_tres:
	defb 0d4h,07eh,0c4h,07fh,0b4h,080h,0c4h,07fh,0a4h,081h,094h,082h,084h,083h,0fch,083h	; 1fe2  .~..............
	defb 0f4h,08bh,0e4h,08ch,0d4h,08dh,0e4h,08ch,0c4h,08eh,0b4h,08fh,0a4h,090h,01ch,091h	; 1ff2  ................
	defb 00ch,092h,0ech,084h,0dch,085h,0cch,086h,0dch,085h,0bch,087h,0ach,088h,09ch,089h	; 2002  ................
	defb 014h,08ah	; 2012

; ----------------------------------------------------------------------
; DATOS saltos_en_marcha: -
;   0x2014..0x201a  (6 bytes)
DATA_saltos_en_marcha:
	defb 000h,000h,000h,000h,000h,000h	; 2014

; ======================================================================
; CODIGO 0x201a..0x20ba  (160 bytes)
; ======================================================================


arranque:		; Pantalla, sonido, la clave y el marcador
	di			;201a   ; sin interrupciones mientras: la pila que habia
	ld (020c0h),sp		;201b   ; guarda la pila que habia
	ld sp,0105fh		;201f
	call prepara_la_pantalla		;2022   ; registros, puntos, colores y casillas
	call copia_los_colores		;2025   ; A 0xB800
	call pon_la_interrupcion		;2028   ; un jp a la nuestra en 0x0038
	call calla_las_tres_voces		;202b   ; las tres, a una partitura vacia
	xor a			;202e   ; A a cero, para borra los puntos y pone el color A
	call pantalla_de_un_color		;202f   ; borra los puntos y pone el color A
	call pide_la_clave		;2032   ; Y no sigue hasta que vale
	ld sp,01060h		;2035   ; la rutina: -
	call tabla_de_bytes_girados		;2038   ; 256, en 0xB700
	ei			;203b   ; vuelven las interrupciones, y con ellas la musica
	ld sp,01060h		;203c   ; la rutina: -
	xor a			;203f   ; A a cero, para borra los puntos y pone el color A
	call pantalla_de_un_color		;2040   ; borra los puntos y pone el color A
	ld bc,04020h		;2043
	ld hl,01000h		;2046   ; si se juega con la palanca
	ld de,0a4d0h		;2049   ; el bufer de puntos
	call ensenia_un_dibujo		;204c   ; B lineas de C columnas, a la VRAM
	ld bc,00820h		;204f
	ld hl,03000h		;2052
	call ensenia_los_colores		;2055   ; B filas de C, pasados a los del MSX
empieza_la_fase:		; Los tres, con todo
	call pide_que_dispares		;2058   ; -
	call todo_como_al_principio		;205b   ; bichos, suelos y aranas
	call los_tres_exploradores		;205e   ; juntos en la primera sala, con toda la energia
	call sin_balas		;2061   ; -
	ei			;2064   ; vuelven las interrupciones, y con ellas la musica
vuelta_de_la_partida:		; Todo lo que se mueve, una vez
	ei			;2065   ; vuelven las interrupciones, y con ellas la musica
	ld sp,0105fh		;2066
	call ya_puede_disparar		;2069   ; -
	call nada_guardado		;206c   ; -
	call parpadea_en_el_mapa		;206f   ; el punto de esta sala, en el pergamino de abajo
	call elige_explorador		;2072   ; teclas 1, 2 y 3, si no ha muerto
	call pausa		;2075   ; con la tecla de pausa
	call linterna		;2078   ; con la M
	call mira_si_hay_luz		;207b   ; con una linterna encendida basta
	call mueve_los_geiseres		;207e   ; -
	call mueve_la_lava		;2081   ; cuatro dibujos
	call reparte_la_botella		;2084   ; con la N y mandando a Grauben
	call lee_el_mando		;2087   ; E
	ld a,e			;208a
	ld (01fd1h),a		;208b   ; guarda el mando leido
	call mueve_a_los_tres		;208e   ; -
	call dispara		;2091   ; lidenbrock y Axel
	call mueve_las_balas		;2094   ; cuatro como mucho
	call mueve_los_murcielagos		;2097   ; veintidos, por toda la cueva
	call mueve_a_la_arana		;209a   ; va y viene, y cae a los catorce disparos
	call serpiente_del_lago		;209d   ; en dos salas
	call mueve_las_nubes		;20a0   ; catorce, de sala en sala
	call le_toca_una_nube		;20a3   ; A los tres
	call pinta_las_energias		;20a6   ; -
	call sube_la_sala		;20a9   ; los dos tercios, puntos y colores
	call repon_lo_de_detras		;20ac   ; todo lo guardado, del ultimo al primero
	call suelo_que_cede		;20af   ; cuenta mientras haya alguien encima
	call mira_si_salen		;20b2   ; por la sala 15, 25
	call pasa_a_otro		;20b5   ; al rato de morir uno
	jr vuelta_de_la_partida		;20b8   ; todo lo que se mueve, una vez

; ----------------------------------------------------------------------
; DATOS suelto_20BA: 6 bytes que nadie usa
;   0x20ba..0x20c0  (6 bytes)
DATA_suelto_20BA:
	defb 0edh,07bh,0c0h,020h,0fbh,0c9h	; 20ba

; ----------------------------------------------------------------------
; DATOS pila_del_menu: -
;   0x20c0..0x20c2  (2 bytes)
DATA_pila_del_menu:
	defb 000h,000h	; 20c0

; ----------------------------------------------------------------------
; DATOS trozo_20C2: Un trozo de programa que nadie ejecuta
;   0x20c2..0x2115  (83 bytes)
DATA_trozo_20C2:
	defb 000h,021h,072h,06eh,006h,000h,00eh,000h,03ah,040h,01ch,0beh,028h,00eh,023h,00ch	; 20c2  .!rn....:@..(.#.
	defb 079h,0feh,016h,020h,0f3h,004h,078h,0feh,01bh,020h,0ebh,0c9h,0edh,043h,0e8h,01dh	; 20d2  y.. ..x.. ...C..
	defb 0c9h,03ah,0d1h,01fh,0cbh,047h,020h,01bh,0cbh,04fh,020h,01fh,0cbh,057h,020h,00bh	; 20e2  .:...G ..O ..W .
	defb 0cbh,05fh,0c8h,03ah,0e9h,01dh,03dh,032h,0e9h,01dh,0c9h,03ah,0e9h,01dh,03ch,032h	; 20f2  ._.:..=2...:..<2
	defb 0e9h,01dh,0c9h,03ah,0e8h,01dh,03ch,032h,0e8h,01dh,0c9h,03ah,0e8h,01dh,03dh,032h	; 2102  ...:..<2...:..=2
	defb 0e8h,01dh,0c9h	; 2112

; ======================================================================
; CODIGO 0x2115..0x21a0  (139 bytes)
; ======================================================================


los_tres_exploradores:		; Juntos en la primera sala, con toda la energia
	ld b,003h		;2115   ; 3 vueltas
	ld c,001h		;2117
	ld de,03840h		;2119
	ld ix,01de6h		;211c   ; los tres exploradores
los_tres_exploradores_1:
	ld (ix+000h),e		;2120   ; guarda su columna
	ld (ix+001h),d		;2123   ; guarda su linea
	push de			;2126   ; guarda DE: hace falta para otra cosa (la columna de su sala:)
	ld (ix+002h),00ah		;2127   ; la columna de su sala: 0x0A
	ld (ix+003h),000h		;212b   ; la fila de su sala, a cero
	ld (ix+005h),000h		;212f   ; lo que le falta para cansarse, a cero
	ld (ix+006h),0bfh		;2133   ; su energia: 0xBF
	ld (ix+007h),0f0h		;2137   ; lo que le queda de linterna: 0xF0
	ld (ix+008h),000h		;213b   ; su dibujo, a cero
	ld (ix+009h),020h		;213f   ; sus marcas: 0x20
	ld (ix+00ah),000h		;2143   ; lo que lleva cayendo, a cero
	ld (ix+00ch),c		;2147   ; guarda su bit
	rlc c		;214a   ; C: gira a la izquierda
	ld de,0000dh		;214c   ; 13: para sumarlo
	add ix,de		;214f   ; IX, 13 mas: a lo que sigue
	pop de			;2151   ; DE otra vez, como en 0x2126
	ld a,e			;2152
	add a,020h		;2153   ; A + 0x20
	ld e,a			;2155
	djnz los_tres_exploradores_1		;2156   ; repite desde 0x2120, 3 vueltas: su columna
	ld a,001h		;2158   ; 1, para el que mandas
	ld (01fd2h),a		;215a   ; guarda el que mandas
	ld a,020h		;215d   ; 0x20, para si hay luz
	ld (01fdbh),a		;215f   ; guarda si hay luz
	ld a,0bfh		;2162   ; 0xBF, para lo que queda en la botella
	ld (01b38h),a		;2164   ; guarda lo que queda en la botella
	ld hl,0ffffh		;2167
	ld (01fe0h),hl		;216a   ; guarda la columna de la sala
	ret			;216d   ; fin de los_tres_exploradores
todo_como_al_principio:		; Bichos, suelos y aranas
	xor a			;216e   ; A a cero, para por donde va, byte alto
	ld (03b53h),a		;216f   ; guarda por donde va, byte alto
	ld (021a0h),a		;2172   ; guarda quien ha salido
	ld (021a1h),a		;2175   ; guarda quien ya no juega
	ld b,006h		;2178   ; 6 vueltas
	ld ix,01c54h		;217a   ; seis
todo_como_al_principio_1:
	res 2,(ix+004h)		;217e   ; quita el bit 2: de que se muere
	ld de,00008h		;2182   ; 8: para sumarlo
	add ix,de		;2185   ; IX, 8 mas: a lo que sigue
	djnz todo_como_al_principio_1		;2187   ; repite desde 0x217E, 6 vueltas: quita el bit 2: de que se muere
	ld hl,01e0dh		;2189   ; para volver a empezar
	ld de,01ed3h		;218c   ; los murcielagos
	ld bc,000c6h		;218f   ; 198 bytes
	ldir		;2192   ; copia para volver a empezar en: los murcielagos
	ld hl,01d8eh		;2194   ; para volver a empezar
	ld de,01d61h		;2197   ; los suelos que ceden
	ld bc,0002dh		;219a   ; 45 bytes
	ldir		;219d   ; copia para volver a empezar en: los suelos que ceden
	ret			;219f   ; fin de todo_como_al_principio

; ----------------------------------------------------------------------
; DATOS quien_ha_salido: Y quien ya no juega: un bit cada uno
;   0x21a0..0x21a2  (2 bytes)
DATA_quien_ha_salido:
	defb 000h,000h	; 21a0

; ======================================================================
; CODIGO 0x21a2..0x2365  (451 bytes)
; ======================================================================


figuras_de_la_sala:		; HL, las ocho piezas grandes de la sala B, C
	call sala_del_plano		;21a2   ; HL, su byte en el plano de 22 por 27
	ld a,(hl)			;21a5   ; lee el byte que toca: que sala es
	ld (01c40h),a		;21a6   ; guarda que sala es
	ld l,a			;21a9
	cp 0ffh		;21aa   ; es 0xFF?
	jr nz,figuras_de_la_sala_1		;21ac   ; no: adelante, a 0x21B0: doscientas treinta y ocho
	ld l,0ech		;21ae
figuras_de_la_sala_1:
	ld h,000h		;21b0   ; H a cero, para multiplicar solo L
	add hl,hl			;21b2   ; HL x 2, y quedan 2
	add hl,hl			;21b3   ; HL x 2, y quedan 1
	add hl,hl			;21b4   ; HL x 2, y ya esta
	ld de,070c4h		;21b5   ; doscientas treinta y ocho
	add hl,de			;21b8   ; HL + doscientas treinta y ocho
	ret			;21b9   ; fin de figuras_de_la_sala
sala_del_plano:		; HL, su byte en el plano de 22 por 27
	ld l,b			;21ba
	ld h,000h		;21bb   ; H a cero, para multiplicar solo L
	add hl,hl			;21bd   ; HL x 2, y ya esta
	push hl			;21be   ; guarda HL, que saldra en DE
	add hl,hl			;21bf   ; HL x 2, y ya esta
	push hl			;21c0   ; guarda HL, que saldra en DE
	add hl,hl			;21c1   ; HL x 2, y quedan 1
	add hl,hl			;21c2   ; HL x 2, y ya esta
	pop de			;21c3   ; DE, con lo que habia en HL
	add hl,de			;21c4   ; HL + DE
	pop de			;21c5   ; DE, con lo que habia en HL
	add hl,de			;21c6   ; HL + DE
	ld d,000h		;21c7   ; D a cero: solo cuenta E
	ld e,c			;21c9
	add hl,de			;21ca   ; HL + DE
	ld de,06e72h		;21cb   ; 27 filas de 22 salas
	add hl,de			;21ce   ; HL + 27 filas de 22 salas
	ret			;21cf   ; fin de sala_del_plano
monta_la_sala:		; Dos filas de cuatro piezas grandes, y lo que haya en ella
	exx			;21d0   ; cambia al otro juego de registros: el bufer de colores
	ld de,0b4d0h		;21d1   ; el bufer de colores
	exx			;21d4   ; vuelve a los de antes: el bufer de puntos
	ld de,0a4d0h		;21d5   ; el bufer de puntos
	ld ix,(01c4bh)		;21d8   ; las piezas grandes de la sala
	ld c,002h		;21dc
monta_la_sala_1:
	exx			;21de   ; cambia al otro juego de registros: 4 vueltas
	push de			;21df   ; guarda DE, que saldra en HL
	exx			;21e0   ; vuelve a los de antes: 4 vueltas
	push de			;21e1   ; guarda DE, que saldra en HL
	ld b,004h		;21e2   ; 4 vueltas
monta_la_sala_2:
	push bc			;21e4   ; guarda BC mientras llama a pieza_grande y una_pieza_grande
	exx			;21e5   ; cambia al otro juego de registros: las cuatro que la forman
	push de			;21e6   ; guarda DE mientras llama a pieza_grande y una_pieza_grande
	exx			;21e7   ; vuelve a los de antes: las cuatro que la forman
	call pieza_grande		;21e8   ; las cuatro que la forman
	push de			;21eb   ; guarda DE mientras llama a una_pieza_grande
	ld bc,00202h		;21ec
	call una_pieza_grande		;21ef   ; dos por dos piezas
	pop de			;21f2   ; DE otra vez, como en 0x21EB
	ld hl,00008h		;21f3   ; 8: a lo que se suma
	add hl,de			;21f6   ; 8: a lo que se suma + DE
	ex de,hl			;21f7   ; HL pasa a DE, y al reves
	exx			;21f8   ; cambia al otro juego de registros
	pop de			;21f9   ; DE otra vez, como en 0x21E6
	ld hl,00008h		;21fa   ; 8: a lo que se suma
	add hl,de			;21fd   ; 8: a lo que se suma + DE
	ex de,hl			;21fe   ; HL pasa a DE, y al reves
	exx			;21ff   ; vuelve a los de antes
	inc ix		;2200   ; IX al byte siguiente
	pop bc			;2202   ; BC otra vez, como en 0x21E4
	djnz monta_la_sala_2		;2203   ; repite desde 0x21E4, 4 vueltas: las cuatro que la forman
	pop hl			;2205   ; HL, con lo que habia en DE
	ld de,00800h		;2206   ; 2048: para sumarlo
	add hl,de			;2209   ; HL + 2048: para sumarlo
	ex de,hl			;220a   ; HL pasa a DE, y al reves
	exx			;220b   ; cambia al otro juego de registros
	pop hl			;220c   ; HL, con lo que habia en DE
	ld de,00100h		;220d   ; 256: para sumarlo
	add hl,de			;2210   ; HL + 256: para sumarlo
	ex de,hl			;2211   ; HL pasa a DE, y al reves
	exx			;2212   ; vuelve a los de antes: un byte de marcas por cada pieza
	dec c			;2213
	jr nz,monta_la_sala_1		;2214   ; no: atras, a 0x21DE: 4 vueltas
	call que_hay_en_cada_casilla		;2216   ; un byte de marcas por cada pieza
	call busca_donde_beber		;2219   ; en la lista de catorce
	call busca_una_cascada		;221c   ; en la lista de seis salas
	jp busca_el_suelo_que_cede		;221f   ; en la lista de cinco salas
una_pieza_grande:		; Dos por dos piezas
	push bc			;2222   ; guarda BC mientras llama a dibujo_de_la_pieza y pinta_una_pieza
	exx			;2223   ; cambia al otro juego de registros
	push de			;2224   ; guarda DE, que saldra en HL
	exx			;2225   ; vuelve a los de antes
	push de			;2226   ; guarda DE mientras llama a dibujo_de_la_pieza y pinta_una_pieza
una_pieza_grande_1:
	push bc			;2227   ; guarda BC mientras llama a dibujo_de_la_pieza y pinta_una_pieza
	push hl			;2228   ; guarda HL mientras llama a dibujo_de_la_pieza y pinta_una_pieza
	exx			;2229   ; cambia al otro juego de registros
	push de			;222a   ; guarda DE mientras llama a dibujo_de_la_pieza y pinta_una_pieza
	exx			;222b   ; vuelve a los de antes: el sitio de antes
	push de			;222c   ; guarda DE mientras llama a dibujo_de_la_pieza y pinta_una_pieza
	ld a,(hl)			;222d   ; lee el byte que toca: el sitio de antes
	ld (01fd3h),a		;222e   ; guarda el sitio de antes
	call dibujo_de_la_pieza		;2231   ; 144 bytes cada una
	call pinta_una_pieza		;2234   ; sus puntos, y sus colores
	pop de			;2237   ; DE otra vez, como en 0x222C
	ld hl,00004h		;2238   ; 4: a lo que se suma
	add hl,de			;223b   ; 4: a lo que se suma + DE
	ex de,hl			;223c   ; HL pasa a DE, y al reves
	exx			;223d   ; cambia al otro juego de registros
	pop de			;223e   ; DE otra vez, como en 0x222A
	ld hl,00004h		;223f   ; 4: a lo que se suma
	add hl,de			;2242   ; 4: a lo que se suma + DE
	ex de,hl			;2243   ; HL pasa a DE, y al reves
	exx			;2244   ; vuelve a los de antes
	pop hl			;2245   ; HL otra vez, como en 0x2228
	inc hl			;2246   ; HL al byte siguiente, para la proxima
	pop bc			;2247   ; BC otra vez, como en 0x2227
	djnz una_pieza_grande_1		;2248   ; repite desde 0x2227, B vueltas
	pop de			;224a   ; DE otra vez, como en 0x2226
	push hl			;224b   ; guarda HL: hace falta para otra cosa
	ld hl,00400h		;224c   ; 0x0400: a lo que se suma
	add hl,de			;224f   ; 0x0400: a lo que se suma + DE
	ex de,hl			;2250   ; HL pasa a DE, y al reves
	pop hl			;2251   ; HL otra vez, como en 0x224B
	exx			;2252   ; cambia al otro juego de registros
	pop hl			;2253   ; HL, con lo que habia en DE
	ld de,00080h		;2254   ; 128: para sumarlo
	add hl,de			;2257   ; HL + 128: para sumarlo
	ex de,hl			;2258   ; HL pasa a DE, y al reves
	exx			;2259   ; vuelve a los de antes
	pop bc			;225a   ; BC otra vez, como en 0x2222
	dec c			;225b
	jr nz,una_pieza_grande		;225c   ; no: dos por dos piezas
	ret			;225e   ; fin de una_pieza_grande
pinta_una_pieza:		; Sus puntos, y sus colores
	call puntos_de_una_pieza		;225f   ; 32 lineas
	jp colores_de_una_pieza		;2262   ; cuatro por cuatro, al bufer, del derecho o del reves
puntos_de_una_pieza:		; 32 lineas; con el bit 7, cabeza abajo
	ld bc,0001ch		;2265   ; 28: para sumarlo
	ld a,(01fd3h)		;2268   ; el sitio de antes
	bit 7,a		;226b   ; bit 7 del sitio de antes?
	jr z,puntos_de_una_pieza_1		;226d   ; no: adelante, a 0x2278
	ex de,hl			;226f   ; HL pasa a DE, y al reves
	ld bc,003e0h		;2270   ; 992: para sumarlo
	add hl,bc			;2273   ; HL + 992: para sumarlo
	ex de,hl			;2274   ; HL pasa a DE, y al reves
	ld bc,0ffdch		;2275
puntos_de_una_pieza_1:
	ld a,020h		;2278
puntos_de_una_pieza_2:
	push bc			;227a   ; guarda BC: hace falta para otra cosa
	ldi		;227b   ; copia un byte a 992: para sumarlo
	ldi		;227d   ; copia un byte a 992: para sumarlo
	ldi		;227f   ; copia un byte a 992: para sumarlo
	ldi		;2281   ; copia un byte a 992: para sumarlo
	pop bc			;2283   ; BC otra vez, como en 0x227A
	ex de,hl			;2284   ; HL pasa a DE, y al reves
	add hl,bc			;2285   ; 992: para sumarlo + BC
	ex de,hl			;2286   ; HL pasa a DE, y al reves
	dec a			;2287
	jr nz,puntos_de_una_pieza_2		;2288   ; no: atras, a 0x227A
	ret			;228a   ; fin de puntos_de_una_pieza
dibujo_de_la_pieza:		; 144 bytes cada una
	push bc			;228b   ; guarda BC: el bucle lo gasta
	ld a,(hl)			;228c   ; lee el byte que toca
	and 07fh		;228d   ; A: solo los bits de 0x7F
	ld l,a			;228f
	ld h,000h		;2290   ; H a cero, para multiplicar solo L
	ld b,004h		;2292   ; 4 vueltas
dibujo_de_la_pieza_1:
	add hl,hl			;2294   ; HL x 2, y ya esta
	djnz dibujo_de_la_pieza_1		;2295   ; repite desde 0x2294, 4 vueltas
	push hl			;2297   ; guarda HL, que saldra en BC
	add hl,hl			;2298   ; HL x 2, y quedan 2
	add hl,hl			;2299   ; HL x 2, y quedan 1
	add hl,hl			;229a   ; HL x 2, y ya esta
	pop bc			;229b   ; BC, con lo que habia en HL
	add hl,bc			;229c   ; HL + BC
	ld bc,046fch		;229d
	add hl,bc			;22a0   ; HL + setenta, de 32 por 32
	pop bc			;22a1   ; BC otra vez, como en 0x228B
	ret			;22a2   ; fin de dibujo_de_la_pieza
pieza_grande:		; Las cuatro que la forman
	ld l,(ix+000h)		;22a3   ; la pieza grande
	ld h,000h		;22a6   ; H a cero, para multiplicar solo L
	add hl,hl			;22a8   ; x 4: la pieza grande
	add hl,hl			;22a9   ; x 4: la pieza grande
	ld bc,07834h		;22aa
	add hl,bc			;22ad   ; HL + ciento cincuenta y dos
	ret			;22ae   ; fin de pieza_grande
que_hay_en_cada_casilla:		; Un byte de marcas por cada pieza: suelo, cuesta, liana, pared, lava o geiser
	ld ix,(01c4bh)		;22af   ; las piezas grandes de la sala
	ld de,02365h		;22b3   ; las marcas de cada casilla
	ld c,002h		;22b6
que_hay_en_cada_casilla_1:
	push de			;22b8   ; guarda DE mientras llama a pieza_grande
	ld b,004h		;22b9   ; 4 vueltas
que_hay_en_cada_casilla_2:
	push bc			;22bb   ; guarda BC mientras llama a pieza_grande
	push de			;22bc   ; guarda DE mientras llama a pieza_grande
	call pieza_grande		;22bd   ; las cuatro que la forman
	ld c,002h		;22c0
que_hay_en_cada_casilla_3:
	ld b,002h		;22c2   ; 2 vueltas
que_hay_en_cada_casilla_4:
	push bc			;22c4   ; guarda BC: hace falta para otra cosa
	push de			;22c5   ; guarda DE: hace falta para otra cosa
	push hl			;22c6   ; guarda HL: hace falta para otra cosa
	ld a,(hl)			;22c7   ; lee el byte que toca
	ld e,000h		;22c8
	cp 024h		;22ca   ; 0x24?
	jr nz,que_hay_en_cada_casilla_5		;22cc   ; no: adelante, a 0x22D0: las que se pisan
	set 7,e		;22ce   ; pone el bit 7 de E
que_hay_en_cada_casilla_5:
	ld bc,0001dh		;22d0
	ld hl,023a5h		;22d3   ; las que se pisan
	cpir		;22d6
	jr nz,que_hay_en_cada_casilla_6		;22d8   ; no: adelante, a 0x22DE
	set 0,e		;22da   ; pone el bit 0 de E
	jr que_hay_en_cada_casilla_8		;22dc   ; adelante, a 0x22F0: las que se trepan
que_hay_en_cada_casilla_6:
	cp 008h		;22de   ; 8?
	jr nz,que_hay_en_cada_casilla_7		;22e0   ; no: adelante, a 0x22E8
	set 1,e		;22e2   ; pone el bit 1 de E
	res 3,e		;22e4   ; quita el bit 3 de E
	jr que_hay_en_cada_casilla_8		;22e6   ; adelante, a 0x22F0: las que se trepan
que_hay_en_cada_casilla_7:
	cp 00ch		;22e8   ; 0x0C?
	jr nz,que_hay_en_cada_casilla_8		;22ea   ; no: adelante, a 0x22F0: las que se trepan
	set 1,e		;22ec   ; pone el bit 1 de E
	set 3,e		;22ee   ; pone el bit 3 de E
que_hay_en_cada_casilla_8:
	res 7,a		;22f0   ; quita el bit 7 de A
	ld hl,023c2h		;22f2   ; las que se trepan
	ld bc,00008h		;22f5
	cpir		;22f8
	jr nz,que_hay_en_cada_casilla_9		;22fa   ; no: adelante, a 0x2300
	set 5,e		;22fc   ; pone el bit 5 de E
	jr que_hay_en_cada_casilla_11		;22fe   ; adelante, a 0x2312
que_hay_en_cada_casilla_9:
	cp 010h		;2300   ; 0x10?
	jr nz,que_hay_en_cada_casilla_10		;2302   ; no: adelante, a 0x2308
	set 4,e		;2304   ; pone el bit 4 de E
	jr que_hay_en_cada_casilla_11		;2306   ; adelante, a 0x2312
que_hay_en_cada_casilla_10:
	cp 021h		;2308   ; 0x21?
	jr c,que_hay_en_cada_casilla_11		;230a   ; si: adelante, a 0x2312
	cp 024h		;230c   ; 0x24?
	jr nc,que_hay_en_cada_casilla_11		;230e   ; no: adelante, a 0x2312
	set 6,e		;2310   ; pone el bit 6 de E
que_hay_en_cada_casilla_11:
	ld a,e			;2312
	pop hl			;2313   ; HL otra vez, como en 0x22C6
	pop de			;2314   ; DE otra vez, como en 0x22C5
	pop bc			;2315   ; BC otra vez, como en 0x22C4
	ld (de),a			;2316   ; lo guarda donde apunta DE
	inc hl			;2317   ; HL al byte siguiente, para la proxima
	inc de			;2318   ; DE al byte siguiente, para la proxima
	djnz que_hay_en_cada_casilla_4		;2319   ; repite desde 0x22C4, 2 vueltas
	push hl			;231b   ; guarda HL: hace falta para otra cosa
	ld hl,00006h		;231c   ; 6: a lo que se suma
	add hl,de			;231f   ; 6: a lo que se suma + DE
	ex de,hl			;2320   ; HL pasa a DE, y al reves
	pop hl			;2321   ; HL otra vez, como en 0x231B
	dec c			;2322
	jr nz,que_hay_en_cada_casilla_3		;2323   ; no: atras, a 0x22C2: 2 vueltas
	pop de			;2325   ; DE otra vez, como en 0x22BC
	inc de			;2326   ; DE al byte siguiente, para la proxima
	inc de			;2327   ; DE al byte siguiente, para la proxima
	inc ix		;2328   ; IX al byte siguiente
	pop bc			;232a   ; BC otra vez, como en 0x22BB
	djnz que_hay_en_cada_casilla_2		;232b   ; repite desde 0x22BB, 4 vueltas: las cuatro que la forman
	pop de			;232d   ; DE otra vez, como en 0x22B8
	ld hl,00010h		;232e   ; 0x0010: a lo que se suma
	add hl,de			;2331   ; 0x0010: a lo que se suma + DE
	ex de,hl			;2332   ; HL pasa a DE, y al reves
	dec c			;2333
	jr nz,que_hay_en_cada_casilla_1		;2334   ; no: atras, a 0x22B8: 4 vueltas
	ld hl,02365h		;2336   ; las marcas de cada casilla
	ld b,018h		;2339   ; 24 vueltas
que_hay_en_cada_casilla_12:
	bit 0,(hl)		;233b   ; bit 0 de las marcas de cada casilla?
	jr z,que_hay_en_cada_casilla_13		;233d   ; no: adelante, a 0x2347
	push hl			;233f   ; guarda HL: hace falta para otra cosa
	ld de,00008h		;2340   ; 8: para sumarlo
	add hl,de			;2343   ; las marcas de cada casilla + 8: para sumarlo
	set 5,(hl)		;2344   ; pone el bit 5 de las marcas de cada casilla
	pop hl			;2346   ; HL otra vez, como en 0x233F
que_hay_en_cada_casilla_13:
	bit 1,(hl)		;2347   ; bit 1 de lo que hay en HL?
	jr z,que_hay_en_cada_casilla_16		;2349   ; no: adelante, a 0x2361
	push hl			;234b   ; guarda HL: hace falta para otra cosa
	bit 3,(hl)		;234c   ; bit 3 de lo que hay en HL?
	jr z,que_hay_en_cada_casilla_14		;234e   ; no: adelante, a 0x2359
	dec hl			;2350   ; HL, al byte de antes
	set 2,(hl)		;2351   ; pone el bit 2 de lo que hay en HL
	set 3,(hl)		;2353   ; pone el bit 3 de lo que hay en HL
	res 5,(hl)		;2355   ; quita el bit 5 de lo que hay en HL
	jr que_hay_en_cada_casilla_15		;2357   ; adelante, a 0x2360
que_hay_en_cada_casilla_14:
	inc hl			;2359   ; HL al byte siguiente, para la proxima
	set 2,(hl)		;235a   ; pone el bit 2 de lo que hay en HL
	res 3,(hl)		;235c   ; quita el bit 3 de lo que hay en HL
	res 5,(hl)		;235e   ; quita el bit 5 de lo que hay en HL
que_hay_en_cada_casilla_15:
	pop hl			;2360   ; HL otra vez, como en 0x234B
que_hay_en_cada_casilla_16:
	inc hl			;2361   ; HL al byte siguiente, para la proxima
	djnz que_hay_en_cada_casilla_12		;2362   ; repite desde 0x233B, 24 vueltas
	ret			;2364   ; fin de que_hay_en_cada_casilla

; ----------------------------------------------------------------------
; DATOS marcas_de_la_sala: Una por casilla: suelo, cuesta, liana, pared, lava
;   o geiser
;   0x2365..0x23a5  (64 bytes)
DATA_marcas_de_la_sala:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2365  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2375  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2385  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2395  ................

; ----------------------------------------------------------------------
; DATOS piezas_de_suelo: Las que se pisan
;   0x23a5..0x23c2  (29 bytes)
DATA_piezas_de_suelo:
	defb 001h,003h,004h,005h,006h,009h,00ah,01dh,01eh,01fh,020h,024h,027h,02ch,02dh,037h	; 23a5  .......... $',-7
	defb 038h,039h,03ah,03bh,03ch,03dh,03fh,042h,043h,044h,045h,0abh,094h	; 23b5  89:;<=?BCDE..

; ----------------------------------------------------------------------
; DATOS piezas_de_liana: Las que se trepan
;   0x23c2..0x23d4  (18 bytes)
DATA_piezas_de_liana:
	defb 01ah,01bh,028h,029h,02ch,02dh,02eh,02fh,078h,085h,0feh,0a0h,0d8h,03eh,0a0h,090h	; 23c2  ..(),-./x....>..
	defb 06fh,0c9h	; 23d2

; ======================================================================
; CODIGO 0x23d4..0x26c4  (752 bytes)
; ======================================================================


pinta_la_figura:		; Con su trozo de colores
	push bc			;23d4   ; guarda BC mientras llama a pinta_los_colores_de_la_figura
	ld a,b			;23d5
	and 007h		;23d6   ; A: solo los bits de 7
	jr z,pinta_la_figura_1		;23d8   ; si: adelante, a 0x23DE: sin tocar los del fondo que no toca
	ld a,b			;23da
	add a,008h		;23db   ; A + 8
	ld b,a			;23dd
pinta_la_figura_1:
	call pinta_los_colores_de_la_figura		;23de   ; sin tocar los del fondo que no toca
	pop bc			;23e1   ; BC otra vez: mira el bit 0: sus marcas
	bit 0,(ix+009h)		;23e2   ; mira el bit 0: sus marcas
	push hl			;23e6   ; guarda HL mientras llama a gira_la_figura
	call nz,gira_la_figura		;23e7   ; con la tabla de bytes girados
	pop hl			;23ea   ; HL otra vez, como en 0x23E6
pinta_con_mascara:		; Corrida lo que haga falta
	ld a,l			;23eb
	add a,b			;23ec
	sub 080h		;23ed   ; A - 0x80
	jr c,pinta_con_mascara_1		;23ef   ; si: adelante, a 0x23F5: para reponerlos
	sub l			;23f1
	neg		;23f2   ; A, con el signo cambiado
	ld l,a			;23f4
pinta_con_mascara_1:
	call guarda_los_puntos_de_detras		;23f5   ; para reponerlos
	ld (01fdch),bc		;23f8   ; guarda el sitio de la figura
	push hl			;23fc   ; guarda HL, que saldra en BC
	push de			;23fd   ; guarda DE mientras llama a linea_del_bufer_en_puntos
	call linea_del_bufer_en_puntos		;23fe   ; igual, con la columna en puntos
	pop de			;2401   ; DE otra vez: para los bordes
	call prepara_la_mascara		;2402   ; para los bordes
	ld a,(01fdch)		;2405   ; el sitio de la figura
	pop bc			;2408   ; BC, con lo que habia en HL
	and 007h		;2409   ; el sitio de la figura: solo los bits de 7
	sub 008h		;240b   ; el sitio de la figura - 8
	cpl			;240d
	add a,a			;240e   ; el sitio de la figura + el sitio de la figura
	add a,a			;240f   ; el sitio de la figura + el sitio de la + el sitio de la figura + el sitio de la
	ld (pinta_con_mascara_4+1),a		;2410   ; guarda cuanto se corre la mascara, dentro del jr
	ld (pinta_con_mascara_7+1),a		;2413   ; guarda cuanto se corre el dibujo, dentro del jr
	push bc			;2416   ; guarda BC: hace falta para otra cosa
	exx			;2417   ; cambia al otro juego de registros
	pop bc			;2418   ; BC otra vez: la mascara del borde
pinta_con_mascara_2:
	push bc			;2419   ; guarda BC: hace falta para otra cosa (la mascara del borde)
	ld e,b			;241a
	exx			;241b   ; vuelve a los de antes: la mascara del borde
	ld a,(01c3ch)		;241c   ; la mascara del borde
	ld b,a			;241f   ; la mascara del borde, a B
	ld c,000h		;2420
	push hl			;2422   ; guarda HL: hace falta para otra cosa
	push hl			;2423   ; guarda HL: hace falta para otra cosa
pinta_con_mascara_3:
	ld a,(de)			;2424   ; lee el byte que toca
pinta_con_mascara_4:
	jr pinta_con_mascara_4		;2425   ; adelante, a 0x2425
pinta_con_mascara_5:
	srl a		;2427   ; A: entre 2
	rr c		;2429   ; C: a la derecha, con el acarreo
	srl a		;242b   ; A: entre 2
	rr c		;242d   ; C: a la derecha, con el acarreo
	srl a		;242f   ; A: entre 2
	rr c		;2431   ; C: a la derecha, con el acarreo
	srl a		;2433   ; A: entre 2
	rr c		;2435   ; C: a la derecha, con el acarreo
	srl a		;2437   ; A: entre 2
	rr c		;2439   ; C: a la derecha, con el acarreo
	srl a		;243b   ; A: entre 2
	rr c		;243d   ; C: a la derecha, con el acarreo
	srl a		;243f   ; A: entre 2
	rr c		;2441   ; C: a la derecha, con el acarreo
	or b			;2443
	and (hl)			;2444
	ld (hl),a			;2445   ; lo guarda donde apunta HL
	inc hl			;2446   ; HL al byte siguiente, para la proxima
	ld b,c			;2447
	ld c,000h		;2448
	inc de			;244a   ; DE al byte siguiente, para la proxima
	exx			;244b   ; cambia al otro juego de registros: la mascara del borde, del reves
	dec b			;244c
	exx			;244d   ; vuelve a los de antes: la mascara del borde, del reves
	jr nz,pinta_con_mascara_3		;244e   ; no: atras, a 0x2424
	ld a,(01c3dh)		;2450   ; la mascara del borde, del reves
	or b			;2453   ; la mascara del borde, del reves, junto con B
	and (hl)			;2454   ; la mascara del borde, del reves, solo lo comun con .
	ld (hl),a			;2455   ; lo guarda donde apunta HL: la mascara del borde, del reves
	pop hl			;2456   ; HL otra vez, como en 0x2423
	exx			;2457   ; cambia al otro juego de registros
	ld b,e			;2458
	exx			;2459   ; vuelve a los de antes
	ld bc,00000h		;245a
pinta_con_mascara_6:
	ld a,(de)			;245d   ; lee el byte que toca
pinta_con_mascara_7:
	jr pinta_con_mascara_7		;245e   ; adelante, a 0x245E
pinta_con_mascara_8:
	srl a		;2460   ; A: entre 2
	rr c		;2462   ; C: a la derecha, con el acarreo
	srl a		;2464   ; A: entre 2
	rr c		;2466   ; C: a la derecha, con el acarreo
	srl a		;2468   ; A: entre 2
	rr c		;246a   ; C: a la derecha, con el acarreo
	srl a		;246c   ; A: entre 2
	rr c		;246e   ; C: a la derecha, con el acarreo
	srl a		;2470   ; A: entre 2
	rr c		;2472   ; C: a la derecha, con el acarreo
	srl a		;2474   ; A: entre 2
	rr c		;2476   ; C: a la derecha, con el acarreo
	srl a		;2478   ; A: entre 2
	rr c		;247a   ; C: a la derecha, con el acarreo
	or b			;247c
	or (hl)			;247d
	ld (hl),a			;247e   ; lo guarda donde apunta HL
	inc hl			;247f   ; HL al byte siguiente, para la proxima
	ld b,c			;2480
	ld c,000h		;2481
	inc de			;2483   ; DE al byte siguiente, para la proxima
	exx			;2484   ; cambia al otro juego de registros
	dec b			;2485
	exx			;2486   ; vuelve a los de antes
	jr nz,pinta_con_mascara_6		;2487   ; no: atras, a 0x245D
	ld a,b			;2489
	or (hl)			;248a
	ld (hl),a			;248b   ; lo guarda donde apunta HL
	ld bc,00020h		;248c   ; 32: para sumarlo
	pop hl			;248f   ; HL otra vez, como en 0x2422
	add hl,bc			;2490   ; HL + 32: para sumarlo
	exx			;2491   ; cambia al otro juego de registros
	pop bc			;2492   ; BC otra vez, como en 0x2419
	dec c			;2493
	jr nz,pinta_con_mascara_2		;2494   ; no: atras, a 0x2419: la mascara del borde
	exx			;2496   ; vuelve a los de antes
	ret			;2497   ; fin de pinta_con_mascara
pinta_la_que_trepa:		; Igual, con la mitad de colores
	push bc			;2498   ; guarda BC mientras llama a pinta_los_colores_de_la_figura
	ld a,b			;2499
	and 007h		;249a   ; A: solo los bits de 7
	jr z,pinta_la_que_trepa_1		;249c   ; si: adelante, a 0x24A2: sin tocar los del fondo que no toca
	ld a,b			;249e
	add a,008h		;249f   ; A + 8
	ld b,a			;24a1
pinta_la_que_trepa_1:
	call pinta_los_colores_de_la_figura		;24a2   ; sin tocar los del fondo que no toca
	pop bc			;24a5   ; BC otra vez: mira el bit 0: sus marcas
	push hl			;24a6   ; guarda HL mientras llama a gira_la_figura
	srl l		;24a7   ; entre 2: sin tocar los del fondo que no toca
	bit 0,(ix+009h)		;24a9   ; mira el bit 0: sus marcas
	call nz,gira_la_figura		;24ad   ; con la tabla de bytes girados
	pop hl			;24b0   ; HL otra vez, como en 0x24A6
pinta_los_puntos_con_mascara:		; -
	ld a,l			;24b1
	add a,b			;24b2
	sub 080h		;24b3   ; A - 0x80
	jr c,pinta_los_puntos_con_mascara_1		;24b5   ; si: adelante, a 0x24BB: para reponerlos
	sub l			;24b7
	neg		;24b8   ; A, con el signo cambiado
	ld l,a			;24ba
pinta_los_puntos_con_mascara_1:
	call guarda_los_puntos_de_detras		;24bb   ; para reponerlos
	ld (01fdch),bc		;24be   ; guarda el sitio de la figura
	push hl			;24c2   ; guarda HL, que saldra en BC
	push de			;24c3   ; guarda DE mientras llama a linea_del_bufer_en_puntos
	call linea_del_bufer_en_puntos		;24c4   ; igual, con la columna en puntos
	pop de			;24c7   ; DE otra vez: para los bordes
	call prepara_la_mascara		;24c8   ; para los bordes
	ld a,(01fdch)		;24cb   ; el sitio de la figura
	pop bc			;24ce   ; BC, con lo que habia en HL
	and 007h		;24cf   ; el sitio de la figura: solo los bits de 7
	sub 008h		;24d1   ; el sitio de la figura - 8
	cpl			;24d3
	add a,a			;24d4   ; el sitio de la figura + el sitio de la figura
	add a,a			;24d5   ; el sitio de la figura + el sitio de la + el sitio de la figura + el sitio de la
	ld (pinta_los_puntos_con_mascara_4+1),a		;24d6   ; guarda cuanto se corre la figura, dentro del jr
	push bc			;24d9   ; guarda BC: hace falta para otra cosa (la mascara del borde)
	exx			;24da   ; cambia al otro juego de registros: la mascara del borde
	pop bc			;24db   ; BC otra vez: la mascara del borde
pinta_los_puntos_con_mascara_2:
	push bc			;24dc   ; guarda BC: hace falta para otra cosa (la mascara del borde)
	exx			;24dd   ; vuelve a los de antes: la mascara del borde
	ld a,(01c3ch)		;24de   ; la mascara del borde
	ld b,a			;24e1   ; la mascara del borde, a B
	ld c,000h		;24e2
	push hl			;24e4   ; guarda HL: hace falta para otra cosa
pinta_los_puntos_con_mascara_3:
	ld a,(de)			;24e5   ; lee el byte que toca
pinta_los_puntos_con_mascara_4:
	jr pinta_los_puntos_con_mascara_4		;24e6   ; adelante, a 0x24E6
pinta_los_puntos_con_mascara_5:
	srl a		;24e8   ; A: entre 2
	rr c		;24ea   ; C: a la derecha, con el acarreo
	srl a		;24ec   ; A: entre 2
	rr c		;24ee   ; C: a la derecha, con el acarreo
	srl a		;24f0   ; A: entre 2
	rr c		;24f2   ; C: a la derecha, con el acarreo
	srl a		;24f4   ; A: entre 2
	rr c		;24f6   ; C: a la derecha, con el acarreo
	srl a		;24f8   ; A: entre 2
	rr c		;24fa   ; C: a la derecha, con el acarreo
	srl a		;24fc   ; A: entre 2
	rr c		;24fe   ; C: a la derecha, con el acarreo
	srl a		;2500   ; A: entre 2
	rr c		;2502   ; C: a la derecha, con el acarreo
	or b			;2504
	and (hl)			;2505
	ld (hl),a			;2506   ; lo guarda donde apunta HL
	inc hl			;2507   ; HL al byte siguiente, para la proxima
	ld b,c			;2508
	ld c,000h		;2509
	inc de			;250b   ; DE al byte siguiente, para la proxima
	exx			;250c   ; cambia al otro juego de registros: la mascara del borde, del reves
	dec b			;250d
	exx			;250e   ; vuelve a los de antes: la mascara del borde, del reves
	jr nz,pinta_los_puntos_con_mascara_3		;250f   ; no: atras, a 0x24E5
	ld a,(01c3dh)		;2511   ; la mascara del borde, del reves
	or b			;2514   ; la mascara del borde, del reves, junto con B
	and (hl)			;2515   ; la mascara del borde, del reves, solo lo comun con .
	ld (hl),a			;2516   ; lo guarda donde apunta HL: la mascara del borde, del reves
	ld bc,00020h		;2517   ; 32: para sumarlo
	pop hl			;251a   ; HL otra vez, como en 0x24E4
	add hl,bc			;251b   ; HL + 32: para sumarlo
	exx			;251c   ; cambia al otro juego de registros
	pop bc			;251d   ; BC otra vez, como en 0x24DC
	dec c			;251e
	jr nz,pinta_los_puntos_con_mascara_2		;251f   ; no: atras, a 0x24DC: la mascara del borde
	exx			;2521   ; vuelve a los de antes
	ret			;2522   ; fin de pinta_los_puntos_con_mascara
pinta_los_colores_de_la_figura:		; Sin tocar los del fondo que no toca
	ld a,b			;2523
	cp 080h		;2524   ; 0x80?
	ret nc			;2526   ; sale de pinta_los_colores_de_la_figura si es mayor o igual
	push de			;2527   ; guarda DE mientras llama a guarda_los_colores_de_detras y color_de_una_casilla
	push bc			;2528   ; guarda BC mientras llama a guarda_los_colores_de_detras y color_de_una_casilla
	push hl			;2529   ; guarda HL mientras llama a guarda_los_colores_de_detras y color_de_una_casilla
	srl l		;252a   ; L: entre 2
	srl b		;252c   ; B: entre 2
	srl c		;252e   ; C: entre 2
	srl l		;2530   ; L: entre 2
	srl b		;2532   ; B: entre 2
	srl c		;2534   ; C: entre 2
	srl l		;2536   ; L: entre 2
	srl b		;2538   ; B: entre 2
	srl c		;253a   ; C: entre 2
	ld a,l			;253c
	add a,b			;253d
	sub 010h		;253e   ; A - 0x10
	jr c,pinta_los_colores_de_la_figura_1		;2540   ; si: adelante, a 0x2546: para reponerlos
	sub l			;2542
	neg		;2543   ; A, con el signo cambiado
	ld l,a			;2545
pinta_los_colores_de_la_figura_1:
	call guarda_los_colores_de_detras		;2546   ; para reponerlos
	ld a,(ix+008h)		;2549   ; su dibujo
	sla a		;254c   ; su dibujo: x 2
	sla a		;254e   ; su dibujo: x 2
	bit 0,(ix+009h)		;2550   ; mira el bit 0: sus marcas
	jr nz,pinta_los_colores_de_la_figura_2		;2554   ; no: adelante, a 0x2558: las posturas que tocan
	add a,002h		;2556   ; su dibujo + 2
pinta_los_colores_de_la_figura_2:
	ld e,a			;2558   ; su dibujo, a E
	ld d,000h		;2559   ; D a cero: solo cuenta E
	push hl			;255b   ; guarda HL, que saldra en BC
	ld hl,(01fd9h)		;255c   ; las posturas que tocan
	add hl,de			;255f   ; las posturas que tocan + DE
	ld e,(hl)			;2560   ; E, byte bajo de las posturas que tocan
	inc hl			;2561   ; HL al byte siguiente de las posturas que tocan
	ld d,(hl)			;2562   ; D, byte alto de las posturas que tocan
	push de			;2563   ; guarda DE mientras llama a color_de_una_casilla
	call color_de_una_casilla		;2564   ; HL, su byte en el bufer de colores
	pop de			;2567   ; DE otra vez: si hay luz
	pop bc			;2568   ; BC, con lo que habia en HL
	inc b			;2569
	ld a,(01fdbh)		;256a   ; si hay luz
	and a			;256d   ; es cero? (si hay luz)
	jr nz,pinta_los_colores_de_la_figura_3		;256e   ; no: adelante, a 0x2578
	push hl			;2570   ; guarda HL: hace falta para otra cosa
	ld hl,0483eh		;2571
	ld (l257fh),hl		;2574   ; lo escribe dentro de la instruccion de 0x257F
	pop hl			;2577   ; HL otra vez, como en 0x2570
pinta_los_colores_de_la_figura_3:
	push bc			;2578   ; guarda BC: el bucle lo gasta
	push hl			;2579   ; guarda HL: el bucle lo gasta
pinta_los_colores_de_la_figura_4:
	ld a,(de)			;257a   ; lee el byte que toca
	bit 7,a		;257b   ; bit 7 de A?
	jr nz,pinta_los_colores_de_la_figura_5		;257d   ; si: adelante, a 0x2582
L_257F:
	nop			;257f
	nop			;2580
	ld (hl),a			;2581   ; lo guarda donde apunta HL
pinta_los_colores_de_la_figura_5:
	inc hl			;2582   ; HL al byte siguiente, para la proxima
	inc de			;2583   ; DE al byte siguiente, para la proxima
	djnz pinta_los_colores_de_la_figura_4		;2584   ; repite desde 0x257A, B vueltas
	pop hl			;2586   ; HL otra vez, como en 0x2579
	ld bc,00020h		;2587   ; 32: para sumarlo
	add hl,bc			;258a   ; HL + 32: para sumarlo
	pop bc			;258b   ; BC otra vez, como en 0x2578
	dec c			;258c
	jr nz,pinta_los_colores_de_la_figura_3		;258d   ; no: atras, a 0x2578
	ld hl,00000h		;258f
	ld (l257fh),hl		;2592   ; lo escribe dentro de la instruccion de 0x257F
	pop hl			;2595   ; HL otra vez, como en 0x2529
	pop bc			;2596   ; BC otra vez, como en 0x2528
	pop de			;2597   ; DE otra vez, como en 0x2527
	ret			;2598   ; fin de pinta_los_colores_de_la_figura
prepara_la_mascara:		; Para los bordes
	push bc			;2599   ; guarda BC: el bucle lo gasta
	ld a,(01fdch)		;259a   ; el sitio de la figura
	cpl			;259d
	and 007h		;259e   ; el sitio de la figura: solo los bits de 7
	ld c,0feh		;25a0
	ld b,a			;25a2   ; el sitio de la figura, a B
	and a			;25a3   ; mira si A es cero
	jr z,prepara_la_mascara_2		;25a4   ; si: adelante, a 0x25AA: la mascara del borde
prepara_la_mascara_1:
	sla c		;25a6   ; C: x 2
	djnz prepara_la_mascara_1		;25a8   ; repite desde 0x25A6, B vueltas: la mascara del borde
prepara_la_mascara_2:
	ld a,c			;25aa
	ld (01c3ch),a		;25ab   ; guarda la mascara del borde
	cpl			;25ae
	ld (01c3dh),a		;25af   ; guarda la mascara del borde, del reves
	pop bc			;25b2   ; BC otra vez, como en 0x2599
	ret			;25b3   ; fin de prepara_la_mascara
guarda_los_puntos_de_detras:		; Para reponerlos
	push ix		;25b4   ; guarda IX mientras llama a linea_del_bufer_en_puntos
	push bc			;25b6   ; guarda BC mientras llama a linea_del_bufer_en_puntos
	push de			;25b7   ; guarda DE mientras llama a linea_del_bufer_en_puntos
	push hl			;25b8   ; guarda HL mientras llama a linea_del_bufer_en_puntos
	inc h			;25b9
	ex de,hl			;25ba   ; HL pasa a DE, y al reves
	push de			;25bb   ; guarda DE mientras llama a linea_del_bufer_en_puntos
	call linea_del_bufer_en_puntos		;25bc   ; igual, con la columna en puntos
	pop de			;25bf   ; DE otra vez: por donde van las fichas de lo guardado
guarda_los_puntos_de_detras_1:
	ld c,e			;25c0
	ld b,d			;25c1
	ld ix,(01c47h)		;25c2   ; por donde van las fichas de lo guardado
	ld de,(01c49h)		;25c6   ; por donde va lo guardado
	ld (ix+000h),e		;25ca   ; guarda el sitio de lo guardado
	ld (ix+001h),d		;25cd   ; guarda el sitio, byte alto
	ld (ix+002h),c		;25d0   ; guarda su ancho
	ld (ix+003h),b		;25d3   ; guarda su alto
	ld (ix+004h),l		;25d6   ; guarda donde se guardo
	ld (ix+005h),h		;25d9   ; guarda donde se guardo, byte alto
guarda_los_puntos_de_detras_2:
	push bc			;25dc   ; guarda BC: el bucle lo gasta
	push hl			;25dd   ; guarda HL: el bucle lo gasta
guarda_los_puntos_de_detras_3:
	ld a,(hl)			;25de   ; lee el byte que toca
	ld (de),a			;25df   ; lo guarda en por donde va lo guardado
	inc hl			;25e0   ; HL al byte siguiente, para la proxima
	inc de			;25e1   ; DE al byte siguiente de por donde va lo guardado
	djnz guarda_los_puntos_de_detras_3		;25e2   ; repite desde 0x25DE, B vueltas
	pop hl			;25e4   ; HL otra vez, como en 0x25DD
	ld bc,00020h		;25e5   ; 32: para sumarlo
	add hl,bc			;25e8   ; HL + 32: para sumarlo
	pop bc			;25e9   ; BC otra vez: por donde va lo guardado
	dec c			;25ea
	jr nz,guarda_los_puntos_de_detras_2		;25eb   ; no: atras, a 0x25DC
	ld (01c49h),de		;25ed   ; guarda por donde va lo guardado
	ld bc,00006h		;25f1   ; 6: para sumarlo
	add ix,bc		;25f4   ; IX, 6 mas: a lo que sigue
	ld (01c47h),ix		;25f6   ; guarda por donde van las fichas de lo guardado
	ld a,(01b39h)		;25fa   ; cuantas figuras hay guardadas
	inc a			;25fd   ; cuantas figuras hay guardadas + 1
	ld (01b39h),a		;25fe   ; guarda cuantas figuras hay guardadas
	pop hl			;2601   ; HL otra vez, como en 0x25B8
	pop de			;2602   ; DE otra vez, como en 0x25B7
	pop bc			;2603   ; BC otra vez, como en 0x25B6
	pop ix		;2604   ; IX otra vez, como en 0x25B4
	ret			;2606   ; fin de guarda_los_puntos_de_detras
guarda_los_colores_de_detras:		; Para reponerlos
	push ix		;2607   ; guarda IX: se saca mas adelante, en otra parte
	push bc			;2609   ; guarda BC: se saca mas adelante, en otra parte
	push de			;260a   ; guarda DE: se saca mas adelante, en otra parte
	push hl			;260b   ; guarda HL: se saca mas adelante, en otra parte
	inc h			;260c
	ex de,hl			;260d   ; HL pasa a DE, y al reves
	push de			;260e   ; guarda DE mientras llama a color_de_una_casilla
	call color_de_una_casilla		;260f   ; HL, su byte en el bufer de colores
	pop de			;2612   ; DE otra vez, como en 0x260E
	jp guarda_los_puntos_de_detras_1		;2613   ; atras, a 0x25C0: por donde van las fichas de lo guardado
repon_lo_de_detras:		; Todo lo guardado, del ultimo al primero
	ld ix,(01c47h)		;2616   ; por donde van las fichas de lo guardado
	ld a,(01b39h)		;261a   ; cuantas figuras hay guardadas
	and a			;261d   ; es cero? (cuantas figuras hay guardadas)
	ret z			;261e   ; sale de repon_lo_de_detras si es cero: cuantas figuras hay guardadas
	ld b,a			;261f
repon_lo_de_detras_1:
	push bc			;2620   ; guarda BC: el bucle lo gasta
	ld h,(ix-001h)		;2621   ; donde se guardo, byte alto
	ld l,(ix-002h)		;2624   ; donde se guardo
	ld b,(ix-003h)		;2627   ; su alto
	ld c,(ix-004h)		;262a   ; su ancho
	ld d,(ix-005h)		;262d   ; el sitio, byte alto
	ld e,(ix-006h)		;2630   ; el sitio de lo guardado
repon_lo_de_detras_2:
	push bc			;2633   ; guarda BC: el bucle lo gasta
	push hl			;2634   ; guarda HL: el bucle lo gasta
repon_lo_de_detras_3:
	ld a,(de)			;2635   ; lee el byte que toca
	ld (hl),a			;2636   ; lo guarda donde apunta HL
	inc hl			;2637   ; HL al byte siguiente, para la proxima
	inc de			;2638   ; DE al byte siguiente, para la proxima
	djnz repon_lo_de_detras_3		;2639   ; repite desde 0x2635, B vueltas
	pop hl			;263b   ; HL otra vez, como en 0x2634
	ld bc,00020h		;263c   ; 32: para sumarlo
	add hl,bc			;263f   ; HL + 32: para sumarlo
	pop bc			;2640   ; BC otra vez, como en 0x2633
	dec c			;2641
	jr nz,repon_lo_de_detras_2		;2642   ; no: atras, a 0x2633
	ld bc,0fffah		;2644   ; 6 menos, al sumarlo
	add ix,bc		;2647   ; IX, 6 menos: a lo que sigue
	pop bc			;2649   ; BC otra vez: las fichas de lo guardado
	djnz repon_lo_de_detras_1		;264a   ; repite desde 0x2620, B vueltas: donde se guardo, byte alto
nada_guardado:		; -
	ld hl,0a084h		;264c   ; las fichas de lo guardado
	ld (01c47h),hl		;264f   ; guarda por donde van las fichas de lo guardado
	ld hl,0a0e8h		;2652   ; lo guardado
	ld (01c49h),hl		;2655   ; guarda por donde va lo guardado
	xor a			;2658   ; A a cero, para cuantas figuras hay guardadas
	ld (01b39h),a		;2659   ; guarda cuantas figuras hay guardadas
	ret			;265c   ; fin de nada_guardado
mueve_a_los_tres:		; -
	call mueve_a_lidenbrock		;265d   ; -
	call mueve_a_axel		;2660   ; -
	jp mueve_a_grauben		;2663   ; -
parpadea_en_el_mapa:		; El punto de esta sala, en el pergamino de abajo
	ld a,(01fd2h)		;2666   ; el que mandas
	and 00fh		;2669   ; el que mandas: solo los bits de 0x0F
	ret z			;266b   ; sale de parpadea_en_el_mapa si es cero: el que mandas
	ld ix,01de6h		;266c   ; los tres exploradores
	bit 0,a		;2670   ; bit 0 del que mandas?
	jr nz,parpadea_en_el_mapa_1		;2672   ; si: adelante, a 0x2680: la columna de la sala
	ld ix,01df3h		;2674   ; la ficha de Axel
	bit 1,a		;2678   ; bit 1 del que mandas?
	jr nz,parpadea_en_el_mapa_1		;267a   ; si: adelante, a 0x2680: la columna de la sala
	ld ix,01e00h		;267c   ; la ficha de Grauben
parpadea_en_el_mapa_1:
	ld a,(01fe0h)		;2680   ; la columna de la sala
	cp (ix+002h)		;2683   ; la columna de su sala
	jr nz,$+63		;2686   ; no: deja su punto en el mapa y la monta
	ld a,(01fe1h)		;2688   ; la fila de la sala
	cp (ix+003h)		;268b   ; la fila de su sala
	jr nz,$+55		;268e   ; no: deja su punto en el mapa y la monta
	ld a,(026c4h)		;2690   ; la cuenta del parpadeo
	inc a			;2693   ; la cuenta del parpadeo + 1
	and 003h		;2694   ; la cuenta del parpadeo: solo los bits de 3
	ld (026c4h),a		;2696   ; guarda la cuenta del parpadeo
	ret nz			;2699   ; sale de parpadea_en_el_mapa si no es cero: la cuenta del parpadeo
	ld a,(01fe0h)		;269a   ; la columna de la sala
	add a,010h		;269d   ; la columna de la sala + 0x10
	ld c,a			;269f   ; la columna de la sala, a C
	ld a,(01fe1h)		;26a0   ; la fila de la sala
	add a,098h		;26a3   ; la fila de la sala + 0x98
	ld b,a			;26a5   ; la fila de la sala, a B
	call punto_del_mapa		;26a6   ; HL y E, su byte y su bit
	di			;26a9   ; sin interrupciones mientras: al VDP
	ld a,l			;26aa
	out (099h),a		;26ab   ; al VDP
	ld a,h			;26ad
	out (099h),a		;26ae   ; al VDP
	nop			;26b0
	nop			;26b1
	nop			;26b2
	nop			;26b3
	nop			;26b4
	nop			;26b5
	nop			;26b6
	nop			;26b7
	in a,(098h)		;26b8   ; a la VRAM
	xor e			;26ba
	ld e,a			;26bb
	call apunta_para_escribir		;26bc   ; HL, la direccion de la VRAM
	ld a,e			;26bf
	out (098h),a		;26c0   ; a la VRAM
	ei			;26c2   ; vuelven las interrupciones, y con ellas la musica
	ret			;26c3   ; fin de parpadea_en_el_mapa

; ----------------------------------------------------------------------
; DATOS cuenta_del_parpadeo: -
;   0x26c4..0x26c5  (1 bytes)
DATA_cuenta_del_parpadeo:
	defb 000h	; 26c4

; ======================================================================
; CODIGO 0x26c5..0x272c  (103 bytes)
; ======================================================================


entra_en_otra_sala:		; Deja su punto en el mapa y la monta
	ld a,(01fe0h)		;26c5   ; la columna de la sala
	add a,010h		;26c8   ; la columna de la sala + 0x10
	ld c,a			;26ca   ; la columna de la sala, a C
	ld a,(01fe1h)		;26cb   ; la fila de la sala
	add a,098h		;26ce   ; la fila de la sala + 0x98
	ld b,a			;26d0   ; la fila de la sala, a B
	call punto_del_mapa		;26d1   ; HL y E, su byte y su bit
	di			;26d4   ; sin interrupciones mientras: al VDP
	ld a,l			;26d5
	out (099h),a		;26d6   ; al VDP
	ld a,h			;26d8
	out (099h),a		;26d9   ; al VDP
	nop			;26db
	nop			;26dc
	nop			;26dd
	nop			;26de
	nop			;26df
	nop			;26e0
	nop			;26e1
	nop			;26e2
	in a,(098h)		;26e3   ; a la VRAM
	or e			;26e5
	ld e,a			;26e6
	call apunta_para_escribir		;26e7   ; HL, la direccion de la VRAM
	ld a,e			;26ea
	out (098h),a		;26eb   ; a la VRAM
	ei			;26ed   ; vuelven las interrupciones, y con ellas la musica
	ld c,(ix+002h)		;26ee   ; la columna de su sala
	ld b,(ix+003h)		;26f1   ; la fila de su sala
	ld (01fe0h),bc		;26f4   ; guarda la columna de la sala
	call figuras_de_la_sala		;26f8   ; HL, las ocho piezas grandes de la sala B, C
	ld (01c4bh),hl		;26fb   ; guarda las piezas grandes de la sala
	call monta_la_sala		;26fe   ; dos filas de cuatro piezas grandes, y lo que haya en ella
	ld a,0ffh		;2701   ; 0xFF, para si hay que repintar la sala
	ld (01250h),a		;2703   ; guarda si hay que repintar la sala
	ld a,020h		;2706   ; 0x20, para si hay luz
	ld (01fdbh),a		;2708   ; guarda si hay luz
	call busca_los_geiseres		;270b   ; en las marcas de la sala
	call busca_la_lava		;270e   ; en las marcas de la sala
	call busca_a_la_arana		;2711   ; en la lista de seis salas
	call sin_balas		;2714   ; -
	ret			;2717   ; fin de entra_en_otra_sala
punto_del_mapa:		; HL y E, su byte y su bit
	push bc			;2718   ; guarda BC mientras llama a punto_a_vram
	call punto_a_vram		;2719   ; de B y C a HL
	pop bc			;271c   ; BC otra vez, como en 0x2718
	ld a,c			;271d
	and 007h		;271e   ; A: solo los bits de 7
	push hl			;2720   ; guarda HL: hace falta para otra cosa (de izquierda a derecha)
	ld e,a			;2721
	ld d,000h		;2722   ; D a cero: solo cuenta E
	ld hl,0272ch		;2724   ; de izquierda a derecha
	add hl,de			;2727   ; de izquierda a derecha + DE
	ld a,(hl)			;2728   ; lee de izquierda a derecha
	ld e,a			;2729   ; de izquierda a derecha, a E
	pop hl			;272a   ; HL otra vez, como en 0x2720
	ret			;272b   ; fin de punto_del_mapa

; ----------------------------------------------------------------------
; DATOS bits: De izquierda a derecha
;   0x272c..0x2734  (8 bytes)
DATA_bits:
	defb 080h,040h,020h,010h,008h,004h,002h,001h	; 272c  .@ .....

; ======================================================================
; CODIGO 0x2734..0x27db  (167 bytes)
; ======================================================================


elige_explorador:		; Teclas 1, 2 y 3, si no ha muerto
	ld ix,013bfh		;2734   ; fila y bit del 0, el 3, el 2 y el 1
	ld b,004h		;2738   ; 4 vueltas
	call una_del_mando		;273a   ; bit a bit
	ld a,e			;273d
	and a			;273e   ; mira si A es cero
	ret z			;273f   ; sale de elige_explorador si es cero
	bit 0,a		;2740   ; bit 0 de A?
	jr nz,elige_explorador_2		;2742   ; si: adelante, a 0x276B: los tres exploradores
	bit 1,a		;2744   ; bit 1 de A?
	jr nz,elige_explorador_1		;2746   ; si: adelante, a 0x275B: la ficha de Axel
	bit 2,a		;2748   ; bit 2 de A?
	ret z			;274a   ; sale de elige_explorador si es cero
	ld ix,01e00h		;274b   ; la ficha de Grauben
	ld a,(ix+002h)		;274f   ; la columna de su sala
	cp 0ffh		;2752   ; es 0xFF? (la columna de su sala)
	ret z			;2754   ; sale de elige_explorador si es igual (la columna de su sala)
	ld a,004h		;2755   ; 4, para el que mandas
	ld (01fd2h),a		;2757   ; guarda el que mandas
	ret			;275a   ; fin de elige_explorador
elige_explorador_1:
	ld ix,01df3h		;275b   ; la ficha de Axel
	ld a,(ix+002h)		;275f   ; la columna de su sala
	cp 0ffh		;2762   ; es 0xFF? (la columna de su sala)
	ret z			;2764   ; sale de elige_explorador si es igual (la columna de su sala)
	ld a,002h		;2765   ; 2, para el que mandas
	ld (01fd2h),a		;2767   ; guarda el que mandas
	ret			;276a   ; fin de elige_explorador
elige_explorador_2:
	ld ix,01de6h		;276b   ; los tres exploradores
	ld a,(ix+002h)		;276f   ; la columna de su sala
	cp 0ffh		;2772   ; es 0xFF? (la columna de su sala)
	ret z			;2774   ; sale de elige_explorador si es igual (la columna de su sala)
	ld a,001h		;2775   ; 1, para el que mandas
	ld (01fd2h),a		;2777   ; guarda el que mandas
	ret			;277a   ; fin de elige_explorador
gira_la_figura:		; Con la tabla de bytes girados
	push bc			;277b   ; guarda BC: el bucle lo gasta
	push hl			;277c   ; guarda HL, que saldra en DE
	ld a,h			;277d
	add a,a			;277e   ; ocho puntos por byte
	ld (01b43h),a		;277f   ; guarda el ancho de la figura que se gira
	ld c,l			;2782
	ld b,h			;2783
	push bc			;2784   ; guarda BC: hace falta para otra cosa (donde se gira la figura)
	ld hl,09da5h		;2785   ; donde se gira la figura
	ld c,b			;2788
	ld b,000h		;2789   ; 0 vueltas
	add hl,bc			;278b   ; donde se gira la figura + BC
	pop bc			;278c   ; BC otra vez, como en 0x2784
	sla c		;278d   ; C: x 2
gira_la_figura_1:
	push bc			;278f   ; guarda BC: el bucle lo gasta
gira_la_figura_2:
	ld a,(de)			;2790   ; lee el byte que toca
	ld (hl),a			;2791   ; lo guarda en donde se gira la figura
	dec hl			;2792   ; HL, al byte de antes de donde se gira la figura
	inc de			;2793   ; DE al byte siguiente, para la proxima
	djnz gira_la_figura_2		;2794   ; repite desde 0x2790, 256 vueltas
	ld a,(01b43h)		;2796   ; el ancho de la figura que se gira
	add a,l			;2799   ; el ancho de la figura que se gira + donde se gira la figura, byte bajo
	ld l,a			;279a   ; el ancho de la figura que se + donde se gira la, a L
	ld a,h			;279b
	adc a,000h		;279c   ; A + 0, con el acarreo
	ld h,a			;279e
	pop bc			;279f   ; BC otra vez, como en 0x278F
	dec c			;27a0
	jr nz,gira_la_figura_1		;27a1   ; no: atras, a 0x278F
	pop de			;27a3   ; DE, con lo que habia en HL
	push de			;27a4   ; guarda DE, que saldra en HL
	sla e		;27a5   ; x 2: DE, con lo que habia en HL
	ld b,d			;27a7
	ld d,000h		;27a8   ; D a cero: solo cuenta E
	ld hl,00000h		;27aa   ; 0: a lo que se suma
gira_la_figura_3:
	add hl,de			;27ad   ; 0: a lo que se suma + DE
	djnz gira_la_figura_3		;27ae   ; repite desde 0x27AD, B vueltas
	ld c,l			;27b0   ; 0: a lo que se suma, byte bajo, a C
	ld b,h			;27b1   ; 0: a lo que se suma, byte alto, a B
	ld hl,09da6h		;27b2
	ld d,0b7h		;27b5
gira_la_figura_4:
	ld e,(hl)			;27b7
	ld a,(de)			;27b8   ; lee el byte que toca
	ld (hl),a			;27b9   ; lo guarda donde apunta HL
	inc hl			;27ba   ; HL al byte siguiente, para la proxima
	dec bc			;27bb   ; BC, una vuelta menos
	ld a,b			;27bc   ; queda algo en BC?
	or c			;27bd   ; cero si los dos bytes de BC lo son
	jr nz,gira_la_figura_4		;27be   ; no: atras, a 0x27B7
	pop hl			;27c0   ; HL, con lo que habia en DE
	pop bc			;27c1   ; BC otra vez, como en 0x277B
	ld de,09da6h		;27c2
	ret			;27c5   ; fin de gira_la_figura
tabla_de_bytes_girados:		; 256, en 0xB700
	ld c,000h		;27c6
	ld hl,0b700h		;27c8   ; la tabla de bytes girados
	ld e,000h		;27cb
tabla_de_bytes_girados_1:
	ld b,008h		;27cd   ; 8 vueltas
tabla_de_bytes_girados_2:
	rlc e		;27cf   ; E: gira a la izquierda
	rra			;27d1   ; A: a la derecha: el bit 0 sale al acarreo
	djnz tabla_de_bytes_girados_2		;27d2   ; repite desde 0x27CF, 8 vueltas
	ld (hl),a			;27d4   ; lo guarda en la tabla de bytes girados
	inc hl			;27d5   ; HL al byte siguiente de la tabla de bytes girados
	inc e			;27d6
	dec c			;27d7
	jr nz,tabla_de_bytes_girados_1		;27d8   ; no: atras, a 0x27CD: 8 vueltas
	ret			;27da   ; fin de tabla_de_bytes_girados

; ----------------------------------------------------------------------
; DATOS trozo_27DB: Un trozo de programa que nadie ejecuta
;   0x27db..0x27ec  (17 bytes)
DATA_trozo_27DB:
	defb 0c5h,0e5h,036h,000h,023h,010h,0fbh,0e1h,001h,020h,000h,009h,0c1h,00dh,020h,0f0h	; 27db  ..6.#.... .... .
	defb 0c9h	; 27eb

; ======================================================================
; CODIGO 0x27ec..0x2908  (284 bytes)
; ======================================================================


mueve_a_lidenbrock:		; -
	ld bc,01de6h		;27ec   ; los tres exploradores
	ld de,017aah		;27ef
	ld hl,01dbbh		;27f2   ; cuanto se mueve en cada vuelta
	exx			;27f5   ; cambia al otro juego de registros: por donde va el salto de Lidenbrock
	ld bc,01fe2h		;27f6
	ld de,02014h		;27f9   ; por donde va el salto de Lidenbrock
	ld a,047h		;27fc   ; 0x47, para lo escribe dentro de la instruccion de 0x286E
mueve_a_uno:		; Se escribe por dentro lo que cambia de uno a otro
	ld (0286fh),a		;27fe   ; lo escribe dentro de la instruccion de 0x286E
	ld (028e7h),bc		;2801   ; lo escribe dentro de la instruccion de 0x28E6
	ld (0290bh),bc		;2805   ; lo escribe dentro de la instruccion de 0x290A
	ld (02866h),de		;2809   ; lo escribe dentro de la instruccion de 0x2865
	ld (0290eh),de		;280d   ; lo escribe dentro de la instruccion de 0x290D
	ld (02914h),de		;2811   ; lo escribe dentro de la instruccion de 0x2913
	exx			;2815   ; cambia al otro juego de registros: los tres exploradores
	ld (02823h),bc		;2816   ; lo escribe dentro de la instruccion de 0x2821
	ld (0284ah),de		;281a   ; lo escribe dentro de la instruccion de 0x2849
	ld (02869h),hl		;281e   ; lo escribe dentro de la instruccion de 0x2868
	ld ix,01de6h		;2821   ; los tres exploradores
	ld a,(ix+002h)		;2825   ; la columna de su sala
	cp 0ffh		;2828   ; es 0xFF? (la columna de su sala)
	ret z			;282a   ; sale de mueve_a_uno si es igual (la columna de su sala)
	ld a,(01fe0h)		;282b   ; la columna de la sala
	cp (ix+002h)		;282e   ; la columna de su sala
	ret nz			;2831   ; sale de mueve_a_uno si no es igual (la columna de su sala)
	ld a,(01fe1h)		;2832   ; la fila de la sala
	cp (ix+003h)		;2835   ; la fila de su sala
	ret nz			;2838   ; sale de mueve_a_uno si no es igual (la fila de su sala)
	ld c,(ix+000h)		;2839   ; su columna
	ld b,(ix+001h)		;283c   ; su linea
	ld (01fd3h),bc		;283f   ; guarda el sitio de antes
	ld a,(ix+008h)		;2843   ; su dibujo
	ld (01fd5h),a		;2846   ; guarda el dibujo de antes
	ld hl,017aah		;2849   ; el numero se escribe aqui desde 0x281A
	ld (01fd9h),hl		;284c   ; guarda las posturas que tocan
	ld a,(ix+008h)		;284f   ; su dibujo
	cp 008h		;2852   ; su dibujo: 8?
	jr nz,mueve_a_uno_1		;2854   ; no: adelante, a 0x285A: 1, en una cascada
	ld (ix+008h),000h		;2856   ; su dibujo, a cero
mueve_a_uno_1:
	call sigue_muriendo		;285a   ; 1, en una cascada
	ld a,(ix+009h)		;285d   ; sus marcas
	and 006h		;2860   ; sus marcas: solo los bits de 6
	jp nz,mueve_a_uno_9		;2862   ; no: adelante, a 0x290A: por donde va el salto de Lidenbrock
	ld hl,02014h		;2865   ; por donde va el salto de Lidenbrock
	ld de,01dbbh		;2868   ; el numero se escribe aqui desde 0x281E
	ld a,(01fd2h)		;286b   ; el que mandas
	bit 0,a		;286e   ; el numero se escribe aqui desde 0x27FE
	jr z,mueve_a_uno_7		;2870   ; si: adelante, a 0x28BC: vuelve a donde estaba
	call su_mando		;2872   ; lo pulsado, si es el que mandas
	call empieza_a_saltar		;2875   ; arriba y a un lado
	bit 7,(ix+009h)		;2878   ; mira el bit 7: sus marcas
	jr nz,mueve_a_uno_7		;287c   ; no: adelante, a 0x28BC: vuelve a donde estaba
	call su_mando		;287e   ; lo pulsado, si es el que mandas
	bit 1,(ix+009h)		;2881   ; mira el bit 1: sus marcas
	jr nz,mueve_a_uno_2		;2885   ; no: adelante, a 0x288D: mira el bit 3: sus marcas
	bit 2,(ix+009h)		;2887   ; mira el bit 2: sus marcas
	jr z,mueve_a_uno_3		;288b   ; si: adelante, a 0x288F: mira el bit 3: sus marcas
mueve_a_uno_2:
	or 004h		;288d   ; A, con los bits de 4 puestos
mueve_a_uno_3:
	bit 3,(ix+009h)		;288f   ; mira el bit 3: sus marcas
	jr nz,mueve_a_uno_5		;2893   ; no: adelante, a 0x28A7: -
	bit 0,a		;2895   ; bit 0 de A?
	jr z,mueve_a_uno_4		;2897   ; no: adelante, a 0x289E: O pasa a la sala de al lado
	call anda_a_la_derecha		;2899   ; O pasa a la sala de al lado
	jr mueve_a_uno_7		;289c   ; adelante, a 0x28BC: vuelve a donde estaba
mueve_a_uno_4:
	bit 1,a		;289e   ; bit 1 de A?
	jr z,mueve_a_uno_5		;28a0   ; no: adelante, a 0x28A7: -
	call anda_a_la_izquierda		;28a2   ; O pasa a la sala de al lado
	jr mueve_a_uno_7		;28a5   ; adelante, a 0x28BC: vuelve a donde estaba
mueve_a_uno_5:
	and 00ch		;28a7   ; A: solo los bits de 0x0C
	cp 008h		;28a9   ; 8?
	jr nz,mueve_a_uno_6		;28ab   ; no: adelante, a 0x28B2: -
	call sube_por_la_liana		;28ad   ; -
	jr mueve_a_uno_7		;28b0   ; adelante, a 0x28BC: vuelve a donde estaba
mueve_a_uno_6:
	and 004h		;28b2   ; A: solo los bits de 4
	jr z,mueve_a_uno_7		;28b4   ; si: adelante, a 0x28BC: vuelve a donde estaba
	call baja_por_la_liana		;28b6   ; -
	call llena_la_botella		;28b9   ; grauben, agachada al lado del agua
mueve_a_uno_7:
	call choca_con_la_pared		;28bc   ; vuelve a donde estaba
	call mira_el_suelo		;28bf   ; pisa, baja una cuesta, cae o se quema
	call mira_si_se_hunde		;28c2   ; por la cascada
	call toca_a_la_arana		;28c5   ; -
	call le_da_un_geiser		;28c8   ; -
	ld e,(ix+008h)		;28cb   ; su dibujo
	ld a,(029c4h)		;28ce   ; si el dibujo ya esta puesto
	and a			;28d1   ; es cero? (si el dibujo ya esta puesto)
	jr nz,mueve_a_uno_8		;28d2   ; no: adelante, a 0x28DD: si el dibujo ya esta puesto
	ld a,(ix+000h)		;28d4   ; su columna
	and 018h		;28d7   ; su columna: solo los bits de 0x18
	rrca			;28d9   ; su columna: gira a la derecha
	rrca			;28da   ; su columna: gira a la derecha
	rrca			;28db   ; su columna: gira a la derecha
	ld e,a			;28dc   ; su columna, a E
mueve_a_uno_8:
	ld a,001h		;28dd   ; 1, para si el dibujo ya esta puesto
	ld (029c4h),a		;28df   ; guarda si el dibujo ya esta puesto
	sla e		;28e2   ; x 2: si el dibujo ya esta puesto
	ld d,000h		;28e4   ; D a cero: solo cuenta E
	ld hl,01fe2h		;28e6   ; el numero se escribe aqui desde 0x2801
	add hl,de			;28e9   ; donde esta cada uno + DE
	ld e,(hl)			;28ea   ; E, byte bajo de donde esta cada uno
	inc hl			;28eb   ; HL al byte siguiente de donde esta cada uno
	ld d,(hl)			;28ec   ; D, byte alto de donde esta cada uno
	ld hl,00328h		;28ed
	ld c,(ix+000h)		;28f0   ; su columna
	ld b,(ix+001h)		;28f3   ; su linea
	ld a,(ix+009h)		;28f6   ; sus marcas
	and 006h		;28f9   ; sus marcas: solo los bits de 6
	call z,bebe		;28fb   ; si esta en su sitio, le sube la energia
	bit 3,(ix+009h)		;28fe   ; mira el bit 3: sus marcas
	jp nz,pinta_la_que_trepa		;2902   ; no: igual, con la mitad de colores
	jp pinta_la_figura		;2905   ; con su trozo de colores

; ----------------------------------------------------------------------
; DATOS suelto_2908: 2 bytes que nadie usa
;   0x2908..0x290a  (2 bytes)
DATA_suelto_2908:
	defb 018h,0b2h	; 2908

; ======================================================================
; CODIGO 0x290a..0x29c4  (186 bytes)
; ======================================================================


mueve_a_uno_9:
	ld de,01fe2h		;290a   ; el numero se escribe aqui desde 0x2805
	ld hl,(02014h)		;290d   ; por donde va el salto de Lidenbrock
	call sigue_el_salto		;2910   ; una lista de pasos
	ld (02014h),hl		;2913   ; guarda por donde va el salto de Lidenbrock
	ld a,(01fd1h)		;2916   ; el mando leido
	jp mueve_a_uno_5		;2919   ; atras, a 0x28A7: -
mueve_a_axel:		; -
	ld bc,01df3h		;291c   ; la ficha de Axel
	ld de,017cah		;291f
	ld hl,01dbbh		;2922   ; cuanto se mueve en cada vuelta
	exx			;2925   ; cambia al otro juego de registros: por donde va el salto de Axel
	ld bc,02004h		;2926
	ld de,02016h		;2929   ; por donde va el salto de Axel
	ld a,04fh		;292c
	jp mueve_a_uno		;292e   ; se escribe por dentro lo que cambia de uno a otro
mueve_a_grauben:		; -
	ld bc,01e00h		;2931   ; la ficha de Grauben
	ld de,01786h		;2934   ; que color lleva cada casilla de cada postura
	ld hl,01dbbh		;2937   ; cuanto se mueve en cada vuelta
	exx			;293a   ; cambia al otro juego de registros: por donde va el salto de Grauben
	ld bc,01ff2h		;293b
	ld de,02018h		;293e   ; por donde va el salto de Grauben
	ld a,001h		;2941   ; 1, para si se mueve a Grauben
	ld (03453h),a		;2943   ; guarda si se mueve a Grauben
	ld a,057h		;2946
	call mueve_a_uno		;2948   ; se escribe por dentro lo que cambia de uno a otro
	xor a			;294b   ; A a cero, para si se mueve a Grauben
	ld (03453h),a		;294c   ; guarda si se mueve a Grauben
	ret			;294f   ; fin de mueve_a_grauben
su_mando:		; Lo pulsado, si es el que mandas
	ld a,(021a1h)		;2950   ; quien ya no juega
	and (ix+00ch)		;2953   ; su bit
	ld a,(01fd1h)		;2956   ; el mando leido
	ret z			;2959   ; sale de su_mando si es cero: el mando leido
	xor a			;295a   ; A a cero y Z
	ret			;295b   ; sale con A a cero y Z de su_mando
anda_a_la_derecha:		; O pasa a la sala de al lado
	bit 3,(ix+009h)		;295c   ; mira el bit 3: sus marcas
	jr nz,anda_a_la_derecha_3		;2960   ; no: adelante, a 0x2988: pone el bit 0: sus marcas
	ld c,001h		;2962
	call cansa		;2964   ; C puntos de esfuerzo
	ld a,(ix+000h)		;2967   ; su columna
	add a,004h		;296a   ; su columna + 4
	cp 0e7h		;296c   ; su columna: 0xE7?
	jr nc,anda_a_la_derecha_2		;296e   ; no: adelante, a 0x297B: su columna, a cero
	set 0,(ix+009h)		;2970   ; pone el bit 0: sus marcas
anda_a_la_derecha_1:
	ld (ix+000h),a		;2974   ; guarda su columna
	call dibujo_de_andar		;2977   ; -
	ret			;297a   ; fin de anda_a_la_derecha
anda_a_la_derecha_2:
	ld (ix+000h),000h		;297b   ; su columna, a cero
	ld (ix+008h),000h		;297f   ; su dibujo, a cero
	inc (ix+002h)		;2983   ; la columna de su sala, uno mas
	pop bc			;2986   ; saca BC, que se guardo antes de llegar aqui
	ret			;2987   ; fin de anda_a_la_derecha
anda_a_la_derecha_3:
	set 0,(ix+009h)		;2988   ; pone el bit 0: sus marcas
	jp se_centra_en_la_liana		;298c   ; -
anda_a_la_izquierda:		; O pasa a la sala de al lado
	bit 3,(ix+009h)		;298f   ; mira el bit 3: sus marcas
	jr nz,anda_a_la_izquierda_2		;2993   ; no: adelante, a 0x29B4: quita el bit 0: sus marcas
	ld c,001h		;2995
	call cansa		;2997   ; C puntos de esfuerzo
	ld a,(ix+000h)		;299a   ; su columna
	sub 004h		;299d   ; su columna - 4
	jr c,anda_a_la_izquierda_1		;299f   ; si: adelante, a 0x29A7: su columna:
	res 0,(ix+009h)		;29a1   ; quita el bit 0: sus marcas
	jr anda_a_la_derecha_1		;29a5   ; atras, a 0x2974: su columna
anda_a_la_izquierda_1:
	ld (ix+000h),0ech		;29a7   ; su columna: 0xEC
	ld (ix+008h),001h		;29ab   ; su dibujo: 1
	dec (ix+002h)		;29af   ; la columna de su sala, uno menos
	pop bc			;29b2   ; saca BC, que se guardo antes de llegar aqui
	ret			;29b3   ; fin de anda_a_la_izquierda
anda_a_la_izquierda_2:
	res 0,(ix+009h)		;29b4   ; quita el bit 0: sus marcas
	jp se_centra_en_la_liana		;29b8   ; -
dibujo_de_andar:		; -
	ld a,000h		;29bb   ; 0, para si el dibujo ya esta puesto
	ld (029c4h),a		;29bd   ; guarda si el dibujo ya esta puesto
	ld (ix+008h),a		;29c0   ; guarda su dibujo
	ret			;29c3   ; fin de dibujo_de_andar

; ----------------------------------------------------------------------
; DATOS dibujo_forzado: -
;   0x29c4..0x29c5  (1 bytes)
DATA_dibujo_forzado:
	defb 000h	; 29c4

; ======================================================================
; CODIGO 0x29c5..0x2a2a  (101 bytes)
; ======================================================================


le_da_una_bala:		; Con acarreo si alguna cae a menos de C puntos
	push ix		;29c5   ; guarda IX mientras llama a el_que_mandas
	call el_que_mandas		;29c7   ; IX, su ficha
	ld a,(ix+002h)		;29ca   ; su linea
	cp l			;29cd   ; su linea, contra L
	jr nz,le_da_una_bala_3		;29ce   ; no: adelante, a 0x2A07
	ld a,(ix+003h)		;29d0   ; lo que avanza
	cp h			;29d3   ; lo que avanza, contra H
	jr nz,le_da_una_bala_3		;29d4   ; no: adelante, a 0x2A07
	ld ix,01ca4h		;29d6   ; las balas
	ld b,004h		;29da   ; 4 vueltas
le_da_una_bala_1:
	push bc			;29dc   ; guarda BC: hace falta para otra cosa (de quien es la bala)
	ld a,(ix+000h)		;29dd   ; de quien es la bala
	and a			;29e0   ; es cero? (de quien es la bala)
	jr z,le_da_una_bala_2		;29e1   ; si: adelante, a 0x29FF
	ld a,e			;29e3
	sub c			;29e4
	cp (ix+001h)		;29e5   ; su columna
	jr nc,le_da_una_bala_2		;29e8   ; no: adelante, a 0x29FF
	add a,c			;29ea
	add a,c			;29eb
	cp (ix+001h)		;29ec   ; su columna
	jr c,le_da_una_bala_2		;29ef   ; si: adelante, a 0x29FF
	ld a,d			;29f1
	sub c			;29f2
	cp (ix+002h)		;29f3   ; su linea
	jr nc,le_da_una_bala_2		;29f6   ; no: adelante, a 0x29FF
	add a,c			;29f8
	add a,c			;29f9
	cp (ix+002h)		;29fa   ; su linea
	jr nc,le_da_una_bala_4		;29fd   ; no: adelante, a 0x2A0B: de quien es la bala, a cero
le_da_una_bala_2:
	ld bc,00004h		;29ff   ; 4: para sumarlo
	add ix,bc		;2a02   ; IX, 4 mas: a lo que sigue
	pop bc			;2a04   ; BC otra vez, como en 0x29DC
	djnz le_da_una_bala_1		;2a05   ; repite desde 0x29DC, 4 vueltas: de quien es la bala
le_da_una_bala_3:
	and a			;2a07   ; mira si A es cero
	pop ix		;2a08   ; IX otra vez, como en 0x29C5
	ret			;2a0a   ; fin de le_da_una_bala
le_da_una_bala_4:
	ld (ix+000h),000h		;2a0b   ; de quien es la bala, a cero
	pop bc			;2a0f   ; saca BC, que se guardo antes de llegar aqui
	pop ix		;2a10   ; saca IX, que se guardo antes de llegar aqui
	scf			;2a12   ; acarreo: le_da_una_bala dice que no
	ret			;2a13   ; sale con acarreo de le_da_una_bala
el_que_mandas:		; IX, su ficha
	ld a,(01fd2h)		;2a14   ; el que mandas
	ld ix,01de6h		;2a17   ; los tres exploradores
	bit 0,a		;2a1b   ; bit 0 del que mandas?
	ret nz			;2a1d   ; sale de el_que_mandas si no es cero: el que mandas
	ld ix,01df3h		;2a1e   ; la ficha de Axel
	bit 1,a		;2a22   ; bit 1 del que mandas?
	ret nz			;2a24   ; sale de el_que_mandas si no es cero: la ficha de Axel
	ld ix,01e00h		;2a25   ; la ficha de Grauben
	ret			;2a29   ; fin de el_que_mandas

; ----------------------------------------------------------------------
; DATOS trozo_2A2A: Un trozo de programa que nadie ejecuta
;   0x2a2a..0x2a55  (43 bytes)
DATA_trozo_2A2A:
	defb 07eh,0a7h,0c8h,0cbh,07eh,0c0h,0d5h,0e5h,0ddh,04eh,000h,0cbh,039h,0cbh,039h,0cbh	; 2a2a  ~...~....N..9.9.
	defb 039h,00ch,0ddh,07eh,001h,0c6h,024h,0cbh,03fh,0cbh,03fh,0cbh,03fh,047h,0cdh,00dh	; 2a3a  9..~..$.?.?.?G..
	defb 012h,0cbh,076h,028h,003h,0cdh,0a5h,02ah,0e1h,0d1h,0c9h	; 2a4a  ..v(...*...

; ======================================================================
; CODIGO 0x2a55..0x2b3a  (229 bytes)
; ======================================================================


empieza_a_saltar:		; Arriba y a un lado
	bit 3,(ix+009h)		;2a55   ; mira el bit 3: sus marcas
	jr nz,empieza_a_saltar_2		;2a59   ; no: adelante, a 0x2A76: quita el bit 3: sus marcas
	bit 3,a		;2a5b   ; bit 3 de A?
	ret z			;2a5d   ; sale de empieza_a_saltar si es cero
	and 003h		;2a5e   ; A: solo los bits de 3
	ret z			;2a60   ; sale de empieza_a_saltar si es cero
	bit 0,(ix+008h)		;2a61   ; mira el bit 0: su dibujo
	ret z			;2a65   ; sale de empieza_a_saltar si es cero: mira el bit 0: su dibujo
empieza_a_saltar_1:
	push hl			;2a66   ; guarda HL: hace falta para otra cosa (si se ha saltado)
	ld hl,01c3fh		;2a67   ; si se ha saltado
	ld (hl),0ffh		;2a6a   ; 0xFF, en si se ha saltado
	pop hl			;2a6c   ; HL otra vez, como en 0x2A66
	bit 0,a		;2a6d   ; bit 0 de A?
	jr nz,empieza_a_saltar_5		;2a6f   ; si: adelante, a 0x2A94: pone el bit 1: sus marcas
	bit 1,a		;2a71   ; bit 1 de A?
	jr nz,empieza_a_saltar_3		;2a73   ; si: adelante, a 0x2A80: pone el bit 2: sus marcas
	ret			;2a75   ; fin de empieza_a_saltar
empieza_a_saltar_2:
	and 003h		;2a76   ; A: solo los bits de 3
	jr z,empieza_a_saltar_1		;2a78   ; si: atras, a 0x2A66: si se ha saltado
	res 3,(ix+009h)		;2a7a   ; quita el bit 3: sus marcas
	jr empieza_a_saltar_1		;2a7e   ; atras, a 0x2A66: si se ha saltado
empieza_a_saltar_3:
	set 2,(ix+009h)		;2a80   ; pone el bit 2: sus marcas
empieza_a_saltar_4:
	set 4,(ix+009h)		;2a84   ; pone el bit 4: sus marcas
	ld (hl),e			;2a88
	inc hl			;2a89   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;2a8a
	ld a,(ix+001h)		;2a8b   ; su linea
	and 0f8h		;2a8e   ; su linea: solo los bits de 0xF8
	ld (ix+001h),a		;2a90   ; guarda su linea
	ret			;2a93   ; fin de empieza_a_saltar
empieza_a_saltar_5:
	set 1,(ix+009h)		;2a94   ; pone el bit 1: sus marcas
	jr empieza_a_saltar_4		;2a98   ; atras, a 0x2A84: pone el bit 4: sus marcas
sigue_el_salto:		; Una lista de pasos
	cp 002h		;2a9a   ; 2?
	jp z,salta_a_la_derecha		;2a9c   ; si: -
	cp 004h		;2a9f   ; 4?
	jp z,salta_a_la_izquierda		;2aa1   ; si: -
	ret			;2aa4   ; fin de sigue_el_salto
acaba_el_salto:		; -
	res 1,(ix+009h)		;2aa5   ; quita el bit 1: sus marcas
	res 2,(ix+009h)		;2aa9   ; quita el bit 2: sus marcas
	push af			;2aad   ; guarda A y banderas: hace falta para otra cosa (su columna)
	ld a,(ix+000h)		;2aae   ; su columna
	and 007h		;2ab1   ; su columna: solo los bits de 7
	ld a,001h		;2ab3   ; 1, para su dibujo
	jr nz,acaba_el_salto_1		;2ab5   ; no: adelante, a 0x2AB8: su dibujo
	xor a			;2ab7   ; A a cero, para su dibujo
acaba_el_salto_1:
	ld (ix+008h),a		;2ab8   ; guarda su dibujo
	pop af			;2abb   ; A y banderas otra vez, como en 0x2AAD
	ret			;2abc   ; fin de acaba_el_salto
salta_a_la_derecha:		; -
	ld c,005h		;2abd
	call cansa		;2abf   ; C puntos de esfuerzo
	res 4,(ix+009h)		;2ac2   ; quita el bit 4: sus marcas
	ld a,(hl)			;2ac6   ; lee el byte que toca
	ld c,a			;2ac7
	add a,(ix+000h)		;2ac8   ; su columna
	cp 0e8h		;2acb   ; 0xE8?
	jr c,salta_a_la_derecha_1		;2acd   ; si: adelante, a 0x2AD8: su columna
	inc (ix+002h)		;2acf   ; la columna de su sala, uno mas
	ld (ix+000h),000h		;2ad2   ; su columna, a cero
	pop hl			;2ad6   ; saca HL, que se guardo antes de llegar aqui
	ret			;2ad7   ; fin de salta_a_la_derecha
salta_a_la_derecha_1:
	ld (ix+000h),a		;2ad8   ; guarda su columna
	inc hl			;2adb   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;2adc   ; lee el byte que toca
	ld b,a			;2add
	add a,(ix+001h)		;2ade   ; su linea
	cp 0e8h		;2ae1   ; 0xE8?
	jr c,salta_a_la_derecha_2		;2ae3   ; si: adelante, a 0x2AE6: su linea
	xor a			;2ae5   ; A a cero, para su linea
salta_a_la_derecha_2:
	ld (ix+001h),a		;2ae6   ; guarda su linea
	inc hl			;2ae9   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;2aea   ; lee el byte que toca: su dibujo
	ld (ix+008h),a		;2aeb   ; guarda su dibujo
	inc hl			;2aee   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;2aef   ; lee el byte que toca
	cp 0ffh		;2af0   ; es 0xFF?
	jr z,acaba_el_salto		;2af2   ; si: -
	ld a,b			;2af4   ; BC es cero?
	or c			;2af5   ; cero si los dos bytes de BC lo son
	ret nz			;2af6   ; sale de salta_a_la_derecha si no es cero
	set 4,(ix+009h)		;2af7   ; pone el bit 4: sus marcas
	ret			;2afb   ; fin de salta_a_la_derecha
salta_a_la_izquierda:		; -
	ld c,005h		;2afc
	call cansa		;2afe   ; C puntos de esfuerzo
	res 4,(ix+009h)		;2b01   ; quita el bit 4: sus marcas
	ld c,(hl)			;2b05
	ld a,(ix+000h)		;2b06   ; su columna
	sub (hl)			;2b09   ; su columna - .
	jr nc,salta_a_la_izquierda_1		;2b0a   ; no: adelante, a 0x2B15: su columna
	dec (ix+002h)		;2b0c   ; la columna de su sala, uno menos
	ld (ix+000h),0e8h		;2b0f   ; su columna: 0xE8
	pop hl			;2b13   ; saca HL, que se guardo antes de llegar aqui
	ret			;2b14   ; fin de salta_a_la_izquierda
salta_a_la_izquierda_1:
	ld (ix+000h),a		;2b15   ; guarda su columna
	inc hl			;2b18   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;2b19   ; lee el byte que toca
	ld b,a			;2b1a
	add a,(ix+001h)		;2b1b   ; su linea
	cp 0e8h		;2b1e   ; 0xE8?
	jr c,salta_a_la_izquierda_2		;2b20   ; si: adelante, a 0x2B23: su linea
	xor a			;2b22   ; A a cero, para su linea
salta_a_la_izquierda_2:
	ld (ix+001h),a		;2b23   ; guarda su linea
	inc hl			;2b26   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;2b27   ; lee el byte que toca: su dibujo
	ld (ix+008h),a		;2b28   ; guarda su dibujo
	inc hl			;2b2b   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;2b2c   ; lee el byte que toca
	cp 0ffh		;2b2d   ; es 0xFF?
	jp z,acaba_el_salto		;2b2f   ; si: -
	ld a,b			;2b32   ; BC es cero?
	or c			;2b33   ; cero si los dos bytes de BC lo son
	ret nz			;2b34   ; sale de salta_a_la_izquierda si no es cero
	set 4,(ix+009h)		;2b35   ; pone el bit 4: sus marcas
	ret			;2b39   ; fin de salta_a_la_izquierda

; ----------------------------------------------------------------------
; DATOS trozo_2B3A: Un trozo de programa que nadie ejecuta
;   0x2b3a..0x2b6e  (52 bytes)
DATA_trozo_2B3A:
	defb 0cbh,039h,0cbh,039h,0cbh,039h,0cbh,039h,0cbh,039h,0cbh,038h,0cbh,038h,0cbh,038h	; 2b3a  .9.9.9.9.9.8.8.8
	defb 0cbh,038h,0cbh,038h,0ddh,0e5h,0ddh,02ah,04bh,01ch,059h,0cbh,03bh,0f5h,016h,000h	; 2b4a  .8.8...*K.Y.;...
	defb 0ddh,019h,0c5h,0cdh,0a3h,022h,0c1h,0f1h,0ddh,0e1h,030h,001h,023h,078h,087h,05fh	; 2b5a  ....."....0.#x._
	defb 016h,000h,019h,0c9h	; 2b6a

; ======================================================================
; CODIGO 0x2b6e..0x2be8  (122 bytes)
; ======================================================================


dispara:		; Lidenbrock y Axel; Grauben, no
	ld a,(02be8h)		;2b6e   ; si no puede disparar
	and a			;2b71   ; es cero? (si no puede disparar)
	ret nz			;2b72   ; sale de dispara si no es cero: si no puede disparar
	ld a,(01fd1h)		;2b73   ; el mando leido
	bit 4,a		;2b76   ; bit 4 del mando leido?
	jr nz,dispara_1		;2b78   ; si: adelante, a 0x2B7F: si sigue pulsado el disparo
	xor a			;2b7a   ; A a cero, para si sigue pulsado el disparo
	ld (01c51h),a		;2b7b   ; guarda si sigue pulsado el disparo
	ret			;2b7e   ; fin de dispara
dispara_1:
	ld a,(01c51h)		;2b7f   ; si sigue pulsado el disparo
	and a			;2b82   ; es cero? (si sigue pulsado el disparo)
	ret nz			;2b83   ; sale de dispara si no es cero: si sigue pulsado el disparo
	cpl			;2b84
	ld (01c51h),a		;2b85   ; guarda si sigue pulsado el disparo
	ld a,(01fd2h)		;2b88   ; el que mandas
	cp 004h		;2b8b   ; es Grauben: ella no dispara
	ret z			;2b8d   ; sale de dispara si es igual (es Grauben: ella no dispara)
	ld ix,01ca4h		;2b8e   ; las balas
	ld b,004h		;2b92   ; 4 vueltas
	ld de,00004h		;2b94   ; 4: para sumarlo
dispara_2:
	ld a,(ix+000h)		;2b97   ; de quien es la bala
	and a			;2b9a   ; es cero? (de quien es la bala)
	jr z,dispara_3		;2b9b   ; si: adelante, a 0x2BA2: el que mandas
	add ix,de		;2b9d   ; IX, 4 mas: a lo que sigue
	djnz dispara_2		;2b9f   ; repite desde 0x2B97, 4 vueltas: de quien es la bala
	ret			;2ba1   ; fin de dispara
dispara_3:
	ld a,(01fd2h)		;2ba2   ; el que mandas
	and 007h		;2ba5   ; el que mandas: solo los bits de 7
	ld (ix+000h),a		;2ba7   ; guarda de quien es la bala
	ld hl,01de6h		;2baa   ; los tres exploradores
	bit 0,a		;2bad   ; bit 0 del que mandas?
	jr nz,dispara_4		;2baf   ; si: adelante, a 0x2BBB: su columna
	ld hl,01df3h		;2bb1   ; la ficha de Axel
	bit 1,a		;2bb4   ; bit 1 del que mandas?
	jr nz,dispara_4		;2bb6   ; si: adelante, a 0x2BBB: su columna
	ld hl,01e00h		;2bb8   ; la ficha de Grauben
dispara_4:
	ld a,(hl)			;2bbb   ; lee la ficha de Grauben
	add a,008h		;2bbc   ; la ficha de Grauben + 8
	ld (ix+001h),a		;2bbe   ; guarda su columna
	inc hl			;2bc1   ; HL al byte siguiente de la ficha de Grauben
	ld a,(hl)			;2bc2   ; lee la ficha de Grauben
	add a,010h		;2bc3   ; la ficha de Grauben + 0x10
	ld (ix+002h),a		;2bc5   ; guarda su linea
	ld c,00ch		;2bc8
	ld de,00008h		;2bca   ; 8: para sumarlo
	add hl,de			;2bcd   ; la ficha de Grauben + 8: para sumarlo
	ld a,(hl)			;2bce   ; lee la ficha de Grauben
	and 00eh		;2bcf   ; la ficha de Grauben: solo los bits de 0x0E
	jr z,dispara_5		;2bd1   ; si: adelante, a 0x2BD8: lo que avanza
	ld (ix+000h),000h		;2bd3   ; de quien es la bala, a cero
	ret			;2bd7   ; fin de dispara
dispara_5:
	bit 0,(hl)		;2bd8   ; bit 0 de la ficha de Grauben?
	ld a,c			;2bda
	jr nz,dispara_6		;2bdb   ; no: adelante, a 0x2BDF: lo que avanza
	neg		;2bdd   ; A, con el signo cambiado
dispara_6:
	ld (ix+003h),a		;2bdf   ; guarda lo que avanza
	ld a,005h		;2be2   ; 5, para el efecto pedido
	ld (01591h),a		;2be4   ; guarda el efecto pedido
	ret			;2be7   ; fin de dispara

; ----------------------------------------------------------------------
; DATOS si_no_puede_disparar: -
;   0x2be8..0x2be9  (1 bytes)
DATA_si_no_puede_disparar:
	defb 000h	; 2be8

; ======================================================================
; CODIGO 0x2be9..0x2ddc  (499 bytes)
; ======================================================================


mueve_las_balas:		; Cuatro como mucho
	ld b,004h		;2be9   ; 4 vueltas
	ld ix,01ca4h		;2beb   ; las balas
mueve_las_balas_1:
	push bc			;2bef   ; guarda BC: hace falta para otra cosa (de quien es la bala)
	ld a,(ix+000h)		;2bf0   ; de quien es la bala
	and a			;2bf3   ; es cero? (de quien es la bala)
	jr nz,mueve_las_balas_3		;2bf4   ; no: adelante, a 0x2BFF: su columna
mueve_las_balas_2:
	ld de,00004h		;2bf6   ; 4: para sumarlo
	add ix,de		;2bf9   ; IX, 4 mas: a lo que sigue
	pop bc			;2bfb   ; BC otra vez, como en 0x2BEF
	djnz mueve_las_balas_1		;2bfc   ; repite desde 0x2BEF, 4 vueltas: de quien es la bala
	ret			;2bfe   ; fin de mueve_las_balas
mueve_las_balas_3:
	ld bc,004f0h		;2bff
	ld a,(ix+001h)		;2c02   ; su columna
	add a,(ix+003h)		;2c05   ; lo que avanza
	cp c			;2c08   ; su columna, contra C
	jr nc,mueve_las_balas_4		;2c09   ; no: adelante, a 0x2C30: de quien es la bala, a cero
	cp b			;2c0b   ; su columna, contra B
	jr c,mueve_las_balas_4		;2c0c   ; si: adelante, a 0x2C30: de quien es la bala, a cero
	push af			;2c0e   ; guarda A y banderas mientras llama a color_de_una_casilla
	ld c,a			;2c0f   ; su columna, a C
	srl c		;2c10   ; su columna: entre 2
	srl c		;2c12   ; su columna: entre 2
	srl c		;2c14   ; su columna: entre 2
	ld b,(ix+002h)		;2c16   ; su linea
	srl b		;2c19   ; su linea: entre 2
	srl b		;2c1b   ; su linea: entre 2
	srl b		;2c1d   ; su linea: entre 2
	call color_de_una_casilla		;2c1f   ; HL, su byte en el bufer de colores
	pop af			;2c22   ; A y banderas otra vez: su columna
	bit 6,(hl)		;2c23   ; bit 6 de lo que hay en HL?
	jr nz,mueve_las_balas_4		;2c25   ; si: adelante, a 0x2C30: de quien es la bala, a cero
	ld (ix+001h),a		;2c27   ; guarda su columna
	ld c,a			;2c2a
	ld b,(ix+002h)		;2c2b   ; su linea
	jr mueve_las_balas_5		;2c2e   ; adelante, a 0x2C36: de quien es la bala
mueve_las_balas_4:
	ld (ix+000h),000h		;2c30   ; de quien es la bala, a cero
	jr mueve_las_balas_2		;2c34   ; atras, a 0x2BF6
mueve_las_balas_5:
	ld a,(ix+000h)		;2c36   ; de quien es la bala
	jr pinta_una_bala		;2c39   ; -
mueve_las_balas_6:
	ld c,(ix+001h)		;2c3b   ; su columna
	ld b,(ix+002h)		;2c3e   ; su linea
	call pinta_con_mascara		;2c41   ; corrida lo que haga falta
	jr mueve_las_balas_2		;2c44   ; atras, a 0x2BF6
pinta_una_bala:		; -
	ld de,0978ch		;2c46   ; -
	ld hl,00108h		;2c49
	xor a			;2c4c   ; A a cero, y sin acarreo
	jr mueve_las_balas_6		;2c4d   ; atras, a 0x2C3B: su columna
sin_balas:		; -
	ld hl,01ca4h		;2c4f   ; las balas
	ld de,01ca5h		;2c52
	ld bc,0000fh		;2c55   ; 15 bytes
	ld (hl),000h		;2c58   ; 0, en las balas
	ldir		;2c5a   ; copia las balas
	ret			;2c5c   ; fin de sin_balas
busca_el_suelo_que_cede:		; En la lista de cinco salas
	ld hl,01c40h		;2c5d   ; que sala es
	ld ix,01d61h		;2c60   ; los suelos que ceden
	ld de,00009h		;2c64   ; 9: para sumarlo
	ld b,005h		;2c67   ; 5 vueltas
busca_el_suelo_que_cede_1:
	ld a,(hl)			;2c69   ; lee que sala es
	cp (ix+001h)		;2c6a   ; su sala
	jr z,busca_el_suelo_que_cede_3		;2c6d   ; si: adelante, a 0x2C79: mira el bit 7: sus marcas
	add ix,de		;2c6f   ; IX, 9 mas: a lo que sigue
	djnz busca_el_suelo_que_cede_1		;2c71   ; repite desde 0x2C69, 5 vueltas: su sala
busca_el_suelo_que_cede_2:
	ld hl,01b40h		;2c73   ; las marcas de la sala
	res 0,(hl)		;2c76   ; quita el bit 0 de las marcas de la sala
	ret			;2c78   ; fin de busca_el_suelo_que_cede
busca_el_suelo_que_cede_3:
	bit 7,(ix+000h)		;2c79   ; mira el bit 7: sus marcas
	jr z,busca_el_suelo_que_cede_4		;2c7d   ; si: adelante, a 0x2C84: el suelo que cede de esta sala
	call suelo_ya_caido		;2c7f   ; lo borra del dibujo
	jr busca_el_suelo_que_cede_2		;2c82   ; atras, a 0x2C73: las marcas de la sala
busca_el_suelo_que_cede_4:
	ld (01c4fh),ix		;2c84   ; guarda el suelo que cede de esta sala
	ld hl,01b40h		;2c88   ; las marcas de la sala
	set 0,(hl)		;2c8b   ; pone el bit 0 de las marcas de la sala
	ret			;2c8d   ; fin de busca_el_suelo_que_cede
suelo_ya_caido:		; Lo borra del dibujo
	ld c,(ix+003h)		;2c8e   ; su columna
	ld a,(ix+004h)		;2c91   ; su linea
	sub 00ah		;2c94   ; su linea - 0x0A
	ld b,a			;2c96   ; su linea, a B
	call linea_del_bufer		;2c97   ; HL, los puntos de la linea B y la columna C
	ex de,hl			;2c9a   ; HL pasa a DE: HL, los puntos de la linea B y la columna C
	exx			;2c9b   ; cambia al otro juego de registros: su columna
	ld c,(ix+003h)		;2c9c   ; su columna
	ld b,(ix+004h)		;2c9f   ; su linea
	srl b		;2ca2   ; su linea: entre 2
	srl b		;2ca4   ; su linea: entre 2
	srl b		;2ca6   ; su linea: entre 2
	call color_de_una_casilla		;2ca8   ; HL, su byte en el bufer de colores
	ex de,hl			;2cab   ; HL pasa a DE: HL, su byte en el bufer de colores
	exx			;2cac   ; vuelve a los de antes: su ancho
	ld b,(ix+002h)		;2cad   ; su ancho
suelo_ya_caido_1:
	push bc			;2cb0   ; guarda BC mientras llama a pinta_una_pieza
	ld hl,046fch		;2cb1   ; setenta, de 32 por 32
	exx			;2cb4   ; cambia al otro juego de registros: sus puntos, y sus colores
	push de			;2cb5   ; guarda DE mientras llama a pinta_una_pieza
	exx			;2cb6   ; vuelve a los de antes: sus puntos, y sus colores
	push de			;2cb7   ; guarda DE mientras llama a pinta_una_pieza
	call pinta_una_pieza		;2cb8   ; sus puntos, y sus colores
	pop de			;2cbb   ; DE otra vez, como en 0x2CB7
	ld hl,00004h		;2cbc   ; 4: a lo que se suma
	add hl,de			;2cbf   ; 4: a lo que se suma + DE
	ex de,hl			;2cc0   ; HL pasa a DE, y al reves
	exx			;2cc1   ; cambia al otro juego de registros
	pop de			;2cc2   ; DE otra vez, como en 0x2CB5
	ld hl,00004h		;2cc3   ; 4: a lo que se suma
	add hl,de			;2cc6   ; 4: a lo que se suma + DE
	ex de,hl			;2cc7   ; HL pasa a DE, y al reves
	exx			;2cc8   ; vuelve a los de antes: su linea
	pop bc			;2cc9   ; BC otra vez: su linea
	djnz suelo_ya_caido_1		;2cca   ; repite desde 0x2CB0, B vueltas: setenta, de 32 por 32
quita_el_suelo:		; Sus marcas de pisar
	ld a,(ix+004h)		;2ccc   ; su linea
	sub 020h		;2ccf   ; su linea - 0x20
	and 0e0h		;2cd1   ; su linea: solo los bits de 0xE0
	srl a		;2cd3   ; su linea: entre 2
	srl a		;2cd5   ; su linea: entre 2
	ld c,a			;2cd7   ; su linea, a C
	ld a,(ix+003h)		;2cd8   ; su columna
	srl a		;2cdb   ; entre 4: su columna
	srl a		;2cdd   ; entre 4: su columna
	add a,c			;2cdf   ; su columna + su linea
	ld c,a			;2ce0   ; su columna + su linea, a C
	ld b,000h		;2ce1   ; 0 vueltas
	ld hl,02365h		;2ce3   ; las marcas de cada casilla
	add hl,bc			;2ce6   ; las marcas de cada casilla + BC
	ld b,(ix+002h)		;2ce7   ; su ancho
quita_el_suelo_1:
	res 0,(hl)		;2cea   ; quita el bit 0 de las marcas de cada casilla
	inc hl			;2cec   ; HL al byte siguiente de las marcas de cada casilla
	djnz quita_el_suelo_1		;2ced   ; repite desde 0x2CEA, 256 vueltas: las marcas de la sala
suelo_que_cede:		; Cuenta mientras haya alguien encima
	ld a,(01b40h)		;2cef   ; las marcas de la sala
	bit 0,a		;2cf2   ; bit 0 de las marcas de la sala?
	ret z			;2cf4   ; sale de suelo_que_cede si es cero: las marcas de la sala
	ld ix,(01c4fh)		;2cf5   ; el suelo que cede de esta sala
	bit 7,(ix+000h)		;2cf9   ; mira el bit 7: sus marcas
	jp nz,suelo_que_cae		;2cfd   ; no: dibujo a dibujo
	ld b,003h		;2d00   ; 3 vueltas
	ld hl,01e03h		;2d02
suelo_que_cede_1:
	push hl			;2d05   ; guarda HL: hace falta para otra cosa (la fila de la sala)
	ld a,(01fe1h)		;2d06   ; la fila de la sala
	cp (hl)			;2d09   ; la fila de la sala, contra .
	jr nz,suelo_que_cede_2		;2d0a   ; no: adelante, a 0x2D56
	dec hl			;2d0c   ; HL, al byte de antes
	ld a,(01fe0h)		;2d0d   ; la columna de la sala
	cp (hl)			;2d10   ; la columna de la sala, contra .
	jr nz,suelo_que_cede_2		;2d11   ; no: adelante, a 0x2D56
	dec hl			;2d13   ; HL, al byte de antes
	ld a,(hl)			;2d14   ; lee el byte que toca
	and 0f8h		;2d15   ; A: solo los bits de 0xF8
	add a,028h		;2d17   ; A + 0x28
	cp (ix+004h)		;2d19   ; su linea
	jr nz,suelo_que_cede_2		;2d1c   ; no: adelante, a 0x2D56
	dec hl			;2d1e   ; HL, al byte de antes
	ld a,(hl)			;2d1f   ; lee el byte que toca
	srl a		;2d20   ; A: entre 2
	srl a		;2d22   ; A: entre 2
	srl a		;2d24   ; A: entre 2
	cp (ix+003h)		;2d26   ; su columna
	jr c,suelo_que_cede_2		;2d29   ; si: adelante, a 0x2D56
	ld c,a			;2d2b
	ld a,(ix+002h)		;2d2c   ; su ancho
	add a,a			;2d2f   ; x 4: su ancho
	add a,a			;2d30   ; x 4: su ancho
	add a,(ix+003h)		;2d31   ; su columna
	rlca			;2d34   ; los bits altos, abajo: su columna
	rlca			;2d35   ; los bits altos, abajo: su columna
	rlca			;2d36   ; los bits altos, abajo: su columna
	cp (hl)			;2d37   ; su ancho + su ancho + su ancho + su, contra .
	jr c,suelo_que_cede_2		;2d38   ; si: adelante, a 0x2D56
	bit 6,(ix+000h)		;2d3a   ; mira el bit 6: sus marcas
	jr nz,suelo_que_cede_3		;2d3e   ; no: adelante, a 0x2D5E: lo que aguanta, uno menos
	ld e,b			;2d40   ; 3 vueltas, a E
	ld d,000h		;2d41   ; D a cero: solo cuenta E
	push ix		;2d43   ; guarda IX: hace falta para otra cosa (su linea)
	add ix,de		;2d45   ; IX + DE
	ld a,(ix+004h)		;2d47   ; su linea
	pop ix		;2d4a   ; IX otra vez: lo que aguanta
	and a			;2d4c   ; es cero? (su linea)
	jr z,suelo_que_cede_2		;2d4d   ; si: adelante, a 0x2D56
	ld (ix+008h),a		;2d4f   ; guarda lo que aguanta
	set 6,(ix+000h)		;2d52   ; pone el bit 6: sus marcas
suelo_que_cede_2:
	pop hl			;2d56   ; HL otra vez, como en 0x2D05
	ld de,0fff3h		;2d57   ; 13 menos, al sumarlo
	add hl,de			;2d5a   ; HL + 13 menos, al sumarlo
	djnz suelo_que_cede_1		;2d5b   ; repite desde 0x2D05, 3 vueltas: la fila de la sala
	ret			;2d5d   ; fin de suelo_que_cede
suelo_que_cede_3:
	dec (ix+008h)		;2d5e   ; lo que aguanta, uno menos
	jr z,suelo_que_cede_4		;2d61   ; si: adelante, a 0x2D65: sus marcas de pisar
	jr suelo_que_cede_2		;2d63   ; atras, a 0x2D56
suelo_que_cede_4:
	call quita_el_suelo		;2d65   ; sus marcas de pisar
	pop hl			;2d68   ; saca HL, que se guardo antes de llegar aqui
	set 7,(ix+000h)		;2d69   ; pone el bit 7: sus marcas
	ld a,007h		;2d6d   ; 7, para el efecto pedido
	ld (01591h),a		;2d6f   ; guarda el efecto pedido
	ret			;2d72   ; fin de suelo_que_cede
suelo_que_cae:		; Dibujo a dibujo
	ld a,(ix+002h)		;2d73   ; su ancho
	ld hl,02ddah		;2d76
	cp 002h		;2d79   ; su ancho: 2?
	jr z,suelo_que_cae_1		;2d7b   ; si: adelante, a 0x2D87: sus marcas
	ld hl,02de2h		;2d7d
	cp 003h		;2d80   ; su ancho: 3?
	jr z,suelo_que_cae_1		;2d82   ; si: adelante, a 0x2D87: sus marcas
	ld hl,02df1h		;2d84
suelo_que_cae_1:
	ld e,a			;2d87   ; su ancho, a E
	ld a,(ix+000h)		;2d88   ; sus marcas
	and 007h		;2d8b   ; sus marcas: solo los bits de 7
	ld b,a			;2d8d   ; sus marcas, a B
	inc b			;2d8e   ; sus marcas + 1
	ld d,000h		;2d8f   ; D a cero: solo cuenta E
suelo_que_cae_2:
	add hl,de			;2d91   ; HL + DE
	djnz suelo_que_cae_2		;2d92   ; repite desde 0x2D91, B vueltas
	ld a,(hl)			;2d94   ; lee el byte que toca
	cp 080h		;2d95   ; 0x80?
	jr z,suelo_que_cae_6		;2d97   ; si: adelante, a 0x2DD6: las marcas de la sala
	ld c,(ix+003h)		;2d99   ; su columna
	sla c		;2d9c   ; su columna: x 2
	sla c		;2d9e   ; su columna: x 2
	sla c		;2da0   ; su columna: x 2
	ld b,(ix+004h)		;2da2   ; su linea
	push hl			;2da5   ; guarda HL mientras llama a linea_del_bufer_en_puntos
	call linea_del_bufer_en_puntos		;2da6   ; igual, con la columna en puntos
	ex de,hl			;2da9   ; HL pasa a DE: igual, con la columna en puntos
	pop hl			;2daa   ; HL otra vez: su ancho
	ld b,(ix+002h)		;2dab   ; su ancho
suelo_que_cae_3:
	push bc			;2dae   ; guarda BC mientras llama a dibujo_de_la_pieza y puntos_de_una_pieza
	push hl			;2daf   ; guarda HL mientras llama a dibujo_de_la_pieza y puntos_de_una_pieza
	push de			;2db0   ; guarda DE mientras llama a dibujo_de_la_pieza y puntos_de_una_pieza
	ld a,(hl)			;2db1   ; lee el byte que toca
	cp 0ffh		;2db2   ; es 0xFF?
	jr z,suelo_que_cae_5		;2db4   ; si: adelante, a 0x2DC7
	call dibujo_de_la_pieza		;2db6   ; 144 bytes cada una
	cp 030h		;2db9   ; 0x30?
	jr nz,suelo_que_cae_4		;2dbb   ; no: adelante, a 0x2DC4: 32 lineas
	push hl			;2dbd   ; guarda HL: hace falta para otra cosa (32 lineas)
	ld hl,0fe80h		;2dbe   ; 0xFE80: a lo que se suma
	add hl,de			;2dc1   ; 0xFE80: a lo que se suma + DE
	ex de,hl			;2dc2   ; HL pasa a DE, y al reves
	pop hl			;2dc3   ; HL otra vez: 32 lineas
suelo_que_cae_4:
	call puntos_de_una_pieza		;2dc4   ; 32 lineas
suelo_que_cae_5:
	pop de			;2dc7   ; DE otra vez, como en 0x2DB0
	ld hl,00004h		;2dc8   ; 4: a lo que se suma
	add hl,de			;2dcb   ; 4: a lo que se suma + DE
	ex de,hl			;2dcc   ; HL pasa a DE, y al reves
	pop hl			;2dcd   ; HL otra vez: sus marcas, uno mas
	inc hl			;2dce   ; HL al byte siguiente, para la proxima
	pop bc			;2dcf   ; BC otra vez: sus marcas, uno mas
	djnz suelo_que_cae_3		;2dd0   ; repite desde 0x2DAE, B vueltas
	inc (ix+000h)		;2dd2   ; sus marcas, uno mas
	ret			;2dd5   ; fin de suelo_que_cae
suelo_que_cae_6:
	ld hl,01b40h		;2dd6   ; las marcas de la sala
	res 0,(hl)		;2dd9   ; quita el bit 0 de las marcas de la sala
	ret			;2ddb   ; fin de suelo_que_cae

; ----------------------------------------------------------------------
; DATOS dibujos_del_suelo_que_cae: Para dos, tres o cuatro casillas
;   0x2ddc..0x2e0a  (46 bytes)
DATA_dibujos_del_suelo_que_cae:
	defb 030h,030h,031h,031h,032h,032h,000h,000h,080h,0ffh,030h,0ffh,030h,031h,030h,031h	; 2ddc  001122....0.0101
	defb 032h,031h,032h,000h,032h,000h,000h,000h,080h,0ffh,030h,030h,0ffh,030h,031h,031h	; 2dec  212.2.....00.011
	defb 030h,031h,032h,032h,031h,032h,000h,000h,032h,000h,000h,000h,000h,080h	; 2dfc  012212..2.....

; ======================================================================
; CODIGO 0x2e0a..0x3044  (570 bytes)
; ======================================================================


mueve_las_nubes:		; Catorce, de sala en sala
	ld b,00eh		;2e0a   ; 14 vueltas
	ld ix,01d0dh		;2e0c   ; las nubes
mueve_las_nubes_1:
	push bc			;2e10   ; guarda BC mientras llama a pinta_los_colores_de_la_figura y pinta_los_puntos_con_mascara
	ld a,(ix+005h)		;2e11   ; sus marcas
	bit 6,a		;2e14   ; bit 6 de sus marcas?
	jr nz,mueve_las_nubes_4		;2e16   ; si: adelante, a 0x2E6C
	bit 7,a		;2e18   ; bit 7 de sus marcas?
	jp nz,mueve_las_nubes_9		;2e1a   ; si: adelante, a 0x2EBB: lo que lleva estallando
	bit 0,a		;2e1d   ; bit 0 de sus marcas?
	jr nz,mueve_las_nubes_5		;2e1f   ; si: adelante, a 0x2E75: la columna del nube
	ld a,(ix+000h)		;2e21   ; la columna del nube
	sub 004h		;2e24   ; la columna del nube - 4
	jr c,mueve_las_nubes_8		;2e26   ; si: adelante, a 0x2EA2: la columna de su sala
mueve_las_nubes_2:
	ld (ix+000h),a		;2e28   ; guarda la columna del nube
mueve_las_nubes_3:
	ld a,(01fe0h)		;2e2b   ; la columna de la sala
	cp (ix+002h)		;2e2e   ; la columna de su sala
	jr nz,mueve_las_nubes_4		;2e31   ; no: adelante, a 0x2E6C
	ld a,(01fe1h)		;2e33   ; la fila de la sala
	cp (ix+003h)		;2e36   ; la fila de su sala
	jr nz,mueve_las_nubes_4		;2e39   ; no: adelante, a 0x2E6C
	ld hl,017fah		;2e3b
	ld (01fd9h),hl		;2e3e   ; guarda las posturas que tocan
	ld c,(ix+000h)		;2e41   ; la columna del nube
	ld b,(ix+001h)		;2e44   ; su linea
	ld l,010h		;2e47
	ld h,008h		;2e49
	ld de,07a94h		;2e4b   ; sin mascara
	push ix		;2e4e   ; guarda IX mientras llama a pinta_los_colores_de_la_figura y pinta_los_puntos_con_mascara
	ld ix,01b3ch		;2e50   ; cuantos tramos de lava hay
	ld (ix+000h),000h		;2e54   ; la columna del nube, a cero
	ld (ix+001h),000h		;2e58   ; su linea, a cero
	push ix		;2e5c   ; guarda IX mientras llama a pinta_los_colores_de_la_figura
	ld ix,03b4fh		;2e5e
	call pinta_los_colores_de_la_figura		;2e62   ; sin tocar los del fondo que no toca
	pop ix		;2e65   ; IX otra vez: -
	call pinta_los_puntos_con_mascara		;2e67   ; -
	pop ix		;2e6a   ; IX otra vez, como en 0x2E4E
mueve_las_nubes_4:
	ld de,00006h		;2e6c   ; 6: para sumarlo
	add ix,de		;2e6f   ; IX, 6 mas: a lo que sigue
	pop bc			;2e71   ; BC otra vez, como en 0x2E10
	djnz mueve_las_nubes_1		;2e72   ; repite desde 0x2E10, 14 vueltas: sus marcas
	ret			;2e74   ; fin de mueve_las_nubes
mueve_las_nubes_5:
	ld a,(ix+000h)		;2e75   ; la columna del nube
	add a,004h		;2e78   ; la columna del nube + 4
	cp 0bfh		;2e7a   ; la columna del nube: 0xBF?
	jr nc,mueve_las_nubes_6		;2e7c   ; no: adelante, a 0x2E80: la columna de su sala
	jr mueve_las_nubes_2		;2e7e   ; atras, a 0x2E28: la columna del nube
mueve_las_nubes_6:
	ld c,(ix+002h)		;2e80   ; la columna de su sala
	ld b,(ix+003h)		;2e83   ; la fila de su sala
	inc c			;2e86   ; la columna de su sala + 1
	call sala_del_plano		;2e87   ; HL, su byte en el plano de 22 por 27
	ld a,(hl)			;2e8a   ; lee el byte que toca
	cp 0ffh		;2e8b   ; es 0xFF?
	jr z,mueve_las_nubes_7		;2e8d   ; si: adelante, a 0x2E98: sus marcas
	inc (ix+002h)		;2e8f   ; la columna de su sala, uno mas
	ld (ix+000h),000h		;2e92   ; la columna del nube, a cero
	jr mueve_las_nubes_3		;2e96   ; atras, a 0x2E2B: la columna de la sala
mueve_las_nubes_7:
	ld a,001h		;2e98   ; 1, para sus marcas
	xor (ix+005h)		;2e9a   ; sus marcas
	ld (ix+005h),a		;2e9d   ; guarda sus marcas
	jr mueve_las_nubes_3		;2ea0   ; atras, a 0x2E2B: la columna de la sala
mueve_las_nubes_8:
	ld c,(ix+002h)		;2ea2   ; la columna de su sala
	ld b,(ix+003h)		;2ea5   ; la fila de su sala
	dec c			;2ea8   ; la columna de su sala - 1
	call sala_del_plano		;2ea9   ; HL, su byte en el plano de 22 por 27
	ld a,(hl)			;2eac   ; lee el byte que toca
	cp 0ffh		;2ead   ; es 0xFF?
	jr z,mueve_las_nubes_7		;2eaf   ; si: atras, a 0x2E98: sus marcas
	dec (ix+002h)		;2eb1   ; la columna de su sala, uno menos
	ld (ix+000h),0c0h		;2eb4   ; la columna del nube: 0xC0
	jp mueve_las_nubes_3		;2eb8   ; atras, a 0x2E2B: la columna de la sala
mueve_las_nubes_9:
	ld a,(ix+004h)		;2ebb   ; lo que lleva estallando
	cp 003h		;2ebe   ; lo que lleva estallando: 3?
	jr nz,mueve_las_nubes_10		;2ec0   ; no: adelante, a 0x2EC9: lo que lleva estallando, uno mas
	set 6,(ix+005h)		;2ec2   ; pone el bit 6: sus marcas
	jp mueve_las_nubes_4		;2ec6   ; atras, a 0x2E6C
mueve_las_nubes_10:
	inc (ix+004h)		;2ec9   ; lo que lleva estallando, uno mas
	ld a,(01fe0h)		;2ecc   ; la columna de la sala
	cp (ix+002h)		;2ecf   ; la columna de su sala
	jp nz,mueve_las_nubes_4		;2ed2   ; no: atras, a 0x2E6C
	ld a,(01fe1h)		;2ed5   ; la fila de la sala
	cp (ix+003h)		;2ed8   ; la fila de su sala
	jp nz,mueve_las_nubes_4		;2edb   ; no: atras, a 0x2E6C
	ld a,(ix+004h)		;2ede   ; lo que lleva estallando
	rlca			;2ee1   ; los bits altos, abajo: lo que lleva estallando
	ld e,a			;2ee2   ; lo que lleva estallando, a E
	ld d,000h		;2ee3   ; D a cero: solo cuenta E
	ld hl,01d07h		;2ee5   ; -
	add hl,de			;2ee8   ; - + DE
	ld e,(hl)			;2ee9   ; E, byte bajo de -
	inc hl			;2eea   ; HL al byte siguiente de -
	ld d,(hl)			;2eeb   ; D, byte alto de -
	ld c,(ix+000h)		;2eec   ; la columna del nube
	ld b,(ix+001h)		;2eef   ; su linea
	ld l,010h		;2ef2
	ld h,002h		;2ef4
	call pinta_con_mascara		;2ef6   ; corrida lo que haga falta
	jp mueve_las_nubes_4		;2ef9   ; atras, a 0x2E6C
le_toca_una_nube:		; A los tres
	ld hl,01de9h		;2efc   ; la fila de la sala de Lidenbrock
	call toca_a_uno		;2eff   ; le apaga la linterna y le quita energia
	ld hl,01df6h		;2f02
	call toca_a_uno		;2f05   ; le apaga la linterna y le quita energia
	ld hl,01e03h		;2f08
toca_a_uno:		; Le apaga la linterna y le quita energia
	ld b,00eh		;2f0b   ; 14 vueltas
	ld ix,01d0dh		;2f0d   ; las nubes
toca_a_uno_1:
	bit 6,(ix+005h)		;2f11   ; mira el bit 6: sus marcas
	jr nz,toca_a_uno_2		;2f15   ; no: adelante, a 0x2F25
	ld a,(ix+003h)		;2f17   ; la fila de su sala
	cp (hl)			;2f1a   ; la fila de su sala, contra .
	jr nz,toca_a_uno_2		;2f1b   ; no: adelante, a 0x2F25
	dec hl			;2f1d   ; HL, al byte de antes
	ld a,(ix+002h)		;2f1e   ; la columna de su sala
	cp (hl)			;2f21   ; la columna de su sala, contra .
	jr z,toca_a_uno_3		;2f22   ; si: adelante, a 0x2F2D: su linea
	inc hl			;2f24   ; HL al byte siguiente, para la proxima
toca_a_uno_2:
	ld de,00006h		;2f25   ; 6: para sumarlo
	add ix,de		;2f28   ; IX, 6 mas: a lo que sigue
	djnz toca_a_uno_1		;2f2a   ; repite desde 0x2F11, 14 vueltas: mira el bit 6: sus marcas
	ret			;2f2c   ; fin de toca_a_uno
toca_a_uno_3:
	dec hl			;2f2d   ; HL, al byte de antes
	ld a,(ix+001h)		;2f2e   ; su linea
	add a,008h		;2f31   ; su linea + 8
	cp (hl)			;2f33   ; su linea, contra .
	ret c			;2f34   ; sale de toca_a_uno si es menor
	sub (hl)			;2f35   ; su linea - .
	cp 02ch		;2f36   ; 0x2C?
	ret nc			;2f38   ; sale de toca_a_uno si es mayor o igual
	dec hl			;2f39   ; HL, al byte de antes
	ld a,(hl)			;2f3a   ; lee el byte que toca: la columna del nube
	cp (ix+000h)		;2f3b   ; la columna del nube
	ret c			;2f3e   ; sale de toca_a_uno si es menor (la columna del nube)
	sub (ix+000h)		;2f3f   ; la columna del nube
	cp 008h		;2f42   ; 8?
	ret nc			;2f44   ; sale de toca_a_uno si es mayor o igual (la columna del nube)
	ld de,00009h		;2f45   ; 9: para sumarlo
	add hl,de			;2f48   ; HL + 9: para sumarlo
	bit 5,(hl)		;2f49   ; bit 5 de 9: para sumarlo?
	ret z			;2f4b   ; sale de toca_a_uno si es cero
	ld de,0fff7h		;2f4c   ; 9 menos, al sumarlo
	add hl,de			;2f4f   ; 9: para sumarlo + 9 menos, al sumarlo
	push hl			;2f50   ; HL pasa a IX
	pop ix		;2f51   ; y ya esta en IX
	res 5,(ix+009h)		;2f53
	ld c,028h		;2f57
le_quita_energia:		; C puntos; con el truco, un RET
	ld a,(ix+006h)		;2f59   ; su energia
	sub c			;2f5c   ; su energia - C
	jp c,sin_energia		;2f5d   ; si: -
	jp z,sin_energia		;2f60   ; si: -
	ld (ix+006h),a		;2f63   ; guarda su energia
	ret			;2f66   ; fin de le_quita_energia
busca_los_geiseres:		; En las marcas de la sala
	xor a			;2f67   ; A a cero, para cuantos geiseres hay
	ld (01b3ah),a		;2f68   ; guarda cuantos geiseres hay
	ld hl,02384h		;2f6b
	ld de,0a076h		;2f6e   ; los geiseres
	ld c,002h		;2f71
busca_los_geiseres_1:
	ld b,008h		;2f73   ; 8 vueltas
busca_los_geiseres_2:
	bit 7,(hl)		;2f75   ; bit 7 de lo que hay en HL?
	jr z,busca_los_geiseres_3		;2f77   ; no: adelante, a 0x2F98
	ld a,b			;2f79   ; 8 vueltas, a A
	dec a			;2f7a   ; 8 vueltas - 1
	rlca			;2f7b   ; 8 vueltas: gira a la izquierda
	rlca			;2f7c   ; 8 vueltas: gira a la izquierda
	rlca			;2f7d   ; 8 vueltas: gira a la izquierda
	rlca			;2f7e   ; 8 vueltas: gira a la izquierda
	rlca			;2f7f   ; 8 vueltas: gira a la izquierda
	ld (de),a			;2f80   ; lo guarda en los geiseres
	inc de			;2f81   ; DE al byte siguiente de los geiseres
	ld a,c			;2f82
	inc a			;2f83
	inc a			;2f84
	rlca			;2f85   ; A: gira a la izquierda
	rlca			;2f86   ; A: gira a la izquierda
	rlca			;2f87   ; A: gira a la izquierda
	rlca			;2f88   ; A: gira a la izquierda
	rlca			;2f89   ; A: gira a la izquierda
	ld (de),a			;2f8a   ; lo guarda en los geiseres
	inc de			;2f8b   ; DE al byte siguiente de los geiseres
	xor a			;2f8c   ; A a cero, y sin acarreo
	ld (de),a			;2f8d   ; lo guarda en los geiseres
	inc de			;2f8e   ; DE al byte siguiente de los geiseres
	ld (de),a			;2f8f   ; lo guarda en los geiseres
	inc de			;2f90   ; DE al byte siguiente de los geiseres
	ld a,(01b3ah)		;2f91   ; cuantos geiseres hay
	inc a			;2f94   ; cuantos geiseres hay + 1
	ld (01b3ah),a		;2f95   ; guarda cuantos geiseres hay
busca_los_geiseres_3:
	dec hl			;2f98   ; HL, al byte de antes
	djnz busca_los_geiseres_2		;2f99   ; repite desde 0x2F75, 8 vueltas
	dec c			;2f9b
	jr nz,busca_los_geiseres_1		;2f9c   ; no: atras, a 0x2F73: 8 vueltas
	ret			;2f9e   ; fin de busca_los_geiseres
mueve_los_geiseres:		; -
	ld a,(01b3ah)		;2f9f   ; cuantos geiseres hay
	and a			;2fa2   ; es cero? (cuantos geiseres hay)
	ret z			;2fa3   ; sale de mueve_los_geiseres si es cero: cuantos geiseres hay
	ld b,a			;2fa4
	ld ix,0a076h		;2fa5   ; los geiseres
mueve_los_geiseres_1:
	push bc			;2fa9   ; guarda BC: hace falta para otra cosa (lo que espera)
	ld a,(ix+003h)		;2faa   ; lo que espera
	and a			;2fad   ; es cero? (lo que espera)
	jr z,mueve_los_geiseres_3		;2fae   ; si: adelante, a 0x2FBC: su dibujo
	dec (ix+003h)		;2fb0   ; lo que espera, uno menos
mueve_los_geiseres_2:
	ld de,00004h		;2fb3   ; 4: para sumarlo
	add ix,de		;2fb6   ; IX, 4 mas: a lo que sigue
	pop bc			;2fb8   ; BC otra vez, como en 0x2FA9
	djnz mueve_los_geiseres_1		;2fb9   ; repite desde 0x2FA9, B vueltas: lo que espera
	ret			;2fbb   ; fin de mueve_los_geiseres
mueve_los_geiseres_3:
	ld a,(ix+002h)		;2fbc   ; su dibujo
	add a,a			;2fbf   ; x 2: su dibujo
	ld c,a			;2fc0   ; su dibujo + su dibujo, a C
	add a,a			;2fc1   ; x 2: su dibujo
	add a,c			;2fc2   ; su dibujo + su dibujo + su dibujo + su + su dibujo + su dibujo
	ld c,a			;2fc3   ; su dibujo + su dibujo + su + su dibujo + su dibujo, a C
	ld b,000h		;2fc4   ; B a cero: solo cuenta C
	ld hl,01cb7h		;2fc6   ; cinco
	add hl,bc			;2fc9   ; cinco + BC
	ld a,(hl)			;2fca   ; lee cinco
	add a,(ix+000h)		;2fcb   ; la columna del geiser
	ld c,a			;2fce   ; cinco, a C
	inc hl			;2fcf   ; HL al byte siguiente de cinco
	ld a,(hl)			;2fd0   ; lee cinco
	add a,(ix+001h)		;2fd1   ; su linea
	ld b,a			;2fd4   ; cinco, a B
	inc hl			;2fd5   ; HL al byte siguiente de cinco
	ld e,(hl)			;2fd6   ; E, byte bajo de cinco
	inc hl			;2fd7   ; HL al byte siguiente de cinco
	ld d,(hl)			;2fd8   ; D, byte alto de cinco
	inc hl			;2fd9   ; HL al byte siguiente de cinco
	ld a,(hl)			;2fda   ; lee cinco
	inc hl			;2fdb   ; HL al byte siguiente de cinco
	ld l,(hl)			;2fdc   ; L, de cinco
	ld h,a			;2fdd   ; cinco, a H
	call pinta_con_mascara		;2fde   ; corrida lo que haga falta
	inc (ix+002h)		;2fe1   ; su dibujo, uno mas
	ld a,004h		;2fe4
	cp (ix+002h)		;2fe6   ; su dibujo
	jr nc,mueve_los_geiseres_2		;2fe9   ; no: atras, a 0x2FB3
	ld (ix+002h),000h		;2feb   ; su dibujo, a cero
	call numero_al_azar		;2fef   ; sumando bytes de la memoria de 0x2000 a 0x3FFF
	and 002h		;2ff2   ; A: solo los bits de 2
	add a,a			;2ff4   ; el azar: 0 o 2, por dos
	add a,a			;2ff5   ; por cuatro
	add a,a			;2ff6   ; 0 o 16
	add a,002h		;2ff7   ; A + 2
	ld (ix+003h),a		;2ff9   ; guarda lo que espera
	jr mueve_los_geiseres_2		;2ffc   ; atras, a 0x2FB3
busca_a_la_arana:		; En la lista de seis salas
	xor a			;2ffe   ; A a cero, para si hay arana en la sala
	ld (01785h),a		;2fff   ; guarda si hay arana en la sala
	ld b,006h		;3002   ; 6 vueltas
	ld ix,01c54h		;3004   ; seis
	ld de,00008h		;3008
busca_a_la_arana_1:
	ld a,(01fe0h)		;300b   ; la columna de la sala
	cp (ix+000h)		;300e   ; la columna de su sala
	jr nz,busca_a_la_arana_2		;3011   ; no: adelante, a 0x303F
	ld a,(01fe1h)		;3013   ; la fila de la sala
	cp (ix+001h)		;3016   ; la fila de su sala
	jr nz,busca_a_la_arana_2		;3019   ; no: adelante, a 0x303F
	bit 2,(ix+004h)		;301b   ; mira el bit 2: sus marcas
	ret nz			;301f   ; sale de busca_a_la_arana si no es cero: mira el bit 2: sus marcas
	push ix		;3020   ; IX pasa a HL
	pop hl			;3022   ; y ya esta en HL
	ld (01c43h),hl		;3023   ; guarda la ficha de la arana de esta sala
	ld de,09d9ch		;3026   ; la ficha de la arana
	ld bc,00008h		;3029   ; 8 bytes
	ldir		;302c   ; copia BC bytes de HL a DE en: la ficha de la arana
	xor a			;302e   ; A a cero, para si hay arana en la sala
	ld (de),a			;302f   ; lo guarda en la ficha de la arana
	inc de			;3030   ; DE al byte siguiente de la ficha de la arana
	cpl			;3031
	ld (01785h),a		;3032   ; guarda si hay arana en la sala
	ld a,(ix+005h)		;3035   ; cuanto se mueve
	ld (de),a			;3038   ; lo guarda en la ficha de la arana
	ld a,00eh		;3039   ; 0x0E, para los disparos que aguanta la arana
	ld (03044h),a		;303b   ; guarda los disparos que aguanta la arana
	ret			;303e   ; fin de busca_a_la_arana
busca_a_la_arana_2:
	add ix,de		;303f   ; IX + DE
	djnz busca_a_la_arana_1		;3041   ; repite desde 0x300B, 6 vueltas: la columna de la sala
	ret			;3043   ; fin de busca_a_la_arana

; ----------------------------------------------------------------------
; DATOS disparos_que_aguanta: La arana: catorce
;   0x3044..0x3045  (1 bytes)
DATA_disparos_que_aguanta:
	defb 00eh	; 3044

; ======================================================================
; CODIGO 0x3045..0x30f9  (180 bytes)
; ======================================================================


mueve_a_la_arana:		; Va y viene, y cae a los catorce disparos
	ld a,(01785h)		;3045   ; si hay arana en la sala
	and a			;3048   ; es cero? (si hay arana en la sala)
	ret z			;3049   ; sale de mueve_a_la_arana si es cero: si hay arana en la sala
	ld hl,017eah		;304a
	ld (01fd9h),hl		;304d   ; guarda las posturas que tocan
	ld ix,09d9ch		;3050   ; la ficha de la arana
	bit 1,(ix+004h)		;3054   ; mira el bit 1: sus marcas
	ret z			;3058   ; sale de mueve_a_la_arana si es cero: mira el bit 1: sus marcas
	ld l,(ix+000h)		;3059   ; la columna de su sala
	ld h,(ix+001h)		;305c   ; la fila de su sala
	ld e,(ix+002h)		;305f   ; su columna
	ld d,(ix+003h)		;3062   ; su linea
	ld c,014h		;3065
	call le_da_una_bala		;3067   ; con acarreo si alguna cae a menos de C puntos
	jr nc,mueve_a_la_arana_1		;306a   ; no: adelante, a 0x3084: la cuenta de la arana
	ld hl,03044h		;306c   ; los disparos que aguanta la arana
	dec (hl)			;306f   ; los disparos que aguanta la arana - 1
	ld a,(hl)			;3070   ; lee los disparos que aguanta la arana
	jr nz,mueve_a_la_arana_1		;3071   ; no: adelante, a 0x3084: la cuenta de la arana
	ld ix,(01c43h)		;3073   ; la ficha de la arana de esta sala
	set 2,(ix+004h)		;3077   ; pone el bit 2: sus marcas
	xor a			;307b   ; A a cero, para si hay arana en la sala
	ld (01785h),a		;307c   ; guarda si hay arana en la sala
	inc a			;307f
	ld (01591h),a		;3080   ; guarda el efecto pedido
	ret			;3083   ; fin de mueve_a_la_arana
mueve_a_la_arana_1:
	ld a,(030f9h)		;3084   ; la cuenta de la arana
	inc a			;3087   ; la cuenta de la arana + 1
	and 003h		;3088   ; la cuenta de la arana: solo los bits de 3
	ld (030f9h),a		;308a   ; guarda la cuenta de la arana
	jr z,mueve_a_la_arana_3		;308d   ; si: adelante, a 0x3099: mira el bit 3: sus marcas
mueve_a_la_arana_2:
	ld hl,01c84h		;308f   ; -
	ld a,(ix+008h)		;3092   ; su dibujo
	and 003h		;3095   ; su dibujo: solo los bits de 3
	jr mueve_a_la_arana_6		;3097   ; adelante, a 0x30BE
mueve_a_la_arana_3:
	bit 3,(ix+004h)		;3099   ; mira el bit 3: sus marcas
	jr nz,mueve_a_la_arana_2		;309d   ; no: atras, a 0x308F: -
	ld a,(ix+002h)		;309f   ; su columna
	bit 0,(ix+004h)		;30a2   ; mira el bit 0: sus marcas
	jr z,mueve_a_la_arana_9		;30a6   ; si: adelante, a 0x30F5
	add a,004h		;30a8   ; su columna + 4
mueve_a_la_arana_4:
	ld (ix+002h),a		;30aa   ; guarda su columna
	dec (ix+009h)		;30ad   ; lo que le queda de andar, uno menos
	jr z,mueve_a_la_arana_8		;30b0   ; si: adelante, a 0x30E5: sus marcas
mueve_a_la_arana_5:
	ld hl,01c84h		;30b2   ; -
	ld a,(ix+008h)		;30b5   ; su dibujo
	inc a			;30b8   ; su dibujo + 1
	and 003h		;30b9   ; su dibujo: solo los bits de 3
	ld (ix+008h),a		;30bb   ; guarda su dibujo
mueve_a_la_arana_6:
	add a,a			;30be   ; su dibujo + su dibujo
	add a,l			;30bf   ; su dibujo + su dibujo + -, byte bajo
	ld l,a			;30c0   ; su dibujo + su dibujo + -, byte bajo, a L
	jr nc,mueve_a_la_arana_7		;30c1   ; no: adelante, a 0x30C4: su columna
	inc h			;30c3
mueve_a_la_arana_7:
	ld e,(hl)			;30c4   ; E, byte bajo: su columna
	inc hl			;30c5   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;30c6   ; D, byte alto: su columna
	ld c,(ix+002h)		;30c7   ; su columna
	ld b,(ix+003h)		;30ca   ; su linea
	ld hl,00820h		;30cd
	ld a,(ix+004h)		;30d0   ; sus marcas
	ld (01b45h),a		;30d3   ; guarda hacia donde mira la arana
	ld a,(ix+008h)		;30d6   ; su dibujo
	and 003h		;30d9   ; su dibujo: solo los bits de 3
	ld (01b44h),a		;30db   ; guarda el dibujo de la arana
	ld ix,01b3ch		;30de   ; cuantos tramos de lava hay
	jp pinta_la_figura		;30e2   ; con su trozo de colores
mueve_a_la_arana_8:
	ld a,001h		;30e5   ; 1, para sus marcas
	xor (ix+004h)		;30e7   ; sus marcas
	ld (ix+004h),a		;30ea   ; guarda sus marcas
	ld a,(ix+005h)		;30ed   ; cuanto se mueve
	ld (ix+009h),a		;30f0   ; guarda lo que le queda de andar
	jr mueve_a_la_arana_5		;30f3   ; atras, a 0x30B2: -
mueve_a_la_arana_9:
	sub 004h		;30f5   ; su columna - 4
	jr mueve_a_la_arana_4		;30f7   ; atras, a 0x30AA: su columna

; ----------------------------------------------------------------------
; DATOS cuenta_de_la_arana: -
;   0x30f9..0x30fa  (1 bytes)
DATA_cuenta_de_la_arana:
	defb 000h	; 30f9

; ======================================================================
; CODIGO 0x30fa..0x343f  (837 bytes)
; ======================================================================


mueve_los_murcielagos:		; Veintidos, por toda la cueva
	ld ix,01ed3h		;30fa   ; los murcielagos
	ld b,016h		;30fe
mueve_los_murcielagos_1:
	push bc			;3100   ; guarda BC mientras llama a le_da_una_bala y muerde_el_murcielago
	bit 0,(ix+000h)		;3101   ; mira el bit 0: sus marcas
	jp nz,mueve_los_murcielagos_8		;3105   ; no: adelante, a 0x31C6
	ld e,(ix+003h)		;3108   ; su columna
	ld d,(ix+004h)		;310b   ; su linea
	ld l,(ix+005h)		;310e   ; la columna de su sala
	ld h,(ix+006h)		;3111   ; la fila de su sala
	ld c,008h		;3114
	call le_da_una_bala		;3116   ; con acarreo si alguna cae a menos de C puntos
	jr nc,mueve_los_murcielagos_2		;3119   ; no: adelante, a 0x3127: un golpe a cada uno que pille
	set 0,(ix+000h)		;311b   ; pone el bit 0: sus marcas
	ld a,000h		;311f   ; 0, para el efecto pedido
	ld (01591h),a		;3121   ; guarda el efecto pedido
	jp mueve_los_murcielagos_8		;3124   ; adelante, a 0x31C6
mueve_los_murcielagos_2:
	call muerde_el_murcielago		;3127   ; un golpe a cada uno que pille
	bit 1,(ix+000h)		;312a   ; mira el bit 1: sus marcas
	jr nz,mueve_los_murcielagos_7		;312e   ; no: adelante, a 0x318B: la columna de la sala
	ld a,(ix+001h)		;3130   ; que vuelo sigue
mueve_los_murcielagos_3:
	add a,a			;3133   ; que vuelo sigue + que vuelo sigue
	ld e,a			;3134   ; que vuelo sigue + que vuelo sigue, a E
	ld d,000h		;3135   ; D a cero: solo cuenta E
	ld hl,01fb1h		;3137   ; -
	add hl,de			;313a   ; - + DE
	ld e,(hl)			;313b   ; E, byte bajo de -
	inc hl			;313c   ; HL al byte siguiente de -
	ld d,(hl)			;313d   ; D, byte alto de -
	ld h,000h		;313e
	ld a,(ix+008h)		;3140   ; lo que queda de este trozo
	and a			;3143   ; es cero? (lo que queda de este trozo)
	jr nz,mueve_los_murcielagos_4		;3144   ; no: adelante, a 0x315B: por donde va el vuelo
	ld a,(ix+002h)		;3146   ; por donde va el vuelo
	add a,003h		;3149   ; por donde va el vuelo + 3
	ld (ix+002h),a		;314b   ; guarda por donde va el vuelo
	ld l,a			;314e   ; por donde va el vuelo, a L
	add hl,de			;314f   ; HL + DE
	ld a,(hl)			;3150   ; lee el byte que toca
	cp 0ffh		;3151   ; es 0xFF?
	jp z,mueve_los_murcielagos_9		;3153   ; si: adelante, a 0x31D1: por donde va el vuelo, a cero
	ld (ix+008h),a		;3156   ; guarda lo que queda de este trozo
	jr mueve_los_murcielagos_5		;3159   ; adelante, a 0x315F: lo que queda de este trozo, uno menos
mueve_los_murcielagos_4:
	ld l,(ix+002h)		;315b   ; por donde va el vuelo
	add hl,de			;315e   ; HL + DE
mueve_los_murcielagos_5:
	dec (ix+008h)		;315f   ; lo que queda de este trozo, uno menos
	inc hl			;3162   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;3163   ; lee el byte que toca: su columna
	add a,(ix+003h)		;3164   ; su columna
	cp 0e8h		;3167   ; 0xE8?
	jp nc,cambia_de_sala_volando		;3169   ; no: -
	ld (ix+003h),a		;316c   ; guarda su columna
	ld a,(hl)			;316f   ; lee el byte que toca
	and a			;3170   ; mira si A es cero
	jr z,mueve_los_murcielagos_6		;3171   ; si: adelante, a 0x317F: su linea
	res 7,(ix+000h)		;3173   ; quita el bit 7: sus marcas
	and 080h		;3177   ; A: solo los bits de 0x80
	or (ix+000h)		;3179   ; sus marcas
	ld (ix+000h),a		;317c   ; guarda sus marcas
mueve_los_murcielagos_6:
	inc hl			;317f   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;3180   ; lee el byte que toca: su linea
	add a,(ix+004h)		;3181   ; su linea
	cp 070h		;3184   ; 0x70?
	jr nc,cambia_de_sala_volando		;3186   ; no: -
	ld (ix+004h),a		;3188   ; guarda su linea
mueve_los_murcielagos_7:
	ld a,(01fe0h)		;318b   ; la columna de la sala
	cp (ix+005h)		;318e   ; la columna de su sala
	jr nz,mueve_los_murcielagos_8		;3191   ; no: adelante, a 0x31C6
	ld a,(01fe1h)		;3193   ; la fila de la sala
	cp (ix+006h)		;3196   ; la fila de su sala
	jr nz,mueve_los_murcielagos_8		;3199   ; no: adelante, a 0x31C6
	ld a,(ix+007h)		;319b   ; su dibujo
	inc a			;319e   ; su dibujo + 1
	and 003h		;319f   ; su dibujo: solo los bits de 3
	ld (ix+007h),a		;31a1   ; guarda su dibujo
	add a,a			;31a4   ; su dibujo + su dibujo
	ld e,a			;31a5   ; su dibujo + su dibujo, a E
	ld d,000h		;31a6   ; D a cero: solo cuenta E
	ld hl,01f99h		;31a8   ; -
	add hl,de			;31ab   ; - + DE
	ld e,(hl)			;31ac   ; E, byte bajo de -
	inc hl			;31ad   ; HL al byte siguiente de -
	ld d,(hl)			;31ae   ; D, byte alto de -
	ld hl,00310h		;31af
	bit 7,(ix+000h)		;31b2   ; mira el bit 7: sus marcas
	push ix		;31b6   ; guarda IX mientras llama a gira_la_figura y pinta_con_mascara
	call nz,gira_la_figura		;31b8   ; con la tabla de bytes girados
	ld c,(ix+003h)		;31bb   ; su columna
	ld b,(ix+004h)		;31be   ; su linea
	call pinta_con_mascara		;31c1   ; corrida lo que haga falta
	pop ix		;31c4   ; IX otra vez, como en 0x31B6
mueve_los_murcielagos_8:
	pop bc			;31c6   ; BC otra vez, como en 0x3100
	ld de,00009h		;31c7   ; 9: para sumarlo
	add ix,de		;31ca   ; IX, 9 mas: a lo que sigue
	dec b			;31cc
	jp nz,mueve_los_murcielagos_1		;31cd   ; no: atras, a 0x3100: mira el bit 0: sus marcas
	ret			;31d0   ; fin de mueve_los_murcielagos
mueve_los_murcielagos_9:
	ld (ix+002h),000h		;31d1   ; por donde va el vuelo, a cero
	ld a,(ix+001h)		;31d5   ; que vuelo sigue
	cp 004h		;31d8   ; que vuelo sigue: 4?
	jr nc,mueve_los_murcielagos_10		;31da   ; no: adelante, a 0x31F3: sumando bytes de la memoria
	add a,a			;31dc   ; x 4: que vuelo sigue
	add a,a			;31dd   ; x 4: que vuelo sigue
	ld e,a			;31de   ; que vuelo sigue + que vuelo + que vuelo sigue +, a E
	ld d,000h		;31df   ; D a cero: solo cuenta E
	ld hl,01fa1h		;31e1   ; que vuelo puede seguir a cada uno
	add hl,de			;31e4   ; que vuelo puede seguir a cada uno + DE
	call numero_al_azar		;31e5   ; sumando bytes de la memoria de 0x2000 a 0x3FFF
	and 003h		;31e8   ; A: solo los bits de 3
	ld e,a			;31ea
	add hl,de			;31eb   ; HL + DE
	ld a,(hl)			;31ec   ; lee el byte que toca: que vuelo sigue
	ld (ix+001h),a		;31ed   ; guarda que vuelo sigue
	jp mueve_los_murcielagos_3		;31f0   ; atras, a 0x3133: -
mueve_los_murcielagos_10:
	call numero_al_azar		;31f3   ; sumando bytes de la memoria de 0x2000 a 0x3FFF
	and 007h		;31f6   ; A: solo los bits de 7
	add a,004h		;31f8   ; A + 4
	ld (ix+001h),a		;31fa   ; guarda que vuelo sigue
	jp mueve_los_murcielagos_3		;31fd   ; atras, a 0x3133: -
cambia_de_sala_volando:		; -
	ld (ix+002h),000h		;3200   ; por donde va el vuelo, a cero
	ld (ix+008h),000h		;3204   ; lo que queda de este trozo, a cero
	ld a,(ix+001h)		;3208   ; que vuelo sigue
	cp 008h		;320b   ; que vuelo sigue: 8?
	jr c,cambia_de_sala_volando_1		;320d   ; si: adelante, a 0x3211
	sub 004h		;320f   ; que vuelo sigue - 4
cambia_de_sala_volando_1:
	cp 004h		;3211   ; que vuelo sigue: 4?
	jr z,cambia_de_sala_volando_3		;3213   ; si: adelante, a 0x325F: la columna de su sala
	cp 005h		;3215   ; que vuelo sigue: 5?
	jr z,cambia_de_sala_volando_4		;3217   ; si: adelante, a 0x3280: la columna de su sala
	cp 006h		;3219   ; que vuelo sigue: 6?
	jr z,cambia_de_sala_volando_2		;321b   ; si: adelante, a 0x323E: la columna de su sala
	ld c,(ix+005h)		;321d   ; la columna de su sala
	ld b,(ix+006h)		;3220   ; la fila de su sala
	dec b			;3223   ; la fila de su sala - 1
	call sala_del_plano		;3224   ; HL, su byte en el plano de 22 por 27
	ld a,(hl)			;3227   ; lee el byte que toca
	cp 0ffh		;3228   ; es 0xFF?
	jr z,cambia_de_sala_volando_5		;322a   ; si: adelante, a 0x32A1: que vuelo sigue
	dec (ix+006h)		;322c   ; la fila de su sala, uno menos
	ld (ix+003h),080h		;322f   ; su columna: 0x80
	ld (ix+004h),06ch		;3233   ; su linea: 0x6C
	ld (ix+001h),003h		;3237   ; que vuelo sigue: 3
	jp mueve_los_murcielagos_8		;323b   ; atras, a 0x31C6
cambia_de_sala_volando_2:
	ld c,(ix+005h)		;323e   ; la columna de su sala
	ld b,(ix+006h)		;3241   ; la fila de su sala
	inc b			;3244   ; la fila de su sala + 1
	call sala_del_plano		;3245   ; HL, su byte en el plano de 22 por 27
	ld a,(hl)			;3248   ; lee el byte que toca
	cp 0ffh		;3249   ; es 0xFF?
	jr z,cambia_de_sala_volando_5		;324b   ; si: adelante, a 0x32A1: que vuelo sigue
	inc (ix+006h)		;324d   ; la fila de su sala, uno mas
	ld (ix+003h),080h		;3250   ; su columna: 0x80
	ld (ix+004h),000h		;3254   ; su linea, a cero
	ld (ix+001h),002h		;3258   ; que vuelo sigue: 2
	jp mueve_los_murcielagos_8		;325c   ; atras, a 0x31C6
cambia_de_sala_volando_3:
	ld c,(ix+005h)		;325f   ; la columna de su sala
	ld b,(ix+006h)		;3262   ; la fila de su sala
	inc c			;3265   ; la columna de su sala + 1
	call sala_del_plano		;3266   ; HL, su byte en el plano de 22 por 27
	ld a,(hl)			;3269   ; lee el byte que toca
	cp 0ffh		;326a   ; es 0xFF?
	jr z,cambia_de_sala_volando_5		;326c   ; si: adelante, a 0x32A1: que vuelo sigue
	inc (ix+005h)		;326e   ; la columna de su sala, uno mas
	ld (ix+003h),000h		;3271   ; su columna, a cero
	ld (ix+004h),040h		;3275   ; su linea: 0x40
	ld (ix+001h),000h		;3279   ; que vuelo sigue, a cero
	jp mueve_los_murcielagos_8		;327d   ; atras, a 0x31C6
cambia_de_sala_volando_4:
	ld c,(ix+005h)		;3280   ; la columna de su sala
	ld b,(ix+006h)		;3283   ; la fila de su sala
	dec c			;3286   ; la columna de su sala - 1
	call sala_del_plano		;3287   ; HL, su byte en el plano de 22 por 27
	ld a,(hl)			;328a   ; lee el byte que toca
	cp 0ffh		;328b   ; es 0xFF?
	jr z,cambia_de_sala_volando_5		;328d   ; si: adelante, a 0x32A1: que vuelo sigue
	dec (ix+005h)		;328f   ; la columna de su sala, uno menos
	ld (ix+003h),0e8h		;3292   ; su columna: 0xE8
	ld (ix+004h),040h		;3296   ; su linea: 0x40
	ld (ix+001h),001h		;329a   ; que vuelo sigue: 1
	jp mueve_los_murcielagos_8		;329e   ; atras, a 0x31C6
cambia_de_sala_volando_5:
	ld a,(ix+001h)		;32a1   ; que vuelo sigue
	cp 008h		;32a4   ; que vuelo sigue: 8?
	jr c,cambia_de_sala_volando_6		;32a6   ; si: adelante, a 0x32AA: que vuelo sigue
	sub 004h		;32a8   ; que vuelo sigue - 4
cambia_de_sala_volando_6:
	add a,008h		;32aa   ; que vuelo sigue + 8
	ld (ix+001h),a		;32ac   ; guarda que vuelo sigue
	jp mueve_los_murcielagos_3		;32af   ; atras, a 0x3133: -
muerde_el_murcielago:		; Un golpe a cada uno que pille
	res 1,(ix+000h)		;32b2   ; quita el bit 1: sus marcas
	ld hl,01de9h		;32b6   ; la fila de la sala de Lidenbrock
	ld b,003h		;32b9   ; 3 vueltas
muerde_el_murcielago_1:
	push hl			;32bb   ; guarda HL mientras llama a cansa
	ld a,(01fe1h)		;32bc   ; la fila de la sala
	cp (ix+006h)		;32bf   ; la fila de su sala
	jr nz,muerde_el_murcielago_2		;32c2   ; no: adelante, a 0x3326
	cp (hl)			;32c4   ; la fila de la sala, contra la fila de la sala de Lidenbrock
	jr nz,muerde_el_murcielago_2		;32c5   ; no: adelante, a 0x3326
	dec hl			;32c7   ; HL, al byte de antes de la fila de la sala de Lidenbrock
	ld a,(01fe0h)		;32c8   ; la columna de la sala
	cp (ix+005h)		;32cb   ; la columna de su sala
	jr nz,muerde_el_murcielago_2		;32ce   ; no: adelante, a 0x3326
	cp (hl)			;32d0   ; la columna de la sala, contra la fila de la sala de Lidenbrock
	jr nz,muerde_el_murcielago_2		;32d1   ; no: adelante, a 0x3326
	dec hl			;32d3   ; HL, al byte de antes de la fila de la sala de Lidenbrock
	ld a,(ix+004h)		;32d4   ; su linea
	add a,008h		;32d7   ; su linea + 8
	cp (hl)			;32d9   ; su linea, contra la fila de la sala de Lidenbrock
	jr c,muerde_el_murcielago_2		;32da   ; si: adelante, a 0x3326
	ld a,(hl)			;32dc   ; lee la fila de la sala de Lidenbrock
	add a,028h		;32dd   ; la fila de la sala de Lidenbrock + 0x28
	cp (ix+004h)		;32df   ; su linea
	jr c,muerde_el_murcielago_2		;32e2   ; si: adelante, a 0x3326
	dec hl			;32e4   ; HL, al byte de antes de la fila de la sala de Lidenbrock
	ld a,(ix+003h)		;32e5   ; su columna
	add a,008h		;32e8   ; su columna + 8
	cp (hl)			;32ea   ; su columna, contra la fila de la sala de Lidenbrock
	jr c,muerde_el_murcielago_2		;32eb   ; si: adelante, a 0x3326
	ld a,(hl)			;32ed   ; lee la fila de la sala de Lidenbrock
	add a,008h		;32ee   ; la fila de la sala de Lidenbrock + 8
	cp (ix+003h)		;32f0   ; su columna
	jr c,muerde_el_murcielago_2		;32f3   ; si: adelante, a 0x3326
	set 1,(ix+000h)		;32f5   ; pone el bit 1: sus marcas
	push ix		;32f9   ; guarda IX mientras llama a cansa
	push hl			;32fb   ; HL pasa a IX
	pop ix		;32fc   ; y ya esta en IX
	ld c,0c8h		;32fe
	call cansa		;3300   ; C puntos de esfuerzo
	pop ix		;3303   ; IX otra vez, como en 0x32F9
	push bc			;3305   ; guarda BC: el bucle lo gasta
	push de			;3306   ; guarda DE: el bucle lo gasta
	push hl			;3307   ; guarda HL: el bucle lo gasta
	ei			;3308   ; vuelven las interrupciones, y con ellas la musica
	halt			;3309
	di			;330a   ; sin interrupciones: va a usar la pila o el VDP
	ld hl,00000h		;330b
	ld de,00000h		;330e
	ld bc,01388h		;3311   ; 5000 bytes
	ldir		;3314   ; copia BC bytes de HL a DE
	ld hl,00000h		;3316
	ld de,00000h		;3319
	ld bc,00190h		;331c   ; 400 bytes
	ldir		;331f   ; copia BC bytes de HL a DE
	pop hl			;3321   ; HL otra vez, como en 0x3307
	pop de			;3322   ; DE otra vez, como en 0x3306
	pop bc			;3323   ; BC otra vez, como en 0x3305
	pop hl			;3324   ; HL otra vez, como en 0x32BB
	ret			;3325   ; fin de muerde_el_murcielago
muerde_el_murcielago_2:
	pop hl			;3326   ; saca HL, que se guardo antes de llegar aqui
	ld de,0000dh		;3327   ; 13: para sumarlo
	add hl,de			;332a   ; HL + 13: para sumarlo
	djnz muerde_el_murcielago_1		;332b   ; repite desde 0x32BB, 3 vueltas: la fila de la sala
	ret			;332d   ; fin de muerde_el_murcielago
busca_la_lava:		; En las marcas de la sala
	ld hl,0237dh		;332e
	ld de,0a07eh		;3331   ; la lava
	ld bc,00900h		;3334
	xor a			;3337   ; A a cero, para cuantos tramos de lava hay
	ld (01b3ch),a		;3338   ; guarda cuantos tramos de lava hay
busca_la_lava_1:
	bit 6,(hl)		;333b   ; bit 6 de lo que hay en HL?
	jr z,busca_la_lava_3		;333d   ; no: adelante, a 0x3356
	and a			;333f   ; mira si A es cero
	jr nz,busca_la_lava_2		;3340   ; no: adelante, a 0x3353
	push af			;3342   ; guarda A y banderas: hace falta para otra cosa (cuantos tramos de lava hay)
	ld a,(01b3ch)		;3343   ; cuantos tramos de lava hay
	inc a			;3346   ; cuantos tramos de lava hay + 1
	ld (01b3ch),a		;3347   ; guarda cuantos tramos de lava hay
	ld a,c			;334a
	rlca			;334b   ; A: gira a la izquierda
	rlca			;334c   ; A: gira a la izquierda
	rlca			;334d   ; A: gira a la izquierda
	rlca			;334e   ; A: gira a la izquierda
	rlca			;334f   ; A: gira a la izquierda
	ld (de),a			;3350   ; lo guarda en la lava
	pop af			;3351   ; A y banderas otra vez, como en 0x3342
	inc de			;3352   ; DE al byte siguiente de la lava
busca_la_lava_2:
	inc a			;3353
	jr busca_la_lava_4		;3354   ; adelante, a 0x335E
busca_la_lava_3:
	and a			;3356   ; mira si A es cero
	jr z,busca_la_lava_4		;3357   ; si: adelante, a 0x335E
	ld (de),a			;3359   ; lo guarda en la lava
	inc de			;335a   ; DE al byte siguiente de la lava
	xor a			;335b   ; A a cero, y sin acarreo
	ld (de),a			;335c   ; lo guarda en la lava
	inc de			;335d   ; DE al byte siguiente de la lava
busca_la_lava_4:
	inc hl			;335e   ; HL al byte siguiente, para la proxima
	inc c			;335f
	djnz busca_la_lava_1		;3360   ; repite desde 0x333B, B vueltas
	ret			;3362   ; fin de busca_la_lava
mueve_la_lava:		; Cuatro dibujos
	ld a,(01b3ch)		;3363   ; cuantos tramos de lava hay
	and a			;3366   ; es cero? (cuantos tramos de lava hay)
	ret z			;3367   ; sale de mueve_la_lava si es cero: cuantos tramos de lava hay
	ld b,a			;3368
	ld ix,0a07eh		;3369   ; la lava
mueve_la_lava_1:
	push bc			;336d   ; guarda BC mientras llama a linea_del_bufer_en_puntos y puntos_de_una_pieza
	ld c,(ix+000h)		;336e   ; la columna de la lava
	ld b,060h		;3371   ; 96 vueltas
	call linea_del_bufer_en_puntos		;3373   ; igual, con la columna en puntos
	ex de,hl			;3376   ; HL pasa a DE: igual, con la columna en puntos
	ld a,(ix+002h)		;3377   ; su dibujo
	ld (01fd3h),a		;337a   ; guarda el sitio de antes
	ld b,(ix+001h)		;337d   ; su ancho
mueve_la_lava_2:
	push bc			;3380   ; guarda BC mientras llama a puntos_de_una_pieza
	ld a,(01fd3h)		;3381   ; el sitio de antes
	add a,a			;3384   ; x 2: el sitio de antes
	ld c,a			;3385   ; el sitio de antes + el sitio de antes, a C
	ld b,000h		;3386   ; 0 vueltas
	ld hl,01cd5h		;3388   ; -
	add hl,bc			;338b   ; - + BC
	ld a,(hl)			;338c   ; lee -
	inc hl			;338d   ; HL al byte siguiente de -
	ld h,(hl)			;338e   ; H, de -
	ld l,a			;338f   ; -, a L
	push de			;3390   ; guarda DE mientras llama a puntos_de_una_pieza
	call puntos_de_una_pieza		;3391   ; 32 lineas
	pop de			;3394   ; DE otra vez: el sitio de antes
	ld hl,00004h		;3395   ; 4: a lo que se suma
	add hl,de			;3398   ; 4: a lo que se suma + DE
	ex de,hl			;3399   ; HL pasa a DE, y al reves
	ld a,(01fd3h)		;339a   ; el sitio de antes
	inc a			;339d   ; el sitio de antes + 1
	and 003h		;339e   ; el sitio de antes: solo los bits de 3
	ld (01fd3h),a		;33a0   ; guarda el sitio de antes
	pop bc			;33a3   ; BC otra vez: su dibujo
	djnz mueve_la_lava_2		;33a4   ; repite desde 0x3380, 96 vueltas: el sitio de antes
	ld a,(ix+002h)		;33a6   ; su dibujo
	inc a			;33a9   ; su dibujo + 1
	and 003h		;33aa   ; su dibujo: solo los bits de 3
	ld (ix+002h),a		;33ac   ; guarda su dibujo
	pop bc			;33af   ; BC otra vez, como en 0x336D
	ld de,00003h		;33b0   ; 3: para sumarlo
	add ix,de		;33b3   ; IX, 3 mas: a lo que sigue
	djnz mueve_la_lava_1		;33b5   ; repite desde 0x336D, B vueltas: la columna de la lava
	ret			;33b7   ; fin de mueve_la_lava
busca_donde_beber:		; En la lista de catorce
	xor a			;33b8   ; A a cero, para cuantos sitios donde beber hay
	ld (01b3bh),a		;33b9   ; guarda cuantos sitios donde beber hay
	ld b,00eh		;33bc   ; 14 vueltas
	ld hl,01cddh		;33be   ; catorce
	ld de,00003h		;33c1   ; 3: para sumarlo
busca_donde_beber_1:
	ld a,(01c40h)		;33c4   ; que sala es
	cp (hl)			;33c7   ; que sala es, contra catorce
	jr z,busca_donde_beber_2		;33c8   ; si: adelante, a 0x33CE: cuantos sitios donde beber hay
	add hl,de			;33ca   ; catorce + 3: para sumarlo
	djnz busca_donde_beber_1		;33cb   ; repite desde 0x33C4, 14 vueltas: que sala es
	ret			;33cd   ; fin de busca_donde_beber
busca_donde_beber_2:
	push hl			;33ce   ; guarda HL: hace falta para otra cosa (cuantos sitios donde beber hay)
busca_donde_beber_3:
	ld a,(01b3bh)		;33cf   ; cuantos sitios donde beber hay
	inc a			;33d2   ; cuantos sitios donde beber hay + 1
	ld (01b3bh),a		;33d3   ; guarda cuantos sitios donde beber hay
	add hl,de			;33d6   ; catorce + 3: para sumarlo
	ld a,(01c40h)		;33d7   ; que sala es
	cp (hl)			;33da   ; que sala es, contra catorce
	jr z,busca_donde_beber_3		;33db   ; si: atras, a 0x33CF: cuantos sitios donde beber hay
	pop hl			;33dd   ; HL otra vez: donde beber en esta sala
	inc hl			;33de   ; HL al byte siguiente, para la proxima
	ld (01c4dh),hl		;33df   ; guarda donde beber en esta sala
	ret			;33e2   ; fin de busca_donde_beber
bebe:		; Si esta en su sitio, le sube la energia
	ld a,037h		;33e3
	cp b			;33e5
	ret nc			;33e6   ; sale de bebe si es mayor o igual
	ld a,(01b3bh)		;33e7   ; cuantos sitios donde beber hay
	and a			;33ea   ; es cero? (cuantos sitios donde beber hay)
	ret z			;33eb   ; sale de bebe si es cero: cuantos sitios donde beber hay
	push de			;33ec   ; guarda DE: hace falta para otra cosa (donde beber en esta sala)
	push hl			;33ed   ; guarda HL: hace falta para otra cosa (donde beber en esta sala)
	ld e,a			;33ee
	ld hl,(01c4dh)		;33ef   ; donde beber en esta sala
bebe_1:
	ld a,(hl)			;33f2   ; lee donde beber en esta sala
	inc hl			;33f3   ; HL al byte siguiente de donde beber en esta sala
	cp c			;33f4   ; donde beber en esta sala, contra C
	jr z,bebe_3		;33f5   ; si: adelante, a 0x3405: lo que asoma la serpiente
	jr nc,bebe_2		;33f7   ; no: adelante, a 0x33FD
	ld a,(hl)			;33f9   ; lee donde beber en esta sala
	cp c			;33fa   ; donde beber en esta sala, contra C
	jr nc,bebe_3		;33fb   ; no: adelante, a 0x3405: lo que asoma la serpiente
bebe_2:
	inc hl			;33fd   ; HL al byte siguiente de donde beber en esta sala
	inc hl			;33fe   ; HL al byte siguiente de donde beber en esta sala
	dec e			;33ff
	jr nz,bebe_1		;3400   ; no: atras, a 0x33F2
	pop hl			;3402   ; HL otra vez, como en 0x33ED
	pop de			;3403   ; DE otra vez, como en 0x33EC
	ret			;3404   ; fin de bebe
bebe_3:
	pop hl			;3405   ; saca HL, que se guardo antes de llegar aqui
	ld a,(0343fh)		;3406   ; lo que asoma la serpiente
	add a,b			;3409   ; lo que asoma la serpiente + B
	add a,010h		;340a   ; A + 0x10
	ld b,a			;340c
	ld a,l			;340d
	sub 010h		;340e   ; A - 0x10
	ld l,a			;3410
	push ix		;3411   ; guarda IX mientras llama a llenaba_la_botella
	push hl			;3413   ; guarda HL mientras llama a llenaba_la_botella
	push bc			;3414   ; guarda BC mientras llama a llenaba_la_botella
	ld a,(01fd2h)		;3415   ; el que mandas
	cp (ix+00ch)		;3418   ; su bit
	ld a,000h		;341b   ; 0, para si no puede disparar
	jr nz,bebe_4		;341d   ; no: adelante, a 0x3420: si no puede disparar
	inc a			;341f   ; 0, para si no puede disparar + 1
bebe_4:
	ld (02be8h),a		;3420   ; guarda si no puede disparar
	ld a,(ix+006h)		;3423   ; su energia
	res 0,a		;3426   ; quita el bit 0 de su energia
	cp 0beh		;3428   ; su energia: 0xBE?
	jr z,bebe_5		;342a   ; si: adelante, a 0x3431: el que mandas
	add a,002h		;342c   ; su energia + 2
	ld (ix+006h),a		;342e   ; guarda su energia
bebe_5:
	ld a,(01fd2h)		;3431   ; el que mandas
	cp 004h		;3434   ; el que mandas: 4?
	call z,llenaba_la_botella		;3436   ; un RET
	pop bc			;3439   ; BC otra vez, como en 0x3414
	pop hl			;343a   ; HL otra vez, como en 0x3413
	pop ix		;343b   ; IX otra vez, como en 0x3411
	pop de			;343d   ; saca DE, que se guardo antes de llegar aqui
	ret			;343e   ; fin de bebe

; ----------------------------------------------------------------------
; DATOS lo_que_ha_bajado: -
;   0x343f..0x3440  (1 bytes)
DATA_lo_que_ha_bajado:
	defb 000h	; 343f

; ======================================================================
; CODIGO 0x3440..0x3441  (1 bytes)
; ======================================================================


llenaba_la_botella:		; Un RET: lo de detras la llenaba de golpe
	ret			;3440   ; aqui iba un ld a,(0x3453): detras sigue lo que ponia la botella a tope

; ----------------------------------------------------------------------
; DATOS trozo_3441: Un trozo de programa que nadie ejecuta
;   0x3441..0x3454  (19 bytes)
DATA_trozo_3441:
	defb 03ah,053h,034h,0a7h,028h,00bh,03eh,0bfh,032h,038h,01bh,021h,0d2h,015h,0cdh,0dfh	; 3441  :S4.(.>.28.!....
	defb 037h,0c9h,000h	; 3451

; ======================================================================
; CODIGO 0x3454..0x3862  (1038 bytes)
; ======================================================================


ya_puede_disparar:		; -
	xor a			;3454   ; A a cero, para si no puede disparar
	ld (02be8h),a		;3455   ; guarda si no puede disparar
	ret			;3458   ; fin de ya_puede_disparar
marca_de_un_punto:		; HL, la casilla del punto B, C
	ld a,b			;3459
	and 0e0h		;345a   ; A: solo los bits de 0xE0
	srl a		;345c   ; A: entre 2
	srl a		;345e   ; A: entre 2
	ld b,a			;3460
	ld a,c			;3461
	srl a		;3462   ; A: entre 2
	srl a		;3464   ; A: entre 2
	srl a		;3466   ; A: entre 2
	srl a		;3468   ; A: entre 2
	srl a		;346a   ; A: entre 2
	add a,b			;346c
	ld c,a			;346d
	ld b,000h		;346e   ; B a cero: solo cuenta C
	ld hl,02365h		;3470   ; las marcas de cada casilla
	add hl,bc			;3473   ; las marcas de cada casilla + BC
	ret			;3474   ; fin de marca_de_un_punto
mira_el_suelo:		; Pisa, baja una cuesta, cae o se quema
	ld a,(ix+009h)		;3475   ; sus marcas
	and 018h		;3478   ; sus marcas: solo los bits de 0x18
	ret nz			;347a   ; sale de mira_el_suelo si no es cero: sus marcas
	ld a,(ix+001h)		;347b   ; su linea
	add a,027h		;347e   ; su linea + 0x27
	ld b,a			;3480   ; su linea, a B
	ld a,(ix+000h)		;3481   ; su columna
	add a,00ch		;3484   ; su columna + 0x0C
	ld c,a			;3486   ; su columna, a C
	call marca_de_un_punto		;3487   ; HL, la casilla del punto B, C
	bit 6,(hl)		;348a   ; bit 6 de lo que hay en HL?
	jr z,mira_el_suelo_1		;348c   ; no: adelante, a 0x349C: su columna
	ld a,(ix+001h)		;348e   ; su linea
	cp 030h		;3491   ; su linea: 0x30?
	jp c,sigue_cayendo		;3493   ; si: -
	ld a,002h		;3496   ; 2, para de que se muere
	ld (ix+004h),a		;3498   ; guarda de que se muere
	ret			;349b   ; fin de mira_el_suelo
mira_el_suelo_1:
	bit 2,(hl)		;349c   ; bit 2 de lo que hay en HL?
	jr z,mira_el_suelo_3		;349e   ; no: adelante, a 0x34E2: su linea
	bit 3,(hl)		;34a0   ; bit 3 de lo que hay en HL?
	jr nz,mira_el_suelo_2		;34a2   ; si: adelante, a 0x34C9: su columna
	ld a,(ix+000h)		;34a4   ; su columna
	and 01fh		;34a7   ; su columna: solo los bits de 0x1F
	cp 014h		;34a9   ; su columna: 0x14?
	jp nz,sigue_cayendo		;34ab   ; no: -
	ld a,(ix+001h)		;34ae   ; su linea
	add a,027h		;34b1   ; su linea + 0x27
	and 0e0h		;34b3   ; su linea: solo los bits de 0xE0
	or 01fh		;34b5   ; su linea, con los bits de 0x1F puestos
	sub 047h		;34b7   ; su linea - 0x47
	ld e,a			;34b9   ; su linea, a E
	ld a,(ix+000h)		;34ba   ; su columna
	add a,00ch		;34bd   ; su columna + 0x0C
	and 01ch		;34bf   ; su columna: solo los bits de 0x1C
	sub e			;34c1   ; su columna - su linea
	neg		;34c2   ; su columna - su linea, con el signo cambiado
	ld (ix+001h),a		;34c4   ; guarda su linea
	jr mira_el_suelo_4		;34c7   ; adelante, a 0x34EF: su linea
mira_el_suelo_2:
	ld a,(ix+000h)		;34c9   ; su columna
	and 01fh		;34cc   ; su columna: solo los bits de 0x1F
	cp 010h		;34ce   ; su columna: 0x10?
	jr nz,sigue_cayendo		;34d0   ; no: -
	ld a,(ix+001h)		;34d2   ; su linea
	add a,027h		;34d5   ; su linea + 0x27
	and 0e0h		;34d7   ; su linea: solo los bits de 0xE0
	or 01fh		;34d9   ; su linea, con los bits de 0x1F puestos
	sub 047h		;34db   ; su linea - 0x47
	ld (ix+001h),a		;34dd   ; guarda su linea
	jr mira_el_suelo_4		;34e0   ; adelante, a 0x34EF: su linea
mira_el_suelo_3:
	bit 0,(hl)		;34e2   ; bit 0 de lo que hay en HL?
	jr z,pone_los_pies_en_el_suelo_3		;34e4   ; no: adelante, a 0x353A: sus marcas
	ld a,(ix+001h)		;34e6   ; su linea
	and 01fh		;34e9   ; su linea: solo los bits de 0x1F
	cp 018h		;34eb   ; su linea: 0x18?
	jr nz,pone_los_pies_en_el_suelo_3		;34ed   ; no: adelante, a 0x353A: sus marcas
mira_el_suelo_4:
	ld a,(ix+001h)		;34ef   ; su linea
	and 0e0h		;34f2   ; su linea: solo los bits de 0xE0
	or 018h		;34f4   ; su linea, con los bits de 0x18 puestos
	ld (ix+001h),a		;34f6   ; guarda su linea
pone_los_pies_en_el_suelo:		; Y paga la caida, segun la altura
	ld a,(ix+009h)		;34f9   ; sus marcas
	and 069h		;34fc   ; sus marcas: solo los bits de 0x69
	ld (ix+009h),a		;34fe   ; guarda sus marcas
	ld a,(ix+008h)		;3501   ; su dibujo
	cp 008h		;3504   ; su dibujo: 8?
	jr z,pone_los_pies_en_el_suelo_1		;3506   ; si: adelante, a 0x3515: lo que lleva cayendo
	ld a,(ix+000h)		;3508   ; su columna
	rrca			;350b   ; los bits bajos, arriba: su columna
	rrca			;350c   ; los bits bajos, arriba: su columna
	and 001h		;350d   ; su columna: solo los bits de 1
	or (ix+008h)		;350f   ; su dibujo
	ld (ix+008h),a		;3512   ; guarda su dibujo
pone_los_pies_en_el_suelo_1:
	ld a,(ix+00ah)		;3515   ; lo que lleva cayendo
	and a			;3518   ; es cero? (lo que lleva cayendo)
	ret z			;3519   ; sale de pone_los_pies_en_el_suelo si es cero: lo que lleva cayendo
	ld c,00ah		;351a
	cp 009h		;351c   ; 9?
	jr c,pone_los_pies_en_el_suelo_2		;351e   ; si: adelante, a 0x3528: su energia
	ld c,032h		;3520
	cp 015h		;3522   ; 0x15?
	jr c,pone_los_pies_en_el_suelo_2		;3524   ; si: adelante, a 0x3528: su energia
	ld c,0c0h		;3526
pone_los_pies_en_el_suelo_2:
	ld a,(ix+006h)		;3528   ; su energia
	sub c			;352b   ; su energia - C
	ld (ix+006h),a		;352c   ; guarda su energia
	jp z,sin_energia		;352f   ; si: -
	jp c,sin_energia		;3532   ; si: -
	ld (ix+00ah),000h		;3535   ; lo que lleva cayendo, a cero
	ret			;3539   ; fin de pone_los_pies_en_el_suelo
pone_los_pies_en_el_suelo_3:
	bit 1,(hl)		;353a   ; bit 1 de lo que hay en HL?
	jr nz,sigue_cayendo_2		;353c   ; si: adelante, a 0x3563: su linea
sigue_cayendo:		; -
	ld a,(ix+009h)		;353e   ; sus marcas
	and 006h		;3541   ; sus marcas: solo los bits de 6
	ret nz			;3543   ; sale de sigue_cayendo si no es cero: sus marcas
	inc (ix+00ah)		;3544   ; lo que lleva cayendo, uno mas
	ld a,(ix+001h)		;3547   ; su linea
	and 0f8h		;354a   ; su linea: solo los bits de 0xF8
	add a,008h		;354c   ; su linea + 8
	cp 078h		;354e   ; su linea: 0x78?
	jr nc,sigue_cayendo_1		;3550   ; no: adelante, a 0x355A: su linea, a cero
	ld (ix+001h),a		;3552   ; guarda su linea
	set 7,(ix+009h)		;3555   ; pone el bit 7: sus marcas
	ret			;3559   ; fin de sigue_cayendo
sigue_cayendo_1:
	ld (ix+001h),000h		;355a   ; su linea, a cero
	inc (ix+003h)		;355e   ; la fila de su sala, uno mas
	pop hl			;3561   ; saca HL, que se guardo antes de llegar aqui
	ret			;3562   ; fin de sigue_cayendo
sigue_cayendo_2:
	bit 3,(hl)		;3563   ; bit 3 de lo que hay en HL?
	jr nz,sigue_cayendo_3		;3565   ; si: adelante, a 0x3583: su linea
	ld a,(ix+001h)		;3567   ; su linea
	add a,027h		;356a   ; su linea + 0x27
	and 0e0h		;356c   ; su linea: solo los bits de 0xE0
	or 01fh		;356e   ; su linea, con los bits de 0x1F puestos
	sub 027h		;3570   ; su linea - 0x27
	ld e,a			;3572   ; su linea, a E
	ld a,(ix+000h)		;3573   ; su columna
	add a,00ch		;3576   ; su columna + 0x0C
	and 01ch		;3578   ; su columna: solo los bits de 0x1C
	sub e			;357a   ; su columna - su linea
	neg		;357b   ; su columna - su linea, con el signo cambiado
	ld (ix+001h),a		;357d   ; guarda su linea
	jp pone_los_pies_en_el_suelo		;3580   ; Y paga la caida, segun la altura
sigue_cayendo_3:
	ld a,(ix+001h)		;3583   ; su linea
	add a,027h		;3586   ; su linea + 0x27
	and 0e0h		;3588   ; su linea: solo los bits de 0xE0
	or 01fh		;358a   ; su linea, con los bits de 0x1F puestos
	sub 043h		;358c   ; su linea - 0x43
	ld e,a			;358e   ; su linea, a E
	ld a,(ix+000h)		;358f   ; su columna
	add a,00ch		;3592   ; su columna + 0x0C
	and 01ch		;3594   ; su columna: solo los bits de 0x1C
	add a,e			;3596   ; su columna + su linea
	ld (ix+001h),a		;3597   ; guarda su linea
	jp pone_los_pies_en_el_suelo		;359a   ; Y paga la caida, segun la altura
choca_con_la_pared:		; Vuelve a donde estaba
	ld de,00002h		;359d
choca_con_la_pared_1:
	ld a,(ix+000h)		;35a0   ; su columna
	add a,008h		;35a3   ; su columna + 8
	ld c,a			;35a5   ; su columna, a C
	ld a,(ix+001h)		;35a6   ; su linea
	cp 060h		;35a9   ; su linea: 0x60?
	jr nc,choca_con_la_pared_2		;35ab   ; no: adelante, a 0x35AE: HL, la casilla del punto B, C
	add a,d			;35ad   ; su linea + D
choca_con_la_pared_2:
	ld b,a			;35ae
	push bc			;35af   ; guarda BC mientras llama a marca_de_un_punto
	call marca_de_un_punto		;35b0   ; HL, la casilla del punto B, C
	pop bc			;35b3   ; BC otra vez: su columna
	bit 5,(hl)		;35b4   ; bit 5 de lo que hay en HL?
	jr nz,choca_con_la_pared_3		;35b6   ; si: adelante, a 0x35CB: el sitio de antes
	ld a,(ix+000h)		;35b8   ; su columna
	add a,010h		;35bb   ; su columna + 0x10
	ld c,a			;35bd   ; su columna, a C
	call marca_de_un_punto		;35be   ; HL, la casilla del punto B, C
	bit 5,(hl)		;35c1   ; bit 5 de lo que hay en HL?
	jr nz,choca_con_la_pared_3		;35c3   ; si: adelante, a 0x35CB: el sitio de antes
	ld d,020h		;35c5
	dec e			;35c7
	jr nz,choca_con_la_pared_1		;35c8   ; no: atras, a 0x35A0: su columna
	ret			;35ca   ; fin de choca_con_la_pared
choca_con_la_pared_3:
	ld bc,(01fd3h)		;35cb   ; el sitio de antes
	ld (ix+000h),c		;35cf   ; guarda su columna
	ld a,b			;35d2   ; el sitio de antes, byte alto, a A
	and 0f8h		;35d3   ; el sitio de antes, byte alto: solo los bits de 0xF8
	ld (ix+001h),a		;35d5   ; guarda su linea
	ld a,(01fd5h)		;35d8   ; el dibujo de antes
	ld (ix+008h),a		;35db   ; guarda su dibujo
	ld a,(ix+009h)		;35de   ; sus marcas
	and 0a1h		;35e1   ; sus marcas: solo los bits de 0xA1
	ld (ix+009h),a		;35e3   ; guarda sus marcas
	ret			;35e6   ; fin de choca_con_la_pared
sube_por_la_liana:		; -
	ld a,(ix+000h)		;35e7   ; su columna
	and 01fh		;35ea   ; su columna: solo los bits de 0x1F
	cp 009h		;35ec   ; su columna: 9?
	ret nc			;35ee   ; sale de sube_por_la_liana si es mayor o igual
	ld c,(ix+000h)		;35ef   ; su columna
	ld b,(ix+001h)		;35f2   ; su linea
	call marca_de_un_punto		;35f5   ; HL, la casilla del punto B, C
	bit 4,(hl)		;35f8   ; bit 4 de lo que hay en HL?
	jr z,se_centra_en_la_liana_3		;35fa   ; no: adelante, a 0x3643: mira el bit 3: sus marcas
	ld a,(ix+009h)		;35fc   ; sus marcas
	and 021h		;35ff   ; sus marcas: solo los bits de 0x21
	set 3,a		;3601   ; pone el bit 3 de sus marcas
	ld (ix+009h),a		;3603   ; guarda sus marcas
	ld c,004h		;3606
	call cansa		;3608   ; C puntos de esfuerzo
	ld a,(ix+001h)		;360b   ; su linea
	and 0fch		;360e   ; su linea: solo los bits de 0xFC
	sub 004h		;3610   ; su linea - 4
	jr c,se_centra_en_la_liana_2		;3612   ; si: adelante, a 0x363A: su linea:
	ld (ix+001h),a		;3614   ; guarda su linea
sube_por_la_liana_1:
	ld c,006h		;3617
	ld a,(ix+001h)		;3619   ; su linea
	rrca			;361c   ; entre 16: su linea
	rrca			;361d   ; entre 16: su linea
	rrca			;361e   ; entre 16: su linea
	rrca			;361f   ; entre 16: su linea
	and 001h		;3620   ; su linea: solo los bits de 1
	add a,c			;3622   ; su linea + C
	ld (ix+008h),a		;3623   ; guarda su dibujo
se_centra_en_la_liana:		; -
	ld a,(ix+000h)		;3626   ; su columna
	and 0e0h		;3629   ; su columna: solo los bits de 0xE0
	bit 0,(ix+009h)		;362b   ; mira el bit 0: sus marcas
	ld c,000h		;362f
	jr nz,se_centra_en_la_liana_1		;3631   ; no: adelante, a 0x3635: su columna
	ld c,008h		;3633
se_centra_en_la_liana_1:
	or c			;3635   ; su columna, junto con C
	ld (ix+000h),a		;3636   ; guarda su columna
	ret			;3639   ; fin de se_centra_en_la_liana
se_centra_en_la_liana_2:
	ld (ix+001h),078h		;363a   ; su linea: 0x78
	dec (ix+003h)		;363e   ; la fila de su sala, uno menos
	pop hl			;3641   ; saca HL, que se guardo antes de llegar aqui
	ret			;3642   ; fin de se_centra_en_la_liana
se_centra_en_la_liana_3:
	bit 3,(ix+009h)		;3643   ; mira el bit 3: sus marcas
	ret z			;3647   ; sale de se_centra_en_la_liana si es cero: mira el bit 3: sus marcas
	res 3,(ix+009h)		;3648   ; quita el bit 3: sus marcas
	ld (ix+008h),000h		;364c   ; su dibujo, a cero
	ret			;3650   ; fin de se_centra_en_la_liana
baja_por_la_liana:		; -
	ld a,(ix+000h)		;3651   ; su columna
	and 01fh		;3654   ; su columna: solo los bits de 0x1F
	cp 009h		;3656   ; su columna: 9?
	ret nc			;3658   ; sale de baja_por_la_liana si es mayor o igual
	ld c,(ix+000h)		;3659   ; su columna
	ld a,(ix+001h)		;365c   ; su linea
	cp 070h		;365f   ; su linea: 0x70?
	jr nc,baja_por_la_liana_1		;3661   ; no: adelante, a 0x3665: HL, la casilla del punto B, C
	add a,010h		;3663   ; su linea + 0x10
baja_por_la_liana_1:
	ld b,a			;3665   ; su linea, a B
	call marca_de_un_punto		;3666   ; HL, la casilla del punto B, C
	bit 4,(hl)		;3669   ; bit 4 de lo que hay en HL?
	jr z,baja_por_la_liana_3		;366b   ; no: adelante, a 0x3696: quita el bit 3: sus marcas
	ld a,(ix+009h)		;366d   ; sus marcas
	and 021h		;3670   ; sus marcas: solo los bits de 0x21
	set 3,a		;3672   ; pone el bit 3 de sus marcas
	ld (ix+009h),a		;3674   ; guarda sus marcas
	ld c,004h		;3677
	call cansa		;3679   ; C puntos de esfuerzo
	ld a,(ix+001h)		;367c   ; su linea
	and 0fch		;367f   ; su linea: solo los bits de 0xFC
	add a,004h		;3681   ; su linea + 4
	cp 078h		;3683   ; su linea: 0x78?
	jr nc,baja_por_la_liana_2		;3685   ; no: adelante, a 0x368D: su linea, a cero
	ld (ix+001h),a		;3687   ; guarda su linea
	jp sube_por_la_liana_1		;368a   ; atras, a 0x3617: su linea
baja_por_la_liana_2:
	ld (ix+001h),000h		;368d   ; su linea, a cero
	inc (ix+003h)		;3691   ; la fila de su sala, uno mas
	pop hl			;3694   ; saca HL, que se guardo antes de llegar aqui
	ret			;3695   ; fin de baja_por_la_liana
baja_por_la_liana_3:
	res 3,(ix+009h)		;3696   ; quita el bit 3: sus marcas
	ld (ix+008h),000h		;369a   ; su dibujo, a cero
	ret			;369e   ; fin de baja_por_la_liana
busca_una_cascada:		; En la lista de seis salas
	ld b,006h		;369f   ; 6 vueltas
	ld hl,01c8ch		;36a1   ; seis
	ld de,00004h		;36a4   ; 4: para sumarlo
busca_una_cascada_1:
	ld a,(01c40h)		;36a7   ; que sala es
	cp (hl)			;36aa   ; que sala es, contra seis
	jr z,busca_una_cascada_2		;36ab   ; si: adelante, a 0x36B6: donde estan las cascadas de esta sala
	add hl,de			;36ad   ; seis + 4: para sumarlo
	djnz busca_una_cascada_1		;36ae   ; repite desde 0x36A7, 6 vueltas: que sala es
	ld hl,01b40h		;36b0   ; las marcas de la sala
	res 1,(hl)		;36b3   ; quita el bit 1 de las marcas de la sala
	ret			;36b5   ; fin de busca_una_cascada
busca_una_cascada_2:
	inc hl			;36b6   ; HL al byte siguiente, para la proxima
	ld (01c45h),hl		;36b7   ; guarda donde estan las cascadas de esta sala
	ld hl,01b40h		;36ba   ; las marcas de la sala
	set 1,(hl)		;36bd   ; pone el bit 1 de las marcas de la sala
	ret			;36bf   ; fin de busca_una_cascada
mira_si_se_hunde:		; Por la cascada
	ld a,(01b40h)		;36c0   ; las marcas de la sala
	bit 1,a		;36c3   ; bit 1 de las marcas de la sala?
	ret z			;36c5   ; sale de mira_si_se_hunde si es cero: las marcas de la sala
	ld hl,(01c45h)		;36c6   ; donde estan las cascadas de esta sala
	ld a,(hl)			;36c9   ; lee donde estan las cascadas de esta sala
	inc hl			;36ca   ; HL al byte siguiente de donde estan las cascadas de esta sala
	cp (ix+000h)		;36cb   ; su columna
	ret nc			;36ce   ; sale de mira_si_se_hunde si es mayor o igual (su columna)
	ld a,(hl)			;36cf   ; lee donde estan las cascadas de esta sala
	cp (ix+000h)		;36d0   ; su columna
	ret c			;36d3   ; sale de mira_si_se_hunde si es menor (su columna)
	inc hl			;36d4   ; HL al byte siguiente de donde estan las cascadas de esta sala
	ld a,(hl)			;36d5   ; lee donde estan las cascadas de esta sala
	cp (ix+001h)		;36d6   ; su linea
	ret nc			;36d9   ; sale de mira_si_se_hunde si es mayor o igual (su linea)
	ld a,001h		;36da   ; 1, para de que se muere
	ld (ix+004h),a		;36dc   ; guarda de que se muere
	ret			;36df   ; fin de mira_si_se_hunde
sigue_muriendo:		; 1, en una cascada; 2, en la lava; 3, sin energia
	ld a,(ix+004h)		;36e0   ; de que se muere
	and a			;36e3   ; es cero? (de que se muere)
	ret z			;36e4   ; sale de sigue_muriendo si es cero: de que se muere
	pop hl			;36e5   ; saca HL, que se guardo antes de llegar aqui
	cp 001h		;36e6   ; 1?
	jr z,sigue_muriendo_1		;36e8   ; si: adelante, a 0x36F3: donde estan las cascadas de esta sala
	cp 002h		;36ea   ; 2?
	jr z,sigue_muriendo_4		;36ec   ; si: adelante, a 0x372C: su linea
	cp 003h		;36ee   ; 3?
	jr z,sigue_muriendo_5		;36f0   ; si: adelante, a 0x3740: lo que le falta para cansarse
	ret			;36f2   ; fin de sigue_muriendo
sigue_muriendo_1:
	ld hl,(01c45h)		;36f3   ; donde estan las cascadas de esta sala
	inc hl			;36f6   ; HL al byte siguiente de donde estan las cascadas de esta sala
	inc hl			;36f7   ; HL al byte siguiente de donde estan las cascadas de esta sala
	ld a,(ix+001h)		;36f8   ; su linea
	and 0f8h		;36fb   ; su linea: solo los bits de 0xF8
	add a,008h		;36fd   ; su linea + 8
	ld (ix+001h),a		;36ff   ; guarda su linea
	ld b,a			;3702   ; su linea, a B
	sub (hl)			;3703   ; su linea - donde estan las cascadas de esta sala
	ld c,a			;3704   ; su linea - donde estan las cascadas de, a C
	ld a,029h		;3705   ; 0x29 menos su linea - donde estan las cascadas de
	sub c			;3707   ; 0x29 menos su linea - donde estan las - su linea - donde estan las cascadas de
sigue_muriendo_2:
	cp 008h		;3708   ; 0x29 menos su linea - donde - su linea - donde: 8?
	jp c,muere		;370a   ; si: -
	ld l,a			;370d   ; 0x29 menos su linea - donde - su linea - donde, a L
sigue_muriendo_3:
	ld h,003h		;370e
	ld c,(ix+000h)		;3710   ; su columna
	ld a,(01fd2h)		;3713   ; el que mandas
	ld de,07ed4h		;3716   ; sus posturas
	cp 001h		;3719   ; el que mandas: 1?
	jp z,pinta_la_figura		;371b   ; si: con su trozo de colores
	ld de,084ech		;371e   ; sus posturas
	cp 002h		;3721   ; el que mandas: 2?
	jp z,pinta_la_figura		;3723   ; si: con su trozo de colores
	ld de,08bf4h		;3726   ; sus posturas
	jp pinta_la_figura		;3729   ; con su trozo de colores
sigue_muriendo_4:
	ld a,(ix+001h)		;372c   ; su linea
	and 0f8h		;372f   ; su linea: solo los bits de 0xF8
	add a,008h		;3731   ; su linea + 8
	ld (ix+001h),a		;3733   ; guarda su linea
	ld b,a			;3736   ; su linea, a B
	sub 040h		;3737   ; su linea - 0x40
	ld c,a			;3739   ; su linea, a C
	ld a,028h		;373a   ; 0x28 menos su linea
	sub c			;373c   ; 0x28 menos su linea - su linea
	jp sigue_muriendo_2		;373d   ; atras, a 0x3708: su columna
sigue_muriendo_5:
	ld a,(ix+005h)		;3740   ; lo que le falta para cansarse
	dec a			;3743   ; lo que le falta para cansarse - 1
	jp z,muere		;3744   ; si: -
	ld (ix+005h),a		;3747   ; guarda lo que le falta para cansarse
	bit 0,a		;374a   ; bit 0 de lo que le falta para cansarse?
	ret z			;374c   ; sale de sigue_muriendo si es cero: lo que le falta para cansarse
	ld l,028h		;374d
	ld b,(ix+001h)		;374f   ; su linea
	jp sigue_muriendo_3		;3752   ; atras, a 0x370E: su columna
muere:		; -
	ld a,00fh		;3755   ; 0x0F, para lo que falta para pasar a otro
	ld (01c3eh),a		;3757   ; guarda lo que falta para pasar a otro
	ld (ix+004h),000h		;375a   ; de que se muere, a cero
	ld (ix+006h),000h		;375e   ; su energia, a cero
	ld (ix+002h),0ffh		;3762   ; la columna de su sala: 0xFF
	xor a			;3766   ; A a cero, para el que mandas
	ld (01fd2h),a		;3767   ; guarda el que mandas
	ld (ix+004h),a		;376a   ; guarda de que se muere
	ld a,(021a1h)		;376d   ; quien ya no juega
	or (ix+00ch)		;3770   ; su bit
	ld (021a1h),a		;3773   ; guarda quien ya no juega
	ret			;3776   ; fin de muere
pasa_a_otro:		; Al rato de morir uno
	ld a,(01c3eh)		;3777   ; lo que falta para pasar a otro
	and a			;377a   ; es cero? (lo que falta para pasar a otro)
	ret z			;377b   ; sale de pasa_a_otro si es cero: lo que falta para pasar a otro
	dec a			;377c
	ld (01c3eh),a		;377d   ; guarda lo que falta para pasar a otro
	ret nz			;3780   ; sale de pasa_a_otro si no es cero: lo que falta para pasar a otro
	ld a,(01fd2h)		;3781   ; el que mandas
	and a			;3784   ; es cero? (el que mandas)
	ret nz			;3785   ; sale de pasa_a_otro si no es cero: el que mandas
busca_uno_vivo:		; Y si no queda ninguno, acaba la fase
	ld ix,01de6h		;3786   ; los tres exploradores
	ld de,0000dh		;378a
	ld bc,00301h		;378d
busca_uno_vivo_1:
	ld a,(021a1h)		;3790   ; quien ya no juega
	and c			;3793   ; quien ya no juega, solo lo comun con C
	jr nz,busca_uno_vivo_2		;3794   ; no: adelante, a 0x379D: quien ha salido, y su clave
	ld a,0ffh		;3796
	cp (ix+002h)		;3798   ; la columna de su sala
	jr nz,busca_uno_vivo_3		;379b   ; no: adelante, a 0x37A9: el que mandas
busca_uno_vivo_2:
	add ix,de		;379d   ; IX + DE
	sla c		;379f   ; C: x 2
	djnz busca_uno_vivo_1		;37a1   ; repite desde 0x3790, B vueltas: quien ya no juega
	call acaba_la_fase		;37a3   ; quien ha salido, y su clave
	jp empieza_la_fase		;37a6   ; los tres, con todo
busca_uno_vivo_3:
	ld a,c			;37a9
	ld (01fd2h),a		;37aa   ; guarda el que mandas
	ret			;37ad   ; fin de busca_uno_vivo
sin_energia:		; -
	ld (ix+005h),007h		;37ae   ; lo que le falta para cansarse: 7
	ld (ix+004h),003h		;37b2   ; de que se muere: 3
	ld (ix+006h),000h		;37b6   ; su energia, a cero
	ret			;37ba   ; fin de sin_energia
pinta_las_energias:		; -
	ld ix,01de6h		;37bb   ; los tres exploradores
	ld hl,011cah		;37bf
	ld a,(ix+006h)		;37c2   ; su energia
	call pinta_una_barra		;37c5   ; solo lo que ha cambiado
	ld ix,01df3h		;37c8   ; la ficha de Axel
	ld hl,0130ah		;37cc
	ld a,(ix+006h)		;37cf   ; su energia
	call pinta_una_barra		;37d2   ; solo lo que ha cambiado
	ld ix,01e00h		;37d5   ; la ficha de Grauben
	ld hl,0144ah		;37d9
	ld a,(ix+006h)		;37dc   ; su energia
pinta_una_barra:		; Solo lo que ha cambiado
	ld ix,03862h		;37df   ; la barra que se pinta
	srl a		;37e3   ; A: entre 2
	srl a		;37e5   ; A: entre 2
	srl a		;37e7   ; A: entre 2
	push af			;37e9   ; guarda A y banderas mientras llama a punta_de_la_barra
	call punta_de_la_barra		;37ea   ; -
	pop af			;37ed   ; A y banderas otra vez, como en 0x37E9
	cp 010h		;37ee   ; 0x10?
	jr nc,pinta_una_barra_2		;37f0   ; no: adelante, a 0x3811: el primer byte de la barra, a cero
	cp 008h		;37f2   ; 8?
	jr nc,pinta_una_barra_1		;37f4   ; no: adelante, a 0x3804: el primer byte de la barra, a cero
	ld a,e			;37f6
	ld (ix+000h),e		;37f7   ; guarda el primer byte de la barra
	ld (ix+001h),0ffh		;37fa   ; el segundo: 0xFF
	ld (ix+002h),0ffh		;37fe   ; el tercero: 0xFF
	jr pinta_una_barra_3		;3802   ; adelante, a 0x381C: 4 vueltas
pinta_una_barra_1:
	ld (ix+000h),000h		;3804   ; el primer byte de la barra, a cero
	ld (ix+001h),e		;3808   ; guarda el segundo
	ld (ix+002h),0ffh		;380b   ; el tercero: 0xFF
	jr pinta_una_barra_3		;380f   ; adelante, a 0x381C: 4 vueltas
pinta_una_barra_2:
	ld (ix+000h),000h		;3811   ; el primer byte de la barra, a cero
	ld (ix+001h),000h		;3815   ; el segundo, a cero
	ld (ix+002h),e		;3819   ; guarda el tercero
pinta_una_barra_3:
	ld c,003h		;381c
pinta_una_barra_4:
	ld b,004h		;381e   ; 4 vueltas
	di			;3820   ; sin interrupciones mientras: al VDP
	ld a,l			;3821
	out (099h),a		;3822   ; al VDP
	ld a,h			;3824
	out (099h),a		;3825   ; al VDP
	nop			;3827
	nop			;3828
	nop			;3829
	nop			;382a
	nop			;382b
	nop			;382c
	nop			;382d
	nop			;382e
	in a,(098h)		;382f   ; a la VRAM
	cp (ix+000h)		;3831   ; el primer byte de la barra
	jr z,pinta_una_barra_6		;3834   ; si: adelante, a 0x3848
	ld a,(ix+000h)		;3836   ; el primer byte de la barra
	push hl			;3839   ; guarda HL mientras llama a apunta_para_escribir
	push af			;383a   ; guarda A y banderas mientras llama a apunta_para_escribir
	call apunta_para_escribir		;383b   ; HL, la direccion de la VRAM
	pop af			;383e   ; A y banderas otra vez: a la VRAM
pinta_una_barra_5:
	out (098h),a		;383f   ; a la VRAM
	nop			;3841
	nop			;3842
	nop			;3843
	nop			;3844
	djnz pinta_una_barra_5		;3845   ; repite desde 0x383F, B vueltas: a la VRAM
	pop hl			;3847   ; HL otra vez, como en 0x3839
pinta_una_barra_6:
	ld a,l			;3848
	add a,040h		;3849   ; A + 0x40
	ld l,a			;384b
	ld a,000h		;384c
	adc a,h			;384e
	ld h,a			;384f
	inc ix		;3850   ; IX al byte siguiente
	dec c			;3852
	jr nz,pinta_una_barra_4		;3853   ; no: atras, a 0x381E: 4 vueltas
	ei			;3855   ; vuelven las interrupciones, y con ellas la musica
	ret			;3856   ; fin de pinta_una_barra
punta_de_la_barra:		; -
	ld e,07fh		;3857
	and 007h		;3859   ; A: solo los bits de 7
punta_de_la_barra_1:
	and a			;385b   ; mira si A es cero
	ret z			;385c   ; sale de punta_de_la_barra si es cero
	dec a			;385d
	srl e		;385e   ; E: entre 2
	jr punta_de_la_barra_1		;3860   ; atras, a 0x385B

; ----------------------------------------------------------------------
; DATOS barra: Tres bytes
;   0x3862..0x3865  (3 bytes)
DATA_barra:
	defb 000h,000h,000h	; 3862

; ======================================================================
; CODIGO 0x3865..0x38c7  (98 bytes)
; ======================================================================


cansa:		; C puntos de esfuerzo: cada cincuenta, uno de energia; con el truco, un RET
	ld a,(ix+006h)		;3865   ; su energia
	and a			;3868   ; es cero? (su energia)
	ret z			;3869   ; sale de cansa si es cero: su energia
	ld a,(ix+005h)		;386a   ; lo que le falta para cansarse
	sub c			;386d   ; lo que le falta para cansarse - C
	jr c,cansa_1		;386e   ; si: adelante, a 0x3874: su energia, uno menos
	ld (ix+005h),a		;3870   ; guarda lo que le falta para cansarse
	ret			;3873   ; fin de cansa
cansa_1:
	dec (ix+006h)		;3874   ; su energia, uno menos
	jp z,sin_energia		;3877   ; si: -
	ld (ix+005h),032h		;387a   ; lo que le falta para cansarse: 0x32
	neg		;387e   ; A, con el signo cambiado
	ld c,a			;3880
	jr cansa		;3881   ; C puntos de esfuerzo
linterna:		; Con la M
	ld a,0f4h		;3883   ; 0xF4, para si sigue pulsada la M
	out (0aah),a		;3885   ; que fila del teclado
	in a,(0a9h)		;3887   ; la fila del teclado
	bit 2,a		;3889   ; bit 2 de A?
	jr z,linterna_1		;388b   ; no: adelante, a 0x3892: si sigue pulsada la M
	xor a			;388d   ; A a cero, para si sigue pulsada la M
	ld (038c7h),a		;388e   ; guarda si sigue pulsada la M
	ret			;3891   ; fin de linterna
linterna_1:
	ld a,(038c7h)		;3892   ; si sigue pulsada la M
	and a			;3895   ; es cero? (si sigue pulsada la M)
	ret nz			;3896   ; sale de linterna si no es cero: si sigue pulsada la M
	cpl			;3897
	ld (038c7h),a		;3898   ; guarda si sigue pulsada la M
	ld a,(01fd2h)		;389b   ; el que mandas
	ld b,003h		;389e   ; 3 vueltas
	ld ix,01de6h		;38a0   ; los tres exploradores
	ld de,0000dh		;38a4   ; 13: para sumarlo
linterna_2:
	rrca			;38a7   ; el que mandas: gira a la derecha
	jr c,linterna_3		;38a8   ; si: adelante, a 0x38AF: lo que le queda de linterna
	add ix,de		;38aa   ; IX, 13 mas: a lo que sigue
	djnz linterna_2		;38ac   ; repite desde 0x38A7, 3 vueltas
	ret			;38ae   ; fin de linterna
linterna_3:
	ld a,(ix+007h)		;38af   ; lo que le queda de linterna
	and a			;38b2   ; es cero? (lo que le queda de linterna)
	ret z			;38b3   ; sale de linterna si es cero: lo que le queda de linterna
	ld a,(ix+009h)		;38b4   ; sus marcas
	xor 020h		;38b7   ; sus marcas, con los bits de 0x20 del reves
	ld (ix+009h),a		;38b9   ; guarda sus marcas
	ld a,004h		;38bc   ; 4, para el efecto pedido
	ld (01591h),a		;38be   ; guarda el efecto pedido
	ld a,0ffh		;38c1   ; 0xFF, para si hay que repintar la sala
	ld (01250h),a		;38c3   ; guarda si hay que repintar la sala
	ret			;38c6   ; fin de linterna

; ----------------------------------------------------------------------
; DATOS si_sigue_la_m: -
;   0x38c7..0x38c8  (1 bytes)
DATA_si_sigue_la_m:
	defb 000h	; 38c7

; ======================================================================
; CODIGO 0x38c8..0x3a0b  (323 bytes)
; ======================================================================


a_oscuras:		; Todos los colores, a rojo oscuro
	ld hl,0b4d0h		;38c8   ; el bufer de colores
	ld bc,00200h		;38cb
a_oscuras_1:
	ld a,(hl)			;38ce   ; lee el bufer de colores
	and 007h		;38cf   ; el bufer de colores: solo los bits de 7
	ld a,008h		;38d1   ; 8, para guardarlo en el bufer de colores
	jr z,a_oscuras_2		;38d3   ; si: adelante, a 0x38D7
	ld a,009h		;38d5   ; 9, para guardarlo en el bufer de colores
a_oscuras_2:
	ld (hl),a			;38d7   ; lo guarda en el bufer de colores
	inc hl			;38d8   ; HL al byte siguiente de el bufer de colores
	dec bc			;38d9   ; BC, una vuelta menos
	ld a,b			;38da   ; queda algo en BC?
	or c			;38db   ; cero si los dos bytes de BC lo son
	jr nz,a_oscuras_1		;38dc   ; no: atras, a 0x38CE
	ret			;38de   ; fin de a_oscuras
mira_si_hay_luz:		; Con una linterna encendida basta
	ld ix,01de6h		;38df   ; los tres exploradores
	ld b,003h		;38e3   ; 3 vueltas
	ld de,0000dh		;38e5
	ld c,000h		;38e8
mira_si_hay_luz_1:
	ld a,(01fe0h)		;38ea   ; la columna de la sala
	cp (ix+002h)		;38ed   ; la columna de su sala
	jr nz,mira_si_hay_luz_2		;38f0   ; no: adelante, a 0x38FF: si hay luz
	ld a,(01fe1h)		;38f2   ; la fila de la sala
	cp (ix+003h)		;38f5   ; la fila de su sala
	jr nz,mira_si_hay_luz_2		;38f8   ; no: adelante, a 0x38FF: si hay luz
	ld a,(ix+009h)		;38fa   ; sus marcas
	or c			;38fd   ; sus marcas, junto con C
	ld c,a			;38fe   ; sus marcas, a C
mira_si_hay_luz_2:
	add ix,de		;38ff   ; IX + DE
	djnz mira_si_hay_luz_1		;3901   ; repite desde 0x38EA, 3 vueltas: la columna de la sala
	ld a,c			;3903   ; sus marcas, a A
	and 020h		;3904   ; sus marcas: solo los bits de 0x20
	ld hl,01fdbh		;3906   ; si hay luz
	cp (hl)			;3909   ; sus marcas, contra si hay luz
	jr z,mira_si_hay_luz_4		;390a   ; si: adelante, a 0x391B: los tres exploradores
	ld (01fdbh),a		;390c   ; guarda si hay luz
	bit 5,a		;390f   ; bit 5 de sus marcas?
	jr z,mira_si_hay_luz_3		;3911   ; no: adelante, a 0x3918: todos los colores, a rojo oscuro
	call monta_la_sala		;3913   ; dos filas de cuatro piezas grandes, y lo que haya en ella
	jr mira_si_hay_luz_4		;3916   ; adelante, a 0x391B: los tres exploradores
mira_si_hay_luz_3:
	call a_oscuras		;3918   ; todos los colores, a rojo oscuro
mira_si_hay_luz_4:
	ld ix,01de6h		;391b   ; los tres exploradores
	ld de,0000dh		;391f
	ld b,003h		;3922   ; 3 vueltas
mira_si_hay_luz_5:
	bit 5,(ix+009h)		;3924   ; mira el bit 5: sus marcas
	jr z,mira_si_hay_luz_6		;3928   ; si: adelante, a 0x393E: el que mandas
	ld a,(ix+00bh)		;392a   ; la cuenta de la linterna
	inc a			;392d   ; la cuenta de la linterna + 1
	and 03fh		;392e   ; la cuenta de la linterna: solo los bits de 0x3F
	ld (ix+00bh),a		;3930   ; guarda la cuenta de la linterna
	jr nz,mira_si_hay_luz_6		;3933   ; no: adelante, a 0x393E: el que mandas
	dec (ix+007h)		;3935   ; lo que le queda de linterna, uno menos
	jr nz,mira_si_hay_luz_6		;3938   ; no: adelante, a 0x393E: el que mandas
	res 5,(ix+009h)		;393a   ; quita el bit 5: sus marcas
mira_si_hay_luz_6:
	add ix,de		;393e   ; IX + DE
	djnz mira_si_hay_luz_5		;3940   ; repite desde 0x3924, 3 vueltas: mira el bit 5: sus marcas
	ld a,(01fd2h)		;3942   ; el que mandas
	ld b,003h		;3945   ; 3 vueltas
	ld ix,01de6h		;3947   ; los tres exploradores
	ld de,0000dh		;394b   ; 13: para sumarlo
mira_si_hay_luz_7:
	rrca			;394e   ; el que mandas: gira a la derecha
	jr c,mira_si_hay_luz_8		;394f   ; si: adelante, a 0x3956: lo que le queda de linterna
	add ix,de		;3951   ; IX, 13 mas: a lo que sigue
	djnz mira_si_hay_luz_7		;3953   ; repite desde 0x394E, 3 vueltas
	ret			;3955   ; fin de mira_si_hay_luz
mira_si_hay_luz_8:
	ld a,(ix+007h)		;3956   ; lo que le queda de linterna
	ld hl,016d2h		;3959
	jp pinta_una_barra		;395c   ; solo lo que ha cambiado
toca_a_la_arana:		; -
	ld a,(01785h)		;395f   ; si hay arana en la sala
	and a			;3962   ; es cero? (si hay arana en la sala)
	ret z			;3963   ; sale de toca_a_la_arana si es cero: si hay arana en la sala
	ld c,(ix+000h)		;3964   ; su columna
	srl c		;3967   ; entre 8: su columna
	srl c		;3969   ; entre 8: su columna
	srl c		;396b   ; entre 8: su columna
	ld hl,09da0h		;396d   ; las marcas de la arana
	bit 1,(hl)		;3970   ; bit 1 de las marcas de la arana?
	call nz,borde_de_la_arana		;3972   ; -
	ld a,(09da2h)		;3975   ; lo que le queda de andar
	cp c			;3978   ; lo que le queda de andar, contra C
	ret nz			;3979   ; sale de toca_a_la_arana si no es igual (lo que le queda de andar)
	set 1,(hl)		;397a   ; pone el bit 1 de lo que hay en HL
	ld a,(ix+009h)		;397c   ; sus marcas
	and 0f9h		;397f   ; sus marcas: solo los bits de 0xF9
	set 7,a		;3981   ; pone el bit 7 de sus marcas
	ld (ix+009h),a		;3983   ; guarda sus marcas
	ret			;3986   ; fin de toca_a_la_arana
borde_de_la_arana:		; -
	ld a,(09d9eh)		;3987   ; la columna de la arana
	srl a		;398a   ; entre 8: la columna de la arana
	srl a		;398c   ; entre 8: la columna de la arana
	srl a		;398e   ; entre 8: la columna de la arana
	bit 0,(hl)		;3990   ; bit 0 de lo que hay en HL?
	jr z,borde_de_la_arana_1		;3992   ; no: adelante, a 0x3996
	add a,007h		;3994   ; la columna de la arana + 7
borde_de_la_arana_1:
	cp c			;3996   ; la columna de la arana, contra C
	ret nz			;3997   ; sale de borde_de_la_arana si no es igual
	set 3,(hl)		;3998   ; pone el bit 3 de lo que hay en HL
	push bc			;399a   ; guarda BC mientras llama a le_quita_energia
	push hl			;399b   ; guarda HL mientras llama a le_quita_energia
	ld c,00ah		;399c
	call le_quita_energia		;399e   ; C puntos
	pop hl			;39a1   ; HL otra vez, como en 0x399B
	pop bc			;39a2   ; BC otra vez, como en 0x399A
	ret			;39a3   ; fin de borde_de_la_arana
reparte_la_botella:		; Con la N y mandando a Grauben: 32 de energia a cada uno de los que esten
	ld a,0f4h		;39a4   ; 0xF4, para si sigue pulsada la N
	out (0aah),a		;39a6   ; que fila del teclado
	in a,(0a9h)		;39a8   ; la fila del teclado
	bit 3,a		;39aa   ; bit 3 de A?
	jr z,reparte_la_botella_1		;39ac   ; no: adelante, a 0x39B3: si sigue pulsada la N
	xor a			;39ae   ; A a cero, para si sigue pulsada la N
	ld (03a0bh),a		;39af   ; guarda si sigue pulsada la N
	ret			;39b2   ; fin de reparte_la_botella
reparte_la_botella_1:
	ld a,(03a0bh)		;39b3   ; si sigue pulsada la N
	and a			;39b6   ; es cero? (si sigue pulsada la N)
	ret nz			;39b7   ; sale de reparte_la_botella si no es cero: si sigue pulsada la N
	ld a,0ffh		;39b8   ; 0xFF, para si sigue pulsada la N
	ld (03a0bh),a		;39ba   ; guarda si sigue pulsada la N
	ld a,(01fd2h)		;39bd   ; el que mandas
	cp 004h		;39c0   ; el que mandas: 4?
	ret nz			;39c2   ; sale de reparte_la_botella si no es igual (el que mandas)
	ld a,(01b38h)		;39c3   ; lo que queda en la botella
	and a			;39c6   ; es cero? (lo que queda en la botella)
	ret z			;39c7   ; sale de reparte_la_botella si es cero: lo que queda en la botella
	sub 008h		;39c8   ; A - 8
	jr nc,reparte_la_botella_2		;39ca   ; no: adelante, a 0x39CD: lo que queda en la botella
	xor a			;39cc   ; A a cero, para lo que queda en la botella
reparte_la_botella_2:
	ld (01b38h),a		;39cd   ; guarda lo que queda en la botella
	push af			;39d0   ; guarda A y banderas mientras llama a pinta_una_barra
	ld hl,015d2h		;39d1
	call pinta_una_barra		;39d4   ; solo lo que ha cambiado
	pop af			;39d7   ; A y banderas otra vez: los tres exploradores
	ld ix,01de6h		;39d8   ; los tres exploradores
	ld de,0000dh		;39dc
	ld b,003h		;39df   ; 3 vueltas
reparte_la_botella_3:
	ld a,(ix+009h)		;39e1   ; sus marcas
	and 00eh		;39e4   ; sus marcas: solo los bits de 0x0E
	jr nz,reparte_la_botella_5		;39e6   ; no: adelante, a 0x3A06
	ld a,(01fe0h)		;39e8   ; la columna de la sala
	cp (ix+002h)		;39eb   ; la columna de su sala
	jr nz,reparte_la_botella_5		;39ee   ; no: adelante, a 0x3A06
	ld a,(01fe1h)		;39f0   ; la fila de la sala
	cp (ix+003h)		;39f3   ; la fila de su sala
	jr nz,reparte_la_botella_5		;39f6   ; no: adelante, a 0x3A06
	ld a,(ix+006h)		;39f8   ; su energia
	add a,020h		;39fb   ; su energia + 0x20
	cp 0c0h		;39fd   ; su energia: 0xC0?
	jr c,reparte_la_botella_4		;39ff   ; si: adelante, a 0x3A03: su energia
	ld a,0bfh		;3a01   ; 0xBF, para su energia
reparte_la_botella_4:
	ld (ix+006h),a		;3a03   ; guarda su energia
reparte_la_botella_5:
	add ix,de		;3a06   ; IX + DE
	djnz reparte_la_botella_3		;3a08   ; repite desde 0x39E1, 3 vueltas: sus marcas
	ret			;3a0a   ; fin de reparte_la_botella

; ----------------------------------------------------------------------
; DATOS si_sigue_la_n: -
;   0x3a0b..0x3a0c  (1 bytes)
DATA_si_sigue_la_n:
	defb 000h	; 3a0b

; ======================================================================
; CODIGO 0x3a0c..0x3b42  (310 bytes)
; ======================================================================


llena_la_botella:		; Grauben, agachada al lado del agua
	ld a,(01fd2h)		;3a0c   ; el que mandas
	bit 2,a		;3a0f   ; bit 2 del que mandas?
	ret z			;3a11   ; sale de llena_la_botella si es cero: el que mandas
	ld a,(01b3bh)		;3a12   ; cuantos sitios donde beber hay
	and a			;3a15   ; es cero? (cuantos sitios donde beber hay)
	ret z			;3a16   ; sale de llena_la_botella si es cero: cuantos sitios donde beber hay
	ld a,(ix+001h)		;3a17   ; su linea
	cp 038h		;3a1a   ; su linea: 0x38?
	ret c			;3a1c   ; sale de llena_la_botella si es menor (su linea)
	ld hl,(01c4dh)		;3a1d   ; donde beber en esta sala
	inc hl			;3a20   ; HL al byte siguiente de donde beber en esta sala
	ld a,(ix+000h)		;3a21   ; su columna
	sub 010h		;3a24   ; su columna - 0x10
	bit 0,(ix+009h)		;3a26   ; mira el bit 0: sus marcas
	jr z,llena_la_botella_1		;3a2a   ; si: adelante, a 0x3A2F
	dec hl			;3a2c   ; HL, al byte de antes de donde beber en esta sala
	add a,018h		;3a2d   ; su columna + 0x18
llena_la_botella_1:
	ld c,(hl)			;3a2f   ; C, de donde beber en esta sala
	srl c		;3a30   ; donde beber en esta sala: entre 2
	srl c		;3a32   ; donde beber en esta sala: entre 2
	srl c		;3a34   ; donde beber en esta sala: entre 2
	srl a		;3a36   ; su columna: entre 2
	srl a		;3a38   ; su columna: entre 2
	srl a		;3a3a   ; su columna: entre 2
	cp c			;3a3c   ; su columna, contra donde beber en esta sala
	jr z,llena_la_botella_2		;3a3d   ; si: adelante, a 0x3A42: quita el bit 2: su columna
	inc a			;3a3f   ; su columna + 1
	cp c			;3a40   ; su columna, contra donde beber en esta sala
	ret nz			;3a41   ; sale de llena_la_botella si no es igual
llena_la_botella_2:
	res 2,(ix+000h)		;3a42   ; quita el bit 2: su columna
	ld (ix+008h),008h		;3a46   ; su dibujo: 8
	ld a,(01b38h)		;3a4a   ; lo que queda en la botella
	inc a			;3a4d   ; lo que queda en la botella + 1
	cp 0c0h		;3a4e   ; lo que queda en la botella: 0xC0?
	jr c,llena_la_botella_3		;3a50   ; si: adelante, a 0x3A54: lo que queda en la botella
	ld a,0bfh		;3a52   ; 0xBF, para lo que queda en la botella
llena_la_botella_3:
	ld (01b38h),a		;3a54   ; guarda lo que queda en la botella
	ld hl,015d2h		;3a57
	push ix		;3a5a   ; guarda IX mientras llama a pinta_una_barra
	call pinta_una_barra		;3a5c   ; solo lo que ha cambiado
	pop ix		;3a5f   ; IX otra vez, como en 0x3A5A
	ret			;3a61   ; fin de llena_la_botella
le_da_un_geiser:		; -
	ld a,(01b3ah)		;3a62   ; cuantos geiseres hay
	and a			;3a65   ; es cero? (cuantos geiseres hay)
	ret z			;3a66   ; sale de le_da_un_geiser si es cero: cuantos geiseres hay
	ld b,a			;3a67
	ld a,(ix+000h)		;3a68   ; la columna del geiser
	add a,00ch		;3a6b   ; la columna del geiser + 0x0C
	ld e,a			;3a6d   ; la columna del geiser, a E
	ld d,(ix+001h)		;3a6e   ; su linea
	push ix		;3a71   ; guarda IX: el bucle lo gasta
	ld ix,0a076h		;3a73   ; los geiseres
le_da_un_geiser_1:
	ld a,(ix+002h)		;3a77   ; su dibujo
	and a			;3a7a   ; es cero? (su dibujo)
	jr z,le_da_un_geiser_2		;3a7b   ; si: adelante, a 0x3AA6
	ld a,(ix+001h)		;3a7d   ; su linea
	sub d			;3a80   ; su linea - su linea
	cp 02ch		;3a81   ; su linea - su linea: 0x2C?
	jr nc,le_da_un_geiser_2		;3a83   ; no: adelante, a 0x3AA6
	ld a,(ix+000h)		;3a85   ; la columna del geiser
	cp e			;3a88   ; la columna del geiser, contra la columna del geiser
	jr nc,le_da_un_geiser_2		;3a89   ; no: adelante, a 0x3AA6
	add a,01ch		;3a8b   ; la columna del geiser + 0x1C
	cp e			;3a8d   ; la columna del geiser, contra la columna del geiser
	jr c,le_da_un_geiser_2		;3a8e   ; si: adelante, a 0x3AA6
	ei			;3a90   ; vuelven las interrupciones, y con ellas la musica
	halt			;3a91
	di			;3a92   ; sin interrupciones: va a usar la pila o el VDP
	ld hl,00000h		;3a93
	ld de,00000h		;3a96
	ld bc,02710h		;3a99   ; 10000 bytes
	ldir		;3a9c   ; copia BC bytes de HL a DE
	pop ix		;3a9e   ; IX otra vez: C puntos de esfuerzo
	ld c,0c8h		;3aa0
	call cansa		;3aa2   ; C puntos de esfuerzo
	ret			;3aa5   ; fin de le_da_un_geiser
le_da_un_geiser_2:
	push bc			;3aa6   ; guarda BC: hace falta para otra cosa
	ld bc,00004h		;3aa7   ; 4: para sumarlo
	add ix,bc		;3aaa   ; IX, 4 mas: a lo que sigue
	pop bc			;3aac   ; BC otra vez, como en 0x3AA6
	djnz le_da_un_geiser_1		;3aad   ; repite desde 0x3A77, B vueltas: su dibujo
	pop ix		;3aaf   ; saca IX, que se guardo antes de llegar aqui
	ret			;3ab1   ; fin de le_da_un_geiser
serpiente_del_lago:		; En dos salas
	ld a,(01c3eh)		;3ab2   ; lo que falta para pasar a otro
	and a			;3ab5   ; es cero? (lo que falta para pasar a otro)
	ret nz			;3ab6   ; sale de serpiente_del_lago si no es cero: lo que falta para pasar a otro
	ld a,(01c40h)		;3ab7   ; que sala es
	cp 097h		;3aba   ; que sala es: 0x97?
	jr z,serpiente_del_lago_1		;3abc   ; si: adelante, a 0x3AC1: el que mandas
	cp 0a8h		;3abe   ; que sala es: 0xA8?
	ret nz			;3ac0   ; sale de serpiente_del_lago si no es igual
serpiente_del_lago_1:
	ld a,(01fd2h)		;3ac1   ; el que mandas
	ld ix,01de6h		;3ac4   ; los tres exploradores
	bit 0,a		;3ac8   ; bit 0 del que mandas?
	jr nz,serpiente_del_lago_2		;3aca   ; si: adelante, a 0x3AD8: la columna de su sala
	ld ix,01df3h		;3acc   ; la ficha de Axel
	bit 1,a		;3ad0   ; bit 1 del que mandas?
	jr nz,serpiente_del_lago_2		;3ad2   ; si: adelante, a 0x3AD8: la columna de su sala
	ld ix,01e00h		;3ad4   ; la ficha de Grauben
serpiente_del_lago_2:
	ld a,(ix+002h)		;3ad8   ; la columna de su sala
	cp 0ffh		;3adb   ; es 0xFF? (la columna de su sala)
	ret z			;3add   ; sale de serpiente_del_lago si es igual (la columna de su sala)
	ld a,(ix+000h)		;3ade   ; su columna
	cp 028h		;3ae1   ; su columna: 0x28?
	ret c			;3ae3   ; sale de serpiente_del_lago si es menor (su columna)
	cp 0f0h		;3ae4   ; su columna: 0xF0?
	ret nc			;3ae6   ; sale de serpiente_del_lago si es mayor o igual
	ld hl,(03b52h)		;3ae7   ; por donde va la serpiente
	ld a,h			;3aea   ; por donde va la serpiente, byte alto, a A
	and a			;3aeb   ; mira si A es cero
	jr nz,serpiente_del_lago_3		;3aec   ; no: adelante, a 0x3B04: pone el bit 7: sus marcas
	ld hl,03b5bh		;3aee   ; cuanto sale y con que dibujo
	ld a,(ix+001h)		;3af1   ; su linea
	cp 038h		;3af4   ; su linea: 0x38?
	ret nz			;3af6   ; sale de serpiente_del_lago si no es igual (su linea)
	ld a,r		;3af7   ; un numero al azar: el registro R
	and 007h		;3af9   ; un numero al azar: solo los bits de 7
	ret nz			;3afb   ; sale de serpiente_del_lago si no es cero
	ld a,(01fd1h)		;3afc   ; el mando leido
	and 003h		;3aff   ; el mando leido: solo los bits de 3
	jr z,serpiente_del_lago_3		;3b01   ; si: adelante, a 0x3B04: pone el bit 7: sus marcas
	ret			;3b03   ; fin de serpiente_del_lago
serpiente_del_lago_3:
	set 7,(ix+009h)		;3b04   ; pone el bit 7: sus marcas
	ld b,(hl)			;3b08   ; B, de por donde va la serpiente
	ld a,b			;3b09   ; por donde va la serpiente, a A
	cp 0ffh		;3b0a   ; es 0xFF?
	jr z,se_lo_ha_comido		;3b0c   ; si: -
	sub 050h		;3b0e   ; por donde va la serpiente - 0x50
	ld (0343fh),a		;3b10   ; guarda lo que asoma la serpiente
	inc hl			;3b13   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;3b14   ; lee el byte que toca
	inc hl			;3b15   ; HL al byte siguiente, para la proxima
	ld (03b52h),hl		;3b16   ; guarda por donde va la serpiente
	ex af,af'			;3b19   ; guarda A en el otro juego: su columna
	ld a,(ix+000h)		;3b1a   ; su columna
	ld c,00ch		;3b1d
	bit 0,(ix+009h)		;3b1f   ; mira el bit 0: sus marcas
	jr z,serpiente_del_lago_4		;3b23   ; si: adelante, a 0x3B27: -
	ld c,0fch		;3b25
serpiente_del_lago_4:
	sub c			;3b27   ; su columna - C
	ld c,a			;3b28
	ld hl,03b42h		;3b29   ; -
	ld (01fd9h),hl		;3b2c   ; guarda las posturas que tocan
	ex af,af'			;3b2f   ; recupera el A guardado: -
	ld ix,03b4fh		;3b30
	call pinta_la_serpiente		;3b34   ; -
	ret			;3b37   ; fin de serpiente_del_lago
se_lo_ha_comido:		; -
	xor a			;3b38   ; A a cero, para por donde va, byte alto
	ld (03b53h),a		;3b39   ; guarda por donde va, byte alto
	ld (0343fh),a		;3b3c   ; guarda lo que asoma la serpiente
	jp muere		;3b3f   ; -

; ----------------------------------------------------------------------
; DATOS mascaras_de_la_serpiente: -
;   0x3b42..0x3b52  (16 bytes)
DATA_mascaras_de_la_serpiente:
	defb 028h,01bh,028h,01bh,028h,01bh,028h,01bh,028h,01bh,028h,01bh,028h,01bh,028h,01bh	; 3b42  (.(.(.(.(.(.(.(.

; ----------------------------------------------------------------------
; DATOS por_donde_va_la_serpiente: -
;   0x3b52..0x3b5b  (9 bytes)
DATA_por_donde_va_la_serpiente:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3b52  .........

; ----------------------------------------------------------------------
; DATOS pasos_de_la_serpiente: Cuanto sale y con que dibujo
;   0x3b5b..0x3b78  (29 bytes)
DATA_pasos_de_la_serpiente:
	defb 050h,000h,050h,000h,050h,001h,050h,001h,050h,002h,050h,002h,050h,003h,050h,003h	; 3b5b  P.P.P.P.P.P.P.P.
	defb 050h,004h,050h,004h,052h,004h,054h,004h,056h,004h,058h,004h,0ffh	; 3b6b  P.P.R.T.V.X..

; ======================================================================
; CODIGO 0x3b78..0x3bef  (119 bytes)
; ======================================================================


pinta_la_serpiente:		; -
	ld l,000h		;3b78
	ld h,a			;3b7a
	srl h		;3b7b   ; H: entre 2
	rr l		;3b7d   ; L: a la derecha, con el acarreo
	ld de,0950ch		;3b7f   ; cinco dibujos
	add hl,de			;3b82   ; HL + cinco dibujos
	ex de,hl			;3b83   ; HL pasa a DE: cinco dibujos
	ld h,004h		;3b84
	ld a,060h		;3b86   ; 0x60 menos B
	sub b			;3b88   ; 0x60 menos B - B
	ld l,a			;3b89
	ret z			;3b8a   ; sale de pinta_la_serpiente si es cero
	call nc,pinta_la_figura		;3b8b   ; con su trozo de colores
	ret			;3b8e   ; fin de pinta_la_serpiente
mira_si_salen:		; Por la sala 15, 25
	ld ix,01de6h		;3b8f   ; los tres exploradores
	call mira_si_sale_uno		;3b93   ; -
	ld ix,01df3h		;3b96   ; la ficha de Axel
	call mira_si_sale_uno		;3b9a   ; -
	ld ix,01e00h		;3b9d   ; la ficha de Grauben
mira_si_sale_uno:		; -
	ld a,(021a1h)		;3ba1   ; quien ya no juega
	and (ix+00ch)		;3ba4   ; su bit
	ret nz			;3ba7   ; sale de mira_si_sale_uno si no es cero: su bit
	ld a,(ix+002h)		;3ba8   ; la columna de su sala
	cp 00fh		;3bab   ; la columna de su sala: 0x0F?
	ret nz			;3bad   ; sale de mira_si_sale_uno si no es igual (la columna de su sala)
	ld a,(ix+003h)		;3bae   ; la fila de su sala
	cp 019h		;3bb1   ; la fila de su sala: 0x19?
	ret nz			;3bb3   ; sale de mira_si_sale_uno si no es igual (la fila de su sala)
	ld a,(ix+000h)		;3bb4   ; su columna
	and 0f0h		;3bb7   ; su columna: solo los bits de 0xF0
	cp 070h		;3bb9   ; su columna: 0x70?
	ret nz			;3bbb   ; sale de mira_si_sale_uno si no es igual
	ld a,(021a0h)		;3bbc   ; quien ha salido
	or (ix+00ch)		;3bbf   ; su bit
	ld (021a0h),a		;3bc2   ; guarda quien ha salido
	ld a,(021a1h)		;3bc5   ; quien ya no juega
	or (ix+00ch)		;3bc8   ; su bit
	ld (021a1h),a		;3bcb   ; guarda quien ya no juega
	ld a,(ix+00ch)		;3bce   ; su bit
	ld ix,03befh		;3bd1   ; LIDENBROCK, AXEL y GRAUBEN
	rrca			;3bd5   ; entre 2: su bit
	jr c,mira_si_sale_uno_1		;3bd6   ; si: adelante, a 0x3BE3: puntos y colores, a cero
	ld ix,03c2fh		;3bd8
	rrca			;3bdc   ; entre 2: su bit
	jr c,mira_si_sale_uno_1		;3bdd   ; si: adelante, a 0x3BE3: puntos y colores, a cero
	ld ix,03c65h		;3bdf
mira_si_sale_uno_1:
	call borra_dos_tercios		;3be3   ; puntos y colores, a cero
	call escribe_los_textos		;3be6   ; columna, linea y texto, hasta un 0xFF
	call espera_otra_tecla		;3be9   ; -
	jp busca_uno_vivo		;3bec   ; Y si no queda ninguno, acaba la fase

; ----------------------------------------------------------------------
; DATOS textos_de_haber_salido: LIDENBROCK, AXEL y GRAUBEN
;   0x3bef..0x3c9b  (172 bytes)
DATA_textos_de_haber_salido:
	defb 005h,008h,007h,045h,04ch,020h,050h,052h,04fh,046h,045h,053h,04fh,052h,020h,04ch	; 3bef  ...EL PROFESOR L
	defb 049h,044h,045h,04eh,042h,052h,04fh,043h,04bh,020h,020h,0a0h,000h,00ah,007h,020h	; 3bff  IDENBROCK  .... 
	defb 048h,041h,020h,043h,04fh,04eh,053h,045h,047h,055h,049h,044h,04fh,020h,053h,041h	; 3c0f  HA CONSEGUIDO SA
	defb 04ch,049h,052h,020h,044h,045h,020h,04ch,041h,020h,047h,052h,055h,054h,0c1h,0ffh	; 3c1f  LIR DE LA GRUT..
	defb 005h,008h,007h,020h,020h,020h,041h,058h,045h,04ch,020h,048h,041h,020h,043h,04fh	; 3c2f  ...   AXEL HA CO
	defb 04eh,053h,045h,047h,055h,049h,044h,04fh,020h,0a0h,005h,00ah,007h,020h,020h,020h	; 3c3f  NSEGUIDO ....   
	defb 020h,053h,041h,04ch,049h,052h,020h,044h,045h,020h,04ch,041h,020h,047h,052h,055h	; 3c4f   SALIR DE LA GRU
	defb 054h,041h,020h,020h,0a0h,0ffh,005h,008h,007h,020h,047h,052h,041h,055h,042h,045h	; 3c5f  TA  ..... GRAUBE
	defb 04eh,020h,048h,041h,020h,043h,04fh,04eh,053h,045h,047h,055h,049h,044h,04fh,020h	; 3c6f  N HA CONSEGUIDO 
	defb 0a0h,005h,00ah,007h,020h,020h,020h,053h,041h,04ch,049h,052h,020h,044h,045h,020h	; 3c7f  ....   SALIR DE 
	defb 04ch,041h,020h,047h,052h,055h,054h,041h,020h,020h,0a0h,0ffh	; 3c8f  LA GRUTA  ..

; ======================================================================
; CODIGO 0x3c9b..0x3d01  (102 bytes)
; ======================================================================


acaba_la_fase:		; Quien ha salido, y su clave
	call calla_las_tres_voces		;3c9b   ; las tres, a una partitura vacia
	call borra_dos_tercios		;3c9e   ; puntos y colores, a cero
	ld a,(021a0h)		;3ca1   ; quien ha salido
	ld ix,03d01h		;3ca4   ; quien ha salido, y la clave
	and a			;3ca8   ; es cero? (quien ha salido)
	jr z,acaba_la_fase_1		;3ca9   ; si: adelante, a 0x3CAF: columna, linea y texto, hasta
	ld ix,03d37h		;3cab
acaba_la_fase_1:
	push af			;3caf   ; guarda A y banderas mientras llama a escribe_los_textos
	call escribe_los_textos		;3cb0   ; columna, linea y texto, hasta un 0xFF
	pop af			;3cb3   ; A y banderas otra vez: columna, linea y texto, hasta
	rrca			;3cb4   ; entre 2: A y banderas otra vez
	ld ix,03d54h		;3cb5
	push af			;3cb9   ; guarda A y banderas mientras llama a escribe_los_textos
	call c,escribe_los_textos		;3cba   ; columna, linea y texto, hasta un 0xFF
	pop af			;3cbd   ; A y banderas otra vez: columna, linea y texto, hasta
	ld ix,03d70h		;3cbe
	rrca			;3cc2   ; entre 2: A y banderas otra vez
	push af			;3cc3   ; guarda A y banderas mientras llama a escribe_los_textos
	call c,escribe_los_textos		;3cc4   ; columna, linea y texto, hasta un 0xFF
	pop af			;3cc7   ; A y banderas otra vez: columna, linea y texto, hasta
	ld ix,03d84h		;3cc8
	rrca			;3ccc   ; entre 2: A y banderas otra vez
	call c,escribe_los_textos		;3ccd   ; columna, linea y texto, hasta un 0xFF
	call espera_otra_tecla		;3cd0   ; -
	ld a,(021a0h)		;3cd3   ; quien ha salido
	sub 001h		;3cd6   ; quien ha salido - 1
	ret c			;3cd8   ; sale de acaba_la_fase si hay acarreo: quien ha salido
	add a,a			;3cd9   ; quien ha salido + quien ha salido
	add a,a			;3cda   ; quien ha salido + quien ha salido + quien ha salido + quien ha salido
	add a,a			;3cdb   ; quien ha salido + quien ha + quien ha + quien ha salido + quien ha + quien ha
	ld c,a			;3cdc   ; quien ha salido + quien ha + + quien ha salido +, a C
	ld b,000h		;3cdd   ; B a cero: solo cuenta C
	ld hl,03de6h		;3cdf   ; 0x3DE6: a lo que se suma
	add hl,bc			;3ce2   ; 0x3DE6: a lo que se suma + BC
	ld de,03ddch		;3ce3
	ld bc,00008h		;3ce6   ; 8 bytes
	ldir		;3ce9   ; copia BC bytes de HL a DE
	ld ix,03db7h		;3ceb
	call escribe_los_textos		;3cef   ; columna, linea y texto, hasta un 0xFF
	call espera_otra_tecla		;3cf2   ; -
	jp repite_o_pasa		;3cf5   ; S, otra vez la fase
espera_otra_tecla:		; -
	call espera_a_que_sueltes		;3cf8   ; todas
	call espera_una_tecla		;3cfb   ; cualquiera
	jp borra_dos_tercios		;3cfe   ; puntos y colores, a cero

; ----------------------------------------------------------------------
; DATOS textos_del_final: Quien ha salido, y la clave
;   0x3d01..0x3e1e  (285 bytes)
DATA_textos_del_final:
	defb 005h,008h,042h,020h,020h,04eh,041h,044h,049h,045h,020h,048h,041h,020h,043h,04fh	; 3d01  ..B  NADIE HA CO
	defb 04eh,053h,045h,047h,055h,049h,044h,04fh,020h,020h,0a0h,005h,00ah,042h,020h,020h	; 3d11  NSEGUIDO  ...B  
	defb 020h,053h,041h,04ch,049h,052h,020h,044h,045h,020h,04ch,041h,020h,047h,052h,055h	; 3d21   SALIR DE LA GRU
	defb 054h,041h,020h,020h,0a0h,0ffh,005h,006h,047h,020h,020h,020h,048h,041h,020h,043h	; 3d31  TA  ....G   HA C
	defb 04fh,04eh,053h,045h,047h,055h,049h,044h,04fh,020h,053h,041h,04ch,049h,052h,020h	; 3d41  ONSEGUIDO SALIR 
	defb 020h,0a0h,0ffh,005h,008h,045h,020h,045h,04ch,020h,050h,052h,04fh,046h,045h,053h	; 3d51   ....E EL PROFES
	defb 04fh,052h,020h,04ch,049h,044h,045h,04eh,042h,052h,04fh,043h,04bh,0a0h,0ffh,005h	; 3d61  OR LIDENBROCK...
	defb 00ah,045h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,041h,058h,045h,04ch	; 3d71  .E          AXEL
	defb 020h,0a0h,0ffh,005h,00ch,045h,020h,020h,020h,020h,020h,020h,020h,020h,020h,047h	; 3d81   ....E         G
	defb 052h,041h,055h,042h,045h,04eh,0a0h,0ffh,005h,008h,007h,050h,055h,04ch,053h,041h	; 3d91  RAUBEN.....PULSA
	defb 020h,044h,049h,053h,050h,041h,052h,04fh,020h,050h,041h,052h,041h,020h,04ah,055h	; 3da1   DISPARO PARA JU
	defb 047h,041h,052h,020h,0a0h,0ffh,000h,008h,005h,020h,043h,04fh,044h,049h,047h,04fh	; 3db1  GAR ..... CODIGO
	defb 020h,050h,041h,052h,041h,020h,04ch,041h,020h,053h,049h,047h,055h,049h,045h,04eh	; 3dc1   PARA LA SIGUIEN
	defb 054h,045h,020h,046h,041h,053h,045h,0a0h,00ch,00ah,047h,031h,032h,033h,034h,035h	; 3dd1  TE FASE...G12345
	defb 036h,037h,038h,0a0h,0ffh,053h,04dh,049h,054h,048h,053h,020h,020h,050h,04fh,047h	; 3de1  678..SMITHS  POG
	defb 055h,045h,053h,020h,020h,047h,04fh,044h,046h,041h,054h,048h,020h,053h,055h,047h	; 3df1  UES  GODFATH SUG
	defb 041h,052h,020h,043h,020h,052h,045h,04dh,020h,020h,020h,020h,020h,053h,049h,053h	; 3e01  AR C REM     SIS
	defb 054h,045h,052h,020h,020h,04ch,04fh,055h,020h,052h,045h,045h,044h	; 3e11  TER  LOU REED

; ======================================================================
; CODIGO 0x3e1e..0x3e3c  (30 bytes)
; ======================================================================


pide_que_dispares:		; -
	call borra_dos_tercios		;3e1e   ; puntos y colores, a cero
	ld ix,03d99h		;3e21
	call escribe_los_textos		;3e25   ; columna, linea y texto, hasta un 0xFF
pide_que_dispares_1:
	call lee_el_mando		;3e28   ; E
	bit 4,e		;3e2b   ; bit 4 de E?
	jr z,pide_que_dispares_1		;3e2d   ; no: atras, a 0x3E28: E
	ret			;3e2f   ; fin de pide_que_dispares
copia_los_colores:		; A 0xB800
	ld hl,03e3ch		;3e30   ; el byte de color del MSX para cada uno de los 128
	ld de,0b800h		;3e33   ; los colores del Spectrum en el MSX
	ld bc,00080h		;3e36   ; 128 bytes
	ldir		;3e39   ; copia el byte de color del MSX para cada uno en: los colores del Spectrum en el MSX
	ret			;3e3b   ; fin de copia_los_colores

; ----------------------------------------------------------------------
; DATOS colores_del_spectrum: El byte de color del MSX para cada uno de los
;   128
;   0x3e3c..0x3ebc  (128 bytes)
DATA_colores_del_spectrum:
	defb 011h,041h,061h,0d1h,0c1h,051h,0a1h,0e1h,014h,044h,064h,0d4h,0c4h,054h,0a4h,0e4h	; 3e3c  .Aa..Q...Dd..T..
	defb 016h,046h,066h,0d6h,0c6h,056h,0a6h,0e6h,01dh,04dh,06dh,0ddh,0cdh,05dh,0adh,0edh	; 3e4c  .Ff..V...Mm..]..
	defb 01ch,04ch,06ch,0dch,0cch,05ch,0ach,0ech,015h,045h,065h,0d5h,0c5h,055h,0a5h,0e5h	; 3e5c  .Ll..\...Ee..U..
	defb 01ah,04ah,06ah,0dah,0cah,05ah,0aah,0eah,01eh,04eh,06eh,0deh,0ceh,05eh,0aeh,0eeh	; 3e6c  .Jj..Z...Nn..^..
	defb 011h,041h,061h,081h,021h,071h,0b1h,0f1h,014h,044h,064h,084h,024h,074h,0b4h,0f4h	; 3e7c  .Aa.!q...Dd.$t..
	defb 016h,046h,066h,086h,026h,076h,0b6h,0f6h,018h,048h,068h,088h,028h,078h,0b8h,0f8h	; 3e8c  .Ff.&v...Hh.(x..
	defb 012h,042h,062h,082h,022h,072h,0b2h,0f2h,017h,047h,067h,087h,027h,077h,0b7h,0f7h	; 3e9c  .Bb."r...Gg.'w..
	defb 01bh,04bh,06bh,08bh,02bh,07bh,0bbh,0fbh,01fh,04fh,06fh,08fh,02fh,07fh,0bfh,0ffh	; 3eac  .Kk.+{...Oo./...

; ======================================================================
; CODIGO 0x3ebc..0x3ee0  (36 bytes)
; ======================================================================


prepara_la_pantalla:		; Registros, puntos, colores y casillas
	call pon_los_registros		;3ebc   ; los ocho del VDP
	call borra_los_puntos		;3ebf   ; A cero
	call casillas_en_orden		;3ec2   ; por columnas dentro de cada tercio
	ld b,0f1h		;3ec5
	call llena_los_colores		;3ec7   ; con el valor B
	jp enciende_la_pantalla		;3eca   ; registro 1
pon_los_registros:		; Los ocho del VDP
	ld c,099h		;3ecd
	ld hl,03ee0h		;3ecf   ; del 7 al 0
	ld b,008h		;3ed2
pon_los_registros_1:
	outi		;3ed4
	ld a,b			;3ed6
	or 080h		;3ed7   ; A, con los bits de 0x80 puestos
	out (c),a		;3ed9
	and 07fh		;3edb   ; A: solo los bits de 0x7F
	jr nz,pon_los_registros_1		;3edd   ; no: atras, a 0x3ED4
	ret			;3edf   ; fin de pon_los_registros

; ----------------------------------------------------------------------
; DATOS valores_del_vdp: Del 7 al 0
;   0x3ee0..0x3ee8  (8 bytes)
DATA_valores_del_vdp:
	defb 001h,007h,036h,003h,0ffh,006h,080h,002h	; 3ee0  ..6.....

; ======================================================================
; CODIGO 0x3ee8..0x3f36  (78 bytes)
; ======================================================================


borra_los_puntos:		; A cero
	ld hl,00000h		;3ee8
	ld de,04000h		;3eeb
	ld b,000h		;3eee   ; 0 vueltas
	jr llena_de_un_valor		;3ef0   ; DE veces B, desde HL
llena_los_colores:		; Con el valor B
	ld hl,02000h		;3ef2
	ld de,01800h		;3ef5
llena_de_un_valor:		; DE veces B, desde HL
	call apunta_para_escribir		;3ef8   ; HL, la direccion de la VRAM
	ld c,098h		;3efb
llena_de_un_valor_1:
	out (c),b		;3efd
	dec de			;3eff   ; DE, una vuelta menos
	ld a,d			;3f00   ; queda algo en DE?
	or e			;3f01   ; cero si los dos bytes de DE lo son
	jr nz,llena_de_un_valor_1		;3f02   ; no: atras, a 0x3EFD
	ret			;3f04   ; fin de llena_de_un_valor
casillas_en_orden:		; Por columnas dentro de cada tercio
	ld hl,01800h		;3f05
	call apunta_para_escribir		;3f08   ; HL, la direccion de la VRAM
	ld a,098h		;3f0b
	ld b,003h		;3f0d   ; 3 vueltas
casillas_en_orden_1:
	xor a			;3f0f   ; A a cero, y sin acarreo
casillas_en_orden_2:
	out (c),a		;3f10
	add a,008h		;3f12   ; A + 8
	jr nc,casillas_en_orden_2		;3f14   ; no: atras, a 0x3F10
	inc a			;3f16
	cp 008h		;3f17   ; 8?
	jr nz,casillas_en_orden_2		;3f19   ; no: atras, a 0x3F10
	djnz casillas_en_orden_1		;3f1b   ; repite desde 0x3F0F, 3 vueltas
	ret			;3f1d   ; fin de casillas_en_orden
enciende_la_pantalla:		; Registro 1
	ld c,099h		;3f1e
	ld b,0e2h		;3f20
	out (c),b		;3f22
	ld b,081h		;3f24
	out (c),b		;3f26
	ret			;3f28   ; fin de enciende_la_pantalla
apunta_para_escribir:		; HL, la direccion de la VRAM
	ld a,l			;3f29
	out (099h),a		;3f2a   ; al VDP
	ld a,h			;3f2c
	and 03fh		;3f2d   ; solo 14 bits de direccion
	or 040h		;3f2f   ; bit 6: es para escribir
	out (099h),a		;3f31   ; al VDP
	ex (sp),hl			;3f33   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;3f34   ; tiempo muerto: el VDP no va mas deprisa
	ret			;3f35   ; fin de apunta_para_escribir

; ----------------------------------------------------------------------
; DATOS trozo_3F36: Un trozo de programa que nadie ejecuta
;   0x3f36..0x3f43  (13 bytes)
DATA_trozo_3F36:
	defb 07bh,0d3h,099h,07ah,0e6h,03fh,0f6h,040h,0d3h,099h,0e3h,0e3h,0c9h	; 3f36  {..z.?.@.....

; ======================================================================
; CODIGO 0x3f43..0x43a5  (1122 bytes)
; ======================================================================


espera_una_tecla:		; Cualquiera
	call hay_tecla		;3f43   ; mira las nueve filas
	jr z,espera_una_tecla		;3f46   ; si: cualquiera
	ret			;3f48   ; fin de espera_una_tecla
espera_a_que_sueltes:		; Todas
	call hay_tecla		;3f49   ; mira las nueve filas
	jr nz,espera_a_que_sueltes		;3f4c   ; no: todas
	ret			;3f4e   ; fin de espera_a_que_sueltes
hay_tecla:		; Mira las nueve filas; Z si no hay ninguna
	ld c,000h		;3f4f
hay_tecla_1:
	ld a,c			;3f51
	di			;3f52   ; sin interrupciones mientras: que fila del teclado
	in a,(0aah)		;3f53   ; que fila del teclado
	and 0f0h		;3f55   ; A: solo los bits de 0xF0
	add a,c			;3f57
	out (0aah),a		;3f58   ; que fila del teclado
	in a,(0a9h)		;3f5a   ; la fila del teclado
	ei			;3f5c   ; vuelven las interrupciones, y con ellas la musica
	cp 0ffh		;3f5d   ; es 0xFF? (la fila del teclado)
	ret nz			;3f5f   ; sale de hay_tecla si no es igual (la fila del teclado)
	inc c			;3f60
	ld a,009h		;3f61
	cp c			;3f63
	ret z			;3f64   ; sale de hay_tecla si es igual
	jr hay_tecla_1		;3f65   ; atras, a 0x3F51: que fila del teclado
toca_un_efecto:		; En la primera voz que este callada
	push af			;3f67   ; guarda A y banderas: se saca mas adelante, en otra parte
	push de			;3f68   ; guarda DE mientras llama a multiplica
	and 07fh		;3f69   ; A: solo los bits de 0x7F
	ld de,0002eh		;3f6b
	call multiplica		;3f6e   ; HL = A por DE
	ld de,04490h		;3f71   ; las fichas de las voces
	add hl,de			;3f74   ; HL + las fichas de las voces
	push hl			;3f75   ; guarda HL: hace falta para otra cosa
	ld a,(hl)			;3f76   ; lee el byte que toca
	inc hl			;3f77   ; HL al byte siguiente, que es el que toca
	or (hl)			;3f78   ; las fichas de las voces, junto con las fichas de las voces
	jr z,toca_un_efecto_2		;3f79   ; si: adelante, a 0x3F8D
	ld d,003h		;3f7b
	ld hl,04490h		;3f7d   ; las fichas de las voces
	ld bc,0002eh		;3f80   ; 46: para sumarlo
toca_un_efecto_1:
	inc hl			;3f83   ; HL al byte siguiente de las fichas de las voces
	ld a,(hl)			;3f84   ; lee las fichas de las voces
	dec hl			;3f85   ; HL, al byte de antes de las fichas de las voces
	or (hl)			;3f86   ; las fichas de las voces, junto con las fichas de las voces
	jr z,toca_un_efecto_3		;3f87   ; si: adelante, a 0x3F90
	add hl,bc			;3f89   ; las fichas de las voces + 46: para sumarlo
	dec d			;3f8a
	jr nz,toca_un_efecto_1		;3f8b   ; no: atras, a 0x3F83
toca_un_efecto_2:
	pop hl			;3f8d   ; HL otra vez, como en 0x3F75
	jr prepara_la_voz_1		;3f8e   ; adelante, a 0x3F9F: 46 vueltas
toca_un_efecto_3:
	pop de			;3f90   ; DE otra vez, como en 0x3F68
	jr prepara_la_voz_1		;3f91   ; adelante, a 0x3F9F: 46 vueltas
prepara_la_voz:		; Borra la ficha de la voz A y le apunta la partitura DE
	push af			;3f93   ; guarda A y banderas mientras llama a multiplica
	push de			;3f94   ; guarda DE mientras llama a multiplica
	ld de,0002eh		;3f95
	call multiplica		;3f98   ; HL = A por DE
	ld de,04490h		;3f9b   ; las fichas de las voces
	add hl,de			;3f9e   ; HL + las fichas de las voces
prepara_la_voz_1:
	push hl			;3f9f   ; guarda HL: el bucle lo gasta
	xor a			;3fa0   ; A a cero, y sin acarreo
	ld b,02eh		;3fa1   ; 46 vueltas
prepara_la_voz_2:
	ld (hl),a			;3fa3   ; lo guarda donde apunta HL
	inc hl			;3fa4   ; HL al byte siguiente, para la proxima
	djnz prepara_la_voz_2		;3fa5   ; repite desde 0x3FA3, 46 vueltas
	pop hl			;3fa7   ; HL otra vez, como en 0x3F9F
	pop de			;3fa8   ; DE otra vez, como en 0x3F94
	ld (hl),e			;3fa9
	inc hl			;3faa   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;3fab
	inc hl			;3fac   ; HL al byte siguiente, que es el que toca
	ld (hl),e			;3fad
	inc hl			;3fae   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;3faf
	pop af			;3fb0   ; A y banderas otra vez, como en 0x3F93
	ret			;3fb1   ; fin de prepara_la_voz
toca_la_musica:		; Las tres voces, la envolvente del ruido y al PSG
	push af			;3fb2   ; guarda A y banderas mientras llama a mezcla_del_canal y elemento_de_la_tabla
	ld b,003h		;3fb3
	xor a			;3fb5   ; A a cero, y sin acarreo
	ld ix,04490h		;3fb6   ; las fichas de las voces
	ld de,04485h		;3fba   ; la copia de los registros del PSG
	ld hl,0448dh		;3fbd   ; la copia de los volumenes
una_voz:		; Descuenta su nota y, si se acaba, lee la siguiente
	push af			;3fc0   ; guarda A y banderas mientras llama a mezcla_del_canal y elemento_de_la_tabla
	push hl			;3fc1   ; guarda HL mientras llama a mezcla_del_canal y elemento_de_la_tabla
	push de			;3fc2   ; guarda DE mientras llama a mezcla_del_canal y elemento_de_la_tabla
	push bc			;3fc3   ; guarda BC mientras llama a mezcla_del_canal y elemento_de_la_tabla
	ld (04483h),a		;3fc4   ; guarda que voz es
	ld a,(ix+004h)		;3fc7   ; lo que queda de la nota
	or (ix+005h)		;3fca   ; lo que queda, byte alto
	jp nz,sigue_la_nota		;3fcd   ; no: un cuadro menos de esta nota
	xor a			;3fd0   ; A a cero, para pone los bits de esta voz en el registro 7
	call mezcla_del_canal		;3fd1   ; pone los bits de esta voz en el registro 7
	ld c,(ix+002h)		;3fd4   ; por donde va la partitura
	ld b,(ix+003h)		;3fd7   ; por donde va, byte alto
	ld a,b			;3fda   ; BC es cero? (por donde va, byte alto)
	or c			;3fdb   ; cero si los dos bytes de BC lo son
	jp z,saca_la_voz		;3fdc   ; si: volumen y periodo de esta voz, a la copia de los registros
lee_la_partitura:		; Una nota, o una orden si el byte pasa de 0x7F
	ld a,(bc)			;3fdf
	cp 080h		;3fe0   ; 0x80?
	jp c,es_una_nota		;3fe2   ; si: saca su periodo de la tabla, con el transporte de la voz
	sub 080h		;3fe5   ; A - 0x80
	ld hl,04465h		;3fe7   ; la rutina de cada orden, de 0x80 a 0x8E
	call elemento_de_la_tabla		;3fea   ; HL, la palabra A de la tabla HL
	jp (hl)			;3fed   ; salta a donde diga HL
es_una_nota:		; Saca su periodo de la tabla, con el transporte de la voz
	push af			;3fee   ; guarda A y banderas mientras llama a transporte_de_la_voz
	call transporte_de_la_voz		;3fef   ; HL, donde se guarda
	pop af			;3ff2   ; A y banderas otra vez: el periodo del PSG para cada nota, 96
	add a,(hl)			;3ff3
	ld hl,043a5h		;3ff4   ; el periodo del PSG para cada nota, 96
	call elemento_de_la_tabla		;3ff7   ; HL, la palabra A de la tabla HL
	ld (ix+00ah),l		;3ffa   ; guarda el periodo
	ld (ix+00bh),h		;3ffd   ; guarda el periodo, byte alto
	inc bc			;4000   ; BC, uno mas
empieza_la_nota:		; Enciende el canal y arranca las envolventes
	ld a,(ix+008h)		;4001   ; si hay tono o ruido
	call mezcla_del_canal		;4004   ; pone los bits de esta voz en el registro 7
	call arranca_el_volumen		;4007   ; carga las dos partes de la envolvente de volumen
	ld (ix+02ah),000h		;400a   ; lo que suma la envolvente al volumen, a cero
	call arranca_el_tono		;400e   ; carga las tres partes de la envolvente de tono
	ld (ix+02bh),000h		;4011   ; lo que suma la envolvente al periodo, a cero
	ld (ix+02ch),000h		;4015   ; lo que suma al periodo, byte alto, a cero
deja_la_partitura:		; Guarda por donde va y pone la duracion
	ld (ix+002h),c		;4019   ; guarda por donde va la partitura
	ld (ix+003h),b		;401c   ; guarda por donde va, byte alto
	ld l,(ix+006h)		;401f   ; la duracion de las notas
	ld h,(ix+007h)		;4022   ; la duracion, byte alto
	ld (ix+004h),l		;4025   ; guarda lo que queda de la nota
	ld (ix+005h),h		;4028   ; guarda lo que queda, byte alto
sigue_la_nota:		; Un cuadro menos de esta nota
	ld l,(ix+004h)		;402b   ; lo que queda de la nota
	ld h,(ix+005h)		;402e   ; lo que queda, byte alto
	dec hl			;4031   ; HL, al byte de antes
	ld (ix+004h),l		;4032   ; guarda lo que queda de la nota
	ld (ix+005h),h		;4035   ; guarda lo que queda, byte alto
	push ix		;4038   ; IX pasa a IY
	pop iy		;403a   ; y ya esta en IY
	ld d,002h		;403c
	ld c,000h		;403e
paso_de_volumen:		; Una de las dos partes de la envolvente de volumen
	ld a,(iy+00ch)		;4040   ; espera del volumen
	or a			;4043   ; espera del volumen: es cero?
	jr z,paso_de_volumen_1		;4044   ; si: adelante, a 0x404D: escalones de volumen que quedan
	dec a			;4046   ; espera del volumen - 1
	ld (iy+00ch),a		;4047   ; guarda espera del volumen
	inc c			;404a
	jr paso_de_volumen_3		;404b   ; adelante, a 0x406E: mira el bit 0: que envolventes dan vueltas
paso_de_volumen_1:
	ld a,(iy+00eh)		;404d   ; escalones de volumen que quedan
	or a			;4050   ; escalones de volumen que quedan: es cero?
	jr z,paso_de_volumen_2		;4051   ; si: adelante, a 0x4069
	dec a			;4053   ; escalones de volumen que quedan - 1
	ld (iy+00eh),a		;4054   ; guarda escalones de volumen que quedan
	ld a,(ix+02ah)		;4057   ; lo que suma la envolvente al volumen
	add a,(iy+01bh)		;405a   ; lo que suma cada escalon de volumen
	ld (ix+02ah),a		;405d   ; guarda lo que suma la envolvente al volumen
	ld a,(iy+020h)		;4060   ; cuadros por escalon de volumen
	ld (iy+00ch),a		;4063   ; guarda espera del volumen
	inc c			;4066
	jr paso_de_volumen_3		;4067   ; adelante, a 0x406E: mira el bit 0: que envolventes dan vueltas
paso_de_volumen_2:
	inc iy		;4069   ; IY al byte siguiente
	dec d			;406b
	jr nz,paso_de_volumen		;406c   ; no: una de las dos partes de la envolvente de volumen
paso_de_volumen_3:
	ld a,c			;406e
	or a			;406f   ; A es cero?
	jr nz,paso_de_volumen_4		;4070   ; no: adelante, a 0x4079: espera del tono
	bit 0,(ix+02dh)		;4072   ; mira el bit 0: que envolventes dan vueltas
	call nz,arranca_el_volumen		;4076   ; carga las dos partes de la envolvente de volumen
paso_de_volumen_4:
	push ix		;4079   ; IX pasa a IY
	pop iy		;407b   ; y ya esta en IY
	ld d,003h		;407d
	ld c,000h		;407f
paso_de_tono:		; Una de las tres partes de la envolvente de tono
	ld a,(iy+010h)		;4081   ; espera del tono
	or a			;4084   ; espera del tono: es cero?
	jr z,paso_de_tono_1		;4085   ; si: adelante, a 0x408E: escalones de tono que quedan
	dec a			;4087   ; espera del tono - 1
	ld (iy+010h),a		;4088   ; guarda espera del tono
	inc c			;408b
	jr paso_de_tono_5		;408c   ; adelante, a 0x40D9: mira el bit 1: que envolventes dan vueltas
paso_de_tono_1:
	ld a,(iy+013h)		;408e   ; escalones de tono que quedan
	or a			;4091   ; escalones de tono que quedan: es cero?
	jr z,paso_de_tono_4		;4092   ; si: adelante, a 0x40D4
	dec a			;4094   ; escalones de tono que quedan - 1
	ld (iy+013h),a		;4095   ; guarda escalones de tono que quedan
	ld a,(iy+01dh)		;4098   ; lo que suma cada escalon de tono
	or a			;409b   ; lo que suma cada escalon de tono: es cero?
	jp p,paso_de_tono_2		;409c   ; el tono sube
	ld a,(iy+01dh)		;409f   ; lo que suma cada escalon de tono
	cpl			;40a2
	inc a			;40a3   ; lo que suma cada escalon de tono + 1
	ld e,a			;40a4   ; lo que suma cada escalon de tono, a E
	ld a,(ix+02bh)		;40a5   ; lo que suma la envolvente al periodo
	sub e			;40a8   ; lo que suma la envolvente al periodo - lo que suma cada escalon de tono
	ld (ix+02bh),a		;40a9   ; guarda lo que suma la envolvente al periodo
	ld a,(ix+02ch)		;40ac   ; lo que suma al periodo, byte alto
	sbc a,000h		;40af   ; lo que suma al periodo, byte alto - 0, con el acarreo
	and 00fh		;40b1   ; lo que suma al periodo, byte alto: solo los bits de 0x0F
	ld (ix+02ch),a		;40b3   ; guarda lo que suma al periodo, byte alto
	jr paso_de_tono_3		;40b6   ; adelante, a 0x40CB: cuadros por escalon de tono
paso_de_tono_2:
	ld a,(ix+02bh)		;40b8   ; lo que suma la envolvente al periodo
	add a,(iy+01dh)		;40bb   ; lo que suma cada escalon de tono
	ld (ix+02bh),a		;40be   ; guarda lo que suma la envolvente al periodo
	ld a,(ix+02ch)		;40c1   ; lo que suma al periodo, byte alto
	adc a,000h		;40c4   ; lo que suma al periodo, byte alto + 0, con el acarreo
	and 00fh		;40c6   ; lo que suma al periodo, byte alto: solo los bits de 0x0F
	ld (ix+02ch),a		;40c8   ; guarda lo que suma al periodo, byte alto
paso_de_tono_3:
	ld a,(iy+022h)		;40cb   ; cuadros por escalon de tono
	ld (iy+010h),a		;40ce   ; guarda espera del tono
	inc c			;40d1
	jr paso_de_tono_5		;40d2   ; adelante, a 0x40D9: mira el bit 1: que envolventes dan vueltas
paso_de_tono_4:
	inc iy		;40d4   ; IY al byte siguiente
	dec d			;40d6
	jr nz,paso_de_tono		;40d7   ; no: una de las tres partes de la envolvente de tono
paso_de_tono_5:
	ld a,c			;40d9
	or a			;40da   ; A es cero?
	jr nz,saca_la_voz		;40db   ; no: volumen y periodo de esta voz, a la copia de los registros
	bit 1,(ix+02dh)		;40dd   ; mira el bit 1: que envolventes dan vueltas
	call nz,arranca_el_tono		;40e1   ; carga las tres partes de la envolvente de tono
saca_la_voz:		; Volumen y periodo de esta voz, a la copia de los registros
	pop bc			;40e4   ; BC otra vez: el volumen
	pop de			;40e5   ; DE otra vez: el volumen
	pop hl			;40e6   ; HL otra vez: el volumen
	ld a,(ix+009h)		;40e7   ; el volumen
	add a,(ix+02ah)		;40ea   ; lo que suma la envolvente al volumen
	and 00fh		;40ed   ; el volumen: solo los bits de 0x0F
	ld (hl),a			;40ef   ; lo guarda donde apunta HL: lo que suma la envolvente al volumen
	ld a,(ix+00ah)		;40f0   ; el periodo
	add a,(ix+02bh)		;40f3   ; lo que suma la envolvente al periodo
	ld (de),a			;40f6   ; lo guarda donde apunta DE: lo que suma la envolvente al periodo
	inc de			;40f7   ; DE al byte siguiente, que es el que toca
	ld a,(ix+00bh)		;40f8   ; el periodo, byte alto
	adc a,(ix+02ch)		;40fb   ; lo que suma al periodo, byte alto
	ld (de),a			;40fe   ; lo guarda donde apunta DE: lo que suma al periodo, byte alto
	inc de			;40ff   ; DE al byte siguiente, para la proxima
	push de			;4100   ; guarda DE: hace falta para otra cosa
	ld de,0002eh		;4101   ; 46: para sumarlo
	add ix,de		;4104   ; IX, 46 mas: a lo que sigue
	pop de			;4106   ; DE otra vez, como en 0x4100
	pop af			;4107   ; A y banderas otra vez, como en 0x3FC0
	inc a			;4108
	inc hl			;4109   ; HL al byte siguiente, para la proxima
	dec b			;410a
	jp nz,una_voz		;410b   ; no: descuenta su nota y, si se acaba, lee la siguiente
	ld iy,0451ah		;410e   ; las cuentas del ruido
	ld d,002h		;4112
	ld c,000h		;4114
envolvente_del_ruido:		; Mueve el periodo del ruido
	ld a,(iy+000h)		;4116   ; espera del ruido
	or a			;4119   ; espera del ruido: es cero?
	jr z,envolvente_del_ruido_1		;411a   ; si: adelante, a 0x4123: escalones del ruido que quedan
	dec a			;411c   ; espera del ruido - 1
	ld (iy+000h),a		;411d   ; guarda espera del ruido
	inc c			;4120
	jr envolvente_del_ruido_3		;4121   ; adelante, a 0x4144: que envolventes se repiten
envolvente_del_ruido_1:
	ld a,(iy+002h)		;4123   ; escalones del ruido que quedan
	or a			;4126   ; escalones del ruido que quedan: es cero?
	jr z,envolvente_del_ruido_2		;4127   ; si: adelante, a 0x413F
	dec a			;4129   ; escalones del ruido que quedan - 1
	ld (iy+002h),a		;412a   ; guarda escalones del ruido que quedan
	ld a,(04526h)		;412d   ; lo que suma su envolvente
	add a,(iy+006h)		;4130   ; lo que suma cada escalon de ruido
	ld (04526h),a		;4133   ; guarda lo que suma su envolvente
	ld a,(iy+008h)		;4136   ; cuadros por escalon de ruido
	ld (iy+000h),a		;4139   ; guarda espera del ruido
	inc c			;413c
	jr envolvente_del_ruido_3		;413d   ; adelante, a 0x4144: que envolventes se repiten
envolvente_del_ruido_2:
	inc iy		;413f   ; IY al byte siguiente
	dec d			;4141
	jr nz,envolvente_del_ruido		;4142   ; no: mueve el periodo del ruido
envolvente_del_ruido_3:
	ld a,c			;4144
	or a			;4145   ; A es cero?
	jr nz,envolvente_del_ruido_4		;4146   ; no: adelante, a 0x4150: el ruido de base
	ld a,(04524h)		;4148   ; que envolventes se repiten
	bit 2,a		;414b   ; bit 2 de que envolventes se repiten?
	call nz,arranca_el_ruido		;414d   ; carga las dos partes de la envolvente del ruido
envolvente_del_ruido_4:
	ld a,(04525h)		;4150   ; el ruido de base
	ld e,a			;4153   ; el ruido de base, a E
	ld a,(04526h)		;4154   ; lo que suma su envolvente
	add a,e			;4157   ; lo que suma su envolvente + el ruido de base
	ld (0448bh),a		;4158   ; guarda el periodo del ruido
	call manda_al_psg		;415b   ; los once primeros registros, de la copia al PSG
	pop af			;415e   ; A y banderas otra vez, como en 0x3FB2
	ret			;415f   ; fin de envolvente_del_ruido
arranca_el_volumen:		; Carga las dos partes de la envolvente de volumen
	push ix		;4160   ; guarda IX: hace falta para otra cosa (cuadros por escalon de volumen)
	ld d,002h		;4162
arranca_el_volumen_1:
	ld a,(ix+020h)		;4164   ; cuadros por escalon de volumen
	ld (ix+00ch),a		;4167   ; guarda espera del volumen
	ld a,(ix+016h)		;416a   ; cuantos escalones de volumen
	ld (ix+00eh),a		;416d   ; guarda escalones de volumen que quedan
	inc ix		;4170   ; IX al byte siguiente
	dec d			;4172
	jr nz,arranca_el_volumen_1		;4173   ; no: atras, a 0x4164: cuadros por escalon de volumen
	pop ix		;4175   ; IX otra vez, como en 0x4160
	ret			;4177   ; fin de arranca_el_volumen
arranca_el_tono:		; Carga las tres partes de la envolvente de tono
	ld d,003h		;4178
	push ix		;417a   ; guarda IX: hace falta para otra cosa (cuadros por escalon de tono)
arranca_el_tono_1:
	ld a,(ix+022h)		;417c   ; cuadros por escalon de tono
	ld (ix+010h),a		;417f   ; guarda espera del tono
	ld a,(ix+018h)		;4182   ; cuantos escalones de tono
	ld (ix+013h),a		;4185   ; guarda escalones de tono que quedan
	inc ix		;4188   ; IX al byte siguiente
	dec d			;418a
	jr nz,arranca_el_tono_1		;418b   ; no: atras, a 0x417C: cuadros por escalon de tono
	pop ix		;418d   ; IX otra vez, como en 0x417A
	ret			;418f   ; fin de arranca_el_tono
arranca_el_ruido:		; Carga las dos partes de la envolvente del ruido
	ld d,002h		;4190
	push iy		;4192   ; guarda IY: hace falta para otra cosa (las cuentas del ruido)
	ld iy,0451ah		;4194   ; las cuentas del ruido
arranca_el_ruido_1:
	ld a,(iy+008h)		;4198   ; cuadros por escalon de ruido
	ld (iy+000h),a		;419b   ; guarda espera del ruido
	ld a,(iy+004h)		;419e   ; cuantos escalones de ruido
	ld (iy+002h),a		;41a1   ; guarda escalones del ruido que quedan
	inc iy		;41a4   ; IY al byte siguiente
	dec d			;41a6
	jr nz,arranca_el_ruido_1		;41a7   ; no: atras, a 0x4198: cuadros por escalon de ruido
	pop iy		;41a9   ; IY otra vez, como en 0x4192
	ret			;41ab   ; fin de arranca_el_ruido
orden_volumen:		; El byte que sigue es el volumen
	inc bc			;41ac   ; BC, uno mas
	ld a,(bc)			;41ad
	ld (ix+009h),a		;41ae   ; guarda el volumen
	inc bc			;41b1   ; BC, uno mas
	jp lee_la_partitura		;41b2   ; una nota, o una orden si el byte pasa de 0x7F
orden_duracion:		; El byte que sigue es la duracion, por el tempo
	inc bc			;41b5   ; BC, uno mas
	ld a,(bc)			;41b6
	ld de,(04484h)		;41b7   ; el tempo
	ld d,000h		;41bb
	call multiplica		;41bd   ; HL = A por DE
	ld (ix+006h),l		;41c0   ; guarda la duracion de las notas
	ld (ix+007h),h		;41c3   ; guarda la duracion, byte alto
	inc bc			;41c6   ; BC, uno mas
	jp lee_la_partitura		;41c7   ; una nota, o una orden si el byte pasa de 0x7F
orden_mezcla:		; Tono, ruido o los dos
	inc bc			;41ca   ; BC, uno mas
	ld a,(bc)			;41cb
	and 009h		;41cc   ; A: solo los bits de 9
	ld (ix+008h),a		;41ce   ; guarda si hay tono o ruido
	inc bc			;41d1   ; BC, uno mas
	jp lee_la_partitura		;41d2   ; una nota, o una orden si el byte pasa de 0x7F
orden_fin:		; Calla la voz
	push ix		;41d5   ; IX pasa a HL
	pop hl			;41d7   ; y ya esta en HL
	xor a			;41d8   ; A a cero, y sin acarreo
	ld b,02eh		;41d9   ; 46 vueltas
orden_fin_1:
	ld (hl),a			;41db   ; lo guarda donde apunta HL
	inc hl			;41dc   ; HL al byte siguiente, para la proxima
	djnz orden_fin_1		;41dd   ; repite desde 0x41DB, 46 vueltas: que voz es
	ld a,(04483h)		;41df   ; que voz es
	ld hl,04527h		;41e2   ; que voz lleva el ruido
	xor (hl)			;41e5   ; que voz es, comparado, bit a bit, con que voz lleva el ruido
	jp nz,saca_la_voz		;41e6   ; no: volumen y periodo de esta voz, a la copia de los registros
	ld hl,0451ah		;41e9   ; las cuentas del ruido
	ld de,0451bh		;41ec
	ld bc,0000ah		;41ef   ; 10 bytes
	ld (hl),a			;41f2   ; lo guarda en las cuentas del ruido
	ldir		;41f3   ; copia las cuentas del ruido
	inc de			;41f5   ; DE al byte siguiente, que es el que toca
	ld (de),a			;41f6   ; lo guarda donde apunta DE
	jp saca_la_voz		;41f7   ; volumen y periodo de esta voz, a la copia de los registros
orden_tempo:		; Saca el tempo de una division
	inc bc			;41fa   ; BC, uno mas
	ld a,(bc)			;41fb
	push bc			;41fc   ; guarda BC mientras llama a multiplica y divide
	ld de,00010h		;41fd
	call multiplica		;4200   ; HL = A por DE
	ld bc,00bb8h		;4203
	push hl			;4206   ; HL pasa a DE
	pop de			;4207   ; y ya esta en DE
	call divide		;4208   ; BC entre DE
	ld a,c			;420b
	ld (04484h),a		;420c   ; guarda el tempo
	pop bc			;420f   ; BC otra vez, como en 0x41FC
	inc bc			;4210   ; BC, uno mas
	jp lee_la_partitura		;4211   ; una nota, o una orden si el byte pasa de 0x7F
orden_ruido:		; Fija el periodo del ruido
	inc bc			;4214   ; BC, uno mas
	ld a,(bc)			;4215
	push af			;4216   ; guarda A y banderas mientras llama a arranca_el_ruido
	and 01fh		;4217   ; A: solo los bits de 0x1F
	ld (04525h),a		;4219   ; guarda el ruido de base
	call arranca_el_ruido		;421c   ; carga las dos partes de la envolvente del ruido
	pop af			;421f   ; A y banderas otra vez: salta
	inc bc			;4220   ; BC, uno mas
	or a			;4221   ; sin acarreo
	jp m,lee_la_partitura		;4222   ; salta: una nota, o una orden si el byte pasa de 0x7F
	jp empieza_la_nota		;4225   ; enciende el canal y arranca las envolventes
orden_silencio:		; Espera sin tocar
	inc bc			;4228   ; BC, uno mas
	jp deja_la_partitura		;4229   ; guarda por donde va y pone la duracion
orden_desde_el_principio:		; Vuelve al comienzo de la partitura
	ld c,(ix+000h)		;422c   ; el principio de la partitura
	ld b,(ix+001h)		;422f   ; el principio, byte alto
	ld (ix+002h),c		;4232   ; guarda por donde va la partitura
	ld (ix+003h),b		;4235   ; guarda por donde va, byte alto
	jp lee_la_partitura		;4238   ; una nota, o una orden si el byte pasa de 0x7F
orden_ligadura:		; Suma varias duraciones
	inc bc			;423b   ; BC, uno mas
	ld a,(bc)			;423c
	inc bc			;423d   ; BC, uno mas
	ld de,00000h		;423e
orden_ligadura_1:
	push af			;4241   ; guarda A y banderas mientras llama a multiplica
	ld a,(bc)			;4242
	push de			;4243   ; guarda DE mientras llama a multiplica
	ld de,(04484h)		;4244   ; el tempo
	ld d,000h		;4248
	call multiplica		;424a   ; HL = A por DE
	pop de			;424d   ; DE otra vez, como en 0x4243
	add hl,de			;424e   ; HL + DE
	ex de,hl			;424f   ; HL pasa a DE, y al reves
	inc bc			;4250   ; BC, uno mas
	pop af			;4251   ; A y banderas otra vez: la duracion de las notas
	dec a			;4252
	jr nz,orden_ligadura_1		;4253   ; no: atras, a 0x4241: el tempo
	ld (ix+006h),l		;4255   ; guarda la duracion de las notas
	ld (ix+007h),h		;4258   ; guarda la duracion, byte alto
	jp lee_la_partitura		;425b   ; una nota, o una orden si el byte pasa de 0x7F
orden_dan_vueltas:		; Marca que envolventes se repiten
	inc bc			;425e   ; BC, uno mas
	ld a,(bc)			;425f
	ld e,a			;4260
	or (ix+02dh)		;4261   ; que envolventes dan vueltas
	ld (ix+02dh),a		;4264   ; guarda que envolventes dan vueltas
	ld a,(04524h)		;4267   ; que envolventes se repiten
	or e			;426a   ; que envolventes se repiten, junto con E
	ld (04524h),a		;426b   ; guarda que envolventes se repiten
	inc bc			;426e   ; BC, uno mas
	jp lee_la_partitura		;426f   ; una nota, o una orden si el byte pasa de 0x7F
orden_instrumento:		; Copia 15 bytes de la tabla de instrumentos
	inc bc			;4272   ; BC, uno mas
	res 0,(ix+02dh)		;4273   ; quita el bit 0: que envolventes dan vueltas
	res 1,(ix+02dh)		;4277   ; quita el bit 1: que envolventes dan vueltas
	ld a,(bc)			;427b
	ld de,0000fh		;427c
	call multiplica		;427f   ; HL = A por DE
	ld de,04531h		;4282   ; dieciseis, de quince bytes
	add hl,de			;4285   ; HL + dieciseis, de quince bytes
	push ix		;4286   ; guarda IX: hace falta para otra cosa (cuantos escalones de volumen)
	ld d,00fh		;4288
orden_instrumento_1:
	ld a,(hl)			;428a   ; lee el byte que toca: cuantos escalones de volumen
	ld (ix+016h),a		;428b   ; guarda cuantos escalones de volumen
	inc hl			;428e   ; HL al byte siguiente, para la proxima
	inc ix		;428f   ; IX al byte siguiente: espera del volumen, a cero
	dec d			;4291
	jp nz,orden_instrumento_1		;4292   ; no: atras, a 0x428A: cuantos escalones de volumen
	pop ix		;4295   ; IX otra vez: espera del volumen, a cero
	inc bc			;4297   ; BC, uno mas
	ld (ix+00ch),000h		;4298   ; espera del volumen, a cero
	ld (ix+00dh),000h		;429c   ; espera del volumen, parte 2, a cero
	ld (ix+010h),000h		;42a0   ; espera del tono, a cero
	ld (ix+011h),000h		;42a4   ; espera del tono, parte 2, a cero
	ld (ix+012h),000h		;42a8   ; espera del tono, parte 3, a cero
	ld (ix+02ah),000h		;42ac   ; lo que suma la envolvente al volumen, a cero
	ld (ix+02bh),000h		;42b0   ; lo que suma la envolvente al periodo, a cero
	ld (ix+02ch),000h		;42b4   ; lo que suma al periodo, byte alto, a cero
	jp lee_la_partitura		;42b8   ; una nota, o una orden si el byte pasa de 0x7F
orden_instrumento_de_ruido:		; Copia 6 bytes de la tabla del ruido
	inc bc			;42bb   ; BC, uno mas
	ld a,(04524h)		;42bc   ; que envolventes se repiten
	res 2,a		;42bf   ; quita el bit 2 de que envolventes se repiten
	ld (04524h),a		;42c1   ; guarda que envolventes se repiten
	ld a,(bc)			;42c4
	ld de,00006h		;42c5
	call multiplica		;42c8   ; HL = A por DE
	ld de,04621h		;42cb   ; cuatro, de seis bytes
	add hl,de			;42ce   ; HL + cuatro, de seis bytes
	ld iy,0451ah		;42cf   ; las cuentas del ruido
	ld (iy+000h),000h		;42d3   ; espera del ruido, a cero
	ld (iy+001h),000h		;42d7   ; espera del ruido, parte 2, a cero
	ld d,006h		;42db
orden_instrumento_de_ruido_1:
	ld a,(hl)			;42dd   ; lee el byte que toca: cuantos escalones de ruido
	ld (iy+004h),a		;42de   ; guarda cuantos escalones de ruido
	inc hl			;42e1   ; HL al byte siguiente, para la proxima
	inc iy		;42e2   ; IY al byte siguiente
	dec d			;42e4
	jr nz,orden_instrumento_de_ruido_1		;42e5   ; no: atras, a 0x42DD: cuantos escalones de ruido
	xor a			;42e7   ; A a cero, para lo que suma su envolvente
	ld (04526h),a		;42e8   ; guarda lo que suma su envolvente
	inc bc			;42eb   ; BC, uno mas
	ld a,(04483h)		;42ec   ; que voz es
	ld (04527h),a		;42ef   ; guarda que voz lleva el ruido
	jp lee_la_partitura		;42f2   ; una nota, o una orden si el byte pasa de 0x7F
mezcla_del_canal:		; Pone los bits de esta voz en el registro 7
	push de			;42f5   ; guarda DE: hace falta para otra cosa (que voz es)
	cpl			;42f6
	ld e,a			;42f7
	ld d,009h		;42f8
	ld a,(04483h)		;42fa   ; que voz es
mezcla_del_canal_1:
	dec a			;42fd   ; que voz es - 1
	jp m,mezcla_del_canal_2		;42fe   ; ya esta en la voz que toca
	scf			;4301   ; acarreo: mezcla_del_canal dice que no
	rl e		;4302   ; E: a la izquierda, con el acarreo
	sla d		;4304   ; D: x 2
	jr mezcla_del_canal_1		;4306   ; atras, a 0x42FD: ya esta en la voz que toca
mezcla_del_canal_2:
	ld a,(0448ch)		;4308   ; la mezcla de los canales
	or d			;430b   ; la mezcla de los canales, junto con D
	and e			;430c   ; la mezcla de los canales, solo lo comun con E
	ld (0448ch),a		;430d   ; guarda la mezcla de los canales
	pop de			;4310   ; DE otra vez, como en 0x42F5
	ret			;4311   ; fin de mezcla_del_canal
orden_frase:		; Salta a una frase y guarda por donde iba
	ld a,(04483h)		;4312   ; que voz es
	inc bc			;4315   ; BC, uno mas
	add a,a			;4316   ; x 2: que voz es
	ld l,a			;4317   ; que voz es + que voz es, a L
	ld h,000h		;4318
	ld a,(bc)			;431a
	inc bc			;431b   ; BC, uno mas
	ld de,04528h		;431c   ; por donde seguir en cada voz
	add hl,de			;431f   ; HL + por donde seguir en cada voz
	ld (hl),c			;4320   ; guarda C en por donde seguir en cada voz
	inc hl			;4321   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;4322   ; guarda B en por donde seguir en cada voz
	ld hl,04639h		;4323   ; los efectos
	call elemento_de_la_tabla		;4326   ; HL, la palabra A de la tabla HL
	ld b,h			;4329
	ld c,l			;432a
	jp lee_la_partitura		;432b   ; una nota, o una orden si el byte pasa de 0x7F
orden_fin_de_frase:		; Vuelve a donde estaba
	ld a,(04483h)		;432e   ; que voz es
	add a,a			;4331   ; x 2: que voz es
	ld l,a			;4332   ; que voz es + que voz es, a L
	ld h,000h		;4333
	ld de,04528h		;4335   ; por donde seguir en cada voz
	add hl,de			;4338   ; HL + por donde seguir en cada voz
	ld c,(hl)			;4339   ; C, byte bajo de la direccion leida
	inc hl			;433a   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;433b   ; B, byte alto de la direccion leida
	jp lee_la_partitura		;433c   ; una nota, o una orden si el byte pasa de 0x7F
orden_transporte:		; Sube o baja las notas de esta voz
	inc bc			;433f   ; BC, uno mas
	call transporte_de_la_voz		;4340   ; HL, donde se guarda
	ld a,(bc)			;4343
	inc bc			;4344   ; BC, uno mas
	ld (hl),a			;4345   ; lo guarda donde apunta HL: HL, donde se guarda
	jp lee_la_partitura		;4346   ; una nota, o una orden si el byte pasa de 0x7F
transporte_de_la_voz:		; HL, donde se guarda
	ld a,(04483h)		;4349   ; que voz es
	ld l,a			;434c   ; que voz es, a L
	ld h,000h		;434d
	ld de,0452eh		;434f   ; el transporte de cada voz
	add hl,de			;4352   ; HL + el transporte de cada voz
	ret			;4353   ; fin de transporte_de_la_voz
multiplica:		; HL = A por DE
	ld hl,00000h		;4354
	and a			;4357   ; mira si A es cero
	ret z			;4358   ; sale de multiplica si es cero
	push bc			;4359   ; guarda BC: el bucle lo gasta
	ld b,008h		;435a   ; 8 vueltas
multiplica_1:
	srl a		;435c   ; A: entre 2
	jr nc,multiplica_2		;435e   ; no: adelante, a 0x4361
	add hl,de			;4360   ; HL + DE
multiplica_2:
	sla e		;4361   ; E: x 2
	rl d		;4363   ; D: a la izquierda, con el acarreo
	djnz multiplica_1		;4365   ; repite desde 0x435C, 8 vueltas
	pop bc			;4367   ; BC otra vez, como en 0x4359
	ret			;4368   ; fin de multiplica
divide:		; BC entre DE
	push af			;4369   ; guarda A y banderas: el bucle lo gasta
	ld hl,00000h		;436a
	ld a,b			;436d
	ld b,010h		;436e   ; 16 vueltas
divide_1:
	rl c		;4370   ; C: a la izquierda, con el acarreo
	rla			;4372   ; A: a la izquierda, con el acarreo
	adc hl,hl		;4373   ; HL + HL
	sbc hl,de		;4375   ; HL - DE
	jr nc,divide_2		;4377   ; no: adelante, a 0x437A
	add hl,de			;4379   ; HL + DE
divide_2:
	ccf			;437a   ; el acarreo, del reves: ahora avisa de lo contrario
	djnz divide_1		;437b   ; repite desde 0x4370, 16 vueltas
	rl c		;437d   ; C: a la izquierda, con el acarreo
	rla			;437f   ; A: a la izquierda, con el acarreo
	ld b,a			;4380
	pop af			;4381   ; A y banderas otra vez, como en 0x4369
	ret			;4382   ; fin de divide
elemento_de_la_tabla:		; HL, la palabra A de la tabla HL
	push af			;4383   ; guarda A y banderas: hace falta para otra cosa (dos bytes por palabra)
	add a,a			;4384   ; dos bytes por palabra
	add a,l			;4385
	ld l,a			;4386
	jr nc,elemento_de_la_tabla_1		;4387   ; no: adelante, a 0x438A
	inc h			;4389
elemento_de_la_tabla_1:
	ld a,(hl)			;438a   ; lee el byte que toca
	inc hl			;438b   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;438c
	ld l,a			;438d
	pop af			;438e   ; A y banderas otra vez, como en 0x4383
	ret			;438f   ; fin de elemento_de_la_tabla
manda_al_psg:		; Los once primeros registros, de la copia al PSG
	ld hl,04485h		;4390   ; la copia de los registros del PSG
	ld a,000h		;4393
	ld d,00bh		;4395
manda_al_psg_1:
	push af			;4397   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	ld c,(hl)			;4398   ; C, de la copia de los registros del PSG
	out (0a0h),a		;4399   ; elige el registro del PSG
	ld a,c			;439b   ; la copia de los registros del PSG, a A
	out (0a1h),a		;439c   ; su valor
	pop af			;439e   ; A y banderas otra vez, como en 0x4397
	inc a			;439f
	inc hl			;43a0   ; HL al byte siguiente de la copia de los registros del PSG
	dec d			;43a1
	jr nz,manda_al_psg_1		;43a2   ; no: atras, a 0x4397: elige el registro del PSG
	ret			;43a4   ; fin de manda_al_psg

; ----------------------------------------------------------------------
; DATOS periodos: El periodo del PSG para cada nota, 96
;   0x43a5..0x4465  (192 bytes)
DATA_periodos:
	defb 05dh,00dh,09dh,00ch,0e7h,00bh,03ch,00bh,09bh,00ah,003h,00ah,073h,009h,0ebh,008h	; 43a5  ].....<.....s...
	defb 06bh,008h,0f2h,007h,080h,007h,014h,007h,0aeh,006h,04eh,006h,0f4h,005h,09eh,005h	; 43b5  k.........N.....
	defb 04dh,005h,001h,005h,0b9h,004h,075h,004h,035h,004h,0f9h,003h,0c0h,003h,08ah,003h	; 43c5  M.....u.5.......
	defb 057h,003h,027h,003h,0fah,002h,0cfh,002h,0a7h,002h,081h,002h,05dh,002h,03bh,002h	; 43d5  W.'.........].;.
	defb 01bh,002h,0fch,001h,0e0h,001h,0c5h,001h,0ach,001h,094h,001h,07dh,001h,068h,001h	; 43e5  ............}.h.
	defb 053h,001h,040h,001h,02eh,001h,01dh,001h,00dh,001h,0feh,000h,0f0h,000h,0e2h,000h	; 43f5  S.@.............
	defb 0d6h,000h,0cah,000h,0beh,000h,0b4h,000h,0aah,000h,0a0h,000h,097h,000h,08fh,000h	; 4405  ................
	defb 087h,000h,07fh,000h,078h,000h,071h,000h,06bh,000h,065h,000h,05fh,000h,05ah,000h	; 4415  ....x.q.k.e._.Z.
	defb 055h,000h,050h,000h,04ch,000h,047h,000h,043h,000h,040h,000h,03ch,000h,039h,000h	; 4425  U.P.L.G.C.@.<.9.
	defb 035h,000h,032h,000h,030h,000h,02dh,000h,02ah,000h,028h,000h,026h,000h,024h,000h	; 4435  5.2.0.-.*.(.&.$.
	defb 022h,000h,020h,000h,01eh,000h,01ch,000h,01bh,000h,019h,000h,018h,000h,016h,000h	; 4445  ". .............
	defb 015h,000h,014h,000h,013h,000h,012h,000h,011h,000h,010h,000h,00fh,000h,00eh,000h	; 4455  ................

; ----------------------------------------------------------------------
; DATOS ordenes_de_la_musica: La rutina de cada orden, de 0x80 a 0x8E
;   0x4465..0x4483  (30 bytes)
DATA_ordenes_de_la_musica:
	defb 0ach,041h,0cah,041h,02ch,042h,0b5h,041h,028h,042h,0fah,041h,03bh,042h,072h,042h	; 4465  .A.A,B.A(B.A;BrB
	defb 014h,042h,0bbh,042h,05eh,042h,0d5h,041h,012h,043h,02eh,043h,03fh,043h	; 4475  .B.B^B.A.C.C?C

; ----------------------------------------------------------------------
; DATOS estado_de_la_musica: La voz en curso, el tempo, la copia de los
;   registros del PSG y las tres fichas de 46 bytes
;   0x4483..0x4528  (165 bytes)
DATA_estado_de_la_musica:
	defb 043h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4483  C...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4493  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 44a3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 44b3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 44c3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 44d3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 44e3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 44f3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4503  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4513  ................
	defb 000h,000h,000h,000h,000h	; 4523

; ----------------------------------------------------------------------
; DATOS vueltas_de_la_musica: Por donde seguir tras cada frase, y el
;   transporte de cada voz
;   0x4528..0x4531  (9 bytes)
DATA_vueltas_de_la_musica:
	defb 000h,000h,000h,000h,000h,000h,000h,007h,000h	; 4528  .........

; ----------------------------------------------------------------------
; DATOS instrumentos: Dieciseis, de quince bytes
;   0x4531..0x4621  (240 bytes)
DATA_instrumentos:
	defb 007h,000h,000h,000h,000h,0feh,000h,000h,000h,000h,001h,000h,000h,000h,000h,00ah	; 4531  ................
	defb 000h,000h,000h,000h,0ffh,000h,000h,000h,000h,002h,000h,000h,000h,000h,006h,000h	; 4541  ................
	defb 01eh,000h,000h,0feh,000h,0e2h,000h,000h,001h,000h,001h,000h,000h,001h,001h,000h	; 4551  ................
	defb 000h,000h,004h,0fch,000h,000h,000h,001h,001h,000h,000h,000h,001h,001h,001h,001h	; 4561  ................
	defb 000h,004h,0fch,003h,0fdh,000h,001h,001h,001h,001h,000h,001h,001h,014h,001h,000h	; 4571  ................
	defb 000h,0f1h,000h,000h,000h,003h,001h,000h,000h,000h,00fh,000h,000h,000h,000h,0ffh	; 4581  ................
	defb 000h,000h,000h,000h,001h,000h,000h,000h,000h,00ah,000h,000h,000h,000h,0ffh,000h	; 4591  ................
	defb 000h,000h,000h,003h,000h,000h,000h,000h,001h,00bh,032h,000h,000h,004h,0ffh,008h	; 45a1  ..........2.....
	defb 000h,000h,000h,003h,000h,000h,000h,001h,00eh,032h,000h,000h,007h,0ffh,009h,000h	; 45b1  .........2......
	defb 000h,000h,002h,001h,000h,000h,001h,00ah,000h,000h,000h,003h,0ffh,000h,000h,000h	; 45c1  ................
	defb 000h,002h,000h,000h,000h,000h,003h,000h,000h,000h,000h,0fch,000h,000h,000h,000h	; 45d1  ................
	defb 001h,000h,000h,000h,001h,00eh,000h,000h,000h,007h,0ffh,000h,000h,000h,000h,001h	; 45e1  ................
	defb 000h,000h,000h,00ah,000h,001h,006h,000h,0ffh,000h,001h,001h,000h,001h,000h,001h	; 45f1  ................
	defb 001h,000h,000h,000h,001h,001h,032h,000h,000h,0b0h,050h,081h,000h,000h,000h,000h	; 4601  ......2...P.....
	defb 001h,000h,000h,006h,006h,000h,000h,000h,0f8h,008h,000h,000h,000h,001h,001h,000h	; 4611  ................

; ----------------------------------------------------------------------
; DATOS instrumentos_de_ruido: Cuatro, de seis bytes
;   0x4621..0x4639  (24 bytes)
DATA_instrumentos_de_ruido:
	defb 00ah,000h,003h,000h,001h,000h,01eh,000h,0f7h,000h,001h,000h,001h,003h,00fh,0fbh	; 4621  ................
	defb 000h,001h,020h,000h,0ffh,000h,00ah,000h	; 4631  .. .....

; ----------------------------------------------------------------------
; DATOS partituras: Los efectos
;   0x4639..0x46dd  (164 bytes)
DATA_partituras:
	defb 03bh,046h,085h,064h,083h,004h,081h,009h,080h,00eh,089h,000h,088h,016h,08bh,085h	; 4639  ;F.d............
	defb 064h,083h,006h,081h,009h,080h,00fh,087h,000h,00fh,020h,008h,08bh,085h,064h,081h	; 4649  d......... ...d.
	defb 008h,080h,00fh,083h,001h,000h,081h,009h,080h,00ah,083h,003h,00ch,010h,004h,000h	; 4659  ................
	defb 08bh,085h,064h,081h,008h,080h,00fh,083h,001h,000h,081h,001h,080h,00ch,083h,001h	; 4669  ..d.............
	defb 001h,000h,002h,002h,001h,003h,004h,003h,005h,081h,001h,080h,009h,008h,007h,009h	; 4679  ................
	defb 010h,00fh,011h,018h,017h,019h,020h,01fh,021h,030h,02fh,031h,040h,03fh,041h,048h	; 4689  ...... .!0/1@?AH
	defb 047h,049h,08bh,085h,064h,083h,006h,081h,009h,080h,00fh,089h,000h,088h,010h,083h	; 4699  GI..d...........
	defb 005h,081h,008h,00fh,00ch,010h,08bh,085h,064h,083h,004h,081h,009h,080h,008h,083h	; 46a9  ........d.......
	defb 001h,023h,081h,001h,083h,001h,009h,00ah,08bh,085h,064h,083h,001h,081h,009h,080h	; 46b9  .#........d.....
	defb 00fh,087h,000h,003h,058h,032h,08bh,085h,064h,083h,004h,081h,008h,080h,007h,089h	; 46c9  ....X2..d.......
	defb 000h,088h,014h,08bh	; 46d9

; ======================================================================
; CODIGO 0x46dd..0x46fc  (31 bytes)
; ======================================================================


calla_las_tres_voces:		; Las tres, a una partitura vacia
	ld de,00000h		;46dd
	xor a			;46e0   ; A a cero, para borra la ficha de la voz A y le apunta
	call prepara_la_voz		;46e1   ; borra la ficha de la voz A y le apunta la partitura DE
	ld de,00000h		;46e4
	ld a,001h		;46e7
	call prepara_la_voz		;46e9   ; borra la ficha de la voz A y le apunta la partitura DE
	ld de,00000h		;46ec
	ld a,002h		;46ef
	call prepara_la_voz		;46f1   ; borra la ficha de la voz A y le apunta la partitura DE
	ei			;46f4   ; vuelven las interrupciones, y con ellas la musica
	halt			;46f5
	halt			;46f6
	halt			;46f7
	halt			;46f8
	halt			;46f9
	halt			;46fa
	ret			;46fb   ; fin de calla_las_tres_voces

; ----------------------------------------------------------------------
; DATOS piezas: Setenta, de 32 por 32: 128 bytes de puntos y 16 de colores
;   0x46fc..0x6e5c  (10080 bytes)
DATA_piezas:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 46fc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 470c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 471c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 472c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 473c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 474c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 475c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 476c  ................
	defb 028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h	; 477c  ((((((((((((((((
	defb 0ffh,0bfh,0e0h,0ffh,0ffh,07fh,0f0h,07fh,0ffh,07fh,0d8h,07fh,0ffh,0ffh,09ch,07fh	; 478c  ................
	defb 0feh,0ffh,00ah,07fh,0feh,0ffh,08eh,03fh,0ffh,07fh,025h,03fh,0ffh,07fh,090h,03fh	; 479c  .......?..%?...?
	defb 0ffh,0ffh,0c0h,03fh,0ffh,07fh,0b0h,07fh,0ffh,07fh,0f0h,0ffh,0ffh,0ffh,0f8h,07fh	; 47ac  ...?............
	defb 0feh,0ffh,0f8h,07fh,0feh,0ffh,0f0h,07fh,0ffh,0ffh,0c4h,07fh,0fdh,0fdh,0ech,03fh	; 47bc  ...............?
	defb 0fdh,0feh,04eh,03fh,0ffh,0ffh,007h,03fh,0efh,0fbh,0c7h,07bh,0edh,0fdh,0c1h,0bbh	; 47cc  ..N?...?...{....
	defb 0ebh,0f9h,0c0h,033h,0dbh,0f8h,0e0h,035h,0dbh,0fch,0f0h,05bh,0dfh,0fch,0f0h,06fh	; 47dc  ...3...5...[...o
	defb 0d7h,0feh,060h,04dh,0bfh,0ffh,000h,027h,0bfh,0feh,019h,097h,06fh,0feh,008h,0e3h	; 47ec  ..`M...'....o...
	defb 0ffh,0feh,000h,079h,0efh,0feh,043h,039h,0cbh,0fch,0dfh,08ch,03ch,003h,0bfh,0eeh	; 47fc  ...y..C9....<...
	defb 008h,010h,030h,030h,010h,010h,030h,030h,010h,030h,030h,030h,050h,070h,070h,070h	; 480c  ..00..00.000Pppp
	defb 0ffh,0fbh,083h,0ffh,0ffh,0fbh,0c3h,0ffh,0ffh,0ffh,0c1h,0ffh,0ffh,0f7h,085h,0ffh	; 481c  ................
	defb 0ffh,0f7h,0cdh,0ffh,0ffh,0f7h,0c9h,0ffh,0ffh,0ffh,0c1h,0ffh,0ffh,0ech,0e1h,0ffh	; 482c  ................
	defb 0ffh,0eeh,003h,0ffh,0ffh,0efh,003h,0ffh,0ffh,0ffh,0cbh,0ffh,0ffh,0ffh,0cbh,0ffh	; 483c  ................
	defb 0ffh,0f7h,09bh,0ffh,0ffh,0f6h,03bh,0ffh,0ffh,0f4h,073h,0ffh,0ffh,0f6h,003h,0ffh	; 484c  ......;...s.....
	defb 0ffh,0f6h,033h,0ffh,0ffh,0efh,073h,0ffh,0ffh,0efh,0e3h,0ffh,0ffh,0efh,0e9h,0ffh	; 485c  ..3...s.........
	defb 0ffh,0ffh,0cdh,0ffh,0ffh,0dfh,0c9h,0ffh,0ffh,0dfh,0c5h,0ffh,0ffh,0dfh,085h,0ffh	; 486c  ................
	defb 0ffh,0efh,0c1h,0ffh,0ffh,0efh,0e1h,0ffh,0ffh,0efh,0e1h,0ffh,0ffh,0ffh,0e1h,0ffh	; 487c  ................
	defb 0ffh,0f7h,0c4h,0ffh,0ffh,0f7h,0cch,0ffh,0ffh,0f7h,08ch,0ffh,0ffh,0ffh,098h,0ffh	; 488c  ................
	defb 028h,010h,030h,028h,028h,010h,030h,030h,028h,010h,030h,030h,028h,010h,030h,030h	; 489c  (.0((.00(.00(.00
	defb 0ffh,0ffh,037h,0ffh,0ffh,0fah,01bh,0ffh,0ffh,0fbh,08bh,0ffh,0ffh,0fbh,0cbh,0ffh	; 48ac  ..7.............
	defb 0ffh,0ffh,083h,0ffh,0ffh,0f7h,083h,0ffh,0ffh,0f7h,083h,0ffh,0ffh,0f7h,0b3h,0ffh	; 48bc  ................
	defb 0fbh,0f7h,033h,0ffh,0fdh,0f7h,073h,0ffh,0fdh,0f6h,063h,0ffh,0f5h,0feh,003h,0ffh	; 48cc  ..3...s...c.....
	defb 0fdh,0eeh,081h,0ffh,0f7h,0efh,0c1h,0ffh,0f6h,0ffh,0f0h,0ffh,0f6h,0edh,0f8h,0ffh	; 48dc  ................
	defb 0feh,0ffh,0f2h,0fbh,0ech,0ffh,0a6h,0fbh,0ech,0ffh,006h,0f9h,0eeh,0dfh,081h,0fdh	; 48ec  ................
	defb 0bfh,0deh,095h,0f5h,0d7h,09ch,038h,07fh,0dfh,098h,07ch,035h,06fh,03ch,03ah,0dfh	; 48fc  ......8...|5o<:.
	defb 0cdh,0feh,01fh,04dh,03bh,0eeh,09fh,0cfh,06fh,047h,00eh,0efh,05fh,0e9h,081h,0e3h	; 490c  ...M;...oG.._...
	defb 0bfh,0bfh,030h,081h,0ffh,07fh,0fch,001h,07fh,0ffh,0fch,000h,038h,06fh,0f0h,000h	; 491c  ..0.........8o..
	defb 028h,010h,030h,028h,010h,010h,030h,028h,010h,030h,030h,030h,070h,070h,070h,070h	; 492c  (.0(..0(.000pppp
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 493c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 494c  ................
	defb 0feh,07fh,0ffh,0ffh,0feh,0bfh,0ffh,0ffh,0ffh,03fh,0ffh,0ffh,0fdh,0bfh,0ffh,0ffh	; 495c  .........?......
	defb 0fdh,03fh,0ffh,0ffh,0fdh,03fh,0ffh,0ffh,0fdh,03eh,0ffh,0ffh,0fdh,0bfh,0ffh,0ffh	; 496c  .?...?...>......
	defb 0ffh,01dh,0ffh,07fh,0fbh,09dh,0ffh,0fbh,0fbh,0dah,0feh,0bbh,0fbh,05eh,0feh,0f5h	; 497c  .............^..
	defb 0f3h,01fh,0cfh,0b5h,0feh,036h,0a5h,0b5h,0f7h,033h,0b7h,0b5h,0f7h,063h,07fh,0fch	; 498c  .....6...3...c..
	defb 0efh,0ebh,0fbh,0f1h,0dfh,0d9h,0f9h,0ech,09ch,0d1h,054h,0cah,081h,0b5h,02ch,0f8h	; 499c  ..........T...,.
	defb 040h,0f1h,018h,072h,004h,0b8h,074h,010h,04eh,000h,038h,00eh,009h,000h,0e5h,098h	; 49ac  @..r..t.N.8.....
	defb 028h,028h,028h,028h,010h,030h,028h,028h,010h,030h,008h,008h,070h,070h,070h,070h	; 49bc  ((((.0((.0..pppp
	defb 0ffh,0ffh,07fh,0ffh,0ffh,0eeh,0bfh,0ffh,0ffh,0ebh,03fh,0ffh,0ffh,0efh,03fh,0ffh	; 49cc  ..........?...?.
	defb 0ffh,0feh,03fh,0ffh,0ffh,0fch,03fh,0ffh,0ffh,0deh,03fh,0ffh,0ffh,0deh,01fh,0ffh	; 49dc  ..?...?...?.....
	defb 0ffh,0fch,01fh,0efh,0ffh,0dfh,09fh,0ffh,0ffh,0ffh,0bfh,0fbh,0ffh,0ddh,0bfh,0efh	; 49ec  ................
	defb 0ffh,0deh,03fh,0fdh,0ffh,0ffh,09fh,0e9h,0ffh,0ffh,09fh,0fdh,0ffh,0bdh,09fh,0e9h	; 49fc  ..?.............
	defb 0ffh,0bch,01fh,0fbh,0ffh,0fch,01fh,0ddh,0ffh,07eh,00fh,0f9h,0ffh,0ffh,00fh,0ddh	; 4a0c  .........~......
	defb 0fdh,0ffh,007h,0fch,0f3h,0feh,007h,0d8h,0e7h,0f1h,013h,0dch,0bfh,0beh,07ch,0bah	; 4a1c  ..............|.
	defb 0b3h,09fh,0f7h,0fdh,07bh,00fh,0edh,0feh,077h,0a7h,0cdh,0ffh,06fh,0b3h,018h,0e3h	; 4a2c  ....{...w...o...
	defb 04fh,012h,07ch,018h,09eh,000h,0fch,0f8h,03eh,063h,0cch,010h,0cfh,081h,003h,080h	; 4a3c  O.|.....>c......
	defb 028h,008h,008h,028h,028h,008h,008h,010h,008h,008h,008h,010h,070h,070h,070h,070h	; 4a4c  (..((.......pppp
	defb 0ffh,0ffh,0d7h,0ffh,0ffh,0ffh,0e7h,0ffh,0ffh,0ffh,0e7h,0ffh,0ffh,0ffh,0e7h,0ffh	; 4a5c  ................
	defb 0feh,0ffh,0f3h,0ffh,0fch,0ffh,0f3h,0ffh,0fch,0feh,0e3h,0ffh,0fah,0feh,0e3h,0ffh	; 4a6c  ................
	defb 0fah,07eh,0e3h,0ffh,0fah,07fh,0f3h,0ffh,0feh,07dh,0f3h,0ffh,0fbh,07dh,0c1h,0ffh	; 4a7c  .~.......}...}..
	defb 0ffh,07dh,0c5h,0ffh,0f6h,07dh,04dh,0fbh,0f7h,07dh,0e1h,0fbh,0f6h,07dh,0c1h,0f3h	; 4a8c  .}...}M..}...}..
	defb 0f7h,07fh,0c9h,0f5h,0ffh,03bh,0cdh,0f5h,0efh,0bbh,09ch,0e5h,0efh,03bh,08ch,0edh	; 4a9c  .....;.......;..
	defb 0feh,0bbh,098h,0dch,0efh,05fh,0c0h,09eh,0deh,05fh,0c4h,0deh,07fh,0dbh,086h,0f8h	; 4aac  ....._..._......
	defb 0ffh,0ffh,0ceh,0ffh,0f3h,07fh,0c1h,073h,0ceh,077h,0c5h,048h,01eh,0f7h,0ech,058h	; 4abc  .......s.w.H...X
	defb 08ch,06fh,0ech,098h,00eh,007h,0f8h,03ch,07fh,0b2h,0f9h,001h,023h,0e4h,07dh,011h	; 4acc  .o.....<....#.}.
	defb 010h,010h,030h,028h,010h,010h,030h,008h,010h,010h,030h,008h,070h,070h,070h,070h	; 4adc  ..0(..0...0.pppp
	defb 0ffh,0fdh,0e7h,0ffh,0ffh,0fdh,0e3h,0ffh,0ffh,0fdh,0e3h,0ffh,0ffh,0feh,0c7h,0ffh	; 4aec  ................
	defb 0ffh,0feh,0e7h,0ffh,0ffh,0feh,0efh,0ffh,0ffh,0feh,0efh,0ffh,0ffh,0feh,0cfh,0ffh	; 4afc  ................
	defb 0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0cfh,0ffh,0ffh,0ffh,0e7h,0ffh,0ffh,0feh,0e7h,0ffh	; 4b0c  ................
	defb 0ffh,0ffh,0e7h,0ffh,0ffh,0fdh,0a7h,0ffh,0ffh,0fdh,0b7h,0ffh,0ffh,0fdh,077h,0ffh	; 4b1c  ..............w.
	defb 0ffh,0ffh,0e7h,0ffh,0ffh,0feh,0f7h,0ffh,0ffh,0feh,0e7h,0ffh,0ffh,0feh,0e7h,0ffh	; 4b2c  ................
	defb 0ffh,0feh,0a3h,0ffh,0ffh,0feh,083h,0ffh,0ffh,0feh,0c3h,0ffh,0ffh,0fdh,0c7h,0ffh	; 4b3c  ................
	defb 0ffh,0fdh,097h,0ffh,0ffh,0fdh,0e7h,0ffh,0ffh,0fdh,0e7h,0ffh,0ffh,0ffh,0e7h,0ffh	; 4b4c  ................
	defb 0ffh,0feh,0c7h,0ffh,0ffh,0feh,0e7h,0ffh,0ffh,0feh,0d7h,0ffh,0ffh,0feh,0f7h,0ffh	; 4b5c  ................
	defb 028h,010h,030h,028h,028h,010h,030h,028h,028h,010h,030h,028h,028h,010h,030h,028h	; 4b6c  (.0((.0((.0((.0(
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0beh,0ffh,0ffh,0ffh,0dch,0ffh,0ffh,0ffh,07dh	; 4b7c  ...............}
	defb 0ffh,0ffh,0ffh,0edh,0ffh,0ffh,0ffh,0ebh,0ffh,0ffh,0dfh,070h,0ffh,0ffh,0cfh,042h	; 4b8c  ...........p...B
	defb 0ffh,0ffh,0afh,0c4h,0ffh,0ffh,0b7h,0ddh,0ffh,0ffh,0b7h,0a8h,0ffh,0fbh,0bbh,098h	; 4b9c  ................
	defb 0ffh,0ffh,0b3h,03ah,0ffh,0f5h,079h,094h,0ffh,0f7h,071h,032h,0ffh,0f5h,070h,081h	; 4bac  ...:..y...q2..p.
	defb 0feh,0efh,060h,068h,0fdh,07eh,072h,064h,0fdh,06ch,0f8h,0c9h,0f9h,07ah,08ch,00bh	; 4bbc  ..`h.~rd.l...z..
	defb 0fbh,036h,001h,0aeh,0fbh,0b0h,0c0h,03bh,0fbh,019h,0e5h,055h,0f3h,091h,0a2h,0aah	; 4bcc  .6.....;...U....
	defb 0f7h,057h,089h,057h,0c7h,00bh,006h,0fbh,0bfh,0a6h,00bh,06eh,077h,087h,036h,0fbh	; 4bdc  .W.W.......nw.6.
	defb 058h,0b1h,01dh,0afh,0a6h,014h,02bh,0ffh,057h,068h,0b5h,07fh,026h,0c1h,0ffh,0ffh	; 4bec  X.....+.Wh..&...
	defb 028h,028h,030h,030h,028h,010h,030h,070h,010h,030h,070h,070h,070h,070h,070h,068h	; 4bfc  ((00(.0p.0ppppph
	defb 0ffh,0efh,0dfh,0ffh,0ffh,0ffh,0afh,0ffh,0ffh,0efh,0cfh,0ffh,0ffh,0efh,09fh,0ffh	; 4c0c  ................
	defb 0ffh,0dfh,007h,0ffh,0ffh,0fdh,047h,0ffh,0ffh,0ddh,087h,0ffh,0ffh,0ffh,087h,0ffh	; 4c1c  ......G.........
	defb 0ffh,0bfh,087h,0ffh,0ffh,0bfh,043h,0ffh,0ffh,07fh,003h,0ffh,0ffh,07ch,003h,0ffh	; 4c2c  ......C......|..
	defb 0ffh,078h,001h,0ffh,0ffh,0fch,081h,0ffh,0feh,0ffh,041h,0cfh,0ffh,0ffh,081h,08fh	; 4c3c  .x........A.....
	defb 0ffh,0ffh,0c0h,0afh,0feh,0dfh,0c0h,0afh,0ffh,0ffh,084h,0afh,0ffh,0ffh,089h,0efh	; 4c4c  ................
	defb 0fdh,0bfh,099h,06fh,0fah,0ffh,041h,067h,0cdh,0fch,097h,0e3h,09ch,070h,0ffh,073h	; 4c5c  ...o..Ag.....p.s
	defb 0fdh,06fh,0c1h,073h,0fbh,02fh,0a2h,0f3h,06fh,016h,002h,0e9h,016h,008h,0e1h,070h	; 4c6c  .o.s./..o......p
	defb 02fh,008h,0cch,0e1h,01fh,0c0h,00ch,084h,01eh,003h,0bch,00eh,000h,007h,0f8h,01fh	; 4c7c  /...............
	defb 028h,008h,008h,028h,008h,008h,008h,030h,008h,008h,008h,030h,070h,070h,070h,070h	; 4c8c  (..(...0...0pppp
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4c9c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4cac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4cbc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4ccc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4cdc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0bfh,0ffh	; 4cec  ................
	defb 0ffh,0ffh,09fh,0ffh,0ffh,0dfh,0dfh,0ffh,0f3h,07fh,04fh,0ffh,0cdh,0c7h,0b1h,0c7h	; 4cfc  ..........O.....
	defb 0beh,019h,0c6h,053h,0d8h,0b2h,03ch,03eh,096h,040h,0fah,059h,000h,010h,010h,000h	; 4d0c  ...S..<>.@.Y....
	defb 028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,030h,028h,070h,070h,070h,070h	; 4d1c  ((((((((((0(pppp
	defb 082h,000h,008h,080h,000h,010h,000h,000h,020h,000h,020h,00ch,061h,08ah,00ch,002h	; 4d2c  ........ . .a...
	defb 010h,011h,081h,020h,086h,038h,018h,054h,04dh,01ch,054h,029h,09ch,041h,001h,083h	; 4d3c  ... .8.TM.T).A..
	defb 005h,014h,012h,0cah,0aah,06ah,0c1h,018h,071h,010h,0a8h,075h,0eah,08ah,014h,0fah	; 4d4c  .....j..q..u....
	defb 045h,054h,041h,095h,0aah,022h,0a8h,00ah,055h,055h,055h,055h,0aah,0aah,0aeh,0aeh	; 4d5c  ETA.."..UUUU....
	defb 0b5h,075h,0b7h,04ah,09fh,0aeh,0ceh,0fch,05dh,05dh,07bh,0d6h,076h,0f6h,0dah,0beh	; 4d6c  .u.J....]]{.v...
	defb 0dfh,0efh,0ffh,0fch,0aeh,0fdh,0fbh,0d5h,0f7h,0efh,06fh,05bh,0ffh,0ffh,0f6h,0ffh	; 4d7c  ..........o[....
	defb 03fh,0f5h,03fh,06dh,07ah,0efh,0f6h,0dah,0ffh,0f7h,0ebh,0edh,0efh,0bdh,07fh,0bfh	; 4d8c  ?.?mz...........
	defb 07fh,0fbh,0ffh,0efh,0ffh,0ffh,0fbh,0feh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4d9c  ................
	defb 070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,068h,068h,068h,068h	; 4dac  pppppppppppphhhh
	defb 0ffh,0ffh,0ffh,0ffh,07dh,0ffh,0ffh,0ffh,03bh,0ffh,0ffh,0ffh,0beh,0ffh,0ffh,0ffh	; 4dbc  ....}...;.......
	defb 0b7h,0ffh,0ffh,0ffh,0d7h,0ffh,0ffh,0ffh,00eh,0fbh,0ffh,0ffh,042h,0f3h,0ffh,0ffh	; 4dcc  ............B...
	defb 023h,0f5h,0ffh,0ffh,0bbh,0edh,0ffh,0ffh,015h,0edh,0ffh,0ffh,019h,0ddh,0dfh,0ffh	; 4ddc  #...............
	defb 05ch,0cdh,0ffh,0ffh,029h,09eh,0afh,0ffh,04ch,08eh,0efh,0ffh,081h,00eh,0afh,0ffh	; 4dec  \...)...L.......
	defb 016h,006h,0f7h,07fh,026h,04eh,07eh,0bfh,0d3h,01fh,036h,0bfh,050h,031h,05eh,09fh	; 4dfc  ....&N~...6.P1^.
	defb 0a5h,080h,06ch,0dfh,05ch,003h,00dh,0dfh,0eah,0a7h,098h,0dfh,0bdh,045h,089h,0cfh	; 4e0c  ..l.\........E..
	defb 0f6h,091h,0eah,0efh,0dbh,0e0h,0d0h,0e3h,035h,050h,065h,0fdh,0ffh,0ach,0e1h,0eeh	; 4e1c  ........5Pe.....
	defb 0f5h,0d8h,08dh,01ah,0ffh,0b4h,028h,065h,0feh,0edh,016h,0eah,0ffh,0fah,083h,064h	; 4e2c  ......(e.......d
	defb 030h,030h,028h,028h,070h,030h,010h,028h,070h,070h,030h,010h,068h,070h,070h,070h	; 4e3c  00((p0.(pp0.hppp
	defb 0ffh,0b9h,040h,0ffh,0ffh,0fch,0e2h,0ffh,0ffh,07ah,0c1h,07fh,0ffh,07ch,0e8h,07fh	; 4e4c  ..@......z...|..
	defb 0feh,0fch,0f1h,07fh,0feh,0feh,078h,03fh,0feh,0feh,050h,03fh,0feh,0ffh,098h,03fh	; 4e5c  ......x?..P?...?
	defb 0feh,0ffh,09ch,03fh,0ffh,0ffh,0cch,07fh,0ffh,07fh,0a8h,07fh,0ffh,07fh,0f8h,07fh	; 4e6c  ...?............
	defb 0ffh,05fh,0f2h,0ffh,0ffh,07fh,0e2h,0ffh,0ffh,0fdh,0e6h,0ffh,0feh,0fdh,0f6h,0ffh	; 4e7c  ._..............
	defb 0feh,0f9h,072h,0ffh,0ffh,0e8h,038h,0ffh,0ffh,074h,090h,0ffh,0ffh,06dh,080h,0ffh	; 4e8c  ..r...8..t...m..
	defb 0ffh,06eh,050h,07fh,0ffh,0e6h,0f8h,07fh,0feh,0f7h,0fch,07fh,0ffh,0f6h,07eh,07fh	; 4e9c  .nP...........~.
	defb 0feh,0ffh,0d4h,07fh,0feh,0f7h,0eeh,07fh,0feh,0ffh,0c4h,07fh,0feh,0ffh,082h,07fh	; 4eac  ................
	defb 0feh,0fbh,070h,07fh,0ffh,0f4h,0f0h,0ffh,0ffh,0f8h,078h,0ffh,0ffh,07ch,098h,0ffh	; 4ebc  ..p.......x..|..
	defb 010h,010h,030h,030h,010h,010h,030h,030h,010h,010h,030h,030h,010h,010h,030h,030h	; 4ecc  ..00..00..00..00
	defb 0ffh,0ffh,0e1h,0ffh,0ffh,0dfh,0b1h,0ffh,0ffh,0dfh,0f0h,0ffh,0ffh,0dfh,0f8h,0ffh	; 4edc  ................
	defb 0ffh,0ffh,0f0h,0ffh,0ffh,0ffh,0a0h,07fh,0ffh,0bfh,07ch,07fh,0ffh,07fh,0eeh,07fh	; 4eec  ..........|.....
	defb 0ffh,07fh,0e4h,07fh,0ffh,07fh,0f2h,0ffh,0ffh,0ffh,0f0h,0ffh,0ffh,0bfh,0f8h,0ffh	; 4efc  ................
	defb 0ffh,0bfh,07eh,0ffh,0ffh,0bfh,0fch,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0bfh,0beh,0ffh	; 4f0c  ..~.............
	defb 0ffh,0bfh,0beh,07fh,0ffh,0bfh,01fh,07fh,0ffh,0bfh,08eh,07fh,0ffh,0bfh,040h,0ffh	; 4f1c  ..............@.
	defb 0ffh,0ffh,0c4h,07fh,0ffh,0ffh,08ah,07fh,0ffh,0dfh,02ch,0ffh,0ffh,0dfh,0e2h,0ffh	; 4f2c  ..........,.....
	defb 0ffh,0bfh,0f2h,0ffh,0ffh,0bfh,0e6h,0ffh,0ffh,0dfh,0e4h,0ffh,0ffh,0ffh,0ach,0ffh	; 4f3c  ................
	defb 0ffh,0ffh,04ch,0ffh,0ffh,0dfh,08ch,0ffh,0ffh,0deh,081h,0ffh,0ffh,0dfh,001h,0ffh	; 4f4c  ..L.............
	defb 028h,010h,030h,030h,028h,010h,030h,030h,028h,010h,030h,030h,028h,010h,030h,030h	; 4f5c  (.00(.00(.00(.00
	defb 000h,007h,0f8h,01fh,01eh,003h,0bch,00eh,01fh,0c0h,00ch,084h,02fh,008h,0cch,0e1h	; 4f6c  ............/...
	defb 016h,008h,0e1h,070h,06fh,016h,002h,0e9h,0fbh,02fh,0a2h,0f3h,0fdh,06dh,0d1h,073h	; 4f7c  ...po..../...m.s
	defb 0fch,0f7h,06bh,073h,075h,0fbh,0c7h,0e3h,06eh,0e9h,0efh,067h,0b7h,0bdh,057h,06fh	; 4f8c  ..ksu...n..g..Wo
	defb 0a7h,0d5h,0afh,0efh,0aeh,0b9h,05bh,0afh,0cfh,0d6h,09fh,0afh,0dfh,0eah,06fh,0afh	; 4f9c  ......[.......o.
	defb 0ffh,0cdh,01fh,08fh,0ffh,0d8h,0bfh,0cfh,0ffh,0fdh,07fh,0ffh,0ffh,0eeh,03fh,0ffh	; 4fac  ..............?.
	defb 0ffh,09ah,07fh,0ffh,0ffh,0ddh,07fh,0ffh,0ffh,0f6h,0efh,0ffh,0ffh,0e7h,04fh,0ffh	; 4fbc  ..............O.
	defb 0ffh,0feh,09fh,0ffh,0ffh,0fch,0dfh,0ffh,0ffh,0f8h,07fh,0ffh,0ffh,0fah,0bfh,0ffh	; 4fcc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0feh,07fh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0feh,07fh,0ffh	; 4fdc  ................
	defb 030h,030h,030h,030h,030h,020h,020h,030h,028h,020h,020h,030h,028h,020h,030h,060h	; 4fec  00000  0(  0( 0`
	defb 0ffh,0fbh,07fh,0ffh,0ffh,0feh,07fh,0ffh,0ffh,0fdh,0bfh,0ffh,0ffh,0feh,07fh,0ffh	; 4ffc  ................
	defb 0ffh,0fdh,03fh,0ffh,0ffh,0fch,0bfh,0ffh,0ffh,0fdh,07fh,0ffh,0ffh,0feh,07fh,0ffh	; 500c  ..?.............
	defb 0ffh,0feh,0bfh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0feh,05fh,0ffh,0ffh,0ffh,08fh,0ffh	; 501c  .........._.....
	defb 0ffh,0ffh,02fh,0ffh,0ffh,0feh,0bfh,0ffh,0ffh,0ffh,05fh,0ffh,0ffh,0ffh,03fh,0ffh	; 502c  ../......._...?.
	defb 0ffh,0feh,09fh,0ffh,0ffh,0ffh,05fh,0ffh,0ffh,0feh,03fh,0ffh,0ffh,0fdh,07fh,0ffh	; 503c  ......_...?.....
	defb 0ffh,0feh,07fh,0ffh,0ffh,0fah,07fh,0ffh,0ffh,0fch,0bfh,0ffh,0ffh,0fdh,07fh,0ffh	; 504c  ................
	defb 0ffh,0fdh,07fh,0ffh,0ffh,0fah,0bfh,0ffh,0ffh,0fdh,07fh,0ffh,0ffh,0f8h,0ffh,0ffh	; 505c  ................
	defb 0ffh,0fah,0ffh,0ffh,0ffh,0fdh,07fh,0ffh,0ffh,0fch,07fh,0ffh,0ffh,0feh,0bfh,0ffh	; 506c  ................
	defb 028h,020h,020h,028h,028h,020h,060h,028h,028h,020h,060h,028h,028h,020h,020h,028h	; 507c  (  (( `(( `((  (
	defb 004h,000h,048h,040h,099h,004h,087h,000h,010h,091h,09eh,00ah,005h,0c0h,030h,021h	; 508c  ..H@..........0!
	defb 001h,040h,024h,006h,048h,091h,042h,0abh,001h,0a4h,009h,010h,040h,00ah,052h,0a9h	; 509c  .@$.H.B.....@.R.
	defb 096h,005h,00ch,092h,008h,05ch,045h,02ah,011h,0abh,02ah,09ch,080h,070h,0bdh,0d1h	; 50ac  .....\E*..*..p..
	defb 005h,04ah,069h,0a8h,02bh,0a5h,0d4h,032h,005h,0d1h,0ebh,05dh,052h,07ch,0e1h,0a9h	; 50bc  .Ji.+..2...]R|..
	defb 006h,0b6h,0b7h,0cbh,05bh,02eh,0ceh,0fdh,0b5h,0ddh,07bh,0d6h,07eh,0f6h,0dah,0beh	; 50cc  ....[.....{.~...
	defb 0d5h,06fh,07fh,0fdh,0aeh,0dah,0fbh,0d5h,0f7h,0adh,06fh,05bh,0edh,05fh,0f6h,0feh	; 50dc  .o........o[._..
	defb 0b7h,0f5h,03fh,06ch,0fah,0afh,0f6h,0dbh,0edh,0f7h,0ebh,0edh,0efh,0bdh,07fh,0bfh	; 50ec  ..?l............
	defb 0ffh,0fbh,0ffh,0eeh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 50fc  ................
	defb 070h,070h,070h,030h,070h,070h,030h,030h,070h,030h,030h,030h,068h,068h,068h,068h	; 510c  ppp0pp00p000hhhh
	defb 0c8h,022h,018h,014h,000h,010h,044h,092h,050h,043h,011h,000h,004h,0a4h,081h,0abh	; 511c  ."....D.PC......
	defb 087h,0cdh,000h,0d1h,0abh,092h,0a4h,0e0h,015h,0c9h,011h,099h,0aah,0b1h,043h,017h	; 512c  ..............C.
	defb 0c0h,044h,010h,08ch,0aah,009h,0d4h,00ah,057h,007h,0fbh,027h,00ah,080h,0feh,086h	; 513c  .D......W..'....
	defb 0d7h,0e4h,0feh,023h,02ah,0e5h,0dfh,095h,061h,04ah,0efh,0eah,078h,015h,0e3h,0edh	; 514c  ...#*...aJ..x...
	defb 032h,030h,0b4h,0b5h,099h,03bh,05bh,0fah,05fh,098h,0fdh,07dh,077h,065h,04ah,0bfh	; 515c  20...;[._..}weJ.
	defb 05bh,0d7h,0b5h,07fh,02ah,0afh,057h,0ffh,0c5h,0dfh,0dfh,0ffh,02fh,0ffh,0ffh,0ffh	; 516c  [...*.W...../...
	defb 0fdh,05dh,0ffh,0ffh,07fh,073h,0ffh,0ffh,0feh,0fbh,0ffh,0ffh,0ebh,0ffh,0ffh,0ffh	; 517c  .]...s..........
	defb 079h,0ffh,0ffh,0ffh,07bh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,037h,0ffh,0ffh,0ffh	; 518c  y...{.......7...
	defb 070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,028h,028h,068h,028h,028h,028h	; 519c  pppppppppp((h(((
	defb 014h,002h,018h,08ch,008h,089h,018h,024h,028h,001h,00dh,061h,081h,000h,016h,0ebh	; 51ac  .......$(..a....
	defb 090h,021h,066h,0d5h,00ch,09ah,02bh,0a9h,092h,01dh,0d5h,0dfh,085h,0aeh,0d7h,0ffh	; 51bc  .!f...+.........
	defb 0c3h,056h,0abh,0ffh,022h,02bh,05fh,0ffh,00dh,06bh,0ffh,0ffh,0dch,0e7h,0ffh,0ffh	; 51cc  .V.."+_..k......
	defb 07fh,05fh,0ffh,0ffh,0beh,0dfh,0ffh,0ffh,04fh,0bfh,0ffh,0ffh,053h,0ffh,0ffh,0ffh	; 51dc  ._......O...S...
	defb 0afh,0ffh,0ffh,0ffh,05fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 51ec  ...._...........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 51fc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 520c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 521c  ................
	defb 070h,070h,070h,070h,070h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h	; 522c  ppppp(((((((((((
	defb 031h,0c0h,033h,08ch,024h,088h,089h,024h,016h,0beh,014h,068h,078h,0efh,0aeh,080h	; 523c  1.3.$..$...hx...
	defb 035h,057h,05dh,058h,09bh,0ach,0e7h,0abh,0d7h,09fh,0fbh,03fh,0e7h,0ffh,0fch,07fh	; 524c  5W]X.......?....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 525c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 526c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 527c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 528c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 529c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 52ac  ................
	defb 070h,070h,070h,070h,030h,030h,030h,030h,030h,030h,070h,070h,070h,070h,070h,070h	; 52bc  pppp000000pppppp
	defb 031h,018h,040h,028h,024h,018h,091h,010h,086h,0b0h,080h,014h,0d7h,068h,000h,081h	; 52cc  1.@($........h..
	defb 0abh,066h,084h,009h,095h,0d4h,059h,030h,0fbh,0abh,0b8h,049h,0ffh,0ebh,075h,0a1h	; 52dc  .f....Y0...I..u.
	defb 0ffh,0d5h,06ah,0c3h,0ffh,0fah,0d4h,044h,0ffh,0ffh,0d6h,0b0h,0ffh,0ffh,0e7h,03bh	; 52ec  ..j....D.......;
	defb 0ffh,0ffh,0fah,0feh,0ffh,0ffh,0fbh,07dh,0ffh,0ffh,0fdh,0f2h,0ffh,0ffh,0ffh,0cah	; 52fc  .......}........
	defb 0ffh,0ffh,0ffh,0f5h,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 530c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 531c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 532c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 533c  ................
	defb 070h,070h,070h,070h,028h,028h,028h,070h,028h,028h,028h,028h,028h,028h,028h,028h	; 534c  pppp(((p((((((((
	defb 028h,018h,044h,013h,049h,022h,008h,000h,000h,088h,0c2h,00ah,0d5h,081h,025h,020h	; 535c  (.D.I"........% 
	defb 08bh,000h,0b3h,0e1h,007h,025h,049h,0d5h,099h,088h,093h,0a8h,0e8h,0c2h,08dh,055h	; 536c  .....%I........U
	defb 031h,008h,022h,003h,050h,02bh,090h,055h,0e4h,0dfh,0e0h,0eah,061h,07fh,001h,050h	; 537c  1.".P+.U....a..P
	defb 0c4h,07fh,027h,0ebh,0a9h,0fbh,0a7h,054h,057h,0f7h,052h,086h,0b7h,0c7h,0a8h,01eh	; 538c  ..'....TW.R.....
	defb 0adh,02dh,00ch,04ch,05fh,0dah,0dch,099h,0beh,0bfh,019h,0fah,0fdh,052h,0a6h,0eeh	; 539c  .-.L_........R..
	defb 0feh,0adh,0ebh,0dah,0ffh,0eah,0f5h,054h,0ffh,0fbh,0fbh,0a3h,0ffh,0ffh,0ffh,0f4h	; 53ac  .......T........
	defb 0ffh,0ffh,0bah,0bfh,0ffh,0ffh,0ceh,0feh,0ffh,0ffh,0dfh,07fh,0ffh,0ffh,0ffh,0d7h	; 53bc  ................
	defb 0ffh,0ffh,0ffh,09eh,0ffh,0ffh,0ffh,0deh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ech	; 53cc  ................
	defb 070h,070h,070h,070h,070h,070h,070h,070h,028h,028h,070h,070h,028h,028h,028h,068h	; 53dc  pppppppp((pp(((h
	defb 00ah,042h,0bah,0dch,021h,009h,06bh,02bh,084h,052h,0b6h,0ffh,0b0h,02bh,059h,07bh	; 53ec  .B..!.k+.R...+Y{
	defb 005h,055h,0eeh,0efh,020h,0aeh,0bbh,07fh,08ah,0d5h,0dfh,0ffh,017h,06eh,0fbh,0ffh	; 53fc  .U.. ........n..
	defb 0aah,0b7h,0bfh,0ffh,05fh,05dh,0bfh,0ffh,0a6h,0bbh,05fh,0ffh,06dh,06dh,07fh,0ffh	; 540c  ...._]...._.mm..
	defb 096h,0b7h,0ffh,0ffh,06bh,07dh,0bfh,0ffh,0d7h,0b7h,0ffh,0ffh,0aah,0ffh,0ffh,0ffh	; 541c  ....k}..........
	defb 0d7h,0adh,0ffh,0ffh,03dh,0dfh,0ffh,0ffh,0afh,0fbh,0ffh,0ffh,05bh,06fh,0ffh,0ffh	; 542c  ....=.......[o..
	defb 0b5h,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0dbh,0ffh,0ffh,0ffh	; 543c  ................
	defb 07fh,0ffh,0ffh,0ffh,0dfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,077h,0ffh,0ffh,0ffh	; 544c  ............w...
	defb 0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 545c  ................
	defb 070h,070h,070h,068h,070h,070h,068h,068h,070h,068h,068h,010h,068h,068h,010h,010h	; 546c  ppphpphhphh.hh..
	defb 008h,041h,081h,001h,0a5h,02dh,000h,02ah,0ebh,05fh,000h,0dch,0efh,0fdh,000h,0f5h	; 547c  .A...-.*._......
	defb 0f3h,0bfh,0a0h,0feh,05fh,0dbh,0e9h,0dbh,0f6h,0fch,0ffh,0aeh,0ddh,0b7h,0fdh,0fdh	; 548c  ...._...........
	defb 07fh,0fbh,0d7h,0ffh,0bah,0ffh,081h,0dah,015h,0ddh,0e3h,06fh,03bh,0adh,002h,0fah	; 549c  ...........o;...
	defb 05dh,07fh,0a0h,057h,0b8h,0ffh,029h,0f6h,01ch,07fh,008h,0ech,028h,0fah,020h,0dch	; 54ac  ]..W..).....(. .
	defb 01ch,078h,008h,074h,031h,079h,000h,0b5h,031h,0f0h,004h,060h,098h,0f5h,010h,074h	; 54bc  .x.t1y..1..`...t
	defb 011h,070h,040h,0a0h,000h,079h,094h,0f0h,050h,0f8h,048h,06ah,042h,070h,002h,078h	; 54cc  .p@..y..P.HjBp.x
	defb 002h,0e1h,008h,020h,020h,0f0h,028h,030h,002h,0e1h,00ch,0a2h,022h,0e1h,02ch,070h	; 54dc  ...  .(0....".,p
	defb 001h,063h,024h,062h,00ah,0f3h,004h,0e6h,009h,062h,000h,0b4h,082h,061h,010h,034h	; 54ec  .c$b.....b...a.4
	defb 06fh,06fh,057h,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh	; 54fc  ooWooooooooooooo
	defb 000h,000h,000h,023h,041h,081h,001h,001h,024h,030h,043h,001h,040h,022h,052h,000h	; 550c  ...#A...$0C.@"R.
	defb 0a9h,000h,020h,000h,054h,042h,002h,000h,0cah,0d2h,040h,000h,024h,004h,015h,001h	; 551c  .. .TB....@.$...
	defb 0a9h,080h,052h,003h,0d4h,0a1h,000h,003h,06ah,001h,00bh,004h,0d2h,040h,04dh,003h	; 552c  ..R.....j....@M.
	defb 0a9h,099h,020h,005h,0d6h,0a1h,010h,009h,05bh,066h,002h,013h,0edh,0bah,008h,009h	; 553c  .. .....[f......
	defb 0bbh,0deh,016h,05ah,0dah,0bah,015h,01ch,0afh,0d5h,0a0h,039h,05ah,0f2h,0d4h,094h	; 554c  ...Z.......9Z...
	defb 0bdh,0adh,044h,028h,0dfh,0fbh,000h,00dh,0f7h,0fch,08ah,01fh,0dfh,0ffh,062h,043h	; 555c  ..D(..........bC
	defb 0fdh,0d6h,050h,001h,0feh,0fbh,0a8h,003h,0fdh,0dfh,0c1h,003h,0ffh,076h,0a8h,007h	; 556c  ..P..........v..
	defb 0f7h,0ffh,094h,00bh,0ffh,0e9h,0e2h,003h,0feh,0bch,0d5h,005h,0cch,0fah,013h,001h	; 557c  ................
	defb 070h,070h,070h,077h,070h,070h,070h,075h,070h,070h,070h,070h,068h,070h,070h,075h	; 558c  pppwpppupppphppu
	defb 008h,000h,044h,089h,000h,022h,007h,002h,051h,010h,05eh,015h,004h,002h,030h,029h	; 559c  ..D.."..Q.^...0)
	defb 080h,040h,024h,007h,028h,091h,042h,0afh,011h,0a4h,009h,017h,028h,008h,052h,0abh	; 55ac  .@$.(.B.....(.R.
	defb 046h,095h,00ch,093h,0abh,0dch,045h,02bh,051h,0abh,02ah,09fh,00ah,070h,0bdh,0ddh	; 55bc  F.....E+Q.*..p..
	defb 055h,04ah,069h,0afh,0abh,0a5h,0d4h,03bh,0e5h,0d1h,0ebh,057h,07eh,07ch,0e1h,0afh	; 55cc  UJi....;...W~|..
	defb 0b6h,0b6h,0b7h,0cfh,09fh,0aeh,0ceh,0ffh,05dh,0ddh,07bh,0dfh,076h,0f6h,0dah,0bfh	; 55dc  ........].{.v...
	defb 0dfh,0efh,0ffh,0ffh,0aeh,0fdh,0fbh,0dfh,0f7h,0efh,06fh,05fh,0ffh,0ffh,0f6h,0ffh	; 55ec  ..........o_....
	defb 03fh,0f5h,03fh,07fh,07ah,0efh,0f6h,0ffh,0ffh,0f7h,0ebh,0ffh,0efh,0bdh,07fh,0bfh	; 55fc  ?.?.z...........
	defb 07fh,0fbh,0ffh,0ffh,0ffh,0ffh,0fbh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 560c  ................
	defb 070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,068h,068h,068h,048h	; 561c  pppppppppppphhhH
	defb 091h,022h,000h,010h,040h,0e0h,044h,000h,0a8h,07ah,008h,08ah,094h,00ch,040h,020h	; 562c  ."..@.D..z....@ 
	defb 0e0h,024h,002h,001h,0f5h,042h,089h,014h,0e8h,090h,025h,088h,0f1h,04ah,010h,014h	; 563c  .$...B....%..J..
	defb 0bdh,030h,0a9h,062h,0dch,0a2h,03bh,0d5h,0f5h,054h,0d5h,08ah,0efh,0bdh,00eh,050h	; 564c  .0.b..;..T.....P
	defb 0fbh,096h,052h,0aah,0f6h,02bh,0a5h,0d5h,0d6h,0d7h,08bh,0a7h,0fbh,087h,03eh,07eh	; 565c  ..R..+........>~
	defb 0f7h,0edh,06dh,06dh,0fbh,073h,075h,0f9h,0f9h,0deh,0bbh,0bah,0ffh,05bh,06fh,06eh	; 566c  ..mm.su......[on
	defb 0f7h,0ffh,0f7h,0fbh,0ffh,0dfh,0bfh,075h,0fdh,0feh,0f7h,0efh,0ffh,0ffh,0ffh,0ffh	; 567c  .......u........
	defb 0feh,0fch,0afh,0fch,0feh,0efh,0f7h,05eh,0ffh,0f7h,0efh,0ffh,0ffh,07eh,0bdh,0f7h	; 568c  .......^.....~..
	defb 0ffh,0ffh,0dfh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh	; 569c  ................
	defb 070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,068h,068h,068h,068h	; 56ac  pppppppppppphhhh
	defb 0c4h,000h,000h,000h,080h,080h,081h,082h,080h,0c2h,00ch,024h,000h,04ah,044h,002h	; 56bc  ...........$.JD.
	defb 000h,004h,000h,095h,000h,040h,042h,02ah,000h,002h,04bh,053h,080h,0a8h,020h,024h	; 56cc  .....@B*..KS.. $
	defb 0c0h,04ah,001h,095h,0c0h,000h,085h,02bh,020h,0d0h,080h,056h,0c0h,0b2h,002h,04bh	; 56dc  .J.....+ ..V...K
	defb 0a0h,004h,099h,095h,090h,008h,085h,06bh,0c8h,040h,066h,0dah,090h,010h,05dh,0b7h	; 56ec  .......k.@f...].
	defb 05ah,068h,07bh,0ddh,038h,0a8h,05dh,05bh,09ch,005h,0abh,0f5h,029h,02bh,04fh,05ah	; 56fc  Zh{.8.][....)+OZ
	defb 014h,022h,0b5h,0bdh,0b0h,000h,0dfh,0fbh,0f8h,051h,03fh,0efh,0c2h,046h,0ffh,0ffh	; 570c  .".......Q?..F..
	defb 080h,00ah,06bh,0bfh,0c0h,015h,0dfh,0ffh,0c0h,083h,0fbh,0bfh,0e0h,015h,06fh,0ffh	; 571c  ..k...........o.
	defb 0d0h,029h,0ffh,0efh,0c0h,047h,097h,0ffh,0a0h,0abh,03fh,07fh,080h,0c8h,05fh,033h	; 572c  .)...G....?..._3
	defb 077h,070h,070h,070h,075h,070h,070h,070h,075h,070h,070h,070h,075h,070h,070h,068h	; 573c  wpppupppupppupph
	defb 0e7h,0ffh,0ffh,0ffh,0c3h,0ffh,0ffh,0ffh,0d3h,0ffh,0ffh,0ffh,0d3h,0ffh,0ffh,0ffh	; 574c  ................
	defb 0dbh,0ffh,0ffh,0ffh,0fbh,0ffh,0dfh,0ffh,0ddh,0ffh,0d7h,0ffh,0b9h,0ffh,0b7h,0ffh	; 575c  ................
	defb 0b9h,0ffh,0ffh,0ffh,0f9h,0ffh,0b7h,0ffh,0bdh,0e7h,0fbh,0ffh,0bdh,0e7h,0f3h,09fh	; 576c  ................
	defb 079h,0d3h,07bh,08fh,071h,0d3h,0f5h,00fh,0f0h,0dbh,07bh,06fh,07ch,0fbh,0ffh,04fh	; 577c  y.{.q.....{o|..O
	defb 0ffh,0b9h,0ceh,0c7h,0ffh,0bdh,0d6h,0e7h,0ffh,0fbh,0b5h,0d7h,0ffh,0f5h,0ffh,0c7h	; 578c  ................
	defb 0ffh,0f8h,029h,099h,0feh,0f8h,0feh,0fbh,014h,0f1h,015h,057h,0ffh,041h,000h,00bh	; 579c  ..)........W.A..
	defb 0ffh,07ch,017h,006h,07ch,062h,0ffh,0fch,00eh,07ch,061h,0f0h,05eh,01eh,07ch,07ch	; 57ac  .|..|b...|a.^.||
	defb 020h,078h,039h,0e0h,03ch,03eh,030h,0fbh,03ch,030h,012h,010h,018h,008h,006h,060h	; 57bc   x9.<>0.<0.....`
	defb 008h,028h,008h,028h,008h,010h,008h,008h,028h,010h,008h,008h,068h,068h,068h,068h	; 57cc  .(.(....(...hhhh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 57dc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 57ec  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 57fc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 580c  ................
	defb 0f3h,0f9h,0ffh,0ffh,0f3h,0fdh,0ffh,0ffh,0ebh,0f4h,0ffh,0ffh,0e9h,0fch,0ffh,0ffh	; 581c  ................
	defb 0f1h,0eeh,0ffh,0fah,0d9h,0dfh,0beh,055h,09ch,0ffh,049h,02fh,029h,005h,0c6h,03fh	; 582c  .......U..I/)..?
	defb 0fbh,087h,092h,07ah,0d7h,0c7h,040h,070h,07fh,04fh,034h,0c8h,0c7h,0b1h,090h,0c0h	; 583c  ...z..@p.O4.....
	defb 019h,0c6h,068h,010h,0b2h,03ch,01ah,044h,040h,0fah,058h,060h,011h,010h,000h,036h	; 584c  ..h..<.D@.X`...6
	defb 028h,028h,028h,028h,028h,028h,028h,028h,010h,008h,030h,030h,070h,070h,070h,069h	; 585c  ((((((((..00pppi
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 586c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 587c  ................
	defb 0ffh,0ffh,0e7h,0ffh,0ffh,0ffh,0f3h,0ffh,0ffh,0ffh,0dbh,0ffh,0ffh,0ffh,0dbh,0ffh	; 588c  ................
	defb 0ffh,0ffh,0b9h,0ffh,0ffh,0ffh,0b1h,0ffh,0ffh,0ffh,0f1h,0ffh,0ffh,0ffh,0b9h,0ffh	; 589c  ................
	defb 0ffh,0ffh,0b8h,0cfh,0ffh,0ffh,0bch,0cfh,0f7h,0ffh,038h,0d7h,0f7h,0ffh,03dh,097h	; 58ac  ..........8...=.
	defb 053h,0ffh,077h,08fh,0a2h,07dh,0fbh,09bh,0f0h,092h,0ffh,039h,07ch,063h,0a0h,094h	; 58bc  S.w..}.....9|c..
	defb 03eh,009h,0e1h,0dfh,036h,002h,0e3h,0ebh,02fh,01ch,0f2h,0feh,005h,009h,08dh,0e3h	; 58cc  >...6.../.......
	defb 003h,016h,063h,098h,043h,038h,03ch,04dh,003h,01ah,05fh,002h,002h,080h,008h,088h	; 58dc  ..c.C8<M.._.....
	defb 028h,028h,028h,028h,028h,028h,008h,028h,030h,030h,008h,030h,069h,070h,070h,070h	; 58ec  ((((((.(00.0ippp
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 58fc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 590c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 591c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 592c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 593c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0dbh,07eh,0eeh,0bbh,0a5h,0d5h,015h,055h,000h,002h,000h,008h	; 594c  .....~.....U....
	defb 003h,008h,006h,001h,000h,0c3h,000h,000h,080h,000h,000h,020h,000h,000h,000h,0c1h	; 595c  ........... ....
	defb 000h,000h,000h,000h,003h,00ch,000h,004h,000h,000h,03ch,038h,000h,000h,0f0h,0e0h	; 596c  ..........<8....
	defb 028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,068h,068h,068h,068h	; 597c  ((((((((((((hhhh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 598c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0f9h,0ffh,0bfh,0ffh,0f5h,0ffh,0ffh,0e3h,0ffh,0c3h,0e7h,08ch	; 599c  ................
	defb 048h,0fbh,032h,0e1h,011h,0f9h,084h,0d0h,040h,091h,002h,000h,006h,000h,014h,015h	; 59ac  H.2.....@.......
	defb 09fh,085h,028h,002h,034h,042h,080h,000h,028h,008h,041h,0e0h,080h,000h,007h,008h	; 59bc  ..(.4B..(.A.....
	defb 041h,000h,000h,000h,08ch,080h,000h,020h,01ah,007h,001h,001h,080h,01ch,0a2h,030h	; 59cc  A...... .......0
	defb 000h,000h,000h,048h,04ah,000h,020h,058h,004h,020h,000h,000h,000h,000h,000h,000h	; 59dc  ...HJ. X. ......
	defb 048h,040h,018h,010h,01dh,014h,04ah,050h,092h,089h,044h,082h,06bh,0deh,0bbh,0a8h	; 59ec  H@....JP..D.k...
	defb 0ddh,0f7h,076h,0dah,0ffh,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 59fc  ..v.............
	defb 038h,078h,038h,078h,056h,057h,056h,057h,056h,057h,056h,056h,050h,050h,050h,050h	; 5a0c  8x8xVWVWVWVVPPPP
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5a1c  ................
	defb 0fbh,0ffh,0ffh,0ffh,0f5h,0ffh,0ffh,0ffh,0fbh,0c3h,0e7h,0ffh,0ffh,00ch,0dbh,0c3h	; 5a2c  ................
	defb 0b9h,0f9h,082h,072h,052h,091h,004h,060h,030h,000h,010h,000h,080h,000h,028h,015h	; 5a3c  ...rR..`0.....(.
	defb 006h,009h,000h,002h,01dh,080h,081h,0e0h,034h,045h,047h,098h,080h,008h,00dh,004h	; 5a4c  ........4EG.....
	defb 041h,000h,000h,000h,080h,087h,000h,040h,00ch,01ch,0c1h,001h,000h,03ah,022h,000h	; 5a5c  A......@.....:".
	defb 080h,000h,000h,030h,065h,004h,020h,068h,000h,008h,000h,000h,000h,000h,000h,000h	; 5a6c  ...0e. h........
	defb 048h,040h,018h,010h,01dh,014h,04ah,050h,092h,089h,044h,082h,06bh,0deh,0bbh,0a8h	; 5a7c  H@....JP..D.k...
	defb 0ddh,0f7h,076h,0dah,0ffh,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5a8c  ..v.............
	defb 038h,078h,038h,078h,056h,057h,056h,057h,056h,057h,056h,056h,050h,050h,050h,050h	; 5a9c  8x8xVWVWVWVVPPPP
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fbh,0ffh,0ffh,0ffh	; 5aac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0c3h,0ffh,0ffh,0ffh,008h,0ffh,0ffh,0feh,00eh,07fh,0ffh	; 5abc  ................
	defb 0d3h,090h,081h,01ch,022h,048h,090h,042h,010h,000h,004h,000h,0a8h,001h,028h,015h	; 5acc  ...."H.B......(.
	defb 000h,004h,001h,0e2h,006h,000h,087h,098h,09ch,088h,00dh,00ch,000h,000h,088h,004h	; 5adc  ................
	defb 040h,000h,040h,000h,000h,000h,000h,080h,00ch,083h,000h,001h,000h,018h,0c0h,000h	; 5aec  @.@.............
	defb 0a0h,080h,002h,000h,000h,000h,010h,030h,001h,002h,000h,040h,000h,000h,000h,000h	; 5afc  .......0...@....
	defb 048h,040h,018h,010h,01dh,014h,04ah,050h,092h,089h,044h,082h,06bh,0deh,0bbh,0a8h	; 5b0c  H@....JP..D.k...
	defb 0ddh,0f7h,076h,0dah,0ffh,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5b1c  ..v.............
	defb 038h,078h,038h,078h,056h,057h,056h,057h,056h,057h,056h,056h,050h,050h,050h,050h	; 5b2c  8x8xVWVWVWVVPPPP
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5b3c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5b4c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5b5c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5b6c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f9h,0ffh,0ffh,0ffh,0fdh	; 5b7c  ................
	defb 0ffh,0ffh,0ffh,0f5h,0ffh,0ffh,0ffh,0f4h,0ffh,0ffh,0ffh,0ech,0ffh,0ffh,0ffh,05eh	; 5b8c  ...............^
	defb 0d7h,0a9h,0fah,0b6h,08ah,053h,0cfh,0f2h,01dh,023h,0eah,04ch,039h,049h,0f6h,080h	; 5b9c  .....S...#.L9I..
	defb 004h,0ach,0c8h,04ch,014h,062h,026h,098h,021h,0d0h,089h,000h,00ah,02ch,070h,024h	; 5bac  ...L.b&.!....,p$
	defb 028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,030h,070h,070h,070h,070h	; 5bbc  (((((((((((0pppp
	defb 000h,007h,0f8h,01fh,01eh,003h,0bdh,08eh,01fh,0c0h,00dh,054h,02fh,00ah,00ch,081h	; 5bcc  ...........T/...
	defb 016h,02bh,040h,020h,078h,0dfh,0e1h,009h,0ffh,0fch,0cah,0a7h,0ffh,0ffh,01fh,05bh	; 5bdc  .+@ x..........[
	defb 0ech,06fh,0fbh,073h,07dh,0bah,0afh,0e7h,0e6h,0fah,0deh,06fh,077h,0dfh,06dh,0fbh	; 5bec  .o.s}......ow.m.
	defb 0ffh,0deh,0fbh,06fh,03bh,0ebh,017h,0b7h,0ffh,0fbh,07fh,0afh,0fah,0ffh,0ffh,06fh	; 5bfc  ...o;..........o
	defb 09eh,0edh,07fh,08fh,0fbh,0f6h,0bfh,0cfh,0dfh,0ffh,0d7h,0bfh,0fbh,0f2h,0efh,0bfh	; 5c0c  ................
	defb 0edh,0ffh,0d3h,0ffh,0ffh,0f6h,0fbh,05fh,0f7h,07dh,07dh,07fh,0f7h,0b7h,0fah,0bfh	; 5c1c  ......._.}}.....
	defb 0fbh,0deh,0feh,09fh,0f5h,0ffh,0fdh,0bfh,0ebh,0a6h,0feh,0dfh,0fdh,0f9h,05dh,0efh	; 5c2c  ..............].
	defb 0efh,076h,0aeh,0dfh,0fdh,0ffh,0f5h,0efh,0deh,0feh,07dh,0ffh,0fdh,0fch,0bah,0efh	; 5c3c  .v........}.....
	defb 030h,030h,030h,030h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; 5c4c  0000............
	defb 0deh,0f2h,09ah,0f7h,0bbh,0efh,0e7h,073h,0f7h,0b6h,0f7h,0b7h,0beh,0ffh,073h,0bbh	; 5c5c  .......s......s.
	defb 0d7h,074h,06bh,0fdh,0bah,0bah,0adh,0dbh,0f7h,0eeh,0fdh,0dbh,07dh,0d5h,0deh,0edh	; 5c6c  .tk.........}...
	defb 0efh,0fah,0efh,06dh,05fh,0deh,0deh,0f4h,0bbh,0afh,0b7h,06ah,0e7h,07dh,0b5h,096h	; 5c7c  ...m_......j.}..
	defb 0f2h,0ebh,07ah,0ffh,0ddh,057h,057h,06fh,0b6h,02fh,0bfh,0bfh,0dbh,077h,077h,06fh	; 5c8c  ..z..WWo./...wwo
	defb 0b5h,0b7h,0b7h,0efh,0bfh,07fh,0fah,0f7h,0fbh,0afh,06bh,06fh,0ddh,07bh,0d7h,0b6h	; 5c9c  ..........ko.{..
	defb 0f6h,0b5h,05bh,07fh,0edh,0f6h,0beh,0f6h,0deh,0deh,0bbh,077h,076h,0f6h,056h,0e5h	; 5cac  ..[........wv.V.
	defb 0b7h,06dh,057h,073h,0bfh,07eh,0ceh,0eeh,0dbh,0dfh,0fdh,0ddh,0efh,0eeh,0ech,0edh	; 5cbc  .mWs.~..........
	defb 0ddh,059h,0dbh,0bbh,0eeh,0bfh,075h,0ddh,0cdh,03eh,0f7h,0fbh,0efh,08fh,0ebh,0bbh	; 5ccc  .Y....u..>......
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; 5cdc  ................
	defb 0e7h,072h,0dbh,037h,0ebh,0bdh,07fh,0b7h,0f7h,07eh,0fdh,06fh,0feh,0feh,0feh,0efh	; 5cec  .r.7.....~.o....
	defb 0fbh,07dh,0edh,0dfh,0fah,0d5h,0feh,0efh,0fdh,0eeh,0b7h,05fh,0fdh,0f5h,07fh,05fh	; 5cfc  .}........._..._
	defb 0feh,0beh,0fdh,0bfh,0fbh,0ceh,077h,06fh,0f5h,0ffh,0ffh,0bfh,0fbh,0ddh,057h,0dbh	; 5d0c  ......wo......W.
	defb 0f7h,069h,08dh,0ffh,0eeh,09fh,0d5h,05fh,0f5h,07eh,0fah,0adh,0ebh,03eh,0ffh,0dfh	; 5d1c  .i....._.~...>..
	defb 0efh,07dh,0fbh,09fh,0ffh,0bfh,07fh,0afh,0ffh,0bbh,07dh,0afh,0dfh,05bh,0ffh,0efh	; 5d2c  .}........}..[..
	defb 0ffh,0f7h,0ddh,06fh,0beh,0d7h,0ffh,067h,0fdh,0fdh,0bfh,0e3h,07ch,075h,0cbh,073h	; 5d3c  ...o...g....|u.s
	defb 0fdh,06fh,0c1h,073h,0fbh,02fh,0a2h,0f3h,06fh,016h,002h,0e9h,016h,008h,0e1h,070h	; 5d4c  .o.s./..o......p
	defb 02fh,008h,0cch,0e1h,01fh,0c0h,00ch,084h,01eh,003h,0bch,00eh,000h,007h,0f8h,01fh	; 5d5c  /...............
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,030h,070h,070h,070h,070h	; 5d6c  ...........0pppp
	defb 0ffh,0ffh,0ebh,0b2h,0ffh,0ffh,0e5h,0f0h,0ffh,0ffh,0ceh,0e9h,0ffh,0ffh,0dbh,0d2h	; 5d7c  ................
	defb 0ffh,0ffh,0cdh,0e8h,0ffh,0ffh,0e9h,0f4h,0ffh,0ffh,0f7h,0a2h,0ffh,0ffh,0efh,056h	; 5d8c  ...............V
	defb 0ffh,0ffh,0c6h,061h,0ffh,0ffh,0c9h,0d1h,0ffh,0ffh,097h,09ah,0ffh,0ffh,039h,0c9h	; 5d9c  ...a..........9.
	defb 0ffh,0ffh,03ch,088h,0ffh,0ffh,03fh,04ch,0ffh,0ffh,08dh,0b0h,0ffh,0ffh,0dah,060h	; 5dac  ..<...?L.......`
	defb 0ffh,0ffh,0dch,09ch,0ffh,0ffh,0cfh,046h,0ffh,0ffh,0eeh,0e6h,0ffh,0ffh,0f3h,04ch	; 5dbc  .......F.......L
	defb 0ffh,0ffh,0fdh,0e4h,0ffh,0ffh,0f9h,0d1h,0ffh,0ffh,0f7h,0bbh,0ffh,0ffh,0f7h,07fh	; 5dcc  ................
	defb 0ffh,0ffh,0fbh,03ah,0ffh,0ffh,0f9h,0d9h,0ffh,0ffh,0ffh,03eh,0ffh,0ffh,0f6h,076h	; 5ddc  ...:.......>...v
	defb 0ffh,0ffh,0f3h,0aeh,0ffh,0ffh,0e7h,075h,0ffh,0ffh,0eah,0beh,0ffh,0ffh,0f9h,09eh	; 5dec  .......u........
	defb 028h,028h,070h,070h,028h,028h,070h,070h,028h,028h,070h,070h,028h,028h,070h,070h	; 5dfc  ((pp((pp((pp((pp
	defb 04dh,0d7h,0ffh,0ffh,00fh,0a7h,0ffh,0ffh,097h,073h,0ffh,0ffh,04bh,0dbh,0ffh,0ffh	; 5e0c  M........s..K...
	defb 017h,0b3h,0ffh,0ffh,00fh,097h,0ffh,0ffh,045h,0efh,0ffh,0ffh,06ah,0f7h,0ffh,0ffh	; 5e1c  ........E...j...
	defb 086h,063h,0ffh,0ffh,08bh,093h,0ffh,0ffh,059h,0e9h,0ffh,0ffh,093h,09ch,0ffh,0ffh	; 5e2c  .c......Y.......
	defb 011h,03ch,0ffh,0ffh,032h,0fch,0ffh,0ffh,00dh,0b1h,0ffh,0ffh,006h,05bh,0ffh,0ffh	; 5e3c  .<..2........[..
	defb 039h,03bh,0ffh,0ffh,062h,0f3h,0ffh,0ffh,067h,077h,0ffh,0ffh,032h,0cfh,0ffh,0ffh	; 5e4c  9;..b...gw..2...
	defb 027h,0bfh,0ffh,0ffh,08bh,09fh,0ffh,0ffh,0ddh,0efh,0ffh,0ffh,0feh,0efh,0ffh,0ffh	; 5e5c  '...............
	defb 05ch,0dfh,0ffh,0ffh,09bh,09fh,0ffh,0ffh,07ch,0ffh,0ffh,0ffh,06eh,06fh,0ffh,0ffh	; 5e6c  \.......|...no..
	defb 075h,0cfh,0ffh,0ffh,0aeh,0e7h,0ffh,0ffh,07dh,057h,0ffh,0ffh,079h,09fh,0ffh,0ffh	; 5e7c  u.......}W..y...
	defb 070h,070h,028h,028h,070h,070h,028h,028h,070h,070h,028h,028h,070h,070h,028h,028h	; 5e8c  pp((pp((pp((pp((
	defb 0ffh,07fh,00fh,0ffh,0ffh,0ffh,08fh,0ffh,0ffh,07fh,087h,0ffh,0ffh,0ffh,007h,0ffh	; 5e9c  ................
	defb 0ffh,07fh,007h,0ffh,0ffh,0feh,007h,0ffh,0ffh,0fch,027h,0ffh,0ffh,07dh,047h,0ffh	; 5eac  ..........'..}G.
	defb 0ffh,07eh,067h,0ffh,0ffh,0ffh,0c7h,0ffh,0feh,0ffh,0c3h,0ffh,0feh,0ffh,083h,0ffh	; 5ebc  .~g.............
	defb 0feh,0ffh,083h,0ffh,0ffh,0ffh,0a3h,0ffh,0ffh,0feh,0c3h,0ffh,0feh,0ffh,0c3h,0ffh	; 5ecc  ................
	defb 0ffh,0ffh,0a7h,0ffh,0ffh,0ffh,087h,0ffh,0feh,0ffh,017h,0ffh,0feh,0feh,04fh,0ffh	; 5edc  ..............O.
	defb 0ffh,0ffh,0d7h,0ffh,0ffh,07fh,0c7h,0ffh,0ffh,0ffh,0c7h,0ffh,0ffh,07fh,087h,0ffh	; 5eec  ................
	defb 0ffh,0fdh,087h,0ffh,0ffh,07dh,0c7h,0ffh,0ffh,07fh,087h,0ffh,0ffh,0ffh,003h,0ffh	; 5efc  .....}..........
	defb 0ffh,07fh,003h,0ffh,0ffh,0ffh,0c3h,0ffh,0ffh,07fh,0a3h,0ffh,0ffh,0ffh,0d7h,0ffh	; 5f0c  ................
	defb 028h,008h,008h,028h,008h,008h,008h,028h,008h,008h,008h,028h,008h,008h,008h,028h	; 5f1c  (..(...(...(...(
	defb 002h,00eh,00ch,000h,090h,0e5h,040h,018h,0c9h,0cfh,015h,0e0h,0fdh,07bh,0c3h,061h	; 5f2c  ......@......{.a
	defb 0d6h,0dch,0f2h,06fh,0efh,0d7h,068h,0cfh,0ffh,0f7h,078h,0f3h,0ffh,0efh,07eh,0ffh	; 5f3c  ...o..h...x...~.
	defb 0ffh,0feh,0bch,0beh,0bdh,07dh,0d9h,0fbh,0feh,08fh,0d1h,076h,0dfh,0d6h,0d9h,0beh	; 5f4c  .....}.....v....
	defb 0fdh,07eh,0f9h,03ch,0dfh,077h,0e9h,05ch,0edh,0fbh,0ebh,0f9h,0edh,0abh,0f3h,0d9h	; 5f5c  .~.<.w.\........
	defb 069h,0dfh,066h,0ddh,069h,0f9h,035h,0ddh,073h,0fbh,097h,0f9h,0d3h,0bbh,0f7h,0e9h	; 5f6c  i.f.i.5.s.......
	defb 0dfh,0ffh,0e6h,0e3h,0bfh,0bbh,0e7h,0b3h,0bfh,0bfh,0e6h,0b3h,0fdh,0fdh,087h,07fh	; 5f7c  ................
	defb 0fdh,07fh,087h,0ffh,0fdh,0bdh,0cfh,0ffh,0ffh,0bfh,0cfh,0ffh,0ffh,03fh,0efh,0ffh	; 5f8c  .............?..
	defb 0feh,07eh,0efh,0ffh,0ffh,07eh,0cfh,0ffh,0ffh,0feh,0cfh,0ffh,0ffh,0ffh,04fh,0ffh	; 5f9c  .~...~........O.
	defb 070h,070h,070h,070h,008h,008h,030h,008h,008h,008h,008h,008h,008h,008h,008h,028h	; 5fac  pppp..0........(
	defb 0ffh,0ffh,0f8h,08ah,0ffh,0ffh,0eah,034h,0ffh,0cfh,0e7h,061h,0ffh,0afh,0f3h,005h	; 5fbc  .......4...a....
	defb 0ffh,0afh,0f6h,023h,0ffh,0f7h,0ffh,03eh,0ffh,0b7h,0f9h,099h,0ffh,0e3h,0fbh,032h	; 5fcc  ...#...>.......2
	defb 0ffh,067h,0f7h,03fh,0ffh,077h,0f7h,01bh,0ffh,073h,0f9h,091h,0ffh,073h,0fdh,0c6h	; 5fdc  .g.?.w...s...s..
	defb 0efh,0f1h,0ffh,00dh,0f3h,0c3h,0feh,0d6h,0fdh,019h,0ffh,04eh,0f8h,0beh,0ffh,01eh	; 5fec  ...........N....
	defb 0dfh,0ffh,0ffh,0fbh,0cfh,0ceh,0bfh,0d7h,0afh,0d5h,09fh,08eh,0a7h,0bdh,09fh,09ah	; 5ffc  ................
	defb 0b7h,0bdh,00fh,09dh,06eh,0fbh,0afh,02dh,075h,0f7h,085h,036h,0fch,077h,000h,0edh	; 600c  ....n..-u..6.w..
	defb 0fdh,06fh,0c1h,0ddh,0fbh,02fh,0a2h,0ebh,06fh,016h,002h,0d9h,016h,008h,0e5h,0beh	; 601c  .o.../..o.......
	defb 02fh,008h,0ceh,0ceh,01fh,0c0h,00dh,0d9h,01eh,003h,0bch,0c7h,000h,007h,0fah,0ebh	; 602c  /...............
	defb 008h,008h,070h,070h,008h,008h,070h,070h,010h,030h,030h,070h,070h,070h,070h,070h	; 603c  ..pp..pp.00ppppp
	defb 051h,01fh,0ffh,0ffh,02ch,057h,0ffh,0ffh,006h,0e7h,0ffh,0ffh,020h,0cfh,0ffh,0ffh	; 604c  Q...,W...... ...
	defb 044h,06fh,0ffh,0ffh,03ch,0ffh,0cfh,0ffh,019h,09fh,0efh,0ffh,00ch,0dfh,0b7h,0ffh	; 605c  Do..<...........
	defb 07ch,0efh,0b7h,09fh,098h,0efh,0a7h,0cfh,0a9h,09fh,0b7h,06fh,073h,0bfh,0ffh,067h	; 606c  |..........os..g
	defb 0b8h,0dfh,0f7h,067h,073h,067h,018h,0b7h,0eah,0d7h,0c2h,0e4h,07dh,08fh,0f5h,0c3h	; 607c  ...gsg......}...
	defb 0adh,0d7h,0ffh,0ffh,05ch,0cbh,0ceh,0bfh,0b3h,0abh,0d5h,09fh,055h,0a5h,0bdh,09fh	; 608c  ....\.......U...
	defb 09bh,0b6h,0bdh,00fh,05fh,06eh,0fbh,0afh,0afh,075h,0f7h,087h,09eh,0fch,077h,003h	; 609c  ...._n...u....w.
	defb 07ah,0fdh,06fh,0c1h,07dh,0fbh,02fh,0a2h,0afh,06fh,016h,002h,057h,016h,008h,0e1h	; 60ac  z.o.}./..o..W...
	defb 06bh,02fh,008h,0cch,0d6h,01fh,0c0h,00ch,02fh,01eh,003h,0bch,05ch,000h,007h,0f8h	; 60bc  k/....../...\...
	defb 070h,070h,008h,028h,070h,070h,008h,008h,070h,070h,010h,030h,070h,070h,070h,070h	; 60cc  pp.(pp..pp.0pppp
	defb 0abh,0b2h,0f8h,0e3h,0a5h,0f0h,0bch,0c7h,0ceh,0e9h,00ch,0d9h,0dbh,0d2h,0cch,0ceh	; 60dc  ................
	defb 0cdh,0e8h,0e1h,0bch,0e9h,0f4h,002h,0d8h,0f7h,0a2h,0a2h,0ebh,0efh,056h,0c1h,0ddh	; 60ec  .............V..
	defb 0c6h,061h,039h,06dh,0c9h,0d1h,062h,036h,097h,09ah,067h,02dh,039h,0c9h,032h,09dh	; 60fc  .a9m..b6..g-9.2.
	defb 03ch,088h,027h,08ah,03fh,04ch,08bh,082h,08dh,0b0h,0ddh,0d3h,0dah,060h,0feh,0fbh	; 610c  <.'.?L.......`..
	defb 0dch,09ch,05ch,01ch,0cfh,046h,09bh,046h,0eeh,0e6h,07ch,0c6h,0f3h,04ch,06eh,00ch	; 611c  ..\..F.F..|..Ln.
	defb 0fdh,0e4h,075h,0c4h,0f9h,0d1h,0aeh,091h,0f7h,0bbh,07dh,019h,0f7h,07fh,059h,03eh	; 612c  ..u.......}...Y>
	defb 0fbh,03ah,0fbh,030h,0f1h,0d9h,0d9h,098h,0efh,03eh,0afh,03ch,0e6h,076h,0d6h,022h	; 613c  .:.0.....>.<.v."
	defb 0d3h,0aeh,0f3h,004h,087h,075h,0a7h,060h,04ah,0beh,04ah,034h,039h,09eh,0b8h,08ah	; 614c  .....u.`J.J49...
	defb 070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h	; 615c  pppppppppppppppp
	defb 04ch,000h,04dh,0d5h,00fh,01eh,00fh,0a5h,096h,01fh,097h,073h,04bh,02fh,04bh,0dbh	; 616c  L.M........sK/K.
	defb 017h,016h,017h,0b7h,02fh,06fh,03fh,09dh,041h,0dbh,05dh,0ebh,062h,05dh,06eh,0f5h	; 617c  ..../o?.A.].b]n.
	defb 087h,07ch,0f6h,063h,089h,0b5h,0afh,093h,059h,06eh,05dh,0e9h,091h,0d6h,09fh,09ch	; 618c  .|.c....Yn].....
	defb 010h,0bdh,059h,03ch,032h,0dbh,0bah,0fch,00ch,0abh,00dh,0b1h,005h,0dfh,086h,05bh	; 619c  ..Y<2..........[
	defb 039h,02dh,039h,03bh,062h,05eh,062h,0f3h,063h,037h,067h,077h,030h,05eh,0b2h,0cfh	; 61ac  9-9;b^b.c7gw0^..
	defb 023h,02fh,027h,0bbh,089h,0d7h,08bh,057h,094h,0bdh,05dh,09fh,06eh,0deh,0eeh,08bh	; 61bc  #/'....W..].n...
	defb 014h,06dh,05ch,0dfh,01bh,09ah,09bh,0abh,035h,07ch,07ch,0ffh,04ah,06eh,0aeh,06fh	; 61cc  .m\.....5||.Jn.o
	defb 020h,0b5h,075h,0cbh,006h,06eh,0aeh,0e5h,02ch,015h,07dh,055h,051h,0e9h,079h,09ah	; 61dc   .u..n..,.}UQ.y.
	defb 070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h	; 61ec  pppppppppppppppp
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 61fc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 620c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 621c  ................
	defb 0b9h,0c6h,033h,09dh,074h,0d6h,051h,0ach,020h,0cch,035h,0ceh,077h,086h,038h,0d6h	; 622c  ..3.t.Q. .5.w.8.
	defb 0c9h,0bbh,059h,073h,094h,0cdh,0b1h,06bh,0cdh,0bbh,01ch,0e5h,0e9h,097h,073h,072h	; 623c  ..Ys...k......sr
	defb 0bfh,029h,0bah,0b6h,0d7h,0d5h,0cdh,07dh,0dah,0fbh,0aah,0ffh,0fah,0d6h,03fh,07fh	; 624c  .).....}......?.
	defb 0fdh,0efh,0fah,07fh,0ffh,0ffh,0fch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 625c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 626c  ................
	defb 030h,030h,030h,030h,030h,030h,030h,030h,038h,038h,038h,038h,038h,038h,038h,038h	; 627c  0000000088888888
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0feh,03fh,0ffh,0bfh,0ffh	; 628c  ............?...
	defb 0beh,0ffh,03fh,0f7h,0ffh,0f3h,0cdh,0ffh,0d3h,0abh,0dfh,09fh,095h,0e7h,097h,0eeh	; 629c  ..?.............
	defb 0f5h,0cfh,0ffh,0f6h,0e3h,0fch,0e7h,065h,0f7h,06eh,0ebh,0beh,0ffh,0b7h,0f3h,0bfh	; 62ac  .......e.n......
	defb 0ffh,0bfh,07fh,0fdh,0e7h,05fh,0dbh,0dfh,0cfh,0fdh,0b7h,0ebh,0edh,0f8h,0f7h,07bh	; 62bc  ....._.........{
	defb 0e7h,0beh,0feh,0bdh,0f7h,0ffh,09eh,079h,0bfh,0ffh,0dfh,0ffh,0ffh,0afh,0ffh,077h	; 62cc  .......y.......w
	defb 0ffh,0dfh,0fbh,0feh,0efh,0ffh,0ffh,0fdh,0efh,0fdh,0fdh,0ffh,0ffh,07fh,0fah,0f7h	; 62dc  ................
	defb 0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 62ec  ................
	defb 0ffh,0ffh,0f7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 62fc  ................
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,038h,038h,010h,010h	; 630c  00000000000088..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 631c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 632c  ................
	defb 0ffh,0ffh,0ffh,0dfh,0efh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh	; 633c  ................
	defb 0ffh,0fbh,07fh,0ffh,0ffh,0f5h,0fdh,0f7h,0ffh,0bfh,0bfh,0fbh,0deh,0fbh,0dfh,077h	; 634c  ...............w
	defb 0ffh,05fh,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0f7h,0fdh,0ffh,0beh,0bfh,0ffh,0ffh,07fh	; 635c  ._..............
	defb 0ffh,0efh,0efh,0bfh,0ffh,0ffh,0f6h,0ffh,0ffh,0bfh,0ffh,0fdh,0fbh,0fdh,0ffh,0f7h	; 636c  ................
	defb 0ffh,0ffh,0efh,0ffh,0ffh,0feh,0ffh,0fdh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0fbh,0efh	; 637c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0dfh,0ffh	; 638c  ................
	defb 038h,038h,038h,038h,030h,030h,030h,030h,030h,030h,030h,030h,038h,030h,030h,030h	; 639c  8888000000008000
	defb 0ffh,08ch,0f7h,0fdh,0bfh,05dh,0fdh,0ffh,0fbh,0bdh,0edh,0dbh,07fh,0d4h,0bfh,05ah	; 63ac  .....].........Z
	defb 0afh,0dbh,0f7h,075h,0ffh,07ch,0bbh,0dbh,0d5h,07bh,0e9h,0b4h,06fh,06eh,06fh,0edh	; 63bc  ...u.|...{..ono.
	defb 0d6h,0fbh,0bah,0f6h,0efh,05eh,0d7h,06fh,04ah,0f5h,06ah,0f9h,075h,0dah,047h,0dch	; 63cc  .....^.oJ.j.u.G.
	defb 0afh,07fh,014h,0afh,0f5h,02ah,02ah,0b5h,02ah,050h,085h,0eeh,050h,04ah,0d3h,052h	; 63dc  .....**.*P..PJ.R
	defb 082h,094h,011h,022h,074h,029h,025h,014h,042h,088h,082h,028h,022h,024h,030h,00ch	; 63ec  ..."t)%.B..("$0.
	defb 000h,020h,010h,008h,001h,010h,082h,040h,010h,022h,000h,000h,000h,000h,000h,004h	; 63fc  . .....@."......
	defb 044h,029h,002h,000h,042h,011h,000h,000h,00dh,040h,024h,081h,07bh,087h,00ah,0f1h	; 640c  D)..B....@$.{...
	defb 0fah,092h,095h,08dh,07dh,0cbh,01fh,0d7h,04fh,016h,0b6h,0ffh,0b5h,0edh,0fdh,07eh	; 641c  ....}...O......~
	defb 04dh,07dh,04dh,04dh,04dh,04dh,04dh,04dh,00dh,00dh,00dh,00dh,008h,008h,008h,008h	; 642c  M}MMMMMM........
	defb 080h,080h,002h,010h,054h,024h,0b4h,0a5h,03bh,056h,0fah,0d7h,0afh,0eah,0bfh,0f7h	; 643c  ....T$..;V......
	defb 07fh,07fh,0fdh,0cfh,0dbh,0d7h,0dbh,0fah,075h,0ffh,03fh,06fh,0bfh,0bfh,0edh,0bbh	; 644c  ........u.?o....
	defb 0ffh,0ebh,0dfh,0feh,05bh,099h,0ffh,05dh,0f6h,0d7h,0bbh,0a8h,05fh,06ah,0b5h,0dch	; 645c  ....[..]...._j..
	defb 0eah,07fh,0feh,0bah,06fh,0d7h,0ffh,01dh,037h,06fh,0feh,038h,03bh,0d6h,05fh,014h	; 646c  ....o...7o.8;._.
	defb 02eh,08bh,01eh,038h,0adh,006h,09eh,08ch,006h,022h,00fh,08ch,02eh,008h,0afh,019h	; 647c  ...8....."......
	defb 005h,002h,006h,088h,00fh,029h,096h,000h,056h,012h,01dh,00ah,01eh,040h,00ah,042h	; 648c  .....)..V....@.B
	defb 004h,010h,085h,040h,00ch,014h,00bh,004h,045h,030h,084h,040h,00eh,034h,085h,044h	; 649c  ...@....E0.@.4.D
	defb 046h,024h,0c2h,000h,067h,020h,0c8h,050h,02dh,000h,044h,090h,02ch,008h,082h,041h	; 64ac  F$..g .P-.D.,..A
	defb 06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh	; 64bc  oooooooooooooooo
	defb 0a0h,000h,008h,080h,004h,010h,000h,000h,010h,0e0h,003h,00ch,049h,0c9h,08eh,082h	; 64cc  ............I...
	defb 010h,003h,0cdh,020h,081h,00fh,040h,054h,048h,004h,044h,029h,098h,041h,001h,082h	; 64dc  ... ..@TH.D).A..
	defb 002h,014h,012h,0c3h,0abh,04ah,0c1h,010h,071h,010h,0a8h,075h,0a8h,00ah,014h,0fah	; 64ec  .....J..q..u....
	defb 055h,054h,041h,095h,0aah,022h,0a8h,00ah,055h,055h,055h,055h,0aah,0aah,0aeh,0aeh	; 64fc  UTA.."..UUUU....
	defb 0f4h,0d6h,057h,0cah,06fh,0aah,0bch,0fch,0dah,0ddh,05bh,0d6h,0f5h,076h,0bah,0beh	; 650c  ..W.o.....[..v..
	defb 0dbh,0abh,0afh,0ech,0aeh,0fdh,0fbh,0d5h,0f7h,0efh,06fh,06bh,0feh,0f7h,0f7h,0dfh	; 651c  ..........ok....
	defb 0bfh,06dh,0ffh,06dh,076h,0fbh,0b7h,0feh,0bfh,0ffh,0feh,0fdh,0fbh,0bfh,0f7h,0efh	; 652c  .m.mv...........
	defb 0ffh,0ffh,07fh,0bbh,0bfh,0fdh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 653c  ................
	defb 070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,068h,068h,068h,068h	; 654c  pppppppppppphhhh
	defb 0ffh,0dfh,0bfh,0ffh,0ffh,0ffh,05fh,0ffh,0ffh,0dfh,0dfh,0ffh,0ffh,0dfh,01fh,0ffh	; 655c  ......_.........
	defb 0ffh,0feh,09fh,0ffh,0ffh,0dch,01fh,0ffh,0ffh,0fdh,08fh,0ffh,0ffh,0bfh,0cfh,0ffh	; 656c  ................
	defb 0ffh,0ffh,01fh,0ffh,0ffh,0bfh,01fh,0ffh,0ffh,0beh,01fh,0ffh,0ffh,0bfh,01fh,0ffh	; 657c  ................
	defb 0ffh,0deh,01fh,0ffh,0ffh,0feh,09fh,0ffh,0ffh,0bfh,01fh,0ffh,0ffh,0ffh,05fh,0ffh	; 658c  .............._.
	defb 0ffh,0fdh,01fh,0ffh,0ffh,0d9h,09fh,0ffh,0ffh,0dfh,01fh,0ffh,0ffh,0deh,01fh,0ffh	; 659c  ................
	defb 0ffh,0fbh,05fh,0ffh,0ffh,0dfh,09fh,0ffh,0ffh,0feh,09fh,0ffh,0ffh,0ech,00fh,0ffh	; 65ac  .._.............
	defb 0ffh,0eeh,08fh,0ffh,0ffh,0eeh,00fh,0ffh,0ffh,0fch,00fh,0ffh,0ffh,0feh,09fh,0ffh	; 65bc  ................
	defb 0ffh,0efh,09fh,0ffh,0ffh,0edh,0bfh,0ffh,0ffh,0ffh,05fh,0ffh,0ffh,0efh,09fh,0ffh	; 65cc  .........._.....
	defb 028h,008h,008h,028h,028h,008h,008h,028h,028h,008h,008h,028h,028h,008h,008h,028h	; 65dc  (..((..((..((..(
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh	; 65ec  ................
	defb 0ffh,0ffh,0bfh,0ffh,0ffh,0f6h,0bfh,0ffh,0ffh,0f7h,0ffh,0ffh,0ffh,0ffh,09fh,0ffh	; 65fc  ................
	defb 0ffh,0efh,0dfh,0ffh,0ffh,0efh,05fh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0efh,0dfh,0ffh	; 660c  ......_.........
	defb 0ffh,0ffh,07fh,0ffh,0ffh,0bfh,0dfh,0ffh,0ffh,0ffh,09fh,0fah,0feh,0ffh,0bfh,0f5h	; 661c  ................
	defb 0ffh,0ffh,0efh,09fh,0ffh,0feh,097h,04fh,0ffh,0ffh,0fbh,04bh,0ffh,0ffh,0ffh,0ebh	; 662c  .......O...K....
	defb 08dh,0fah,05eh,0f7h,0a3h,04eh,082h,0e7h,0dfh,0ffh,0aeh,0ffh,0f6h,0f3h,0d9h,0ffh	; 663c  ..^..N..........
	defb 0ffh,0ebh,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0d9h,0ffh,03fh,0f7h,0bch,0ffh,0f1h	; 664c  ...........?....
	defb 090h,079h,032h,0c8h,03ch,0f4h,060h,09dh,03ah,070h,025h,004h,015h,008h,080h,000h	; 665c  .y2.<.`.:p%.....
	defb 038h,008h,008h,038h,008h,008h,008h,008h,008h,008h,008h,008h,070h,070h,070h,070h	; 666c  8..8........pppp
	defb 0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0dbh,0ffh,0ffh,0bfh,0f1h,0ffh,0ffh,0ffh,0e1h,0ffh	; 667c  ................
	defb 0ffh,07fh,0d1h,0ffh,0ffh,07fh,0e1h,0ffh,0f7h,0ffh,0f1h,0ffh,0dah,0ffh,0d0h,0ffh	; 668c  ................
	defb 0f8h,0ffh,0f0h,0ffh,0dch,0ffh,0d8h,0ffh,0fch,0ffh,098h,0ffh,0beh,0ffh,09ch,0ffh	; 669c  ................
	defb 0bdh,0ffh,0bch,07fh,0fdh,0ffh,0f4h,07fh,07fh,0ffh,0f8h,07fh,0fdh,0ffh,0d8h,03fh	; 66ac  ...............?
	defb 0fdh,0ffh,0e0h,03fh,0dfh,0ffh,0a0h,03fh,01bh,0ffh,060h,01dh,0dbh,0feh,0b1h,013h	; 66bc  ...?...?..`.....
	defb 0dbh,0ffh,0e2h,008h,0f7h,0ffh,0cdh,00bh,0e7h,0ffh,09ah,0afh,0ffh,0feh,03dh,0d7h	; 66cc  ..............=.
	defb 0ffh,0c3h,0ffh,0ffh,0ffh,0b1h,0ffh,0ffh,07eh,074h,07fh,0feh,01dh,0fah,03fh,0fah	; 66dc  ........~t....?.
	defb 047h,0ffh,007h,090h,09ah,0feh,028h,0f8h,035h,040h,01ah,061h,098h,0e9h,0a4h,09fh	; 66ec  G.....(.5@.a....
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,070h,070h,070h,070h	; 66fc  ............pppp
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 670c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0feh,03fh,0feh,0ffh,0ffh,09fh,0feh	; 671c  ..........?.....
	defb 0ffh,0fdh,0dfh,0feh,0ffh,0ffh,09fh,0fdh,0ffh,0fdh,0dfh,0fch,0ffh,0ffh,0cch,0feh	; 672c  ................
	defb 0ffh,0fbh,0aah,0f8h,0ffh,0fbh,0eeh,0d8h,0ffh,0f7h,0cfh,0d4h,0ffh,0ffh,0f7h,0b6h	; 673c  ................
	defb 0f9h,0ffh,0ffh,096h,0f5h,0ffh,0ffh,04ah,0feh,0feh,09fh,06eh,0ffh,0ffh,0cfh,06ch	; 674c  .......J...n...l
	defb 0e2h,0fdh,086h,0ech,0b5h,0fbh,0c2h,0fch,0fbh,0fbh,00dh,0ffh,0ffh,0ffh,019h,0feh	; 675c  ................
	defb 0ffh,0feh,093h,0beh,0ffh,0f7h,017h,0ffh,01fh,0cfh,027h,0feh,0cdh,03fh,0cfh,0fdh	; 676c  ..........'..?..
	defb 080h,0bfh,05fh,0ffh,00fh,016h,0bfh,0ffh,01ch,0c9h,015h,0fah,000h,000h,002h,068h	; 677c  .._............h
	defb 028h,008h,008h,010h,078h,008h,008h,010h,008h,010h,030h,010h,070h,070h,070h,070h	; 678c  (...x.....0.pppp
	defb 01fh,0ffh,090h,01ch,02fh,0fdh,041h,099h,03fh,0ffh,0a3h,001h,01fh,0feh,0c1h,083h	; 679c  ..../.A.?.......
	defb 05fh,0ffh,0c7h,0c7h,03fh,0ffh,0a7h,0c3h,03fh,0ffh,0c2h,0e3h,0ffh,0feh,001h,0f0h	; 67ac  _...?...?.......
	defb 0bfh,0f9h,040h,0f2h,0bfh,0fch,000h,0f7h,0bfh,0fch,088h,047h,07fh,0fch,040h,007h	; 67bc  ..@........G..@.
	defb 0ffh,0f0h,0a4h,083h,0ffh,0f3h,0c0h,053h,07fh,0f9h,084h,087h,03fh,0fdh,08ah,043h	; 67cc  .......S....?..C
	defb 01fh,0fch,010h,005h,05fh,0fah,00ah,003h,0f7h,0feh,014h,061h,0f7h,0f0h,0a8h,0e0h	; 67dc  ...._......a....
	defb 0ffh,0f0h,014h,0c0h,0ffh,0c0h,000h,087h,0ffh,0a3h,020h,00eh,0ffh,087h,0e0h,00ch	; 67ec  .......... .....
	defb 0ffh,0d7h,0c0h,01ch,0ffh,0f3h,000h,07ch,0ffh,0f8h,000h,070h,0ffh,0f8h,000h,0e8h	; 67fc  .......|...p....
	defb 0ffh,0fch,0c0h,0e1h,0ffh,0ffh,0c9h,0f0h,0ffh,0ffh,01dh,0f8h,0ffh,0bch,007h,0fbh	; 680c  ................
	defb 010h,030h,030h,030h,010h,030h,030h,030h,010h,030h,030h,030h,070h,070h,070h,070h	; 681c  .000.000.000pppp
	defb 0ffh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,03fh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh	; 682c  ........?.......
	defb 0bfh,0ffh,0ffh,0ffh,0dfh,0ffh,09fh,0ffh,0dfh,0ffh,04fh,0ffh,02fh,0ffh,04fh,0ffh	; 683c  ..........O./.O.
	defb 00fh,0ffh,0cfh,0ffh,00fh,0feh,0efh,0ffh,08fh,0feh,0e7h,0ffh,00fh,0ffh,0e7h,0ffh	; 684c  ................
	defb 047h,0fdh,0c7h,0ffh,083h,0ffh,0c7h,0ffh,0c3h,0dbh,0efh,0ffh,085h,03dh,0f7h,0ffh	; 685c  G............=..
	defb 0e3h,0f3h,0feh,0ffh,0e7h,0f5h,0fdh,0bfh,063h,0e3h,0fdh,09fh,0d1h,08fh,0ffh,0cfh	; 686c  ........c.......
	defb 061h,07fh,0fbh,08fh,000h,09fh,0fbh,0e7h,002h,01fh,0fbh,0c7h,084h,08fh,0f7h,0e7h	; 687c  a...............
	defb 082h,07fh,0ffh,0e7h,040h,06fh,0efh,0d3h,040h,00bh,0ffh,083h,0e1h,001h,03fh,081h	; 688c  ....@o..@.....?.
	defb 030h,000h,07eh,080h,010h,012h,070h,000h,000h,008h,020h,028h,000h,038h,000h,011h	; 689c  0.~...p... (.8..
	defb 030h,008h,008h,030h,030h,008h,008h,030h,030h,008h,010h,030h,070h,070h,070h,070h	; 68ac  0..00..00..0pppp
	defb 006h,000h,000h,000h,001h,0e0h,006h,000h,0f8h,048h,0c0h,000h,0feh,000h,000h,018h	; 68bc  .........H......
	defb 0ffh,080h,000h,000h,0ffh,0f0h,063h,006h,0ffh,0fch,000h,000h,0ffh,0ffh,000h,000h	; 68cc  ......c.........
	defb 084h,051h,000h,00ch,099h,0a8h,000h,000h,0eah,0e5h,004h,040h,0deh,05ah,080h,008h	; 68dc  .Q.........@.Z..
	defb 08dh,0afh,052h,000h,03eh,096h,089h,002h,055h,05ah,0d5h,055h,0eah,0e7h,02bh,0abh	; 68ec  ..R.>...UZ.U..+.
	defb 0b5h,075h,0b7h,04ah,09fh,0aeh,0ceh,0fch,05dh,05dh,07bh,0d6h,076h,0f6h,0dah,0beh	; 68fc  .u.J....]]{.v...
	defb 0dfh,0efh,0ffh,0fch,0aeh,0fdh,0fbh,0d5h,0f7h,0efh,06fh,05bh,0ffh,0ffh,0f6h,0ffh	; 690c  ..........o[....
	defb 03fh,0f5h,03fh,06dh,07ah,0efh,0f6h,0dah,0ffh,0f7h,0ebh,0edh,0efh,0bdh,07fh,0bfh	; 691c  ?.?mz...........
	defb 07fh,0fbh,0ffh,0efh,0ffh,0ffh,0fbh,0feh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 692c  ................
	defb 06eh,06eh,068h,068h,070h,070h,070h,070h,070h,070h,070h,070h,068h,068h,068h,068h	; 693c  nnhhpppppppphhhh
	defb 000h,000h,000h,000h,001h,080h,060h,0c3h,000h,000h,000h,01fh,01ch,040h,000h,06fh	; 694c  ......`......@.o
	defb 078h,000h,00fh,07fh,000h,003h,03fh,0ffh,000h,01fh,0ffh,0ffh,010h,0ffh,0ffh,0ffh	; 695c  x.....?.........
	defb 010h,001h,010h,012h,000h,00ah,062h,041h,000h,021h,010h,0a8h,022h,00ah,08ah,014h	; 696c  ......bA.!.."...
	defb 080h,045h,054h,041h,00ch,0aah,022h,0aah,05ah,0aah,0aah,0b5h,0a5h,055h,0d5h,0cah	; 697c  .ETA..".Z....U..
	defb 0f4h,0d6h,057h,04ah,06fh,0aah,0bch,0fch,0dah,0ddh,05bh,0d6h,0f5h,076h,0bah,0beh	; 698c  ..WJo.....[..v..
	defb 0dbh,0abh,0afh,0fch,0aeh,0fdh,0fbh,0d5h,0f7h,0efh,06fh,05bh,0feh,0f7h,0f7h,0ffh	; 699c  ..........o[....
	defb 0bfh,06dh,0ffh,06dh,076h,0fbh,0b7h,0dah,0bfh,0ffh,0feh,0edh,0fbh,0bfh,0f7h,0bfh	; 69ac  .m.mv...........
	defb 0ffh,0ffh,07fh,0efh,0bfh,0fdh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 69bc  ................
	defb 068h,06eh,06eh,06eh,070h,070h,070h,070h,070h,070h,070h,070h,068h,068h,068h,068h	; 69cc  hnnnpppppppphhhh
	defb 076h,0bah,084h,0a0h,0a9h,0adh,021h,009h,0feh,0dah,094h,042h,0bdh,035h,0a8h,01ah	; 69dc  v.....!....B.5..
	defb 0eeh,0efh,055h,040h,0fdh,0bah,0eah,009h,0ffh,0f7h,056h,0a2h,0ffh,0beh,0edh,0d1h	; 69ec  ..U@......V.....
	defb 0ffh,0fbh,0dah,0aah,0ffh,0fbh,075h,0f4h,0ffh,0f5h,0bah,0cah,0ffh,0fdh,06dh,06ch	; 69fc  ......u.......ml
	defb 0ffh,0ffh,0dah,0d2h,0ffh,0fbh,07dh,0adh,0ffh,0ffh,0dbh,0d7h,0ffh,0ffh,0feh,0abh	; 6a0c  ......}.........
	defb 0ffh,0ffh,06bh,0d6h,0ffh,0ffh,0f7h,079h,0ffh,0ffh,0bfh,0eah,0ffh,0ffh,0edh,0b5h	; 6a1c  ..k....y........
	defb 0ffh,0ffh,0ffh,05ah,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0f7h	; 6a2c  ...Z............
	defb 0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0f7h,0ffh,0ffh,0ffh,0fbh,0ffh,0ffh,0ffh,0ddh	; 6a3c  ................
	defb 0ffh,0ffh,0ffh,0fbh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0ffh	; 6a4c  ................
	defb 068h,070h,070h,070h,068h,068h,070h,070h,010h,068h,068h,070h,010h,010h,068h,068h	; 6a5c  hppphhpp.hhp..hh
	defb 000h,000h,000h,060h,003h,000h,000h,000h,000h,001h,086h,000h,0c0h,060h,003h,0e0h	; 6a6c  ...`.........`..
	defb 000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,0c6h,018h,007h,000h,000h,003h	; 6a7c  ................
	defb 04ch,020h,042h,084h,000h,001h,000h,020h,000h,080h,018h,001h,008h,004h,080h,010h	; 6a8c  L B.... ........
	defb 082h,012h,009h,009h,015h,006h,050h,050h,0aah,0aah,0aah,0abh,055h,055h,05dh,05ch	; 6a9c  ......PP....UU]\
	defb 0f4h,0d6h,057h,057h,06fh,0aah,0bch,0bch,0dah,0ddh,05bh,05bh,0f5h,076h,0bah,0bah	; 6aac  ..WWo.....[[.v..
	defb 0dbh,0abh,0afh,0afh,0aeh,0fdh,0fbh,0fbh,0f7h,0efh,06fh,06fh,0feh,0f7h,0f7h,0f7h	; 6abc  ..........oo....
	defb 0bfh,06dh,0ffh,0ffh,076h,0fbh,0b7h,0b7h,0bfh,0ffh,0feh,0feh,0fbh,0bfh,0f7h,0f7h	; 6acc  .m..v...........
	defb 0ffh,0ffh,07fh,07fh,0bfh,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6adc  ................
	defb 068h,068h,068h,068h,070h,070h,070h,070h,070h,070h,070h,070h,068h,068h,068h,068h	; 6aec  hhhhpppppppphhhh
	defb 004h,000h,048h,040h,099h,004h,087h,000h,010h,091h,09eh,00ah,005h,0c0h,030h,021h	; 6afc  ..H@..........0!
	defb 001h,040h,024h,006h,048h,091h,042h,0abh,001h,0a4h,009h,010h,040h,00ah,052h,0a9h	; 6b0c  .@$.H.B.....@.R.
	defb 096h,005h,00ch,092h,008h,05ch,045h,02ah,011h,0abh,02ah,09ch,080h,070h,0bdh,0d1h	; 6b1c  .....\E*..*..p..
	defb 005h,04ah,069h,0a8h,02bh,0a5h,0d4h,032h,005h,0d1h,0ebh,05dh,052h,07ch,0e1h,0a9h	; 6b2c  .Ji.+..2...]R|..
	defb 006h,0d6h,057h,057h,05bh,0aah,0bch,0bch,0b5h,0ddh,05bh,05bh,07eh,076h,0bah,0bah	; 6b3c  ..WW[.....[[~v..
	defb 0d5h,0abh,0afh,0afh,0aeh,0fdh,0fbh,0fbh,0f7h,0efh,06fh,06fh,0edh,0f7h,0f7h,0f7h	; 6b4c  ..........oo....
	defb 0bfh,06dh,0ffh,0ffh,0fah,0fbh,0b7h,0b7h,0ffh,0ffh,0feh,0feh,0efh,0bfh,0f7h,0f7h	; 6b5c  .m..............
	defb 0ffh,0ffh,07fh,07fh,0ffh,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6b6c  ................
	defb 070h,070h,070h,030h,070h,070h,030h,030h,070h,070h,070h,070h,068h,068h,068h,068h	; 6b7c  ppp0pp00pppphhhh
	defb 08fh,0ffh,0feh,001h,08fh,0ffh,0fch,001h,0cfh,0ffh,0fdh,009h,0cfh,0ffh,0feh,00dh	; 6b8c  ................
	defb 0cbh,0ffh,0ffh,015h,0c7h,0ffh,0feh,008h,0c6h,0ffh,0ffh,000h,0c6h,0ffh,0ffh,081h	; 6b9c  ................
	defb 0c3h,0ffh,0feh,020h,0c7h,0ffh,0fdh,070h,087h,0ffh,0fch,0e0h,0e7h,0ffh,0f8h,0f2h	; 6bac  ... ...p........
	defb 087h,0ffh,0f8h,061h,04bh,0ffh,0dch,0d1h,093h,0ffh,0f9h,0a1h,019h,0ffh,0e8h,043h	; 6bbc  ...aK..........C
	defb 033h,0ffh,0c4h,00bh,029h,0ffh,0a0h,007h,078h,0ffh,0c0h,001h,059h,0feh,081h,021h	; 6bcc  3...)...x...Y..!
	defb 09ch,0ffh,049h,0c9h,09dh,0ffh,0c9h,061h,08fh,0ffh,070h,0f1h,09bh,0ffh,0e8h,033h	; 6bdc  ..I....a..p....3
	defb 09bh,0ffh,0f8h,02bh,08fh,0ffh,0fch,053h,08fh,0ffh,0fch,0a3h,097h,0ffh,0fch,009h	; 6bec  ...+...S........
	defb 08fh,0ffh,0fah,091h,00fh,0ffh,0fdh,002h,00fh,0ffh,0d2h,002h,015h,0ffh,078h,028h	; 6bfc  ..............x(
	defb 010h,030h,030h,030h,010h,030h,030h,030h,010h,030h,030h,030h,010h,030h,030h,030h	; 6c0c  .000.000.000.000
	defb 0ffh,0ffh,0ffh,0cfh,0ffh,0ffh,0ffh,0f7h,0ffh,08fh,0ffh,0bfh,0ffh,087h,0ffh,0f7h	; 6c1c  ................
	defb 0ffh,027h,0ffh,0f7h,0feh,0c7h,0ffh,073h,0feh,0e7h,0ffh,0f3h,0ffh,0e7h,03fh,07bh	; 6c2c  .'.....s......?{
	defb 0fdh,0f3h,09fh,0fbh,0fdh,0d2h,09fh,0ffh,0dfh,0b6h,0cfh,07bh,0ebh,0e2h,0cfh,0ffh	; 6c3c  ...........{....
	defb 0bbh,0e3h,0cch,07bh,0bfh,0c9h,0eah,0fdh,0f7h,0fah,0efh,0ffh,07fh,0fdh,0ffh,0ffh	; 6c4c  ...{............
	defb 077h,0ffh,0ffh,0ffh,0f6h,0feh,01fh,0ffh,0c7h,0f3h,087h,0ffh,0ffh,0efh,003h,0ffh	; 6c5c  w...............
	defb 08dh,09eh,000h,07fh,0a3h,0adh,001h,03fh,0dfh,0deh,052h,0bfh,0f6h,074h,091h,01fh	; 6c6c  .......?..R..t..
	defb 0ffh,07eh,022h,00fh,0fbh,0fdh,000h,00fh,0e1h,0beh,000h,007h,0e9h,0e6h,0b4h,025h	; 6c7c  .~"............%
	defb 0bch,0f9h,012h,008h,036h,0cch,000h,07dh,02bh,041h,001h,084h,010h,001h,0eeh,020h	; 6c8c  ....6..}+A..... 
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,038h,038h,038h,070h,070h,078h,070h	; 6c9c  .........888ppxp
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6cac  ................
	defb 0ffh,0ffh,0f3h,0ffh,0ffh,0ffh,0f3h,0ffh,0ffh,0ffh,0e9h,0ffh,0ffh,0ffh,0fch,0ffh	; 6cbc  ................
	defb 0ffh,0ffh,0dch,0ffh,0ffh,0ffh,0fch,0ffh,0ffh,0ffh,0dch,0ffh,0ffh,0ffh,0feh,07fh	; 6ccc  ................
	defb 0cfh,0ffh,00eh,07fh,0a7h,0f3h,0efh,073h,0f7h,0efh,0c7h,06fh,0f7h,07fh,083h,03ch	; 6cdc  .......s...o...<
	defb 0feh,07fh,0c3h,0bfh,0ffh,03fh,043h,0dfh,0fbh,0bfh,0c3h,0ffh,0fbh,01fh,09eh,079h	; 6cec  .....?C........y
	defb 0ffh,09fh,055h,0afh,0f7h,01fh,0fah,0f9h,07fh,06fh,08fh,0efh,0efh,0ffh,0ffh,0ffh	; 6cfc  ..U......o......
	defb 0ffh,0dbh,0ffh,0ffh,0feh,0a1h,079h,07eh,0e7h,0bah,09eh,0d4h,099h,05dh,07dh,0f1h	; 6d0c  ......y~.....]}.
	defb 04ah,0b3h,055h,055h,093h,022h,0eah,026h,0aah,01fh,0b1h,04bh,00eh,0cch,07bh,097h	; 6d1c  J.UU.".&...K..{.
	defb 008h,038h,008h,008h,008h,008h,008h,008h,010h,010h,008h,008h,060h,060h,060h,060h	; 6d2c  .8..........````
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6d3c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6d4c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0f7h	; 6d5c  ................
	defb 0ffh,0fch,0ffh,0ebh,0ffh,0feh,0bfh,0fbh,0ffh,0fdh,09fh,0ebh,0ffh,0fbh,01fh,0e9h	; 6d6c  ................
	defb 0bfh,0fdh,01fh,0ddh,093h,0ffh,05fh,0ddh,0c6h,0fah,0efh,0f1h,0fdh,0f9h,0bfh,080h	; 6d7c  ......_.........
	defb 0afh,0f5h,0e7h,0d1h,0ffh,0f6h,08fh,0ebh,0f5h,0eah,083h,0beh,0ffh,0f5h,0a3h,0f7h	; 6d8c  ................
	defb 0ffh,0d1h,093h,0ffh,0f8h,0cdh,039h,0ffh,034h,096h,058h,078h,095h,0aah,020h,060h	; 6d9c  ......9.4.Xx.. `
	defb 06bh,045h,012h,0c2h,0f5h,07eh,080h,011h,05ah,0b3h,040h,0a0h,08bh,064h,061h,040h	; 6dac  kE...~..Z.@..da@
	defb 038h,038h,038h,038h,008h,020h,030h,008h,008h,020h,030h,008h,060h,060h,070h,070h	; 6dbc  8888. 0.. 0.``pp
	defb 0ffh,0edh,083h,0ffh,0ffh,0eeh,0a3h,0ffh,0ffh,0ffh,063h,0ffh,0ffh,0deh,0c9h,0ffh	; 6dcc  ..........c.....
	defb 0ffh,0ffh,029h,0ffh,0ffh,0bch,00dh,0ffh,0ffh,0fdh,041h,0ffh,0ffh,07bh,098h,0ffh	; 6ddc  ..).......A..{..
	defb 0fdh,0fdh,030h,0ffh,0f8h,0f9h,016h,07fh,0fah,0f9h,010h,0ffh,0feh,0f8h,000h,07fh	; 6dec  ..0.............
	defb 0f7h,0f0h,086h,07fh,0f7h,0f4h,049h,03fh,0f7h,0f8h,06bh,03fh,0f7h,0fah,04eh,03fh	; 6dfc  ......I?..k?..N?
	defb 0efh,0fch,042h,05bh,0efh,0fah,000h,09bh,0efh,0f7h,011h,059h,0ffh,0fdh,0a8h,0adh	; 6e0c  ..B[.......Y....
	defb 0a7h,0ffh,0dch,027h,0cfh,0fch,00eh,013h,0cfh,0f8h,042h,01dh,06fh,0fdh,020h,08dh	; 6e1c  ...'......B.o. .
	defb 0cfh,0f6h,00eh,01eh,03fh,0fdh,000h,003h,06fh,0fah,082h,0cfh,05fh,0fch,029h,0c7h	; 6e2c  ....?...o..._.).
	defb 0bfh,0fbh,007h,04dh,0ffh,07fh,0c5h,089h,07fh,0ffh,02bh,030h,038h,064h,054h,00ch	; 6e3c  ...M......+08dT.
	defb 038h,010h,030h,038h,010h,030h,030h,030h,010h,030h,030h,030h,050h,070h,070h,070h	; 6e4c  8.08.000.000Pppp

; ----------------------------------------------------------------------
; DATOS resto_6E5C: -
;   0x6e5c..0x6e72  (22 bytes)
DATA_resto_6E5C:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6e5c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6e6c

; ----------------------------------------------------------------------
; DATOS plano: 27 filas de 22 salas; FF, roca
;   0x6e72..0x70c4  (594 bytes)
DATA_plano:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,0ffh	; 6e72  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6e82  ................
	defb 001h,002h,003h,004h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6e92  ................
	defb 0ffh,0ffh,0ffh,009h,008h,007h,005h,0ffh,0ffh,006h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6ea2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,00dh,00ch,00bh,00ah,0ffh,0ffh,00eh,0ffh,0ffh,010h	; 6eb2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,011h,0ffh,0ffh,012h	; 6ec2  ................
	defb 0ffh,013h,00fh,014h,015h,016h,017h,018h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6ed2  ................
	defb 022h,021h,020h,0ffh,01fh,01eh,01dh,0ffh,01ch,0ffh,0ffh,0ffh,0ffh,019h,01ah,01bh	; 6ee2  "! .............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,023h,0ffh,024h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6ef2  ......#.$.......
	defb 0ffh,025h,026h,027h,0ffh,028h,029h,02ah,0ffh,0ffh,0ffh,02fh,02eh,02dh,02bh,02ch	; 6f02  .%&'.()*.../.-+,
	defb 030h,031h,035h,034h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,033h,0ffh,032h,0ffh,0ffh	; 6f12  0154.......3.2..
	defb 0ffh,0ffh,036h,0ffh,0ffh,0ffh,0ffh,037h,0ffh,038h,039h,03ah,03bh,03ch,03dh,03eh	; 6f22  ..6....7.89:;<=>
	defb 03fh,040h,041h,042h,043h,0ffh,0ffh,0ffh,057h,056h,055h,054h,053h,04fh,0ffh,0ffh	; 6f32  ?@ABC...WVUTSO..
	defb 0ffh,0ffh,04bh,0ffh,047h,046h,045h,0ffh,0ffh,044h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6f42  ..K.GFE..D......
	defb 058h,0ffh,0ffh,050h,05ah,05bh,05ch,05dh,04ah,0ffh,048h,0ffh,049h,0ffh,0ffh,0ffh	; 6f52  X..PZ[\]J.H.I...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,063h,0ffh,059h,051h,0ffh,05eh,0ffh,0ffh,04ch,04dh	; 6f62  ......c.YQ.^..LM
	defb 04eh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,052h	; 6f72  N..............R
	defb 0ffh,05fh,062h,0ffh,0ffh,0c4h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,06dh,0ffh	; 6f82  ._b...........m.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,060h,0ffh,0c7h,0c6h,0c5h,0eah,0ebh,0ffh,0d2h	; 6f92  .......`........
	defb 0d3h,0d4h,0d5h,0ffh,06ch,06bh,06ah,069h,068h,067h,066h,065h,064h,061h,0ffh,0c8h	; 6fa2  ....lkjihgfeda..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0d1h,0ffh,0d6h,0ffh,0ffh,0ffh,06fh,0ffh,0ffh,0ffh,0ffh	; 6fb2  ...........o....
	defb 0ffh,0ffh,06eh,0ffh,0ffh,0c9h,0cbh,0cch,0cdh,0ceh,0cfh,0d0h,0ffh,0d7h,0d8h,0d9h	; 6fc2  ..n.............
	defb 0ffh,070h,07dh,07ch,07bh,07ah,079h,0ffh,0ffh,0ffh,0ffh,0cah,0ffh,0ffh,0ffh,0e4h	; 6fd2  .p}|{zy.........
	defb 0e3h,0ffh,0e9h,0e8h,0ffh,0dah,0ffh,071h,0ffh,0ffh,0ffh,0ffh,078h,07eh,07fh,080h	; 6fe2  .......q....x~..
	defb 0ffh,0ffh,0ffh,0e7h,0e6h,0e5h,0ffh,0ffh,0ffh,0ffh,0ffh,0dbh,0ffh,072h,073h,074h	; 6ff2  .............rst
	defb 075h,0ffh,076h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e1h,0e0h,0dfh,0deh	; 7002  u.v.............
	defb 0ddh,0dch,0ffh,0ffh,08eh,0ffh,0ffh,0ffh,077h,081h,082h,0ffh,0ffh,0ffh,0ffh,0ffh	; 7012  ........w.......
	defb 0ffh,0ffh,0ffh,0e2h,0ffh,0ffh,0ffh,0ffh,090h,08fh,08dh,091h,0ffh,09fh,09eh,0ffh	; 7022  ................
	defb 083h,09dh,0a0h,0a2h,0a3h,0a4h,0a5h,0a6h,0a7h,0a8h,0a9h,0aah,0ffh,0ffh,092h,0ffh	; 7032  ................
	defb 08ch,0ffh,0ffh,0ffh,0ffh,0ffh,084h,0ffh,0a1h,0ffh,0bbh,0ffh,0b7h,0ffh,0b6h,0ffh	; 7042  ................
	defb 0ffh,0abh,0ffh,0ffh,093h,095h,08bh,08ah,089h,088h,087h,086h,085h,0ffh,0ffh,0ffh	; 7052  ................
	defb 0bah,0b9h,0b8h,0ffh,0b5h,0b4h,0b2h,0ach,0adh,0ffh,094h,0ffh,0ffh,0ffh,0ffh,0ffh	; 7062  ................
	defb 096h,0ffh,0ffh,0ffh,0ffh,0bdh,0bch,0ffh,0ffh,0ffh,0ffh,0ffh,0b3h,0ffh,0aeh,0ffh	; 7072  ................
	defb 0ffh,0ffh,0ffh,0ffh,099h,098h,097h,09ah,09bh,09ch,0ffh,0beh,0ffh,0ffh,0ffh,0ffh	; 7082  ................
	defb 0ffh,0ffh,0ffh,0ffh,0afh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7092  ................
	defb 0ffh,0bfh,0c0h,0c1h,0c2h,0c3h,0ffh,0ffh,0ffh,0b1h,0b0h,0ech,0ffh,0ffh,0ffh,0ffh	; 70a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 70b2  ................
	defb 0ffh,0ffh	; 70c2

; ----------------------------------------------------------------------
; DATOS salas: Doscientas treinta y ocho: cuatro por dos piezas grandes
;   0x70c4..0x7834  (1904 bytes)
DATA_salas:
	defb 044h,01eh,029h,03dh,031h,096h,047h,03bh,01eh,023h,04ah,025h,087h,000h,042h,001h	; 70c4  D.)=1.G;.#J%..B.
	defb 01eh,023h,021h,01eh,02dh,02fh,005h,001h,024h,023h,024h,01fh,001h,028h,001h,006h	; 70d4  .#!.-/..$#$..(..
	defb 026h,029h,023h,026h,001h,047h,000h,087h,00ah,00ah,04fh,03dh,04dh,058h,042h,03ah	; 70e4  &)#&.G....O=MXB:
	defb 04ch,02ah,000h,000h,036h,02ah,000h,000h,000h,02bh,01ah,00bh,014h,007h,008h,008h	; 70f4  L*..6*...+......
	defb 084h,024h,023h,000h,082h,083h,011h,012h,01fh,029h,023h,086h,049h,02ah,042h,002h	; 7104  .$#......)#.I*B.
	defb 029h,02ah,03ch,03fh,047h,042h,03ah,033h,050h,026h,085h,086h,028h,005h,082h,083h	; 7114  )*<?GB:3P&..(...
	defb 027h,052h,053h,051h,028h,001h,005h,003h,046h,026h,04bh,026h,000h,088h,048h,005h	; 7124  'RSQ(...F&K&..H.
	defb 03eh,054h,03ch,000h,056h,048h,007h,000h,029h,055h,023h,022h,047h,02fh,002h,006h	; 7134  >T<.VH..)U#"G/..
	defb 035h,02ah,000h,000h,034h,047h,000h,000h,03eh,054h,055h,03dh,056h,055h,02fh,03ah	; 7144  5*..4G..>TU=VU/:
	defb 02ah,000h,022h,024h,02ah,000h,061h,088h,035h,01eh,01dh,023h,034h,004h,01ch,002h	; 7154  *."$*.a.5..#4...
	defb 01eh,052h,050h,01fh,004h,02dh,02fh,096h,026h,024h,023h,026h,004h,001h,002h,001h	; 7164  .RP..-/.&$#&....
	defb 027h,02ah,000h,000h,002h,090h,02dh,02fh,000h,023h,024h,027h,090h,02dh,02fh,028h	; 7174  '*....-/.#$'.-/(
	defb 023h,021h,029h,03dh,004h,096h,047h,03ch,023h,027h,02ah,064h,046h,000h,02ah,02fh	; 7184  #!)=..G<#'*dF.*/
	defb 023h,02bh,02ch,022h,002h,007h,009h,005h,01fh,029h,027h,000h,096h,047h,000h,000h	; 7194  #+,".....)'..G..
	defb 043h,000h,023h,020h,031h,00ch,00eh,006h,000h,000h,023h,027h,015h,016h,016h,016h	; 71a4  C.# 1.....#'....
	defb 02ah,087h,087h,025h,002h,004h,003h,001h,085h,086h,08ah,023h,082h,015h,016h,017h	; 71b4  *..%.......#....
	defb 05ah,055h,01fh,023h,041h,055h,06eh,02fh,086h,085h,086h,021h,001h,082h,083h,005h	; 71c4  ZU.#AUn/...!....
	defb 086h,029h,01eh,086h,041h,02ah,02fh,005h,08eh,055h,000h,026h,000h,055h,000h,088h	; 71d4  .)..A*/..U.&.U..
	defb 036h,055h,06eh,026h,035h,055h,061h,087h,044h,08bh,026h,025h,031h,08dh,005h,003h	; 71e4  6Un&5Ua.D.&%1...
	defb 08ah,024h,08bh,087h,015h,016h,017h,005h,01dh,087h,02ah,03bh,01ch,004h,005h,03ah	; 71f4  .$........*;...:
	defb 04ch,02ah,000h,000h,036h,02ah,000h,02fh,000h,01eh,023h,023h,001h,02dh,02fh,028h	; 7204  L*..6*./..##.-/(
	defb 020h,029h,027h,000h,089h,047h,000h,000h,000h,055h,02bh,02ch,002h,028h,060h,05fh	; 7214   )'..G...U+,.(`_
	defb 023h,02bh,018h,019h,08dh,007h,008h,008h,027h,000h,01eh,020h,002h,028h,004h,006h	; 7224  #+......'.. .(..
	defb 000h,055h,08fh,000h,02dh,042h,028h,004h,038h,036h,087h,01dh,038h,034h,004h,01ch	; 7234  .U..-B(.86..84..
	defb 019h,01ah,02ch,08bh,008h,008h,009h,08dh,021h,029h,000h,000h,089h,047h,000h,02fh	; 7244  ..,.....!)...G./
	defb 05ch,043h,000h,052h,039h,043h,000h,000h,035h,02ah,029h,040h,034h,02dh,02ah,039h	; 7254  \C.R9C..5*)@4-*9
	defb 01fh,024h,04bh,000h,006h,02dh,055h,000h,022h,08bh,01eh,01eh,089h,08dh,004h,005h	; 7264  .$K..-U.".......
	defb 03eh,062h,08bh,023h,034h,047h,000h,000h,085h,04ah,000h,023h,084h,02ah,000h,042h	; 7274  >b.#4G...J.#.*.B
	defb 000h,035h,055h,061h,000h,034h,08dh,006h,000h,026h,01dh,024h,090h,003h,01ch,001h	; 7284  .5Ua.4...&.$....
	defb 086h,01eh,023h,08bh,001h,02dh,02fh,028h,023h,029h,024h,027h,08ch,047h,000h,02fh	; 7294  ..#..-/(#)$'.G./
	defb 027h,08bh,025h,027h,003h,02dh,02fh,028h,052h,053h,050h,01eh,005h,004h,08dh,005h	; 72a4  '.%'.-/(RSP.....
	defb 085h,026h,021h,000h,082h,083h,096h,02dh,01eh,023h,01eh,024h,02dh,02eh,02eh,02fh	; 72b4  .&!....-.#.$-../
	defb 023h,025h,02ah,05bh,011h,014h,005h,003h,000h,026h,01dh,022h,02dh,02fh,01ch,089h	; 72c4  #%*[.....&."-/..
	defb 05bh,059h,026h,021h,02dh,02eh,02fh,089h,08bh,08ah,023h,020h,015h,016h,016h,089h	; 72d4  [Y&!-./...# ....
	defb 000h,000h,000h,000h,016h,070h,015h,016h,01ah,00ah,000h,03dh,05dh,069h,042h,03ah	; 72e4  .....p.....=]iB:
	defb 01ah,091h,092h,019h,066h,068h,067h,065h,029h,000h,000h,02bh,04eh,000h,042h,060h	; 72f4  ....fhge)..+N.B`
	defb 05ah,000h,029h,040h,016h,017h,047h,039h,033h,08fh,03bh,000h,031h,028h,03ah,000h	; 7304  Z.)@..G93.;.1(:.
	defb 000h,02ah,06bh,039h,08dh,047h,06ch,093h,000h,02ah,000h,040h,000h,02ah,06ah,038h	; 7314  .*k9.Gl..*.@.*j8
	defb 03eh,02ah,01dh,01eh,06dh,017h,01ch,005h,08bh,029h,027h,023h,08dh,047h,042h,028h	; 7324  >*..m....)'#.GB(
	defb 08bh,027h,02ah,03bh,02dh,02fh,096h,03ah,084h,02ah,04bh,03dh,082h,041h,048h,03ah	; 7334  .'*;-/.:.*K=.AH:
	defb 027h,000h,055h,01eh,08fh,06eh,048h,004h,08fh,061h,055h,040h,003h,005h,041h,039h	; 7344  '.U..nH..aU@..A9
	defb 05dh,069h,000h,038h,015h,016h,016h,037h,08bh,027h,023h,000h,011h,012h,013h,014h	; 7354  ]i.8...7.'#.....
	defb 086h,023h,01eh,022h,083h,08ch,004h,006h,000h,000h,023h,04bh,02dh,042h,02dh,048h	; 7364  .#."......#K-B-H
	defb 019h,01ah,02ch,020h,05ah,05bh,009h,006h,027h,02ah,02bh,01ah,016h,017h,007h,008h	; 7374  .., Z[..'*+.....
	defb 000h,000h,06bh,072h,016h,016h,06bh,072h,000h,000h,03eh,023h,000h,000h,034h,028h	; 7384  ..kr..kr..>#..4(
	defb 027h,08eh,000h,000h,028h,011h,012h,014h,020h,029h,023h,000h,089h,047h,042h,004h	; 7394  '...(... )#..GB.
	defb 024h,061h,000h,000h,003h,006h,02dh,02fh,000h,026h,021h,023h,090h,004h,089h,003h	; 73a4  $a....-/.&!#....
	defb 000h,02ah,000h,026h,000h,02ah,000h,087h,000h,02ah,029h,023h,000h,042h,047h,06ah	; 73b4  .*.&.*...*)#.BGj
	defb 000h,039h,043h,06bh,016h,073h,043h,06bh,02ch,05bh,059h,06bh,009h,028h,004h,06bh	; 73c4  .9Ck.sCk,[Yk.(.k
	defb 087h,087h,06bh,000h,001h,004h,074h,000h,000h,000h,064h,072h,016h,016h,016h,075h	; 73d4  ..k...t...dr...u
	defb 061h,000h,02bh,018h,006h,02dh,03ch,058h,01eh,08bh,023h,023h,004h,015h,015h,017h	; 73e4  a.+..-<X..##....
	defb 023h,024h,026h,027h,02fh,001h,02dh,02fh,08ah,026h,08bh,023h,028h,003h,028h,002h	; 73f4  #$&'/.-/.&.#(.(.
	defb 08fh,087h,000h,024h,002h,001h,02dh,02fh,087h,061h,087h,000h,005h,006h,001h,002h	; 7404  ...$..-/.a......
	defb 023h,025h,022h,023h,002h,001h,006h,004h,087h,024h,029h,023h,003h,005h,047h,02fh	; 7414  #%"#.....$)#..G/
	defb 043h,02bh,02ch,022h,031h,077h,009h,005h,078h,025h,023h,027h,043h,070h,016h,016h	; 7424  C+,"1w..x%#'Cp..
	defb 05ah,000h,000h,052h,016h,016h,016h,016h,000h,03dh,043h,000h,000h,03ch,043h,000h	; 7434  Z..R.....=C..<C.
	defb 000h,03ch,043h,000h,000h,03ch,043h,070h,03fh,023h,079h,03dh,031h,06fh,048h,03ah	; 7444  .<C..<Cp?#y=1oH:
	defb 000h,03fh,055h,023h,000h,031h,02dh,02fh,026h,029h,023h,01eh,003h,047h,042h,005h	; 7454  .?U#.1-/&)#..GB.
	defb 01eh,000h,02bh,018h,005h,028h,007h,008h,00ah,000h,000h,02ah,066h,016h,016h,017h	; 7464  ..+..(.....*f...
	defb 03eh,029h,000h,072h,036h,02ah,071h,072h,036h,02ah,058h,055h,036h,02ah,058h,028h	; 7474  >).r6*qr6*XU6*X(
	defb 036h,02ah,000h,04bh,009h,02dh,000h,048h,027h,029h,023h,022h,02fh,047h,000h,06eh	; 7484  6*.K.-.H')#"/G.n
	defb 023h,01eh,023h,026h,02fh,02dh,02fh,02dh,022h,023h,023h,01eh,005h,015h,017h,02dh	; 7494  #.#&/-/-"##....-
	defb 020h,023h,025h,01eh,089h,015h,017h,004h,020h,022h,01fh,01eh,089h,005h,006h,004h	; 74a4   #%..... "......
	defb 021h,052h,050h,023h,089h,06fh,071h,028h,02bh,019h,08ah,01eh,007h,06ch,02dh,02fh	; 74b4  !RP#.oq(+....l-/
	defb 08ah,08bh,023h,01eh,00ch,00dh,00fh,010h,08ah,022h,08bh,027h,090h,089h,028h,028h	; 74c4  ..#......".'..((
	defb 01eh,029h,024h,023h,001h,047h,000h,000h,035h,02ah,029h,052h,034h,047h,02ah,02fh	; 74d4  .)$#.G..5*)R4G*/
	defb 000h,000h,02ah,03bh,000h,000h,02ah,03bh,000h,000h,02ah,03bh,028h,02dh,02fh,03ah	; 74e4  ..*;..*;..*;(-/:
	defb 000h,08fh,000h,000h,011h,012h,013h,014h,08bh,08ah,029h,025h,090h,02dh,02ah,02fh	; 74f4  ..........)%.-*/
	defb 027h,08ah,08bh,023h,070h,02dh,02eh,02fh,01eh,023h,027h,000h,004h,015h,017h,028h	; 7504  '..#p-./.#'....(
	defb 029h,019h,04bh,027h,004h,074h,090h,028h,08eh,02ah,019h,02ch,015h,016h,058h,009h	; 7514  ).K'.t.(.*.,..X.
	defb 000h,02ah,000h,03ch,000h,02ah,070h,03ah,06eh,02ah,000h,026h,006h,047h,02fh,02dh	; 7524  .*.<.*p:n*.&.G/-
	defb 000h,02ah,000h,03ch,06eh,02ah,000h,03ch,000h,08bh,01eh,023h,02dh,02fh,02dh,02fh	; 7534  .*.<n*.<...#-/-/
	defb 08bh,027h,029h,026h,000h,000h,02ah,070h,000h,03bh,036h,000h,02fh,03ah,036h,000h	; 7544  .')&..*p.;6./:6.
	defb 000h,000h,02ah,03dh,02dh,000h,02ah,03bh,038h,03fh,02ah,05bh,038h,031h,047h,070h	; 7554  ..*=-.*;8?*[81Gp
	defb 000h,000h,02ah,000h,00ch,00dh,00dh,00dh,023h,020h,01dh,01eh,08dh,006h,01ch,004h	; 7564  ..*.....# ......
	defb 000h,000h,02ah,03ch,000h,000h,02ah,03ch,08ah,08bh,02ah,025h,012h,013h,013h,012h	; 7574  ..*<..*<..*%....
	defb 022h,08bh,023h,025h,089h,011h,013h,012h,000h,000h,08bh,025h,016h,016h,016h,017h	; 7584  ".#%.......%....
	defb 025h,01fh,01eh,023h,014h,006h,004h,011h,08ah,08bh,000h,02bh,012h,012h,014h,007h	; 7594  %..#.......+....
	defb 01ah,08ah,018h,058h,066h,016h,067h,058h,000h,08bh,023h,01eh,08dh,02dh,000h,02fh	; 75a4  ...Xf.gX..#..-./
	defb 000h,02ah,06bh,000h,090h,004h,06bh,000h,00ah,00ah,000h,08bh,040h,058h,016h,017h	; 75b4  .*k...k.....@X..
	defb 027h,08bh,023h,023h,02dh,02eh,02fh,028h,000h,000h,000h,000h,016h,016h,016h,017h	; 75c4  '.##-./(........
	defb 01eh,023h,02bh,00bh,02dh,02fh,007h,008h,019h,02ch,029h,023h,05ah,08eh,02ah,02fh	; 75d4  .#+.-/...,)#Z.*/
	defb 023h,021h,022h,01eh,004h,005h,089h,004h,01eh,029h,027h,087h,096h,047h,042h,001h	; 75e4  #!"......)'..GB.
	defb 027h,023h,01eh,024h,028h,015h,015h,017h,023h,029h,024h,025h,06fh,045h,070h,011h	; 75f4  '#.$(...#)$%oEp.
	defb 08bh,08ah,000h,000h,012h,013h,013h,013h,027h,08bh,08ah,026h,012h,014h,02dh,02fh	; 7604  ........'..&..-/
	defb 029h,01eh,029h,03dh,047h,071h,02ah,03ch,035h,03ch,043h,03bh,07ah,03ah,043h,03bh	; 7614  ).)=Gq*<5<C;z:C;
	defb 01fh,01eh,02ah,04fh,006h,02dh,02fh,02dh,027h,029h,01eh,01fh,08dh,047h,000h,049h	; 7624  ..*O.-/-')...G.I
	defb 03dh,043h,000h,000h,03bh,043h,000h,000h,03ch,043h,000h,000h,03ch,043h,000h,000h	; 7634  =C..;C..<C..<C..
	defb 024h,02ah,000h,038h,017h,017h,028h,037h,000h,08ah,023h,024h,016h,016h,017h,004h	; 7644  $*.8..(7..#$....
	defb 019h,095h,01ah,02ch,05ah,064h,05bh,009h,000h,000h,000h,000h,016h,071h,016h,016h	; 7654  ...,Zd[......q..
	defb 092h,095h,091h,01bh,066h,068h,067h,06ch,000h,000h,02ah,019h,00ch,00dh,00eh,058h	; 7664  ....fhgl..*....X
	defb 000h,02ah,029h,022h,016h,017h,047h,049h,000h,02ah,000h,000h,000h,02ah,000h,000h	; 7674  .*)"..GI.*...*..
	defb 000h,02ah,000h,000h,015h,016h,016h,016h,000h,000h,000h,000h,08dh,090h,08dh,004h	; 7684  .*..............
	defb 000h,000h,02ah,021h,000h,000h,070h,096h,000h,000h,02ah,038h,000h,000h,02ah,039h	; 7694  ..*!..p...*8..*9
	defb 000h,000h,01eh,03dh,004h,015h,017h,03ah,000h,000h,029h,026h,000h,000h,02ah,070h	; 76a4  ...=...:..)&..*p
	defb 035h,000h,02ah,03dh,056h,000h,02fh,03ah,03eh,000h,01dh,020h,05fh,090h,01ch,006h	; 76b4  5.*=V./:>.. _...
	defb 08bh,01eh,08ah,024h,028h,02dh,02fh,003h,023h,02bh,019h,01ah,08dh,007h,008h,008h	; 76c4  ...$(-/.#+......
	defb 019h,019h,02ch,023h,008h,008h,05fh,028h,023h,02bh,07fh,07eh,08ch,080h,07ch,07dh	; 76d4  ..,#.._(#+.~..|}
	defb 03ch,043h,03ch,032h,03ch,043h,03ch,032h,023h,000h,01eh,023h,004h,090h,02dh,02fh	; 76e4  <C<2<C<2#..#..-/
	defb 000h,000h,087h,026h,002h,028h,003h,006h,000h,022h,029h,023h,000h,049h,02ah,02fh	; 76f4  ...&.(...")#.I*/
	defb 000h,00bh,02ah,040h,000h,058h,02ah,038h,025h,04bh,02ah,000h,088h,048h,08dh,004h	; 7704  ..*@.X*8%K*..H..
	defb 000h,055h,000h,000h,016h,016h,016h,016h,02bh,01ah,019h,018h,007h,008h,008h,008h	; 7714  .U......+.......
	defb 018h,023h,023h,01fh,066h,016h,002h,096h,027h,023h,023h,023h,015h,017h,015h,017h	; 7724  .##.f...'###....
	defb 025h,029h,025h,023h,003h,047h,070h,02dh,020h,029h,023h,08fh,089h,047h,042h,028h	; 7734  %)%#.Gp- )#..GB(
	defb 027h,02ah,03bh,000h,08dh,08dh,03ah,000h,000h,043h,03bh,000h,000h,043h,03bh,000h	; 7744  '*;...:..C;..C;.
	defb 03fh,029h,023h,01eh,031h,047h,070h,004h,023h,08bh,08ah,01fh,02dh,02fh,090h,006h	; 7754  ?)#.1Gp.#...-/..
	defb 01fh,01eh,04bh,023h,096h,02dh,055h,02fh,000h,000h,000h,000h,004h,00ch,00dh,00dh	; 7764  ..K#.-U/........
	defb 000h,000h,055h,026h,000h,000h,055h,087h,03eh,01eh,055h,087h,034h,02dh,048h,004h	; 7774  ..U&..U.>.U.4-H.
	defb 01eh,020h,08bh,000h,004h,096h,08dh,090h,026h,023h,029h,000h,08dh,004h,047h,000h	; 7784  . ......&#)...G.
	defb 000h,000h,02ah,000h,06eh,000h,02ah,000h,061h,000h,02ah,000h,061h,06eh,02ah,000h	; 7794  ..*.n.*.a.*.an*.
	defb 061h,06eh,02ah,000h,005h,006h,015h,016h,022h,021h,023h,01eh,089h,005h,028h,004h	; 77a4  an*....."!#...(.
	defb 023h,018h,04bh,08bh,028h,081h,02fh,028h,01fh,021h,022h,023h,005h,096h,005h,08dh	; 77b4  #.K.(./(.!"#....
	defb 000h,08bh,029h,026h,02fh,06fh,02ah,070h,000h,01ah,02ch,01eh,016h,067h,094h,02dh	; 77c4  ..)&/o*p..,..g.-
	defb 000h,000h,02ah,040h,000h,000h,000h,038h,023h,04ah,03dh,000h,017h,017h,03ah,000h	; 77d4  ..*@...8#J=...:.
	defb 023h,045h,029h,01eh,016h,017h,047h,070h,022h,027h,02ah,03dh,005h,02dh,02fh,03ah	; 77e4  #E)...Gp"'*=.-/:
	defb 051h,053h,051h,050h,001h,005h,002h,003h,000h,038h,03eh,052h,000h,038h,034h,004h	; 77f4  QSQP.....8>R.84.
	defb 01eh,023h,000h,03dh,016h,015h,017h,03ah,000h,03eh,027h,023h,000h,034h,028h,015h	; 7804  .#.=...:.>'#.4(.
	defb 000h,08bh,023h,021h,015h,017h,002h,089h,021h,08bh,000h,000h,089h,015h,016h,016h	; 7814  ..#!....!.......
	defb 000h,06bh,06bh,000h,016h,06bh,06bh,016h,000h,000h,000h,000h,000h,000h,000h,000h	; 7824  .kk..kk.........

; ----------------------------------------------------------------------
; DATOS piezas_grandes: Ciento cincuenta y dos: dos por dos piezas
;   0x7834..0x7a94  (608 bytes)
DATA_piezas_grandes:
	defb 000h,000h,000h,000h,00ah,009h,00bh,035h,005h,006h,035h,00bh,005h,009h,00bh,00bh	; 7834  .......5..5.....
	defb 006h,005h,035h,035h,003h,009h,00bh,035h,001h,004h,035h,00bh,008h,011h,017h,000h	; 7844  ..55...5..5.....
	defb 035h,00bh,000h,000h,00bh,00ch,000h,03eh,000h,036h,00ah,009h,036h,000h,005h,004h	; 7854  5......>.6..6...
	defb 01eh,020h,019h,018h,020h,020h,034h,034h,020h,01fh,034h,01ch,01dh,01fh,018h,01ch	; 7864  . ..  44 .4.....
	defb 01eh,020h,019h,034h,01eh,020h,00bh,03ch,01dh,020h,03fh,03fh,020h,020h,03fh,03fh	; 7874  . .4. .<. ??  ??
	defb 020h,01fh,03dh,035h,00ah,000h,01ah,021h,000h,000h,021h,022h,000h,094h,023h,01bh	; 7884   .=5...!..!"..#.
	defb 083h,085h,003h,009h,085h,084h,009h,006h,086h,089h,003h,005h,085h,089h,009h,009h	; 7894  ................
	defb 027h,009h,035h,00bh,025h,089h,026h,02ah,086h,085h,007h,036h,083h,084h,002h,000h	; 78a4  '.5.%.&*...6....
	defb 081h,02bh,00dh,036h,081h,089h,00eh,02ah,081h,085h,002h,036h,02bh,083h,000h,000h	; 78b4  .+.6...*...6+...
	defb 084h,085h,000h,036h,02bh,089h,000h,036h,0c4h,089h,000h,02ah,089h,0c2h,036h,000h	; 78c4  ...6+..6...*..6.
	defb 0abh,024h,00bh,00bh,0c3h,00fh,000h,010h,000h,010h,000h,010h,0c4h,02bh,000h,037h	; 78d4  .$...........+.7
	defb 0b7h,02bh,00ah,000h,006h,037h,012h,013h,00ah,00ah,014h,08ah,037h,042h,015h,016h	; 78e4  .+...7......7B..
	defb 094h,00ah,08ah,0c4h,02dh,005h,00bh,00bh,029h,000h,029h,000h,0a9h,000h,029h,000h	; 78f4  ....-...).)...).
	defb 02fh,03bh,00bh,00bh,02fh,000h,02fh,000h,0afh,000h,02fh,000h,043h,02ch,00bh,00bh	; 7904  /;.././.../.C,..
	defb 000h,028h,000h,028h,000h,028h,000h,0a8h,039h,02eh,00bh,00bh,000h,02eh,000h,02eh	; 7914  .(.(.(..9.......
	defb 000h,02eh,000h,0aeh,0b9h,0aeh,000h,02eh,02fh,0bbh,02fh,000h,08ch,0b7h,029h,000h	; 7924  .......././...).
	defb 0c2h,088h,000h,028h,00ah,000h,01ah,000h,000h,044h,000h,01bh,029h,010h,029h,010h	; 7934  ...(.....D..).).
	defb 029h,010h,029h,000h,000h,010h,000h,010h,094h,000h,013h,000h,0abh,010h,01ah,010h	; 7944  ).).............
	defb 010h,004h,010h,01bh,007h,000h,000h,000h,0bbh,010h,000h,010h,00fh,08ah,010h,000h	; 7954  ................
	defb 02fh,08ch,0afh,000h,0b9h,02eh,000h,03eh,000h,000h,094h,000h,000h,014h,000h,000h	; 7964  /......>........
	defb 08bh,08ch,089h,000h,08bh,0b5h,084h,089h,088h,0b5h,000h,086h,0b5h,0b5h,083h,085h	; 7974  ................
	defb 00fh,085h,010h,000h,090h,000h,010h,000h,02fh,00ah,00bh,01ah,094h,02eh,01bh,035h	; 7984  ......../......5
	defb 02eh,02fh,02eh,02fh,01ah,010h,000h,010h,012h,013h,000h,000h,015h,016h,000h,000h	; 7994  ././............
	defb 016h,02eh,000h,03eh,02fh,012h,017h,000h,035h,00bh,0ffh,0ffh,016h,00ch,000h,03eh	; 79a4  ...>/...5......>
	defb 008h,012h,017h,000h,00dh,000h,00eh,000h,000h,00fh,000h,010h,000h,088h,000h,000h	; 79b4  ................
	defb 014h,014h,000h,000h,00bh,035h,022h,021h,012h,013h,022h,023h,015h,016h,021h,022h	; 79c4  .....5"!.."#..!"
	defb 014h,014h,021h,023h,013h,014h,000h,000h,00ah,004h,02eh,02fh,02eh,02fh,02eh,02fh	; 79d4  ..!#......./././
	defb 02eh,02fh,03eh,035h,02fh,000h,02fh,021h,007h,000h,002h,000h,037h,00ah,00bh,01ah	; 79e4  ./>5/./!....7...
	defb 004h,005h,01bh,00bh,004h,042h,01bh,01ah,010h,02eh,010h,02eh,000h,02ch,022h,02eh	; 79f4  .....B.......,".
	defb 02eh,02fh,00bh,00bh,000h,02eh,021h,02eh,000h,01bh,000h,000h,004h,02eh,00bh,017h	; 7a04  ./....!.........
	defb 08ch,00fh,029h,010h,00fh,000h,010h,000h,02fh,024h,00bh,00bh,000h,000h,01eh,01dh	; 7a14  ..)...../$......
	defb 019h,034h,03eh,033h,034h,034h,033h,033h,000h,000h,01dh,020h,000h,000h,01eh,020h	; 7a24  .4>34433... ... 
	defb 008h,011h,017h,000h,02eh,02fh,012h,013h,039h,03ah,035h,00bh,03bh,038h,00bh,035h	; 7a34  ...../..9:5.;8.5
	defb 000h,041h,000h,041h,0b9h,0bah,000h,041h,0bbh,089h,000h,0aah,000h,036h,000h,036h	; 7a44  .A.A...A.....6.6
	defb 000h,036h,000h,000h,001h,038h,035h,035h,0b7h,0c2h,000h,000h,0c3h,0c4h,000h,000h	; 7a54  .6...855........
	defb 037h,045h,035h,035h,037h,042h,035h,035h,084h,000h,000h,000h,036h,000h,036h,000h	; 7a64  7E557B55....6.6.
	defb 042h,044h,00bh,035h,0b9h,0bah,039h,03ah,0bbh,0b7h,03bh,044h,024h,02ch,035h,035h	; 7a74  BD.5..9:..;D$,55
	defb 02eh,00ch,02eh,02fh,086h,084h,00ah,00ah,045h,009h,00bh,00bh,000h,010h,000h,000h	; 7a84  .../....E.......

; ----------------------------------------------------------------------
; DATOS nube: Sin mascara: 64 por 16
;   0x7a94..0x7b14  (128 bytes)
DATA_nube:
	defb 0ffh,0ffh,0bbh,0ffh,0fbh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0efh,0afh,0ffh,0ffh	; 7a94  ................
	defb 0ffh,0feh,035h,07bh,05dh,057h,0ffh,0ffh,0feh,0b4h,022h,096h,0a8h,0adh,0ffh,0ffh	; 7aa4  ..5{]W....".....
	defb 0ffh,0eah,008h,02ah,041h,017h,07fh,0ffh,0fbh,0b0h,092h,095h,0a0h,00ah,0dfh,0ffh	; 7ab4  ...*A...........
	defb 0d1h,042h,049h,003h,048h,0cdh,07fh,0ffh,07ah,0a8h,09ah,09eh,0b5h,076h,0ffh,0ffh	; 7ac4  .BI.H...z....v..
	defb 0f7h,055h,075h,04bh,0ebh,0ffh,0ffh,0ffh,0ebh,0eah,0afh,095h,077h,0ffh,0ffh,0ffh	; 7ad4  .UuK........w...
	defb 0ffh,0ffh,05ah,0bbh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f7h,06fh,0ffh,0ffh,0ffh,0ffh	; 7ae4  ..Z........o....
	defb 0ffh,0fdh,05dh,0dfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7af4  ..].............
	defb 0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b04  ................

; ----------------------------------------------------------------------
; DATOS geiser: Cinco dibujos
;   0x7b14..0x7ed4  (960 bytes)
DATA_geiser:
	defb 0ffh,0ffh,000h,000h,0ffh,0ffh,00fh,0c0h,0fbh,07fh,00bh,040h,0feh,0ffh,00eh,0f0h	; 7b14  ...........@....
	defb 0ffh,05fh,007h,050h,0ffh,0ffh,007h,0f0h,0fch,0bfh,005h,0a0h,0feh,0ffh,006h,0e0h	; 7b24  ._.P............
	defb 0fdh,0bfh,005h,0a0h,0feh,0ffh,007h,0e0h,0feh,07fh,002h,040h,0feh,0ffh,002h,0c0h	; 7b34  ...........@....
	defb 0ffh,07fh,003h,040h,0feh,0ffh,002h,0c0h,0ffh,0ffh,003h,0c0h,0ffh,07fh,001h,040h	; 7b44  ...@...........@
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 7b54  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 7b64  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 7b74  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,00eh,000h,000h,0ffh,0fbh,0ffh,0ffh,000h,0cbh,000h,000h	; 7b84  ................
	defb 0ffh,07dh,0ffh,0ffh,001h,06dh,000h,000h,0ffh,0f7h,0ffh,0ffh,007h,0f7h,0e8h,000h	; 7b94  .}...m..........
	defb 0fdh,0afh,0b7h,0ffh,005h,0afh,0b4h,000h,0feh,0d6h,0e3h,0ffh,006h,0d6h,0e2h,000h	; 7ba4  ................
	defb 0ffh,0c8h,03fh,0ffh,001h,0c8h,03eh,000h,0ffh,0f0h,067h,0ffh,000h,070h,066h,000h	; 7bb4  ..?...>...g..pf.
	defb 0ffh,0e2h,0b5h,0ffh,000h,062h,0b5h,000h,0ffh,0e8h,05fh,0ffh,000h,0e8h,05fh,000h	; 7bc4  .....b...._..._.
	defb 0ffh,0b8h,09fh,0ffh,000h,0b8h,098h,000h,0ffh,0f4h,03fh,0ffh,000h,074h,030h,000h	; 7bd4  ..........?..t0.
	defb 0ffh,0f8h,05fh,0ffh,000h,018h,050h,000h,0ffh,0fah,0bfh,0ffh,000h,00ah,0b0h,000h	; 7be4  .._...P.........
	defb 0ffh,0feh,0bfh,0ffh,000h,00eh,0a0h,000h,0ffh,0fch,03fh,0ffh,000h,004h,020h,000h	; 7bf4  ..........?... .
	defb 0ffh,0fch,03fh,0ffh,000h,004h,020h,000h,0ffh,0fch,0ffh,0ffh,000h,004h,0c0h,000h	; 7c04  ..?... .........
	defb 0ffh,0f8h,07fh,0ffh,000h,008h,040h,000h,0ffh,0feh,0ffh,0ffh,000h,006h,0f0h,000h	; 7c14  ......@.........
	defb 0ffh,0fch,0dfh,0ffh,000h,004h,0d0h,000h,0ffh,0fdh,07fh,0ffh,000h,005h,060h,000h	; 7c24  ..............`.
	defb 0ffh,0fdh,0ffh,0ffh,000h,005h,0c0h,000h,0ffh,0feh,0ffh,0ffh,000h,002h,080h,000h	; 7c34  ................
	defb 0ffh,0feh,07fh,0ffh,000h,002h,040h,000h,0ffh,0ffh,0ffh,0ffh,000h,001h,080h,000h	; 7c44  ......@.........
	defb 0ffh,0ffh,07fh,0ffh,000h,001h,040h,000h,0ffh,0ffh,0ffh,0ffh,000h,001h,0c0h,000h	; 7c54  ......@.........
	defb 0ffh,0ffh,0ffh,0ffh,000h,003h,080h,000h,0ffh,0feh,0ffh,0ffh,000h,002h,080h,000h	; 7c64  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,001h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 7c74  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 7c84  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 7c94  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 7ca4  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 7cb4  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,064h,000h,000h,0ffh,0bbh,0ffh,0ffh,001h,0bah,02eh,000h	; 7cc4  .....d..........
	defb 0ffh,05fh,0d5h,0ffh,007h,05eh,055h,080h,0fch,0a7h,0efh,07fh,01ch,0a7h,0efh,078h	; 7cd4  ._...^U........x
	defb 0f0h,00ah,0d5h,0d7h,030h,00ah,0d5h,0d4h,0e8h,005h,0a2h,07fh,028h,005h,0a2h,07ch	; 7ce4  ....0.......(..|
	defb 0f0h,016h,0c1h,04fh,070h,016h,0c1h,04fh,0dbh,009h,082h,01dh,05bh,009h,082h,01dh	; 7cf4  ...Op..O....[...
	defb 0aeh,083h,043h,027h,0aeh,083h,043h,026h,0fbh,048h,028h,06fh,0fbh,048h,028h,06eh	; 7d04  ..C'..C&.H(o.H(n
	defb 0efh,0e0h,007h,0dbh,02fh,0e0h,007h,0dah,0feh,0c0h,0a7h,0ffh,012h,0c0h,0a7h,07eh	; 7d14  ..../..........~
	defb 0ffh,069h,05dh,0fdh,001h,069h,05dh,025h,0ffh,0d4h,0afh,0ffh,000h,0d4h,0aeh,003h	; 7d24  .i]..i]%........
	defb 0ffh,0fah,0bfh,0ffh,000h,07ah,0b8h,000h,0ffh,0edh,0dfh,0ffh,000h,02dh,0d0h,000h	; 7d34  .....z.......-..
	defb 0ffh,0fdh,07fh,0ffh,000h,01dh,060h,000h,0ffh,0f6h,0ffh,0ffh,000h,016h,0c0h,000h	; 7d44  ......`.........
	defb 0ffh,0fdh,0ffh,0ffh,000h,00dh,080h,000h,0ffh,0feh,0ffh,0ffh,000h,002h,080h,000h	; 7d54  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,003h,080h,000h,0ffh,0fdh,0ffh,0ffh,000h,005h,000h,000h	; 7d64  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,007h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,007h,080h,000h	; 7d74  ................
	defb 0ffh,0fdh,0ffh,0ffh,000h,005h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,002h,000h,000h	; 7d84  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 7d94  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 7da4  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,004h,040h,000h,0ffh,0fbh,0bfh,0ffh,000h,02ah,0a0h,000h	; 7db4  ......@......*..
	defb 0ffh,0d7h,0ffh,0ffh,000h,057h,0e0h,000h,0ffh,0fdh,0ffh,0ffh,000h,03dh,08bh,010h	; 7dc4  .....W.......=..
	defb 0ffh,0feh,0f5h,0efh,008h,07eh,0f5h,0e8h,0f7h,0b1h,0bfh,07fh,015h,0b1h,0bfh,07ch	; 7dd4  .....~.........|
	defb 0feh,0fbh,07eh,0b7h,01eh,0fbh,07eh,0b4h,0fbh,0cfh,0adh,07fh,00bh,0cfh,0adh,07eh	; 7de4  ..~...~........~
	defb 0ffh,0f6h,0dfh,09bh,03fh,0f6h,0dfh,09bh,0d6h,0dbh,0adh,029h,056h,0dbh,0adh,029h	; 7df4  ....?......)V..)
	defb 0ffh,06dh,0d6h,0bdh,0ffh,06dh,0d6h,0bdh,0f5h,0dfh,0eeh,0d7h,0f5h,0dfh,0eeh,0d7h	; 7e04  .m...m..........
	defb 0b7h,07bh,0bch,0dfh,0b7h,07bh,0bch,0dfh,0ffh,0ffh,0d3h,0fdh,07fh,0ffh,0d3h,0fdh	; 7e14  .{...{..........
	defb 0ffh,0efh,079h,0efh,00fh,02fh,079h,0eeh,0fdh,0ffh,0ffh,07bh,005h,018h,0c7h,07ah	; 7e24  ..y../y....{...z
	defb 0ffh,0ffh,0ffh,0ffh,002h,000h,000h,0cch,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 7e34  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 7e44  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,01ch,060h,000h,0ffh,0fbh,0bfh,0ffh,000h,07bh,0a0h,000h	; 7e54  ......`......{..
	defb 0ffh,0dfh,0ffh,0ffh,000h,0dfh,0f0h,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0e0h	; 7e64  ................
	defb 0ffh,0feh,0f5h,0bfh,000h,0feh,0f5h,0a0h,0ffh,0ffh,0ffh,0ffh,003h,0ffh,0ffh,0e0h	; 7e74  ................
	defb 0feh,0f7h,0feh,09fh,01eh,0f7h,0feh,090h,0f7h,0feh,0f7h,07fh,037h,0feh,0f7h,070h	; 7e84  ............7..p
	defb 0ffh,0ffh,0ffh,0dfh,03fh,0ffh,0ffh,0deh,0feh,0efh,07dh,0ebh,03eh,0efh,07dh,0eah	; 7e94  ....?.....}.>.}.
	defb 0efh,06eh,0ffh,07fh,02fh,06eh,0ffh,07eh,0fdh,0ffh,0efh,0f7h,01dh,0ffh,0efh,0f4h	; 7ea4  .n../n.~........
	defb 0ffh,0fbh,0bdh,0dfh,01fh,0fbh,0bdh,0dch,0ffh,0feh,0d7h,0fbh,01fh,0feh,0d7h,0fah	; 7eb4  ................
	defb 0ffh,0efh,0ffh,0ffh,02fh,0efh,0ffh,0feh,0feh,0ffh,0ffh,0ffh,03eh,0fch,007h,034h	; 7ec4  ..../.......>..4

; ----------------------------------------------------------------------
; DATOS lidenbrock: Sus posturas
;   0x7ed4..0x84ec  (1560 bytes)
DATA_lidenbrock:
	defb 0ffh,0ffh,0ffh,000h,0f0h,000h,0ffh,0ffh,0ffh,003h,0fch,000h,0ffh,0dfh,0ffh,007h	; 7ed4  ................
	defb 0deh,000h,0ffh,04fh,0ffh,00fh,04fh,0c0h,0ffh,0ffh,0ffh,00fh,0ffh,0f8h,0ffh,03eh	; 7ee4  ...O..O........>
	defb 07fh,00fh,03eh,078h,0ffh,075h,0bfh,00fh,075h,0bch,0ffh,0eeh,07fh,00fh,0eeh,07ch	; 7ef4  ..>x.u..u......|
	defb 0ffh,0fch,03fh,007h,0fch,03ch,0ffh,0a6h,01fh,007h,0a6h,01eh,0ffh,044h,03fh,00fh	; 7f04  ..?..<.......D?.
	defb 044h,03eh,0ffh,0c6h,0dfh,00fh,0c6h,0deh,0feh,0c4h,05fh,01eh,0c4h,05eh,0feh,046h	; 7f14  D>........_..^.F
	defb 07fh,01eh,046h,07eh,0feh,08bh,01fh,01eh,08bh,01eh,0ffh,08ah,01fh,01fh,08ah,01eh	; 7f24  ..F~............
	defb 0ffh,037h,03fh,01fh,037h,03eh,0feh,01fh,0ffh,03eh,01fh,0fch,0fah,037h,0ffh,07ah	; 7f34  .7?.7>...>...7.z
	defb 037h,0f8h,0f9h,07fh,0ffh,079h,07fh,0c0h,0ffh,087h,0ffh,03fh,087h,080h,0feh,003h	; 7f44  7....y.....?....
	defb 0ffh,01eh,003h,0c0h,0feh,023h,0ffh,01eh,023h,0c0h,0ffh,0dbh,0ffh,01fh,0dbh,0c0h	; 7f54  .....#..#.......
	defb 0ffh,00fh,0ffh,00fh,00fh,080h,0ffh,00fh,0ffh,00fh,00fh,000h,0ffh,00fh,0ffh,00fh	; 7f64  ................
	defb 00fh,000h,0ffh,00fh,0ffh,00fh,00fh,000h,0feh,09fh,0ffh,01eh,09fh,000h,0feh,08fh	; 7f74  ................
	defb 0ffh,03eh,08fh,080h,0feh,087h,0ffh,03eh,087h,080h,0fch,047h,0ffh,03ch,047h,080h	; 7f84  .>.....>...G.<G.
	defb 0feh,06fh,0ffh,03eh,06fh,0c0h,0fbh,0f3h,0ffh,03bh,0f3h,0c0h,0f8h,0e5h,0ffh,078h	; 7f94  .o.>o....;.....x
	defb 0e5h,0e0h,0fch,0f9h,0ffh,07ch,0f9h,0e0h,0f9h,0f8h,0ffh,0f9h,0f8h,0f0h,0e1h,0feh	; 7fa4  .....|..........
	defb 0ffh,0e1h,0feh,0f0h,0fdh,0fch,07fh,0fdh,0fch,078h,0ffh,0f8h,0ffh,07fh,0f8h,0f0h	; 7fb4  .........x......
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,0f8h,000h,0ffh,0ffh,0ffh,003h	; 7fc4  ................
	defb 0feh,000h,0ffh,0dfh,0ffh,007h,0dfh,000h,0ffh,04fh,0ffh,00fh,04fh,080h,0ffh,0ffh	; 7fd4  .........O..O...
	defb 0ffh,00fh,0ffh,0c0h,0ffh,03fh,0ffh,00fh,03fh,0f0h,0ffh,07ch,0ffh,00fh,07ch,0f0h	; 7fe4  .....?..?..|..|.
	defb 0ffh,0e7h,07fh,00fh,0e7h,078h,0ffh,0fch,07fh,007h,0fch,078h,0ffh,0ach,07fh,00fh	; 7ff4  .....x.....x....
	defb 0ach,078h,0ffh,044h,0bfh,01fh,044h,0bch,0ffh,044h,0bfh,03fh,044h,0bch,0fdh,0c4h	; 8004  .x.D..D..D.?D...
	defb 0bfh,03dh,0c4h,0bch,0fch,0c6h,03fh,03ch,0c6h,03ch,0fdh,0c4h,03fh,03dh,0c4h,03ch	; 8014  .=....?<.<..?=.<
	defb 0ffh,066h,03fh,03fh,066h,03ch,0feh,0cdh,03fh,01eh,0cdh,03ch,0ffh,08eh,07fh,01fh	; 8024  .f??f<..?..<....
	defb 08eh,070h,0ffh,01bh,0ffh,01fh,01bh,0f0h,0feh,0a7h,0ffh,01eh,0a7h,0c0h,0feh,063h	; 8034  .p.............c
	defb 0ffh,01eh,063h,0c0h,0ffh,0c3h,0ffh,01fh,0c3h,0c0h,0feh,027h,0ffh,01eh,027h,080h	; 8044  ..c........'..'.
	defb 0ffh,0dfh,0ffh,00fh,0dfh,000h,0feh,00fh,0ffh,00eh,00fh,000h,0fch,01fh,0ffh,00ch	; 8054  ................
	defb 01fh,000h,0fch,03fh,0ffh,01ch,03eh,000h,0f8h,0efh,0ffh,018h,0eeh,000h,0f8h,0cfh	; 8064  ...?..>.........
	defb 0ffh,018h,0ceh,000h,0fdh,06fh,0ffh,01dh,06eh,000h,0feh,0e7h,0ffh,01eh,0e6h,000h	; 8074  .....o..n.......
	defb 0ffh,017h,0ffh,01fh,016h,000h,0ffh,08fh,0ffh,00fh,08eh,000h,0ffh,0c7h,0ffh,007h	; 8084  ................
	defb 0c6h,000h,0ffh,09fh,0ffh,007h,09eh,000h,0ffh,01bh,0ffh,007h,01ah,000h,0ffh,0f3h	; 8094  ................
	defb 0ffh,00fh,0f3h,000h,0ffh,083h,0ffh,01fh,083h,000h,0ffh,00bh,0ffh,01fh,00bh,000h	; 80a4  ................
	defb 0ffh,0ffh,0ffh,000h,0f8h,000h,0ffh,0ffh,0ffh,003h,0feh,000h,0ffh,0dfh,0ffh,007h	; 80b4  ................
	defb 09fh,000h,0ffh,04fh,0ffh,00fh,02fh,0c0h,0ffh,0ffh,0ffh,00fh,0ffh,0f0h,0ffh,036h	; 80c4  ...O../........6
	defb 07fh,00fh,036h,070h,0ffh,07dh,0ffh,00fh,07dh,0f8h,0ffh,0e6h,07fh,00fh,0e6h,078h	; 80d4  ..6p.}..}......x
	defb 0ffh,0deh,07fh,007h,0deh,078h,0ffh,0fbh,03fh,007h,0fbh,03ch,0ffh,036h,03fh,00fh	; 80e4  .....x..?..<.6?.
	defb 036h,03ch,0ffh,0a3h,07fh,00fh,0a3h,07ch,0feh,0e1h,03fh,01eh,0e1h,03ch,0feh,071h	; 80f4  6<.....|..?..<.q
	defb 0bfh,01eh,071h,0bch,0feh,0f1h,0bfh,01eh,0f1h,0bch,0ffh,0dch,0bfh,01fh,0dch,0bch	; 8104  ..q.............
	defb 0fdh,058h,0ffh,03dh,058h,0f8h,0f9h,028h,0ffh,079h,028h,0f8h,0f5h,0f8h,0ffh,0f5h	; 8114  .X.=X..(.y(.....
	defb 0f8h,0f0h,0f3h,099h,0ffh,0f3h,099h,0f0h,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,0ffh,009h	; 8124  ................
	defb 0ffh,03fh,009h,0e0h,0ffh,007h,0ffh,00fh,007h,0e0h,0ffh,015h,0ffh,00fh,015h,0e0h	; 8134  .?..............
	defb 0ffh,0efh,0ffh,00fh,0efh,0c0h,0ffh,007h,0ffh,00fh,007h,080h,0ffh,007h,0ffh,00fh	; 8144  ................
	defb 007h,080h,0feh,00fh,0ffh,01eh,00fh,080h,0feh,057h,0ffh,01eh,057h,080h,0feh,033h	; 8154  .........W..W..3
	defb 0ffh,01eh,033h,0c0h,0fch,063h,0ffh,03ch,063h,0c0h,0fch,033h,0ffh,03ch,033h,0c0h	; 8164  ..3..c.<c..3.<3.
	defb 0ffh,075h,0ffh,03fh,075h,0e0h,0f8h,0f9h,0ffh,078h,0f9h,0e0h,0fbh,0fbh,0ffh,07bh	; 8174  .u.?u....x.....{
	defb 0fbh,0e0h,0fch,0fch,0ffh,03ch,0fch,0f0h,0fch,0fch,0ffh,03ch,0fch,0f0h,0fch,0feh	; 8184  .....<.....<....
	defb 07fh,07ch,0feh,078h,0f0h,0fch,07fh,0f0h,0dch,078h,0f2h,0f9h,07fh,0f2h,0d9h,078h	; 8194  .|.x.....x.....x
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; 81a4  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,003h,0e0h,000h,0ffh,0ffh	; 81b4  ................
	defb 0ffh,00fh,0f0h,000h,0ffh,0bfh,0ffh,01fh,0bfh,080h,0feh,09fh,0ffh,01eh,09fh,0f0h	; 81c4  ................
	defb 0ffh,0fch,0ffh,01fh,0fch,0f8h,0feh,07fh,07fh,01eh,07fh,078h,0feh,0ech,0ffh,01eh	; 81d4  ...........x....
	defb 0ech,0f8h,0ffh,0dah,03fh,00fh,0dah,03ch,0ffh,0f5h,01fh,00fh,0f5h,01eh,0ffh,0a2h	; 81e4  ....?..<........
	defb 01fh,00fh,0a2h,01eh,0ffh,063h,03fh,00fh,063h,03eh,0ffh,031h,05fh,00fh,031h,05eh	; 81f4  .....c?.c>.1_.1^
	defb 0ffh,031h,04fh,01fh,031h,04fh,0ffh,0a8h,0afh,01fh,0a8h,0afh,0feh,0cch,0bfh,03eh	; 8204  .1O.1O.........>
	defb 0cch,0bfh,0fch,0f8h,08fh,03ch,0f8h,08fh,0feh,0a9h,01fh,07eh,0a9h,01fh,0fbh,0f9h	; 8214  .....<.....~....
	defb 0ffh,07bh,0f9h,0feh,0f9h,08dh,0ffh,079h,08dh,0fch,0ffh,093h,0ffh,00fh,093h,0f0h	; 8224  .{.....y........
	defb 0ffh,091h,0ffh,00fh,091h,0f0h,0ffh,0feh,0ffh,00fh,0feh,0f0h,0ffh,008h,0ffh,01fh	; 8234  ................
	defb 008h,0f0h,0feh,007h,0ffh,01eh,007h,0e0h,0fch,00fh,0ffh,03ch,00fh,0e0h,0fdh,05fh	; 8244  ...........<..._
	defb 0ffh,03dh,05fh,080h,0f8h,0ffh,0ffh,078h,0feh,000h,0fch,0efh,0ffh,07ch,0efh,000h	; 8254  .=_....x.....|..
	defb 0fbh,0c7h,0ffh,07bh,0c7h,080h,0f8h,0cbh,0ffh,078h,0cbh,0c0h,0ffh,0f3h,0ffh,03fh	; 8264  ...{.....x.....?
	defb 0f3h,0e0h,0fch,0f4h,0ffh,03ch,0f4h,0f0h,0feh,07ch,07fh,03eh,07ch,078h,0fch,07eh	; 8274  .....<...|.>|x.~
	defb 03fh,07ch,07eh,03ch,0f0h,07eh,03fh,0f0h,07eh,03ch,0f1h,0f8h,07fh,0f1h,0f8h,078h	; 8284  ?|~<.~?.~<.....x
	defb 0ffh,0ffh,0ffh,003h,0feh,000h,0ffh,0ffh,0ffh,003h,0feh,000h,0ffh,0dfh,0ffh,007h	; 8294  ................
	defb 0dfh,000h,0ffh,04fh,0ffh,007h,04fh,0c0h,0ffh,0ffh,0ffh,00fh,0ffh,0f0h,0ffh,03ch	; 82a4  ...O..O........<
	defb 0ffh,03fh,03ch,0f0h,0ffh,067h,07fh,0ffh,067h,078h,0c7h,0fah,0ffh,0c7h,0feh,0f8h	; 82b4  .?<..g..gx......
	defb 0cbh,0e4h,03fh,0cbh,0e4h,03ch,0f0h,082h,05fh,0f0h,082h,05eh,0f8h,006h,03fh,078h	; 82c4  ..?..<.._..^..?x
	defb 006h,03eh,0feh,00eh,0afh,07eh,00eh,0afh,0ffh,0f9h,02fh,03fh,0f9h,02fh,0ffh,0cfh	; 82d4  .>...~..../?./..
	defb 01fh,01fh,0cfh,01fh,0ffh,0d1h,087h,00fh,0d1h,087h,0ffh,0f2h,097h,003h,0f2h,097h	; 82e4  ................
	defb 0ffh,0e0h,0cfh,003h,0e0h,0cfh,0ffh,0f1h,0ffh,003h,0f1h,0feh,0ffh,0deh,0ffh,003h	; 82f4  ................
	defb 0deh,0fch,0ffh,0f5h,0ffh,003h,0f5h,0f8h,0ffh,0dfh,0ffh,003h,0dfh,0f0h,0ffh,0c0h	; 8304  ................
	defb 0ffh,00fh,0c0h,0f0h,0ffh,0e0h,0ffh,01fh,0e0h,0f0h,0ffh,094h,07fh,03fh,094h,078h	; 8314  .............?.x
	defb 0feh,00eh,07fh,03eh,00eh,078h,0fch,003h,0ffh,07ch,003h,0f8h,0f8h,08fh,0ffh,078h	; 8324  ...>.x...|.....x
	defb 08fh,0f8h,0f8h,0fdh,0ffh,078h,0fdh,0e0h,0feh,0f3h,0ffh,07eh,0fbh,0f0h,0f1h,0f1h	; 8334  .....x.....~....
	defb 0ffh,0f1h,0f1h,0fch,0fdh,0fbh,07fh,0fdh,0fbh,07eh,0f7h,0feh,05fh,0f7h,0feh,05fh	; 8344  .........~.._.._
	defb 0f3h,0feh,08fh,0f3h,0beh,08fh,0e3h,0ffh,0c3h,0e3h,09fh,0c3h,0e7h,0ffh,0e3h,0e7h	; 8354  ................
	defb 08fh,0e3h,0c7h,0ffh,0e7h,0c7h,083h,0e7h,09fh,0ffh,0c7h,09fh,081h,0c7h,0ffh,0ffh	; 8364  ................
	defb 0cfh,0feh,001h,0cfh,0ffh,0ffh,0ffh,0f0h,000h,0feh,0ffh,0ffh,0ffh,080h,000h,07ch	; 8374  ...............|
	defb 0feh,03fh,0ffh,0ffh,07fh,0ffh,0fch,0ffh,0ffh,0fdh,0ffh,0ffh,0feh,075h,0ffh,0feh	; 8384  .?...........u..
	defb 0fch,0ffh,0ffh,073h,0ffh,0fah,037h,09fh,0f7h,01eh,0efh,0f3h,09fh,09fh,0fbh,085h	; 8394  ...s..7.........
	defb 017h,0ffh,0c3h,08fh,0f2h,0e3h,017h,0f2h,093h,097h,0fch,0bfh,053h,0ffh,0d6h,0cfh	; 83a4  ............S...
	defb 0fbh,009h,007h,0f9h,0e7h,087h,0fbh,03fh,0afh,0fdh,0ebh,0ffh,0fdh,01fh,0ffh,0fah	; 83b4  .......?........
	defb 003h,0ffh,0fdh,023h,0ffh,0feh,0e3h,0ffh,0fch,01fh,0ffh,0f8h,01fh,0ffh,0f0h,07fh	; 83c4  ...#............
	defb 0ffh,0f1h,0ffh,0ffh,0f8h,0ffh,0ffh,0f9h,03fh,0ffh,0feh,07fh,0ffh,0f6h,09fh,0ffh	; 83d4  ........?.......
	defb 0f3h,08fh,0ffh,0ebh,0c7h,0ffh,0e6h,0e3h,0ffh,0e5h,067h,0ffh,0c6h,0cfh,0ffh,0c6h	; 83e4  ..........g.....
	defb 0bfh,0ffh,09fh,01fh,0ffh,0ffh,05fh,0ffh,0feh,0bfh,0ffh,0ffh,07fh,0ffh,0feh,0ffh	; 83f4  ......_.........
	defb 0ffh,0fch,07fh,0ffh,0fdh,0ebh,0ffh,0feh,0f9h,0ffh,0fch,065h,0ffh,0fdh,06fh,09fh	; 8404  ...........e..o.
	defb 0ffh,07fh,06fh,0feh,0fdh,08fh,0fch,077h,017h,0feh,0e9h,087h,0f9h,031h,00fh,0fdh	; 8414  ..o....w.....1..
	defb 003h,097h,0fbh,0c5h,053h,0fdh,0beh,08bh,0fbh,0cdh,087h,0f8h,0d3h,087h,0fdh,0f9h	; 8424  ....S...........
	defb 0cfh,0fbh,0cfh,0ffh,0f1h,0fah,0ffh,0f7h,087h,0ffh,0fbh,0d0h,0ffh,0f1h,0b0h,0ffh	; 8434  ................
	defb 0f9h,08eh,0ffh,0ffh,087h,0ffh,0f9h,08fh,0ffh,0fbh,00fh,0ffh,0ffh,01fh,0ffh,0ffh	; 8444  ................
	defb 03fh,0ffh,0ffh,01fh,0ffh,0fdh,077h,0ffh,0ffh,097h,0ffh,0ffh,033h,0ffh,0ffh,0d3h	; 8454  ?.....w.....3...
	defb 0ffh,0ffh,017h,0ffh,0ffh,03fh,0ffh,0ffh,03fh,0ffh,0fch,03fh,0ffh,0f8h,0bfh,0ffh	; 8464  .....?..?..?....
	defb 0fah,0ffh,0ffh,0fdh,0ffh,0ffh,0f3h,0ffh,0ffh,0f5h,0ffh,0ffh,0ffh,0d7h,0ffh,0f3h	; 8474  ................
	defb 0f3h,0ffh,0f2h,0cbh,0ffh,0fch,0dfh,0ffh,0e4h,07fh,09fh,0f6h,03fh,0efh,0fbh,06bh	; 8484  ............?..k
	defb 01fh,0f7h,0d1h,09fh,0e3h,0e1h,00fh,0f6h,0a3h,087h,0fch,007h,04fh,0f6h,01eh,087h	; 8494  ............O...
	defb 0f3h,0f3h,08fh,0f7h,0cch,087h,0fbh,0e1h,0d7h,0f9h,0bfh,0cfh,0f5h,0e5h,0ffh,0fbh	; 84a4  ................
	defb 09fh,0ffh,0f8h,0c1h,0ffh,0fdh,0b9h,0ffh,0fbh,004h,0ffh,0fdh,00fh,0ffh,0fdh,00fh	; 84b4  ................
	defb 0ffh,0f6h,01fh,0ffh,0f2h,05fh,0ffh,0fch,03fh,0ffh,0fch,07fh,0ffh,0ffh,06fh,0ffh	; 84c4  ....._..?.....o.
	defb 0f8h,0c9h,0ffh,0feh,0d1h,0ffh,0f9h,0fch,0ffh,0f9h,0fch,0ffh,0f1h,0beh,07fh,0e3h	; 84d4  ................
	defb 0ffh,0ffh,0c7h,0bfh,0ffh,0ffh,05fh,0ffh	; 84e4  ......_.

; ----------------------------------------------------------------------
; DATOS axel: Sus posturas
;   0x84ec..0x8bf4  (1800 bytes)
DATA_axel:
	defb 0ffh,0ffh,0ffh,007h,0ffh,000h,0ffh,0ffh,0ffh,007h,0ffh,000h,0ffh,00fh,0ffh,00fh	; 84ec  ................
	defb 00fh,080h,0ffh,067h,0ffh,00fh,067h,080h,0ffh,0a7h,0ffh,007h,0a7h,080h,0ffh,096h	; 84fc  ...g..g.........
	defb 0ffh,007h,096h,0f0h,0ffh,09fh,0ffh,007h,09fh,0f8h,0ffh,0f3h,03fh,003h,0f3h,03ch	; 850c  ............?..<
	defb 0ffh,0eeh,09fh,003h,0eeh,09eh,0ffh,097h,09fh,007h,097h,09eh,0ffh,022h,01fh,00fh	; 851c  ............."..
	defb 022h,01eh,0ffh,0a0h,00fh,00fh,0a0h,00fh,0feh,0e1h,00fh,01eh,0e1h,00fh,0feh,070h	; 852c  "..............p
	defb 08fh,01eh,070h,08fh,0feh,054h,09fh,01eh,054h,09fh,0feh,0d8h,0efh,01eh,0d8h,0efh	; 853c  ..p..T..T.......
	defb 0fdh,07ch,09fh,03dh,07ch,09eh,0f9h,028h,0ffh,079h,028h,0f0h,0f5h,0f8h,0ffh,075h	; 854c  .|.=|..(.y(....u
	defb 0f8h,0f0h,0f3h,0a8h,0ffh,073h,0a8h,0f0h,0ffh,0ffh,0ffh,07fh,0ffh,0e0h,0ffh,009h	; 855c  .....s..........
	defb 0ffh,00fh,009h,0e0h,0ffh,02fh,0ffh,00fh,02fh,0c0h,0ffh,033h,0ffh,00fh,033h,0c0h	; 856c  ...../../..3..3.
	defb 0ffh,0efh,0ffh,00fh,0efh,080h,0ffh,007h,0ffh,00fh,007h,080h,0ffh,00fh,0ffh,00fh	; 857c  ................
	defb 00fh,000h,0feh,017h,0ffh,01eh,017h,080h,0feh,057h,0ffh,01eh,057h,080h,0feh,033h	; 858c  .........W..W..3
	defb 0ffh,01eh,033h,0c0h,0fch,063h,0ffh,03ch,063h,0c0h,0fch,035h,0ffh,03ch,035h,0e0h	; 859c  ..3..c.<c..5.<5.
	defb 0ffh,078h,0ffh,03fh,078h,0e0h,0fch,0f8h,0ffh,03ch,0f8h,0e0h,0fch,07ch,07fh,03ch	; 85ac  .x.?x....<...|.<
	defb 07ch,060h,0fch,07eh,03fh,03ch,07eh,020h,0fch,0feh,03fh,03ch,0feh,030h,0f8h,0fch	; 85bc  |`.~?<~ ..?<.0..
	defb 0ffh,078h,0fch,0f0h,0e0h,0f8h,0ffh,0e0h,0f8h,0f0h,0e2h,0ffh,0ffh,0e2h,0ffh,0e0h	; 85cc  .x..............
	defb 0ffh,0ffh,0ffh,007h,0ffh,000h,0ffh,00fh,0ffh,007h,00fh,000h,0ffh,067h,0ffh,00fh	; 85dc  .............g..
	defb 067h,080h,0ffh,0a7h,0ffh,00fh,0a7h,0c0h,0ffh,096h,07fh,007h,096h,078h,0ffh,09fh	; 85ec  g............x..
	defb 0bfh,007h,09fh,0b8h,0ffh,0f3h,0ffh,001h,0f3h,0f8h,0ffh,0deh,0bfh,003h,0deh,0bch	; 85fc  ................
	defb 0ffh,0b7h,09fh,007h,0b7h,09ch,0ffh,0a2h,01fh,007h,0a2h,01ch,0ffh,061h,01fh,007h	; 860c  .............a..
	defb 061h,01eh,0ffh,021h,01fh,00fh,021h,01eh,0ffh,063h,01fh,00fh,063h,01eh,0ffh,0b3h	; 861c  a..!..!..c..c...
	defb 03fh,00fh,0b3h,03eh,0ffh,022h,0dfh,00fh,022h,0deh,0ffh,053h,03fh,00fh,053h,03eh	; 862c  ?..>.".."..S?.S>
	defb 0ffh,0c7h,0ffh,00fh,0c7h,0feh,0ffh,087h,0ffh,00fh,087h,0f6h,0ffh,069h,0ffh,00fh	; 863c  .............i..
	defb 069h,0e0h,0ffh,03fh,0ffh,00fh,03fh,0e0h,0ffh,0c3h,0ffh,00fh,0c3h,0e0h,0ffh,091h	; 864c  i..?..?.........
	defb 0ffh,007h,091h,0e0h,0ffh,011h,0ffh,007h,011h,0e0h,0ffh,0edh,0ffh,007h,0edh,0c0h	; 865c  ................
	defb 0ffh,083h,0ffh,007h,083h,080h,0ffh,007h,0ffh,007h,007h,080h,0ffh,02fh,0ffh,007h	; 866c  ............./..
	defb 02fh,080h,0feh,01fh,0ffh,00eh,01fh,000h,0feh,0b7h,0ffh,00eh,0b7h,000h,0ffh,067h	; 867c  /..............g
	defb 0ffh,00fh,067h,000h,0feh,017h,0ffh,00eh,017h,000h,0ffh,013h,0ffh,00fh,013h,000h	; 868c  ..g.............
	defb 0ffh,08bh,0ffh,00fh,08bh,080h,0ffh,0c7h,0ffh,007h,0c7h,000h,0ffh,0e3h,0ffh,003h	; 869c  ................
	defb 0e3h,000h,0ffh,0cfh,0ffh,003h,0cfh,000h,0ffh,08dh,0ffh,003h,08dh,000h,0ffh,0f9h	; 86ac  ................
	defb 0ffh,007h,0f9h,080h,0ffh,0c1h,0ffh,00fh,0c1h,080h,0ffh,085h,0ffh,00fh,085h,080h	; 86bc  ................
	defb 0ffh,0ffh,0ffh,003h,0feh,000h,0ffh,0ffh,0ffh,003h,0feh,000h,0ffh,00fh,0ffh,00fh	; 86cc  ................
	defb 00fh,000h,0ffh,067h,0ffh,00fh,067h,080h,0ffh,0a7h,0ffh,007h,0a7h,0e0h,0ffh,097h	; 86dc  ...g..g.........
	defb 03fh,007h,097h,03ch,0ffh,09fh,0dfh,007h,09fh,0deh,0ffh,0f2h,0dfh,003h,0f2h,0deh	; 86ec  ?..<............
	defb 0ffh,0ffh,07fh,003h,0ffh,07fh,0ffh,0d7h,0afh,003h,0d7h,0afh,0ffh,0a2h,02fh,007h	; 86fc  ............../.
	defb 0a2h,02fh,0ffh,0e2h,01fh,007h,0e2h,01fh,0ffh,0a2h,01fh,007h,0a2h,01fh,0ffh,0a3h	; 870c  ./..............
	defb 00fh,007h,0a3h,00fh,0ffh,0f5h,05fh,007h,0f5h,05fh,0ffh,0c5h,01fh,007h,0c5h,01fh	; 871c  ......_.._......
	defb 0ffh,08bh,0efh,00fh,08bh,0efh,0ffh,00fh,03fh,00fh,00fh,03ch,0fdh,01dh,0ffh,03dh	; 872c  ........?..<...=
	defb 01dh,0f0h,0fch,0b3h,0ffh,03ch,0b3h,0e0h,0ffh,0c1h,0ffh,03fh,0c1h,0e0h,0ffh,091h	; 873c  .....<.....?....
	defb 0ffh,00fh,091h,0e0h,0ffh,098h,0ffh,00fh,098h,0f0h,0ffh,0efh,0ffh,00fh,0efh,0c0h	; 874c  ................
	defb 0ffh,081h,0ffh,00fh,081h,0c0h,0ffh,083h,0ffh,00fh,083h,080h,0ffh,0c7h,0ffh,00fh	; 875c  ................
	defb 0c7h,080h,0ffh,043h,0ffh,00fh,043h,080h,0ffh,047h,0ffh,00fh,047h,080h,0feh,043h	; 876c  ...C..C..G..G..C
	defb 0ffh,01eh,043h,0c0h,0feh,043h,0ffh,01eh,043h,0c0h,0ffh,027h,0ffh,01fh,027h,0c0h	; 877c  ..C..C..C..'..'.
	defb 0feh,0fbh,0ffh,01eh,0fbh,0f0h,0feh,060h,0ffh,01eh,060h,0f0h,0fch,078h,07fh,03ch	; 878c  .......`..`..x.<
	defb 078h,078h,0fch,07eh,03fh,03ch,07eh,038h,0fch,0ffh,03fh,03ch,0ffh,038h,0f0h,0feh	; 879c  xx.~?<~8..?<.8..
	defb 07fh,0f0h,0feh,078h,0fch,0fch,07fh,0fch,0fch,07ch,0ffh,0ffh,0ffh,03fh,0ffh,0f8h	; 87ac  ...x.....|...?..
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; 87bc  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,007h,0e0h,000h,0ffh,0ffh	; 87cc  ................
	defb 0ffh,01fh,0f0h,000h,0fch,03fh,0ffh,01ch,03fh,080h,0fdh,01fh,0ffh,01dh,01fh,0f0h	; 87dc  .....?..?.......
	defb 0feh,09ch,0ffh,01eh,09ch,0f8h,0feh,05fh,07fh,01eh,05fh,078h,0feh,06ch,0ffh,01eh	; 87ec  ......._.._x.l..
	defb 06ch,0f8h,0ffh,0dah,03fh,007h,0dah,03ch,0ffh,0d5h,01fh,007h,0d5h,01eh,0ffh,0a2h	; 87fc  l...?..<........
	defb 01fh,007h,0a2h,01eh,0ffh,0e3h,01fh,007h,0e3h,01eh,0ffh,062h,03fh,007h,062h,03eh	; 880c  ...........b?.b>
	defb 0ffh,023h,00fh,007h,023h,00fh,0ffh,0b2h,09fh,007h,0b2h,09fh,0ffh,0c5h,00fh,01fh	; 881c  .#..#...........
	defb 0c5h,00fh,0ffh,007h,00fh,01fh,007h,00fh,0fdh,00dh,01fh,03dh,00dh,01fh,0fdh,03fh	; 882c  ...........=...?
	defb 0ffh,03dh,03fh,0feh,0ffh,0ebh,0ffh,03fh,0ebh,0fch,0ffh,09fh,0ffh,00fh,09fh,0e0h	; 883c  .=?....?........
	defb 0ffh,081h,0ffh,00fh,081h,0f0h,0ffh,0d0h,0ffh,00fh,0d0h,0f0h,0ffh,028h,0ffh,01fh	; 884c  .............(..
	defb 028h,0f0h,0feh,00fh,0ffh,01eh,00fh,0e0h,0fch,007h,0ffh,03ch,007h,0e0h,0fdh,05fh	; 885c  (..........<..._
	defb 0ffh,03dh,05fh,0c0h,0f8h,0ffh,0ffh,078h,0ffh,0c0h,0fch,0e7h,0ffh,07ch,0e7h,080h	; 886c  .=_....x.....|..
	defb 0fbh,0c7h,0ffh,07bh,0c7h,080h,0f8h,0cbh,0ffh,078h,0cbh,080h,0fch,0f1h,0ffh,03ch	; 887c  ...{.....x.....<
	defb 0f1h,0c0h,0fch,0f9h,0ffh,03ch,0f9h,0c0h,0feh,07ch,0ffh,03eh,07ch,0e0h,0fch,07eh	; 888c  .....<...|.>|..~
	defb 07fh,03ch,07eh,070h,0f0h,07ch,07fh,030h,07ch,078h,0f1h,0fch,0ffh,071h,0fch,0f8h	; 889c  .<~p.|.0|x...q..
	defb 0ffh,0ffh,0ffh,01fh,0f8h,000h,0fch,03fh,0ffh,03ch,03ch,000h,0fdh,01fh,0ffh,01dh	; 88ac  .......?.<<.....
	defb 01fh,0c0h,0feh,09fh,0ffh,0feh,09fh,0e0h,09eh,05ch,0ffh,09eh,05ch,0e0h,0aeh,07fh	; 88bc  .........\..\...
	defb 07fh,0aeh,07fh,070h,0c3h,0f2h,0ffh,0c3h,0f2h,0f8h,0e1h,01ch,03fh,0e1h,01ch,03ch	; 88cc  ...p........?..<
	defb 0f0h,006h,03fh,0f0h,006h,03ch,0fch,004h,05fh,07ch,004h,05ch,0ffh,02eh,01fh,03fh	; 88dc  ..?..<.._|.\...?
	defb 02eh,01eh,0feh,0ffh,03fh,01eh,0ffh,03eh,0ffh,031h,00fh,01fh,031h,00eh,0ffh,02fh	; 88ec  ....?..>.1..1../
	defb 01fh,00fh,02fh,01eh,0ffh,043h,08fh,00fh,043h,08eh,0ffh,081h,09fh,00fh,081h,09eh	; 88fc  ../..C..C.......
	defb 0ffh,0e1h,0ffh,007h,0e1h,0fch,0ffh,09fh,0ffh,007h,09fh,0f8h,0ffh,0f5h,0ffh,003h	; 890c  ................
	defb 0f5h,0e0h,0ffh,0dfh,0ffh,003h,0dfh,0e0h,0ffh,0c0h,0ffh,003h,0c0h,0e0h,0ffh,0c8h	; 891c  ................
	defb 0ffh,003h,0c8h,0f0h,0ffh,0d8h,07fh,003h,0d8h,070h,0ffh,0f7h,0ffh,001h,0f7h,0f0h	; 892c  .........p......
	defb 0ffh,0e0h,0ffh,001h,0e0h,0f0h,0ffh,0e1h,0ffh,001h,0e1h,0e0h,0ffh,0e1h,0ffh,001h	; 893c  ................
	defb 0e1h,0f0h,0ffh,0e3h,0ffh,001h,0e3h,0f8h,0ffh,0f1h,0bfh,000h,0f1h,0beh,0ffh,0f0h	; 894c  ................
	defb 0dfh,000h,0f0h,0dfh,0ffh,0f8h,087h,000h,078h,087h,0ffh,0fdh,041h,000h,03dh,041h	; 895c  ........x...A.=A
	defb 0ffh,0feh,073h,000h,03eh,073h,0ffh,0feh,039h,000h,01eh,039h,0ffh,0ffh,019h,000h	; 896c  ..s.>s..9..9....
	defb 00fh,019h,0ffh,0ffh,0cdh,000h,00fh,0cdh,0ffh,0ffh,08fh,000h,007h,08fh,0ffh,0ffh	; 897c  ................
	defb 03fh,000h,00fh,03fh,0ffh,0ffh,03fh,000h,00fh,03ch,0ffh,0ffh,0ffh,000h,00fh,0fch	; 898c  ?..?..?..<......
	defb 0feh,03fh,0ffh,0ffh,07fh,0ffh,0fch,0ffh,0ffh,0fdh,07fh,0ffh,0ffh,0f0h,0ffh,0feh	; 899c  .?..............
	defb 07ch,07fh,0feh,0fah,07fh,0fbh,072h,01fh,0f6h,032h,0efh,0f3h,01fh,09fh,0fbh,08dh	; 89ac  |.....r..2......
	defb 017h,0ffh,083h,08fh,0f2h,0e1h,007h,0f2h,0d3h,08fh,0fch,0afh,047h,0ffh,0c6h,0c3h	; 89bc  ............G...
	defb 0fbh,089h,087h,0f9h,0e7h,08bh,0fbh,09fh,087h,0fdh,0f5h,0cfh,0fdh,01fh,0ffh,0fah	; 89cc  ................
	defb 003h,0ffh,0fdh,021h,0ffh,0ffh,0e1h,0ffh,0fdh,01dh,0ffh,0f7h,007h,0ffh,0fdh,00fh	; 89dc  ...!............
	defb 0ffh,0feh,08fh,0ffh,0ffh,09fh,0ffh,0fdh,08fh,0ffh,0ffh,047h,0ffh,0feh,0cfh,0ffh	; 89ec  ...........G....
	defb 0ffh,077h,0ffh,0ffh,0a3h,0ffh,0feh,0e3h,0ffh,0fdh,071h,0ffh,0f8h,0f8h,0ffh,0f9h	; 89fc  .w........q.....
	defb 0f0h,0ffh,0ffh,0e3h,0ffh,0ffh,0ffh,0ffh,0feh,0bfh,0ffh,0ffh,07fh,0ffh,0feh,0ffh	; 8a0c  ................
	defb 0ffh,0fch,07fh,0ffh,0fdh,0e1h,0ffh,0feh,0f8h,0ffh,0fch,074h,0ffh,0fdh,064h,09fh	; 8a1c  ...........t..d.
	defb 0ffh,0e7h,05fh,0feh,0fdh,0afh,0fch,077h,01fh,0feh,0e9h,097h,0ffh,031h,00fh,0fdh	; 8a2c  .._....w.....1..
	defb 003h,087h,0fbh,0c5h,04bh,0fdh,0feh,087h,0fbh,0e1h,08bh,0f8h,0d7h,087h,0fdh,0f9h	; 8a3c  ....K...........
	defb 0cfh,0fbh,0cfh,0ffh,0f1h,0fah,0ffh,0f7h,087h,0ffh,0fbh,0d0h,0ffh,0f1h,0f0h,0ffh	; 8a4c  ................
	defb 0f9h,08eh,0ffh,0ffh,083h,0ffh,0f9h,00fh,0ffh,0fbh,00fh,0ffh,0fdh,01fh,0ffh,0ffh	; 8a5c  ................
	defb 037h,0ffh,0ffh,01fh,0ffh,0ffh,017h,0ffh,0ffh,0e7h,0ffh,0ffh,023h,0ffh,0ffh,033h	; 8a6c  7...........#..3
	defb 0ffh,0ffh,027h,0ffh,0feh,027h,0ffh,0fch,06fh,0ffh,0fch,0ffh,0ffh,0ffh,0ffh,0ffh	; 8a7c  ..'..'..o.......
	defb 0fah,0ffh,0ffh,0fdh,0ffh,0ffh,0f3h,0ffh,0ffh,0f5h,0ffh,0ffh,0ffh,0c3h,0ffh,0f3h	; 8a8c  ................
	defb 0f1h,0ffh,0f2h,0e9h,0ffh,0fch,0c9h,0ffh,0e4h,04bh,09fh,0f6h,03fh,0efh,0fbh,06bh	; 8a9c  .........K..?..k
	defb 01fh,0f7h,0d1h,09fh,0e3h,0e1h,00fh,0f6h,0a3h,087h,0fch,007h,04fh,0f6h,01eh,087h	; 8aac  ............O...
	defb 0f3h,0f3h,08fh,0f7h,0cch,087h,0fbh,0e1h,0d7h,0f9h,0bfh,0cfh,0f5h,0e5h,0ffh,0fbh	; 8abc  ................
	defb 09fh,0ffh,0f8h,0c1h,0ffh,0fdh,0b9h,0ffh,0ffh,004h,0ffh,0fdh,00fh,0ffh,0ffh,00fh	; 8acc  ................
	defb 0ffh,0feh,01fh,0ffh,0feh,057h,0ffh,0feh,037h,0ffh,0fch,073h,0ffh,0feh,02fh,0ffh	; 8adc  .....W..7..s../.
	defb 0ffh,0f9h,0ffh,0fch,0f8h,0ffh,0fch,0dch,0ffh,0fch,0f8h,07fh,0f8h,0b1h,0ffh,0f1h	; 8aec  ................
	defb 0f3h,0ffh,0e3h,0bfh,0ffh,0ffh,05fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8afc  ......_.........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,03fh,0ffh,0ffh,0ffh,0feh,07fh,0ffh,0ffh,0ffh,0ffh,07fh	; 8b0c  .....?..........
	defb 0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh	; 8b1c  ................
	defb 0dfh,0ffh,0feh,03fh,0efh,0ffh,0ffh,0fch,07fh,0bfh,0cfh,0ffh,0feh,03fh,0a7h,0dfh	; 8b2c  ...?.........?..
	defb 0ffh,0fch,07eh,09fh,0e0h,09fh,0feh,05fh,017h,0cfh,0ffh,0fch,0bch,05fh,0c1h,003h	; 8b3c  ..~...._....._..
	defb 0ffh,02fh,037h,0e0h,023h,0feh,07ch,0dfh,0ffh,020h,0ffh,01ah,0c7h,0c0h,060h,0feh	; 8b4c  ./7.#.|.. ....`.
	defb 02bh,01fh,0ffh,0d0h,07fh,0ffh,08fh,0ffh,0d0h,07fh,0feh,03fh,0ffh,0feh,03fh,00dh	; 8b5c  +..........?..?.
	defb 09fh,0ffh,0feh,03eh,036h,07fh,0ffh,0c3h,07ch,097h,07fh,0ffh,0e3h,07dh,01dh,0ffh	; 8b6c  ...>6...|....}..
	defb 0ffh,080h,08eh,0fch,0bfh,0ffh,0c1h,096h,0b2h,0ffh,0ffh,080h,0abh,028h,0ffh,0ffh	; 8b7c  .............(..
	defb 080h,0b5h,0e3h,0ffh,0ffh,008h,0ceh,0e8h,05fh,0ffh,0c8h,0dfh,0e1h,07fh,0feh,09ah	; 8b8c  ........_.......
	defb 04bh,03dh,04fh,0ffh,058h,04ah,075h,03fh,0fch,07eh,08eh,056h,02fh,0feh,03ch,08eh	; 8b9c  K=O.XJu?.~.V/.<.
	defb 098h,0bfh,0d8h,07fh,085h,05fh,02fh,0ech,07eh,08ah,0bch,0bfh,0c8h,0ffh,085h,07ah	; 8bac  ....._/.~......z
	defb 03fh,0e4h,0ffh,08ah,0e8h,0ffh,0e1h,0ffh,0cfh,0e2h,0ffh,0f1h,0ffh,0cfh,0cbh,0ffh	; 8bbc  ?...............
	defb 0f3h,0ffh,0fdh,001h,03fh,0fbh,0ffh,0fah,004h,0ffh,0ffh,0ffh,0fch,02bh,03fh,0ffh	; 8bcc  ....?........+?.
	defb 0ffh,0f8h,06ch,0ffh,0ffh,0ffh,0feh,02fh,0ffh,0ffh,0ffh,0fch,07fh,0ffh,0ffh,0ffh	; 8bdc  ..l..../........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8bec  ........

; ----------------------------------------------------------------------
; DATOS grauben: Sus posturas
;   0x8bf4..0x93ec  (2040 bytes)
DATA_grauben:
	defb 0ffh,0ffh,0ffh,000h,070h,000h,0ffh,0ffh,0ffh,001h,0fch,000h,0ffh,0ffh,0ffh,003h	; 8bf4  ....p...........
	defb 0feh,000h,0ffh,0afh,0ffh,007h,0afh,000h,0ffh,017h,0ffh,00fh,017h,080h,0ffh,067h	; 8c04  ...............g
	defb 0ffh,00fh,067h,080h,0ffh,0d3h,0ffh,007h,0d3h,0c0h,0ffh,09bh,0ffh,007h,09bh,0f0h	; 8c14  ..g.............
	defb 0ffh,0b6h,07fh,007h,0b6h,078h,0ffh,0fbh,0bfh,003h,0fbh,0bch,0ffh,0efh,07fh,003h	; 8c24  .....x..........
	defb 0efh,07ch,0ffh,057h,03fh,007h,057h,03ch,0feh,0a2h,03fh,00eh,0a2h,03ch,0feh,023h	; 8c34  .|.W?.W<..?..<.#
	defb 07fh,00eh,023h,07ch,0feh,023h,03fh,00eh,023h,03ch,0ffh,022h,0bfh,00fh,022h,0bch	; 8c44  ..#|.#?.#<."..".
	defb 0ffh,0d3h,03fh,007h,0d3h,03ch,0ffh,0b3h,03fh,007h,0b3h,03ch,0ffh,0c5h,07fh,00fh	; 8c54  ..?..<..?..<....
	defb 0c5h,078h,0ffh,00fh,07fh,00fh,00fh,078h,0feh,09bh,0ffh,01eh,09bh,0f8h,0feh,07fh	; 8c64  .x.....x........
	defb 0ffh,01eh,07fh,0c0h,0ffh,093h,0ffh,007h,093h,0c0h,0ffh,083h,0ffh,007h,083h,0c0h	; 8c74  ................
	defb 0ffh,081h,0ffh,007h,081h,0e0h,0ffh,001h,0ffh,00fh,001h,0e0h,0ffh,009h,0ffh,00fh	; 8c84  ................
	defb 009h,0e0h,0ffh,0f9h,0ffh,00fh,0f9h,0e0h,0ffh,04dh,0ffh,00fh,04dh,0e0h,0feh,047h	; 8c94  .........M..M..G
	defb 0ffh,01eh,047h,0c0h,0feh,047h,0ffh,01eh,047h,0c0h,0ffh,023h,0ffh,01fh,023h,0c0h	; 8ca4  ..G..G..G..#..#.
	defb 0fch,0e7h,0ffh,03ch,0e7h,0e0h,0fch,079h,0ffh,03ch,079h,0e0h,0fch,0f1h,0ffh,03ch	; 8cb4  ...<...y.<y....<
	defb 0f1h,0f0h,0f8h,0f8h,0ffh,078h,0f8h,0f0h,0fdh,0fch,07fh,0fdh,0fch,078h,0e1h,0feh	; 8cc4  .....x.......x..
	defb 07fh,0e1h,0feh,078h,0f9h,0fch,07fh,0f9h,0fch,07ch,0ffh,0f8h,0ffh,03fh,0f8h,0fch	; 8cd4  ...x.....|...?..
	defb 0ffh,0ffh,0ffh,000h,0f0h,000h,0ffh,0ffh,0ffh,003h,0fch,000h,0ffh,0ffh,0ffh,007h	; 8ce4  ................
	defb 0ffh,000h,0ffh,0afh,0ffh,007h,0afh,080h,0ffh,017h,0ffh,00fh,017h,080h,0ffh,067h	; 8cf4  ...............g
	defb 0ffh,00fh,067h,080h,0ffh,0d3h,0ffh,007h,0d3h,0c0h,0ffh,09bh,0ffh,007h,09bh,0e0h	; 8d04  ..g.............
	defb 0ffh,0b6h,0ffh,007h,0b6h,0f0h,0ffh,0fbh,0ffh,007h,0fbh,0f0h,0ffh,0efh,07fh,003h	; 8d14  ................
	defb 0efh,078h,0ffh,057h,03fh,00fh,057h,038h,0feh,0b2h,03fh,01eh,0b2h,03ch,0ffh,023h	; 8d24  .x.W?.W8..?..<.#
	defb 07fh,01fh,023h,07ch,0feh,023h,03fh,01eh,023h,03ch,0ffh,022h,0ffh,01fh,022h,0fch	; 8d34  ..#|.#?.#<."..".
	defb 0ffh,0f3h,07fh,00fh,0f3h,07ch,0ffh,0a7h,07fh,007h,0a7h,078h,0ffh,0c7h,0ffh,007h	; 8d44  .....|.....x....
	defb 0c7h,0e8h,0ffh,0e9h,0ffh,007h,0e9h,0e0h,0ffh,0bfh,0ffh,007h,0bfh,0e0h,0ffh,099h	; 8d54  ................
	defb 0ffh,007h,099h,0e0h,0ffh,0e0h,0ffh,007h,0e0h,0f0h,0ffh,080h,0ffh,007h,080h,0f0h	; 8d64  ................
	defb 0ffh,080h,0ffh,007h,080h,0f0h,0ffh,0f1h,0ffh,007h,0f1h,0e0h,0ffh,08dh,0ffh,007h	; 8d74  ................
	defb 08dh,0e0h,0ffh,087h,0ffh,003h,087h,0e0h,0ffh,08fh,0ffh,003h,08fh,0e0h,0ffh,00fh	; 8d84  ................
	defb 0ffh,003h,00fh,0c0h,0ffh,03fh,0ffh,007h,03fh,0c0h,0ffh,01fh,0ffh,007h,01fh,0c0h	; 8d94  .....?..?.......
	defb 0ffh,0a7h,0ffh,007h,0a7h,0c0h,0ffh,0c1h,0ffh,003h,0c1h,0e0h,0ffh,0f0h,0ffh,003h	; 8da4  ................
	defb 0f0h,0e0h,0ffh,0ddh,0ffh,003h,0ddh,0f0h,0ffh,0cch,0ffh,003h,0cch,0f0h,0ffh,08eh	; 8db4  ................
	defb 0ffh,007h,08eh,0f8h,0ffh,01fh,0ffh,00fh,01fh,0f0h,0ffh,0ffh,0ffh,00fh,0ffh,0e0h	; 8dc4  ................
	defb 0ffh,0ffh,0ffh,000h,0f8h,000h,0ffh,0ffh,0ffh,003h,0feh,000h,0ffh,0ffh,0ffh,007h	; 8dd4  ................
	defb 0ffh,000h,0ffh,0afh,0ffh,00fh,0afh,000h,0ffh,017h,0ffh,00fh,017h,080h,0ffh,067h	; 8de4  ...............g
	defb 0ffh,00fh,067h,080h,0ffh,0d3h,0ffh,007h,0d3h,0c0h,0ffh,09bh,0ffh,007h,09bh,0e0h	; 8df4  ..g.............
	defb 0ffh,0b6h,0ffh,007h,0b6h,0f0h,0ffh,0fbh,0ffh,007h,0fbh,0f8h,0ffh,0efh,07fh,007h	; 8e04  ................
	defb 0efh,078h,0ffh,057h,07fh,007h,057h,078h,0feh,0e2h,03fh,00eh,0e2h,03ch,0ffh,023h	; 8e14  .x.W..Wx..?..<.#
	defb 07fh,00fh,023h,07ch,0feh,031h,0bfh,00eh,031h,0bch,0ffh,011h,07fh,007h,011h,078h	; 8e24  ..#|.1..1......x
	defb 0ffh,0d1h,07fh,007h,0d1h,078h,0ffh,0d5h,0ffh,00fh,0d5h,0f0h,0feh,0c8h,0ffh,01eh	; 8e34  .....x..........
	defb 0c8h,0f0h,0fdh,07ch,0ffh,01dh,07ch,0f0h,0fch,0d8h,0ffh,01ch,0d8h,0f0h,0ffh,0feh	; 8e44  ...|..|.........
	defb 0ffh,01fh,0feh,0f0h,0ffh,0cdh,0ffh,00fh,0cdh,0f0h,0ffh,084h,0ffh,007h,084h,0f0h	; 8e54  ................
	defb 0ffh,083h,0ffh,007h,083h,0e0h,0ffh,091h,0ffh,007h,091h,0e0h,0ffh,0f1h,0ffh,007h	; 8e64  ................
	defb 0f1h,0e0h,0ffh,011h,0ffh,00fh,011h,0e0h,0ffh,00dh,0ffh,00fh,00dh,0e0h,0ffh,01bh	; 8e74  ................
	defb 0ffh,00fh,01bh,0e0h,0feh,031h,0ffh,01eh,031h,0f0h,0feh,038h,0ffh,01eh,038h,0f0h	; 8e84  .....1..1..8..8.
	defb 0ffh,0b9h,0ffh,01fh,0b9h,0f0h,0feh,07eh,0ffh,01eh,07eh,0f0h,0feh,07ch,07fh,01eh	; 8e94  .......~..~..|..
	defb 07ch,078h,0feh,07eh,07fh,01eh,07eh,078h,0feh,07eh,07fh,01eh,07eh,078h,0feh,07fh	; 8ea4  |x.~..~x.~..~x..
	defb 03fh,01eh,07fh,03ch,0fch,07eh,03fh,03ch,07eh,03ch,0f9h,07ch,07fh,079h,07ch,078h	; 8eb4  ?..<.~?<~<.|.y|x
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; 8ec4  ................
	defb 000h,000h,0ffh,0ffh,0ffh,001h,0f0h,000h,0ffh,0ffh,0ffh,007h,0fch,000h,0ffh,05fh	; 8ed4  ..............._
	defb 0ffh,01fh,05eh,000h,0feh,02fh,0ffh,01eh,02eh,000h,0feh,08fh,0ffh,01eh,08fh,000h	; 8ee4  ..^../..........
	defb 0ffh,047h,0ffh,00fh,047h,000h,0ffh,02bh,0ffh,00fh,02bh,080h,0ffh,077h,0ffh,00fh	; 8ef4  .G..G..+..+..w..
	defb 077h,080h,0ffh,0cbh,0ffh,007h,0cbh,0c0h,0ffh,096h,0ffh,007h,096h,0f0h,0ffh,065h	; 8f04  w..............e
	defb 07fh,00fh,065h,078h,0feh,0a2h,0ffh,01eh,0a2h,0f8h,0ffh,022h,07fh,01fh,022h,078h	; 8f14  ..ex.......".."x
	defb 0feh,032h,07fh,01eh,032h,078h,0ffh,066h,0ffh,00fh,066h,0f8h,0ffh,086h,07fh,00fh	; 8f24  .2..2x.f..f.....
	defb 086h,078h,0feh,08ah,0ffh,01eh,08ah,0f0h,0feh,053h,0ffh,01eh,053h,0e0h,0ffh,0ffh	; 8f34  .x.......S..S...
	defb 0ffh,00fh,0ffh,0e0h,0ffh,0ebh,0ffh,007h,0ebh,0c0h,0ffh,09fh,0ffh,007h,09fh,0c0h	; 8f44  ................
	defb 0ffh,083h,0ffh,007h,083h,0c0h,0ffh,003h,0ffh,00fh,003h,0c0h,0ffh,093h,0ffh,00fh	; 8f54  ................
	defb 093h,0e0h,0ffh,071h,0ffh,00fh,071h,0e0h,0feh,01dh,0ffh,01eh,01dh,0e0h,0fch,03fh	; 8f64  ...q..q........?
	defb 0ffh,03ch,03fh,080h,0fch,0efh,0ffh,03ch,0efh,080h,0feh,047h,0ffh,03eh,047h,080h	; 8f74  .<?....<...G.>G.
	defb 0ffh,0efh,0ffh,01fh,0efh,0c0h,0feh,073h,0ffh,01eh,073h,0c0h,0feh,079h,0ffh,00eh	; 8f84  .......s..s..y..
	defb 079h,0e0h,0ffh,07ch,0ffh,00fh,07ch,0f0h,0ffh,03ch,0ffh,00fh,03ch,0f0h,0feh,039h	; 8f94  y..|..|..<..<..9
	defb 0ffh,01eh,039h,0e0h,0fch,0ffh,0ffh,03ch,0ffh,0c0h,0ffh,0ffh,0ffh,03fh,0ffh,000h	; 8fa4  ..9....<.....?..
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,003h	; 8fb4  ................
	defb 0f0h,000h,0ffh,0ffh,0ffh,00fh,0fch,000h,0feh,09fh,0ffh,01eh,09eh,000h,0fch,02fh	; 8fc4  .............../
	defb 0ffh,03ch,02fh,000h,0fdh,09fh,0ffh,03dh,09fh,000h,0ffh,047h,0ffh,01fh,047h,080h	; 8fd4  .</....=...G..G.
	defb 0feh,05dh,0ffh,01eh,05dh,0c0h,0feh,0f3h,0ffh,01eh,0f3h,0e0h,0ffh,0bch,0ffh,00fh	; 8fe4  .]..]...........
	defb 0bch,0f0h,0ffh,0c6h,07fh,00fh,0c6h,070h,0ffh,084h,07fh,03fh,084h,070h,0fch,08eh	; 8ff4  .......p...?.p..
	defb 03fh,07ch,08eh,038h,0c8h,03dh,03fh,0c8h,03dh,038h,0d0h,0f2h,07fh,0d0h,0f2h,078h	; 9004  ?|.8.=?.=8.....x
	defb 0ffh,00eh,03fh,0ffh,00eh,038h,0ffh,0a2h,07fh,07fh,0a2h,078h,0ffh,0e1h,0ffh,007h	; 9014  ..?..8.....x....
	defb 0e1h,0f0h,0ffh,0dfh,0ffh,003h,0dfh,0e0h,0ffh,0f5h,0ffh,003h,0f5h,0c0h,0ffh,0cfh	; 9024  ................
	defb 0ffh,003h,0cfh,0c0h,0ffh,0c1h,0ffh,003h,0c1h,0c0h,0ffh,0c0h,0ffh,003h,0c0h,0e0h	; 9034  ................
	defb 0ffh,0c8h,07fh,003h,0c8h,060h,0ffh,0f8h,0ffh,003h,0f8h,0e0h,0ffh,087h,0ffh,007h	; 9044  .....`..........
	defb 087h,0e0h,0ffh,003h,0ffh,00fh,003h,0c0h,0feh,00fh,0ffh,00eh,00fh,0c0h,0feh,079h	; 9054  ...............y
	defb 0ffh,01eh,079h,0e0h,0feh,078h,0ffh,01eh,078h,0f0h,0fdh,0f8h,0ffh,01dh,0f8h,0f0h	; 9064  ..y..x..x.......
	defb 0fch,0fdh,07fh,01ch,0fdh,078h,0f8h,0feh,07fh,078h,0feh,078h,0f9h,0ffh,03fh,079h	; 9074  .....x...x.x..?y
	defb 0efh,03ch,0f9h,0ffh,01fh,079h,0efh,01eh,0f1h,0ffh,0cfh,071h,0c7h,0ceh,0e7h,0ffh	; 9084  .<...y.....q....
	defb 08fh,0e7h,0cfh,08eh,0ffh,0feh,03fh,0ffh,0deh,03ch,0ffh,0ffh,0ffh,0ffh,01fh,0fch	; 9094  ......?..<......
	defb 0feh,03fh,0ffh,0ffh,07fh,0ffh,0fch,0ffh,0ffh,0fdh,07fh,0ffh,0ffh,0fah,0ffh,0feh	; 90a4  .?..............
	defb 074h,07fh,0feh,0fah,07fh,0fbh,072h,0bfh,0f6h,034h,07fh,0f3h,03eh,0bfh,0fbh,09dh	; 90b4  t.....r..4..>...
	defb 0ffh,0ffh,093h,0bfh,0f2h,0c1h,01fh,0f2h,0b1h,09fh,0fch,08fh,01fh,0ffh,0e4h,0bfh	; 90c4  ................
	defb 0fbh,0c3h,09fh,0f9h,0e1h,07fh,0fbh,0dfh,0bfh,0fdh,0f5h,0bfh,0fdh,08fh,0ffh,0fah	; 90d4  ................
	defb 083h,0ffh,0fdh,003h,0ffh,0ffh,001h,0ffh,0fdh,011h,0ffh,0ffh,0f1h,0ffh,0fdh,08dh	; 90e4  ................
	defb 0ffh,0feh,087h,0ffh,0fdh,08fh,0ffh,0feh,0dfh,0ffh,0fdh,047h,0ffh,0feh,0ebh,0ffh	; 90f4  ...........G....
	defb 0feh,033h,0ffh,0ffh,071h,0ffh,0feh,0b8h,0ffh,0fdh,07ch,03fh,0f0h,0beh,03fh,0f2h	; 9104  .3..q.....|?..?.
	defb 0dch,07fh,0ffh,098h,0ffh,0ffh,05fh,0ffh,0feh,0bfh,0ffh,0ffh,07fh,0ffh,0feh,0ffh	; 9114  ......_.........
	defb 0ffh,0fch,07fh,0ffh,0fdh,0f5h,0ffh,0feh,0e8h,0ffh,0fch,075h,0ffh,0fdh,064h,0ffh	; 9124  ...........u..d.
	defb 0ffh,0e9h,07fh,0feh,0fah,0ffh,0fch,077h,0bfh,0feh,0c9h,01fh,0ffh,030h,0bfh,0fdh	; 9134  .......w.....0..
	defb 001h,09fh,0fbh,0c7h,05fh,0fdh,0f8h,09fh,0fbh,0e3h,0bfh,0f8h,0d1h,03fh,0f5h,0f9h	; 9144  ...._........?..
	defb 0ffh,0fbh,0d7h,0bfh,0f1h,0fdh,0ffh,0f7h,0c7h,0ffh,0fah,0c1h,0ffh,0f1h,081h,0ffh	; 9154  ................
	defb 0f9h,088h,0ffh,0ffh,0f8h,0ffh,0f9h,0c6h,0ffh,0fah,087h,0ffh,0fdh,087h,0ffh,0fbh	; 9164  ................
	defb 08fh,0ffh,0feh,0cfh,0ffh,0feh,0cfh,0ffh,0fdh,07bh,0ffh,0feh,0cbh,0ffh,0ffh,04fh	; 9174  .........{.....O
	defb 0ffh,0feh,0cfh,0ffh,0ffh,097h,0ffh,0feh,01fh,0ffh,0feh,05fh,0ffh,0ffh,0ffh,0ffh	; 9184  ..........._....
	defb 0fah,0ffh,0ffh,0fdh,0ffh,0ffh,0f3h,0ffh,0ffh,0f5h,0ffh,0ffh,0ffh,0ebh,0ffh,0f3h	; 9194  ................
	defb 0d1h,0ffh,0f3h,0ebh,0ffh,0fch,0c9h,0ffh,0e4h,0dah,0bfh,0f6h,07dh,0ffh,0fbh,06bh	; 91a4  ............}..k
	defb 03fh,0f7h,0d1h,0bfh,0e3h,0e1h,01fh,0f6h,0a3h,09fh,0fch,007h,05fh,0f6h,01eh,08fh	; 91b4  ?..........._...
	defb 0f3h,0f3h,09fh,0f7h,0cch,0afh,0fbh,0e0h,0ffh,0f9h,0deh,0dfh,0f5h,0f5h,0ffh,0fbh	; 91c4  ................
	defb 0dfh,0ffh,0f8h,081h,0ffh,0fdh,080h,0ffh,0ffh,0c0h,0ffh,0fdh,0b5h,0ffh,0ffh,00dh	; 91d4  ................
	defb 0ffh,0feh,00fh,0ffh,0feh,097h,0ffh,0fch,063h,0ffh,0feh,0e1h,0ffh,0fbh,0fbh,0ffh	; 91e4  ........c.......
	defb 0f9h,0bch,0ffh,0f9h,07ch,07fh,0f1h,0deh,03fh,0f3h,03fh,01fh,0c3h,0beh,03fh,0cah	; 91f4  ....|...?.?...?.
	defb 07eh,07fh,0ffh,0bfh,0ffh,0fdh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9204  ~...............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9214  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9224  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,0ffh,0ffh	; 9234  ................
	defb 0ffh,080h,000h,000h,0ffh,0ffh,0ffh,080h,000h,000h,0ffh,0ffh,0ffh,080h,0feh,000h	; 9244  ................
	defb 0ffh,0ffh,0ffh,081h,0ffh,080h,0ffh,0ffh,0ffh,09fh,0ffh,0c0h,0ffh,0cbh,0ffh,0bfh	; 9254  ................
	defb 0cbh,0e0h,0ffh,041h,07fh,0ffh,041h,070h,0e3h,04ch,0bfh,0e3h,04ch,0bch,0d5h,0fbh	; 9264  ...A..Ap.L..L...
	defb 0ffh,0d5h,0fbh,0feh,0edh,04ah,05fh,0edh,04ah,05fh,0d2h,084h,0a7h,0d2h,084h,0a7h	; 9274  .....J_.J_......
	defb 0f9h,084h,0a3h,0f9h,084h,0a3h,0dfh,089h,0c1h,0dfh,089h,0c1h,0f2h,089h,057h,0f2h	; 9284  ..............W.
	defb 089h,057h,0f6h,0cfh,09bh,0f6h,0cfh,09bh,0feh,09fh,0e3h,0feh,09fh,0e3h,0fdh,09fh	; 9294  .W..............
	defb 087h,0fdh,09fh,087h,0ffh,09fh,00fh,0ffh,09fh,00fh,0fdh,03fh,01fh,0fdh,03fh,01eh	; 92a4  ...........?..?.
	defb 0f7h,0bfh,03fh,0f7h,0bfh,03ch,0eah,0ffh,01fh,0eah,0ffh,01ch,0ech,07fh,09fh,0ech	; 92b4  ..?..<..........
	defb 07fh,09eh,0f2h,0ffh,08fh,0f2h,0f7h,08eh,0f1h,07fh,07fh,0f1h,077h,07eh,0f8h,0ffh	; 92c4  ............w~..
	defb 04fh,0b8h,0e7h,04fh,0ffh,0ffh,047h,0bfh,0e7h,047h,0ffh,0ffh,027h,09fh,0efh,027h	; 92d4  O..O..G..G..'..'
	defb 0ffh,0ffh,027h,080h,00fh,027h,0ffh,0fch,043h,080h,00ch,043h,0ffh,0ffh,08bh,080h	; 92e4  ..'..'..C..C....
	defb 00fh,08bh,0ffh,0ffh,0ffh,080h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; 92f4  ................
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,002h,048h,000h,001h,0fch,0ffh,0bfh,0ffh,0ffh	; 9304  ........H.......
	defb 047h,002h,0b8h,000h,001h,044h,0fdh,02fh,0ffh,0ffh,01fh,005h,028h,000h,001h,018h	; 9314  G....D./....(...
	defb 0feh,077h,0ffh,0feh,03fh,006h,077h,0e0h,002h,030h,0f8h,05dh,09fh,0feh,03fh,008h	; 9324  .w..?.w..0.]..?.
	defb 05dh,098h,0c2h,020h,0fch,098h,007h,0beh,03fh,00ch,098h,004h,0a2h,020h,0f8h,034h	; 9334  ].. ....?.... .4
	defb 007h,03ch,07fh,008h,034h,007h,024h,040h,0f1h,02eh,06eh,07eh,07fh,011h,02eh,06eh	; 9344  .<..4.$@..n~...n
	defb 066h,040h,0f2h,0fbh,0dah,0b9h,0ffh,012h,0fbh,0dah,099h,0fch,0f2h,031h,0bch,094h	; 9354  f@...........1..
	defb 0c7h,012h,031h,0bch,088h,0c4h,0f9h,020h,0ddh,0c0h,09fh,009h,020h,0ddh,0c0h,098h	; 9364  ..1.... .... ...
	defb 0ffh,0f1h,094h,043h,0bfh,007h,0f1h,094h,041h,0a0h,0ffh,0e1h,05ch,04fh,03fh,000h	; 9374  ...C....A...\O?.
	defb 021h,05ch,04fh,020h,0ffh,0d2h,054h,0feh,07fh,000h,0d2h,054h,0feh,040h,0ffh,004h	; 9384  !\O ..T....T.@..
	defb 0ffh,0f7h,07fh,003h,004h,0ffh,0f7h,040h,0fch,08fh,0ffh,0c4h,0ffh,004h,08fh,080h	; 9394  .......@........
	defb 044h,0c0h,0fch,0ffh,0ffh,0e0h,07fh,004h,0f0h,000h,020h,040h,0ffh,0ffh,0ffh,0f0h	; 93a4  D......... @....
	defb 0ffh,003h,000h,000h,010h,080h,0ffh,0ffh,0ffh,0fch,0ffh,000h,000h,000h,00ch,080h	; 93b4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,003h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,000h	; 93c4  ................
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,0ffh,0ffh	; 93d4  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,000h	; 93e4  ........

; ----------------------------------------------------------------------
; DATOS murcielago: Tres dibujos
;   0x93ec..0x950c  (288 bytes)
DATA_murcielago:
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0efh,0ffh,000h	; 93ec  ................
	defb 000h,000h,0ffh,0d7h,0ffh,000h,010h,000h,0ffh,0a8h,0ffh,000h,028h,000h,0ffh,0a7h	; 93fc  ............(...
	defb 07fh,000h,027h,000h,0ffh,07ch,0bfh,000h,07ch,080h,0feh,0e3h,05fh,000h,0e3h,040h	; 940c  ..'..|..|..._..@
	defb 0feh,08bh,0afh,000h,08bh,0a0h,0feh,0dbh,0d7h,000h,0dbh,0d0h,0fdh,0ddh,0ebh,001h	; 941c  ................
	defb 0ddh,0e8h,0fdh,0bdh,0fbh,001h,0bdh,0f8h,0fbh,0adh,08bh,003h,0adh,088h,0f7h,0d2h	; 942c  ................
	defb 073h,007h,0c2h,000h,0f6h,03dh,0ffh,006h,000h,000h,0f9h,0ffh,0ffh,000h,000h,000h	; 943c  s....=..........
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0f7h,0ffh,000h	; 944c  ................
	defb 000h,000h,0ffh,0ebh,0ffh,000h,008h,000h,0ffh,0d5h,0ffh,000h,014h,000h,0ffh,0d2h	; 945c  ................
	defb 0ffh,000h,012h,000h,0ffh,0dbh,07fh,000h,01bh,000h,0ffh,0a7h,0bfh,000h,027h,080h	; 946c  ..............'.
	defb 0ffh,05fh,0bfh,000h,05fh,080h,0feh,0a6h,07fh,000h,0a6h,000h,0feh,0bdh,0ffh,000h	; 947c  ._.._...........
	defb 0bch,000h,0fdh,05bh,0ffh,001h,058h,000h,0fdh,06bh,0ffh,001h,068h,000h,0fdh,077h	; 948c  ...[..X..k..h..w
	defb 0ffh,001h,070h,000h,0fdh,0cfh,0ffh,001h,0c0h,000h,0feh,0bfh,0ffh,000h,080h,000h	; 949c  ..p.............
	defb 007h,0f7h,0ffh,000h,000h,000h,07bh,0ebh,0ffh,078h,008h,000h,045h,0dbh,0ffh,044h	; 94ac  ......{..x..E..D
	defb 018h,000h,07ah,0ddh,0ffh,07ah,01ch,000h,0bdh,035h,0ffh,03dh,034h,000h,0bdh,0b2h	; 94bc  ..z..z...5.=4...
	defb 0ffh,03dh,0b2h,000h,0bah,0fbh,07fh,03ah,0fbh,000h,0a7h,00fh,0bfh,027h,00fh,080h	; 94cc  .=.....:.....'..
	defb 0deh,0dfh,0bfh,01eh,0dfh,080h,0edh,0deh,07fh,00dh,0deh,000h,0f5h,0b9h,0ffh,005h	; 94dc  ................
	defb 0b8h,000h,0fbh,0b7h,0ffh,003h,0b0h,000h,0f7h,0cfh,0ffh,007h,0c0h,000h,0f6h,03fh	; 94ec  ...............?
	defb 0ffh,006h,000h,000h,0f9h,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h	; 94fc  ................

; ----------------------------------------------------------------------
; DATOS serpiente: Cinco dibujos
;   0x950c..0x978c  (640 bytes)
DATA_serpiente:
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 950c  ................
	defb 0ffh,01fh,0ffh,0ffh,000h,000h,000h,000h,0fch,0e7h,0ffh,0ffh,000h,0e0h,000h,000h	; 951c  ................
	defb 0fbh,01bh,0ffh,0ffh,003h,018h,000h,000h,0f6h,085h,0ffh,0ffh,006h,084h,000h,000h	; 952c  ................
	defb 0ech,005h,0ffh,0ffh,00ch,004h,000h,000h,0ech,0c2h,0ffh,0ffh,00ch,0c2h,000h,000h	; 953c  ................
	defb 0d9h,0e2h,0ffh,0ffh,019h,0e2h,000h,000h,0dah,0b1h,07fh,0ffh,01ah,0b1h,000h,000h	; 954c  ................
	defb 0b3h,011h,07fh,0ffh,033h,011h,000h,000h,035h,019h,03fh,0ffh,035h,019h,000h,000h	; 955c  ....3...5.?.5...
	defb 0aah,0ceh,04fh,0ffh,0aah,0ceh,040h,000h,01eh,060h,0d7h,0ffh,01eh,060h,0d0h,000h	; 956c  ..O...@..`...`..
	defb 060h,08bh,02fh,0ffh,060h,08bh,020h,000h,09fh,074h,0dfh,0ffh,000h,000h,000h,000h	; 957c  `./.`. ..t......
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 958c  ................
	defb 0ffh,01fh,0ffh,0ffh,000h,000h,000h,000h,0fch,0e7h,0ffh,0ffh,000h,0e0h,000h,000h	; 959c  ................
	defb 0fbh,09bh,0ffh,0ffh,003h,098h,000h,000h,0f7h,025h,0ffh,0ffh,007h,024h,000h,000h	; 95ac  .........%...$..
	defb 0ech,002h,0ffh,0ffh,00ch,002h,000h,000h,0dch,0c2h,0ffh,0ffh,01ch,0c2h,000h,000h	; 95bc  ................
	defb 0d9h,0e1h,07fh,08fh,019h,0e1h,000h,000h,0bah,0b1h,07eh,077h,03ah,0b1h,000h,070h	; 95cc  ..........~w:..p
	defb 033h,010h,0bdh,097h,033h,010h,081h,090h,0b5h,008h,0bbh,02fh,0b5h,008h,083h,020h	; 95dc  3...3....../... 
	defb 0aah,0cch,056h,05fh,0aah,0cch,046h,040h,01eh,067h,0a7h,0cfh,01eh,067h,087h,0c0h	; 95ec  ..V_..F@.g...g..
	defb 041h,09bh,058h,017h,040h,083h,018h,010h,0bfh,07ch,0e7h,06fh,000h,000h,000h,060h	; 95fc  A.X.@....|.o...`
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 960c  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0fch,01fh,0ffh,0ffh,000h,000h,000h,000h	; 961c  ................
	defb 0fbh,0e7h,0ffh,0ffh,003h,0e0h,000h,000h,0f6h,01bh,0ffh,08fh,006h,018h,000h,000h	; 962c  ................
	defb 0ech,005h,0ffh,077h,00ch,004h,000h,070h,0d8h,002h,0feh,0dbh,018h,002h,000h,0d8h	; 963c  ...w...p........
	defb 0d9h,0c1h,07dh,0a7h,019h,0c1h,001h,0a0h,0b2h,0b0h,0b3h,05fh,032h,0b0h,083h,040h	; 964c  ..}........_2..@
	defb 0b3h,04ch,04eh,05fh,033h,00ch,04eh,040h,035h,037h,038h,0bfh,035h,007h,038h,080h	; 965c  .LN_3.N@578.5.8.
	defb 0aah,05ah,083h,07fh,0aah,042h,083h,000h,01eh,025h,0d4h,0ffh,01eh,021h,0d4h,000h	; 966c  .Z...B...%...!..
	defb 040h,048h,079h,07fh,040h,048h,079h,000h,033h,013h,002h,0ffh,033h,013h,002h,000h	; 967c  @Hy.@Hy.3...3...
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 968c  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 969c  ................
	defb 0ffh,00fh,0ffh,0ffh,000h,000h,000h,000h,0fch,0f3h,09fh,0ffh,000h,0f0h,000h,000h	; 96ac  ................
	defb 0f3h,00dh,06fh,0fbh,003h,00ch,060h,000h,0ech,002h,0afh,0e5h,00ch,002h,0a0h,004h	; 96bc  ..o...`.........
	defb 0d8h,001h,0d7h,09ah,018h,001h,0d0h,01ah,0b1h,058h,070h,072h,031h,058h,070h,072h	; 96cc  .........Xpr1Xpr
	defb 0b3h,0f6h,00fh,085h,033h,0f6h,00fh,084h,065h,00dh,080h,00bh,065h,00dh,080h,008h	; 96dc  ....3...e...e...
	defb 066h,043h,0c0h,037h,066h,043h,0c0h,030h,07ch,0c8h,075h,0efh,07ch,0c8h,075h,0e0h	; 96ec  fC.7fC.0|.u.|.u.
	defb 083h,017h,00eh,01fh,083h,010h,00eh,000h,06ch,0eeh,0d1h,05fh,060h,000h,0c0h,040h	; 96fc  ........l.._`..@
	defb 0ffh,0ffh,09fh,0ffh,000h,000h,000h,000h,0ffh,0ffh,06fh,0ffh,000h,000h,060h,000h	; 970c  ..........o...`.
	defb 0ffh,0feh,0d1h,0ffh,000h,000h,0d0h,000h,0ffh,0feh,0ceh,067h,000h,000h,0ceh,000h	; 971c  ...........g....
	defb 0ffh,0ffh,071h,09bh,000h,000h,071h,098h,0ffh,006h,0cfh,0e4h,000h,000h,0cfh,0e4h	; 972c  ..q...q.........
	defb 0f8h,0f9h,080h,00fh,000h,0f9h,080h,00fh,0e7h,007h,0c0h,039h,007h,007h,0c0h,039h	; 973c  ...........9...9
	defb 0dch,000h,07fh,0e2h,01ch,000h,07fh,0e2h,0b0h,0a8h,004h,002h,030h,0a8h,004h,002h	; 974c  ............0...
	defb 061h,07eh,001h,005h,061h,07eh,001h,004h,0c7h,083h,0c0h,07bh,0c7h,083h,0c0h,078h	; 975c  a~..a~.....{...x
	defb 0fch,07ch,03fh,0c6h,0fch,000h,03fh,0c0h,001h,05fh,0c0h,039h,001h,000h,000h,001h	; 976c  .|?...?.._.9....
	defb 0ach,0afh,0ffh,0f4h,02ch,020h,000h,004h,0d3h,0dfh,0ffh,0fbh,000h,000h,000h,000h	; 977c  ...., ..........

; ----------------------------------------------------------------------
; DATOS bala: -
;   0x978c..0x979c  (16 bytes)
DATA_bala:
	defb 0ffh,000h,0ffh,000h,0ffh,07eh,0c3h,042h,0c3h,042h,0ffh,07eh,0ffh,000h,0ffh,000h	; 978c  .....~.B.B.~....

; ----------------------------------------------------------------------
; DATOS arana: Tres dibujos
;   0x979c..0x9d9c  (1536 bytes)
DATA_arana:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h	; 979c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h	; 97ac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h	; 97bc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h	; 97cc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,07eh,000h,000h,000h	; 97dc  ............~...
	defb 0ffh,0ffh,0ffh,0ffh,0e3h,0ffh,0ffh,0ffh,000h,000h,000h,000h,0e3h,0fch,000h,000h	; 97ec  ................
	defb 0ffh,0ffh,0ffh,0ffh,0beh,08fh,0ffh,0ffh,000h,000h,00fh,080h,0beh,08fh,0e0h,000h	; 97fc  ................
	defb 0ffh,0ffh,0feh,07fh,0bah,074h,0bfh,0ffh,000h,001h,0feh,040h,0bah,074h,0bch,000h	; 980c  .....t.....@.t..
	defb 0ffh,0feh,033h,03fh,03bh,032h,057h,0ffh,000h,006h,033h,021h,03bh,032h,057h,000h	; 981c  ..3?;2W...3!;2W.
	defb 0ffh,0f8h,0e7h,0ffh,072h,099h,00ah,0ffh,000h,008h,0e7h,0e1h,072h,099h,00ah,080h	; 982c  ....r.......r...
	defb 0ffh,0f3h,08bh,03fh,074h,04ch,095h,07fh,000h,013h,08bh,021h,074h,04ch,095h,040h	; 983c  ...?tL.....!tL.@
	defb 0ffh,0ffh,03bh,03fh,064h,0beh,040h,0bfh,000h,03fh,03bh,021h,064h,0beh,040h,0a0h	; 984c  ..;?d.@..?;!d.@.
	defb 0ffh,0cdh,07bh,03eh,06eh,015h,021h,07fh,000h,04dh,04bh,03ah,06eh,015h,021h,060h	; 985c  ..{>n.!..MK:n.!`
	defb 0ffh,099h,0f9h,03eh,0cdh,054h,0f0h,03fh,000h,099h,099h,03eh,0cdh,054h,0f0h,030h	; 986c  ...>.T.?...>.T.0
	defb 0ffh,033h,0fdh,02eh,0deh,0b2h,050h,01fh,001h,032h,01dh,02eh,0deh,0b2h,050h,010h	; 987c  .3....P..2....P.
	defb 0feh,077h,0fdh,0bah,09fh,0dah,049h,05fh,002h,074h,01dh,0bah,09fh,0dah,049h,058h	; 988c  .w....I_.t....IX
	defb 0fch,0e7h,0f5h,0b4h,0bfh,079h,0ech,0afh,004h,0a4h,015h,0b4h,0bfh,079h,0ech,0a8h	; 989c  .....y.......y..
	defb 0f9h,0efh,0efh,0bdh,0b7h,0fdh,06dh,05fh,009h,028h,02fh,0bdh,0b7h,0fdh,06dh,05ch	; 98ac  ......m_.(/...m\
	defb 0fbh,0ffh,0f5h,0ffh,0f3h,0fch,0e6h,0e7h,00ah,070h,035h,0ffh,0f3h,0fch,0e6h,0e4h	; 98bc  .........p5.....
	defb 0ffh,0dfh,0c4h,0b6h,07ah,0deh,0f7h,097h,03ch,050h,044h,0b6h,04ah,0deh,0f7h,094h	; 98cc  ....z...<PD.J...
	defb 0e7h,0dfh,0cfh,093h,0feh,04eh,0b5h,0dfh,024h,050h,04bh,093h,086h,04eh,0b5h,0d8h	; 98dc  .....N..$PK..N..
	defb 0e7h,0dfh,0dfh,0ffh,0ffh,0fbh,0ffh,0ffh,024h,050h,050h,06ch,001h,0fbh,0ffh,0a0h	; 98ec  ........$PPl....
	defb 0e7h,09fh,0efh,0ffh,0ffh,0ffh,0d7h,0ffh,024h,090h,028h,000h,000h,00fh,0d6h,000h	; 98fc  ........$.(.....
	defb 0efh,09fh,0ffh,0ffh,0ffh,0ffh,057h,0ffh,068h,090h,018h,000h,000h,001h,054h,000h	; 990c  ......W.h.....T.
	defb 0cfh,0bfh,0ffh,0ffh,0ffh,0ffh,037h,0ffh,048h,0a0h,000h,000h,000h,001h,034h,000h	; 991c  ......7.H.....4.
	defb 0cfh,0bfh,0ffh,0ffh,0ffh,0ffh,09fh,0ffh,048h,0a0h,000h,000h,000h,000h,098h,000h	; 992c  ........H.......
	defb 0cfh,0bfh,0ffh,0ffh,0ffh,0ffh,0dfh,0ffh,048h,0a0h,000h,000h,000h,000h,058h,000h	; 993c  ........H.....X.
	defb 0dfh,0bfh,0ffh,0ffh,0ffh,0ffh,0efh,0ffh,050h,0a0h,000h,000h,000h,000h,068h,000h	; 994c  ........P.....h.
	defb 0dfh,0ffh,0ffh,0ffh,0ffh,0ffh,0f7h,0ffh,050h,0e0h,000h,000h,000h,000h,034h,000h	; 995c  ........P.....4.
	defb 0dfh,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,050h,0a0h,000h,000h,000h,000h,03ch,000h	; 996c  ........P.....<.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,060h,040h,000h,000h,000h,000h,000h,000h	; 997c  ........`@......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h	; 998c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h	; 999c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h	; 99ac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h	; 99bc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h	; 99cc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,078h,000h,000h,000h	; 99dc  ............x...
	defb 0ffh,0ffh,0ffh,0ffh,0cfh,0ffh,0ffh,0ffh,000h,000h,077h,0e0h,0cfh,0fch,000h,000h	; 99ec  ..........w.....
	defb 0ffh,0ffh,0afh,09fh,07ch,077h,0ffh,0ffh,000h,007h,0afh,091h,07ch,077h,0c0h,000h	; 99fc  ....|w......|w..
	defb 0ffh,0f8h,078h,0ffh,033h,0dah,0bfh,0ffh,000h,038h,078h,0f9h,033h,0dah,0b8h,000h	; 9a0c  ..x.3....8x.3...
	defb 0ffh,0c3h,0e3h,0cfh,07bh,04ch,057h,0ffh,000h,043h,0e3h,0c9h,07bh,04ch,056h,000h	; 9a1c  ....{LW..C..{LV.
	defb 0ffh,0f7h,08fh,0cfh,069h,028h,00bh,0ffh,000h,077h,08fh,049h,069h,028h,00bh,080h	; 9a2c  ....i(...w.Ii(..
	defb 0ffh,0dfh,03bh,0cfh,06ch,0a4h,015h,07fh,000h,05dh,03bh,049h,06ch,0a4h,015h,040h	; 9a3c  ..;.l....];Il..@
	defb 0ffh,0dfh,0f9h,0dfh,04eh,094h,002h,0bfh,000h,0d3h,0e9h,059h,04eh,094h,002h,0a0h	; 9a4c  ....N......YN...
	defb 0ffh,09eh,079h,0deh,05ah,05eh,081h,07fh,000h,092h,049h,0dah,05ah,05eh,081h,060h	; 9a5c  ..y.Z^....I.Z^.`
	defb 0ffh,09eh,0fdh,09eh,0d9h,0cah,040h,03fh,000h,092h,09dh,09eh,0d9h,0cah,040h,030h	; 9a6c  ......@?......@0
	defb 0ffh,0bch,0fdh,096h,093h,04bh,000h,01fh,000h,0a4h,09dh,096h,093h,04bh,000h,010h	; 9a7c  .....K.......K..
	defb 0ffh,03dh,0f5h,09ah,0b9h,049h,000h,05fh,001h,025h,095h,09ah,0b9h,049h,000h,058h	; 9a8c  .=...I._.%...I.X
	defb 0ffh,03dh,0fdh,0b4h,0bdh,06dh,080h,0afh,001h,025h,03dh,0b4h,0bdh,06dh,080h,0a8h	; 9a9c  .=...m...%=..m..
	defb 0ffh,039h,0e7h,0bdh,0b7h,074h,090h,05fh,001h,029h,027h,0bdh,0b7h,074h,090h,058h	; 9aac  .9...t._.)'..t.X
	defb 0ffh,07bh,0cdh,0fdh,0f3h,02eh,0cah,0afh,001h,04ah,04dh,0fdh,0f3h,02eh,0cah,0a8h	; 9abc  .{.......JM.....
	defb 0feh,07bh,0ceh,0bfh,07bh,0b6h,055h,067h,002h,04ah,04eh,0bfh,04bh,0b6h,055h,064h	; 9acc  .{..{.Ug.JN.K.Ud
	defb 0feh,073h,0dfh,093h,0feh,0bfh,0fbh,09fh,002h,052h,053h,093h,086h,0bfh,0fbh,09ch	; 9adc  .s.......RS.....
	defb 0ffh,0f7h,0efh,0ffh,0ffh,0b3h,04fh,0dfh,003h,0d4h,028h,07ch,001h,0b3h,04fh,0d0h	; 9aec  ......O...(|..O.
	defb 0feh,07fh,0ffh,0ffh,0ffh,0bfh,07fh,0ffh,002h,05ch,018h,000h,000h,0bfh,07ch,020h	; 9afc  .........\....| 
	defb 0ffh,077h,0ffh,0ffh,0ffh,0ffh,03fh,0ffh,003h,074h,000h,000h,000h,0e1h,020h,000h	; 9b0c  .w....?..t.... .
	defb 0ffh,067h,0ffh,0ffh,0ffh,0bfh,03fh,0ffh,001h,064h,000h,000h,000h,0a1h,0a0h,000h	; 9b1c  .g....?..d......
	defb 0ffh,0efh,0ffh,0ffh,0ffh,0bfh,0bfh,0ffh,001h,0e8h,000h,000h,000h,0a0h,0a0h,000h	; 9b2c  ................
	defb 0ffh,06fh,0ffh,0ffh,0ffh,03fh,0bfh,0ffh,001h,068h,000h,000h,001h,0a0h,0a0h,000h	; 9b3c  .o...?...h......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0bfh,0ffh,001h,0f8h,000h,000h,001h,040h,0a0h,000h	; 9b4c  .............@..
	defb 0ffh,0afh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,0a8h,000h,000h,001h,0c0h,0e0h,000h	; 9b5c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0bfh,0ffh,000h,050h,000h,000h,001h,040h,0a0h,000h	; 9b6c  .........P...@..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,080h,060h,000h	; 9b7c  ..............`.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h	; 9b8c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h	; 9b9c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h	; 9bac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h	; 9bbc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h	; 9bcc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,07bh,000h,000h,000h	; 9bdc  ............{...
	defb 0ffh,0ffh,0ffh,0ffh,09ch,0ffh,0ffh,0ffh,000h,000h,078h,0e0h,09ch,0fch,000h,000h	; 9bec  ..........x.....
	defb 0ffh,0ffh,0e7h,09fh,0feh,077h,0ffh,0ffh,000h,001h,0e7h,090h,0feh,077h,080h,000h	; 9bfc  .....w.......w..
	defb 0ffh,0ffh,02ch,0ffh,02fh,03ah,0ffh,0ffh,000h,006h,02ch,0f9h,02fh,03ah,0f0h,000h	; 9c0c  ..,./:....,./:..
	defb 0ffh,0fch,079h,0afh,06eh,09ch,05fh,0ffh,000h,018h,0d9h,0a9h,06eh,09ch,05ch,000h	; 9c1c  ..y.n._.....n.\.
	defb 0ffh,0f1h,0f3h,02fh,067h,048h,08bh,0ffh,000h,023h,013h,029h,067h,048h,08bh,000h	; 9c2c  .../gH...#.)gH..
	defb 0ffh,0e7h,0e5h,02fh,076h,038h,015h,0ffh,000h,04ch,025h,029h,076h,038h,015h,080h	; 9c3c  .../v8...L%)v8..
	defb 0ffh,0ffh,0cdh,04fh,074h,028h,002h,0ffh,000h,0f0h,04dh,04bh,074h,028h,002h,0c0h	; 9c4c  ...Ot(....MKt(..
	defb 0ffh,0cfh,09dh,0deh,076h,028h,001h,07fh,000h,090h,09dh,0dah,076h,028h,001h,060h	; 9c5c  ....v(......v(.`
	defb 0ffh,0dfh,0fdh,0deh,0bch,0ach,080h,0bfh,000h,0b0h,0fdh,0deh,0bch,0ach,080h,0a0h	; 9c6c  ................
	defb 0ffh,0cfh,0bdh,056h,0b6h,068h,040h,03fh,000h,090h,0bdh,056h,0b6h,068h,040h,030h	; 9c7c  ...V.h@?...V.h@0
	defb 0ffh,0cfh,09dh,09ah,0b7h,048h,000h,05fh,000h,090h,0bdh,09ah,0b7h,048h,000h,050h	; 9c8c  .....H._.....H.P
	defb 0ffh,0cfh,095h,0b4h,0b6h,0d2h,004h,0bfh,000h,090h,095h,0b4h,0b6h,0d2h,004h,0b0h	; 9c9c  ................
	defb 0ffh,0cfh,0dfh,0bdh,0b7h,0d8h,010h,06fh,000h,090h,05fh,0bdh,0b7h,0d8h,010h,068h	; 9cac  .......o.._....h
	defb 0ffh,0cfh,0cdh,0ffh,0f6h,055h,04ah,0bfh,000h,090h,05dh,0ffh,0f6h,055h,04ah,0b8h	; 9cbc  .....UJ...]..UJ.
	defb 0ffh,0cfh,0ceh,0f6h,07eh,0feh,0d1h,06fh,000h,090h,04eh,0f6h,07eh,0feh,0d1h,068h	; 9ccc  ....~..o..N.~..h
	defb 0ffh,0efh,0efh,093h,0efh,0b3h,0eah,0e7h,000h,050h,06bh,093h,0adh,0b3h,0eah,0e4h	; 9cdc  .........Pk.....
	defb 0ffh,0e7h,0e7h,0ffh,0efh,0bah,03dh,09fh,000h,048h,028h,07ch,028h,0bah,03dh,09ch	; 9cec  ......=..H(|(.=.
	defb 0ffh,0ffh,0e7h,0ffh,0efh,07fh,0a7h,0dfh,000h,078h,02ch,000h,029h,047h,0a7h,0d0h	; 9cfc  .........x,.)G..
	defb 0ffh,0efh,0ffh,0ffh,0cfh,07fh,0ffh,0ffh,000h,028h,038h,000h,049h,040h,0fch,020h	; 9d0c  .........(8.I@. 
	defb 0ffh,0e7h,0f3h,0ffh,0deh,0ffh,0ffh,0ffh,000h,024h,014h,000h,052h,080h,000h,000h	; 9d1c  .........$..R...
	defb 0ffh,0f7h,0ffh,0ffh,0deh,0ffh,0ffh,0ffh,000h,034h,01eh,000h,052h,080h,000h,000h	; 9d2c  .........4..R...
	defb 0ffh,0f7h,0f9h,0ffh,0fdh,0ffh,0ffh,0ffh,000h,014h,00ah,000h,075h,000h,000h,000h	; 9d3c  ............u...
	defb 0ffh,0f7h,0fdh,0ffh,0ddh,0ffh,0ffh,0ffh,000h,014h,005h,000h,055h,000h,000h,000h	; 9d4c  ............U...
	defb 0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,01ch,006h,080h,066h,000h,000h,000h	; 9d5c  ............f...
	defb 0ffh,0fbh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,00ah,003h,080h,000h,000h,000h,000h	; 9d6c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,006h,000h,000h,000h,000h,000h,000h	; 9d7c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h	; 9d8c  ................

; ----------------------------------------------------------------------
; DATOS sitio_de_trabajo: Lo guardado, la figura girada y las listas de
;   geiseres: se escribe antes de leerse
;   0x9d9c..0xa4d0  (1844 bytes)
DATA_sitio_de_trabajo:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d9c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9dac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9dbc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9dcc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9ddc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9dec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9dfc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9e0c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9e1c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9e2c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9e3c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9e4c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9e5c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9e6c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9e7c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9e8c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9e9c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9eac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9ebc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9ecc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9edc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9eec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9efc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01ch,031h,062h,064h,06dh,059h	; 9f0c  ...........1bdmY
	defb 012h,02ch,018h,018h,038h,068h,008h,008h,028h,01eh,03ch,07eh,046h,004h,008h,012h	; 9f1c  .,..8h..(.<~F...
	defb 033h,07fh,03eh,073h,067h,00eh,006h,063h,073h,03eh,00ch,01ah,036h,066h,046h,07fh	; 9f2c  3.>sg..cs>..6fF.
	defb 00ch,00ch,07eh,063h,060h,07eh,001h,061h,07eh,03ch,01eh,023h,040h,05eh,063h,041h	; 9f3c  ..~c`~.a~<.#@^cA
	defb 063h,03eh,07eh,07eh,002h,004h,008h,010h,010h,018h,03eh,063h,063h,03eh,07fh,063h	; 9f4c  c>~~......>cc>.c
	defb 063h,03eh,03eh,063h,041h,063h,03dh,001h,062h,03ch,000h,000h,000h,000h,000h,000h	; 9f5c  c>>cAc=.b<......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9f6c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9f7c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9f8c  ................
	defb 000h,000h,01ch,038h,032h,032h,036h,022h,0a2h,0c1h,01ch,03ah,033h,033h,036h,021h	; 9f9c  ...8226"...:336!
	defb 0a3h,0ceh,01eh,03fh,071h,060h,060h,060h,031h,01eh,01ch,03ah,031h,031h,031h,023h	; 9fac  ...?q```1..:111#
	defb 0aeh,0cch,01eh,03eh,061h,060h,058h,061h,03fh,01eh,01eh,039h,030h,030h,034h,020h	; 9fbc  ...>a`Xa?..9004 
	defb 0a0h,0c0h,01eh,03fh,071h,060h,062h,065h,033h,01eh,061h,0a2h,062h,032h,026h,022h	; 9fcc  ...?q`be3.a.b2&"
	defb 0a3h,0c3h,008h,000h,008h,018h,018h,018h,019h,036h,002h,003h,003h,003h,023h,063h	; 9fdc  .........6....#c
	defb 047h,03eh,010h,032h,034h,028h,034h,034h,0a7h,0c3h,038h,070h,060h,060h,040h,042h	; 9fec  G>.24(44..8p``@B
	defb 0a1h,07eh,061h,0a3h,072h,036h,036h,022h,0a3h,0c3h,061h,0a3h,062h,032h,032h,026h	; 9ffc  .~a.r66"..a.b22&
	defb 0a7h,0c3h,039h,047h,0beh,081h,081h,0c3h,07eh,03ch,01ch,03ah,033h,033h,032h,024h	; a00c  ..9G....~<.:332$
	defb 0a0h,0c0h,03ch,062h,0c5h,0c5h,0c5h,0c6h,066h,03bh,01ch,039h,031h,033h,02eh,02ch	; a01c  ..<b....f;.913.,
	defb 0a5h,0c3h,03eh,07fh,063h,030h,006h,061h,079h,03eh,01bh,07eh,0d8h,098h,018h,018h	; a02c  ..>.c0.ay>.~....
	defb 038h,030h,031h,072h,062h,062h,062h,062h,072h,03ch,031h,072h,062h,062h,062h,062h	; a03c  801rbbbbr<1rbbbb
	defb 034h,018h,031h,072h,062h,06ah,06ah,06ah,03ch,018h,0c1h,0c3h,066h,02ch,018h,034h	; a04c  4.1rbjjj<...f,.4
	defb 062h,0c1h,0c6h,0c6h,04ch,02ch,008h,018h,050h,060h,07ch,0feh,0c4h,008h,010h,066h	; a05c  b...L,..P`|....f
	defb 0feh,07ch,059h,0adh,072h,032h,032h,026h,0a7h,0c3h,0c3h,000h,000h,000h,000h,000h	; a06c  .|Y.r22&........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a07c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a08c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a09c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a0ac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a0bc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a0cc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a0dc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a0ec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a0fc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a10c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a11c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a12c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a13c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a14c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a15c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a16c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a17c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a18c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a19c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a1ac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a1bc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a1cc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a1dc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a1ec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a1fc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a20c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a21c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a22c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a23c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a24c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a25c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a26c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a27c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a28c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a29c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a2ac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a2bc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a2cc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a2dc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a2ec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a2fc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a30c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a31c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a32c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a33c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a34c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a35c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a36c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a37c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a38c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a39c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a3ac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a3bc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a3cc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a3dc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a3ec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a3fc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a40c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a41c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a42c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a43c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a44c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a45c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a46c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a47c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a48c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a49c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a4ac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a4bc  ................
	defb 000h,000h,000h,000h	; a4cc

; ----------------------------------------------------------------------
; DATOS marcador: Ocho filas de 32 casillas; luego es el bufer de la sala
;   0xa4d0..0xacd0  (2048 bytes)
DATA_marcador:
	defb 07fh,0ffh,0ffh,0e7h,0ffh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh	; a4d0  ................
	defb 0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e7h,0ffh,0ffh,0ffh,0ffh,0ffh	; a4e0  ................
	defb 03fh,0ffh,0ffh,0e7h,0ffh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh	; a4f0  ?...............
	defb 0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e7h,0ffh,0ffh,0ffh,0ffh,0ffh	; a500  ................
	defb 09fh,0ffh,0ffh,0e7h,0ffh,0ffh,0ffh,0ffh,0c7h,0ffh,0ffh,0ffh,0ffh,0c7h,0ffh,0ffh	; a510  ................
	defb 0ffh,0ffh,0c7h,0ffh,0ffh,0ffh,0ffh,0ffh,0e7h,0ffh,0dbh,0ffh,0e7h,0ffh,0ffh,0ffh	; a520  ................
	defb 04fh,0ffh,0ffh,0e7h,0ffh,0ffh,0ffh,0ffh,029h,0ffh,0ffh,0ffh,0ffh,029h,0ffh,0ffh	; a530  O.......)....)..
	defb 0ffh,0ffh,029h,0ffh,0ffh,0ffh,0ffh,0ffh,099h,0ffh,0b5h,0ffh,099h,0ffh,0ffh,0ffh	; a540  ..).............
	defb 0e7h,0ffh,0ffh,0c3h,0ffh,0ffh,0ffh,0f8h,0c6h,03fh,0ffh,0ffh,0f8h,0c6h,03fh,0ffh	; a550  .........?....?.
	defb 0ffh,0f8h,0c6h,03fh,0ffh,0ffh,0ffh,0ffh,05ah,0feh,05ah,07fh,05ah,0ffh,0ffh,0ffh	; a560  ...?....Z.Z.Z...
	defb 0a1h,0ffh,0ffh,0dbh,0ffh,0ffh,0feh,027h,003h,0c4h,07fh,0feh,027h,003h,0c4h,07fh	; a570  .......'....'...
	defb 0feh,027h,003h,0c4h,07fh,0ffh,0ffh,0feh,0a5h,079h,0a5h,09eh,0a5h,07fh,0ffh,0ffh	; a580  .'.......y......
	defb 0a0h,07fh,0ffh,099h,0ffh,0ffh,0f9h,01ch,010h,07ah,0bfh,0f9h,01ch,010h,07ah,0bfh	; a590  .........z....z.
	defb 0f9h,01ch,010h,07ah,0bfh,0ffh,0ffh,0f9h,0c3h,083h,0c3h,0c1h,0c3h,09fh,0ffh,0ffh	; a5a0  ...z............
	defb 0a0h,01fh,0ffh,03ch,0ffh,0ffh,0f0h,000h,07ch,000h,0dfh,0f0h,000h,07ch,000h,0dfh	; a5b0  ...<....|....|..
	defb 0f0h,000h,07ch,000h,0dfh,0ffh,0feh,000h,024h,000h,024h,000h,024h,000h,0ffh,0ffh	; a5c0  ..|.....$.$.$...
	defb 0a0h,003h,0fch,066h,03fh,0ffh,0e0h,07fh,0ffh,0fch,02fh,0e0h,07fh,0ffh,0fch,02fh	; a5d0  ...f?...../..../
	defb 0e0h,07fh,0ffh,0fch,02fh,0ffh,0f8h,000h,05ah,000h,05ah,000h,05ah,000h,01fh,0ffh	; a5e0  ..../...Z.Z.Z...
	defb 0a0h,000h,000h,081h,001h,0ffh,0c3h,0ffh,0ffh,0ffh,0c7h,0c3h,0ffh,0ffh,0ffh,0c7h	; a5f0  ................
	defb 0c3h,0ffh,0ffh,0ffh,0c7h,0ffh,0f0h,03ch,000h,03ch,000h,03ch,000h,07eh,00fh,0ffh	; a600  .......<.<.<.~..
	defb 0a0h,000h,000h,018h,000h,00fh,08fh,000h,000h,000h,0e3h,08fh,000h,000h,000h,0e3h	; a610  ................
	defb 08fh,000h,000h,000h,0e3h,0ffh,0e1h,0dbh,083h,0dbh,083h,0dbh,083h,0bdh,087h,0ffh	; a620  ................
	defb 0d0h,000h,018h,03ch,018h,003h,01eh,000h,000h,000h,071h,01eh,000h,000h,000h,071h	; a630  ...<......q....q
	defb 01eh,000h,000h,000h,071h,0ffh,0e3h,0c3h,0c7h,0c3h,0c7h,0c3h,0c7h,081h,0c7h,0ffh	; a640  ....q...........
	defb 0d0h,000h,019h,0ffh,098h,000h,0beh,000h,000h,000h,078h,0beh,000h,000h,000h,078h	; a650  ..........x....x
	defb 0beh,000h,000h,000h,071h,0ffh,0c6h,03ch,06ch,03ch,06ch,03ch,06ch,07ch,063h,0ffh	; a660  ....q..<l<l<l|c.
	defb 0d0h,01fh,0c3h,0ffh,0c3h,0f0h,07fh,000h,000h,000h,0fch,07fh,000h,000h,000h,0fch	; a670  ................
	defb 07fh,000h,000h,000h,0f8h,0ffh,0c5h,0ffh,0abh,0ffh,028h,0ffh,0abh,0ffh,0a3h,0ffh	; a680  ..........(.....
	defb 0d0h,07fh,0f0h,0ffh,00fh,0fch,03fh,0ffh,0ffh,0ffh,0feh,03fh,0ffh,0ffh,0ffh,0feh	; a690  ......?....?....
	defb 03fh,0ffh,0ffh,0ffh,0f8h,0ffh,0cbh,0ffh,0c7h,0ffh,081h,0ffh,0c7h,0ffh,0d3h,0ffh	; a6a0  ?...............
	defb 0d0h,0ffh,0ffh,0ffh,0ffh,0ffh,01fh,0ffh,0ffh,0ffh,0fbh,01fh,0ffh,0ffh,0ffh,0fbh	; a6b0  ................
	defb 01fh,0ffh,0ffh,0ffh,0f8h,0ffh,087h,0ffh,0ffh,0ffh,0c3h,0ffh,0ffh,0ffh,0e1h,0ffh	; a6c0  ................
	defb 0d1h,0f1h,0cfh,0bfh,0f7h,0bch,08fh,09fh,0ffh,0f9h,0f1h,08eh,01fh,0ffh,0f8h,071h	; a6d0  ...............q
	defb 08eh,01fh,0ffh,0f8h,0f1h,0fch,027h,0ffh,0ffh,0ffh,0c3h,0ffh,0ffh,0ffh,0e4h,03fh	; a6e0  ......'........?
	defb 0d1h,0c3h,092h,001h,07bh,016h,047h,00fh,0ffh,0f0h,0e3h,0c7h,00fh,0ffh,0f0h,0e3h	; a6f0  ....{.G.........
	defb 0c7h,00fh,0ffh,0f0h,0e1h,0c1h,0efh,0ffh,0ffh,0ffh,0c3h,0ffh,0ffh,0ffh,0f7h,08fh	; a700  ................
	defb 0d3h,087h,080h,03ch,0b5h,00eh,022h,023h,0dbh,0c4h,043h,0c2h,023h,0dbh,0c4h,0c3h	; a710  ...<.."#..C.#...
	defb 0c2h,023h,0dbh,0c4h,043h,0fch,02fh,000h,000h,000h,0c3h,000h,000h,000h,0f4h,03fh	; a720  .#..C./........?
	defb 0d3h,08dh,000h,076h,001h,01fh,030h,078h,03ch,01eh,003h,0c0h,078h,03ch,01eh,003h	; a730  ...v..0x<...x<..
	defb 0c0h,078h,03ch,01eh,003h,0ffh,08eh,000h,000h,000h,066h,000h,000h,000h,071h,0ffh	; a740  .x<.......f...q.
	defb 0d3h,009h,001h,0e3h,080h,015h,058h,020h,0ffh,004h,01bh,0d8h,020h,0ffh,004h,01bh	; a750  ......X .... ...
	defb 0d8h,020h,0ffh,004h,01bh,0ffh,0ceh,000h,000h,000h,066h,000h,000h,000h,073h,0ffh	; a760  . ........f...s.
	defb 0d7h,058h,00fh,0d2h,0f0h,00ah,09eh,003h,0ffh,0c0h,03dh,0beh,003h,0ffh,0c0h,03dh	; a770  .X........=....=
	defb 0beh,003h,0ffh,0c0h,03dh,0ffh,0cfh,000h,000h,000h,0e7h,000h,000h,000h,0f3h,0ffh	; a780  ....=...........
	defb 0d7h,0f2h,07eh,0a0h,02ch,000h,08fh,0cfh,0ffh,0f4h,03fh,0f9h,0cfh,0ffh,0f4h,03fh	; a790  ..~.,.....?....?
	defb 0f9h,0cfh,0ffh,0f4h,03fh,0ffh,0c7h,0ffh,0ffh,0ffh,0e7h,0ffh,0ffh,0ffh,0e3h,0ffh	; a7a0  ....?...........
	defb 0d7h,034h,0edh,000h,011h,041h,0afh,0ffh,0ffh,0fah,03fh,0f9h,0ffh,0ffh,0fah,03fh	; a7b0  .4...A....?....?
	defb 0f9h,0bfh,0ffh,0fah,03fh,0ffh,0e7h,0ffh,0ffh,0ffh,0e7h,0ffh,0ffh,0ffh,0e7h,0ffh	; a7c0  ....?...........
	defb 0d7h,0e0h,000h,000h,000h,00dh,0a6h,03fh,0ffh,0fdh,01fh,0f3h,07fh,0ffh,0fdh,01fh	; a7d0  .......?........
	defb 0f3h,07fh,0ffh,0fdh,01fh,0ffh,0e3h,0ffh,0ffh,0ffh,0e7h,0ffh,0ffh,0ffh,0c7h,0ffh	; a7e0  ................
	defb 0b7h,0a0h,000h,000h,000h,003h,0c0h,07eh,038h,0feh,09fh,0f2h,07fh,047h,0fdh,01fh	; a7f0  .......~8....G..
	defb 0f3h,07dh,08bh,0fdh,01fh,0ffh,0f1h,0ffh,0ffh,0ffh,0e7h,0ffh,0e7h,0ffh,08fh,0ffh	; a800  .}..............
	defb 037h,0c0h,000h,000h,000h,001h,0d0h,0f3h,096h,03eh,09fh,0f4h,07eh,0f8h,0feh,09fh	; a810  7........>..~...
	defb 0f0h,0fah,045h,07eh,09fh,0ffh,0f8h,0ffh,0ffh,0ffh,0e7h,0ffh,0b9h,0ffh,01fh,0ffh	; a820  ..E~............
	defb 0b7h,0e0h,000h,000h,000h,003h,0d0h,0eeh,05dh,09eh,09fh,0f4h,0fbh,0d4h,03eh,09fh	; a830  ........].....>.
	defb 0f0h,0ech,020h,0beh,09fh,0ffh,0feh,03fh,0ffh,0ffh,0dbh,0ffh,050h,0fch,07fh,0ffh	; a840  .. ....?....P...
	defb 0d7h,0d0h,000h,000h,000h,007h,0d1h,0fbh,09bh,00fh,04fh,0e8h,0f3h,0f8h,05eh,08fh	; a850  ..........O...^.
	defb 0e0h,0f9h,000h,02eh,08fh,0ffh,0ffh,00bh,0ffh,0ffh,03ch,0ffh,0e8h,0f0h,0ffh,0ffh	; a860  ..........<.....
	defb 0d3h,0a0h,000h,000h,000h,005h,0d1h,0dfh,01fh,08fh,04fh,0e8h,0dfh,0edh,08fh,04fh	; a870  ..........O....O
	defb 0e9h,0f4h,0a9h,01fh,04fh,0ffh,0fch,03fh,0ffh,0ffh,0dbh,0ffh,07ch,0fch,03fh,0ffh	; a880  ....O..?....|.?.
	defb 0ebh,0c0h,000h,000h,000h,002h,0d1h,0dch,0ach,027h,04fh,0e9h,0bfh,0ffh,0dfh,04fh	; a890  .........'O....O
	defb 0e9h,0dah,010h,0a7h,04fh,0ffh,0f8h,0ffh,0ffh,0ffh,0e7h,0ffh,0c1h,0ffh,01fh,0ffh	; a8a0  ....O...........
	defb 0ebh,080h,000h,000h,000h,000h,0d1h,0ffh,02fh,003h,04fh,0e9h,0bfh,0feh,0afh,04fh	; a8b0  ......../.O....O
	defb 0e9h,0dch,055h,00fh,04fh,0ffh,0f1h,0ffh,0ffh,0ffh,0e7h,0feh,0ffh,0ffh,08fh,0ffh	; a8c0  ..U.O...........
	defb 0f3h,080h,000h,000h,000h,001h,0d1h,0beh,046h,063h,04fh,0e9h,0ffh,0feh,0ffh,04fh	; a8d0  ........FcO....O
	defb 0e9h,0aah,0aah,08bh,04fh,0ffh,0f3h,0ffh,0ffh,0ffh,0e7h,0fdh,0ebh,0bfh,0cfh,0ffh	; a8e0  ....O...........
	defb 0f3h,060h,000h,000h,000h,00bh,0d1h,0b3h,0c3h,097h,046h,0d1h,0ffh,0f9h,0ffh,046h	; a8f0  .`........F....F
	defb 0d1h,0c7h,067h,057h,047h,0ffh,0e3h,0ffh,0e9h,0ffh,0e7h,0fdh,0d7h,0bfh,0c7h,0ffh	; a900  ..gWG...........
	defb 0fbh,080h,000h,000h,000h,003h,051h,0f0h,018h,013h,046h,0d1h,0ffh,0c0h,0ffh,046h	; a910  ......Q...F....F
	defb 0d1h,076h,0c3h,08fh,047h,0ffh,0e3h,0ffh,0e9h,0ffh,0e7h,0fbh,0e5h,09fh,0c7h,0ffh	; a920  .v..G...........
	defb 0fbh,040h,000h,000h,000h,005h,011h,0d3h,0c7h,097h,044h,051h,0f8h,000h,03fh,044h	; a930  .@........DQ..?D
	defb 051h,0dch,000h,0f3h,047h,0ffh,0e3h,0ffh,0ffh,0ffh,0e7h,0fdh,0abh,09fh,0c7h,0ffh	; a940  Q...G...........
	defb 0ffh,080h,000h,000h,000h,003h,011h,0f9h,0efh,02fh,044h,051h,0f3h,0abh,0bfh,044h	; a950  ........./DQ...D
	defb 051h,0bbh,086h,047h,047h,0ffh,0e3h,0ffh,0f3h,0ffh,0e7h,0fbh,0d9h,09fh,0c7h,0ffh	; a960  Q..GG...........
	defb 0ffh,080h,000h,000h,000h,005h,051h,0aah,07ch,0abh,046h,0d1h,0b1h,0efh,03bh,046h	; a970  ......Q.|.F...;F
	defb 0d1h,0d4h,001h,037h,047h,0ffh,0c3h,0ffh,0c0h,0ffh,0e7h,0f9h,08bh,09fh,0c7h,0ffh	; a980  ...7G...........
	defb 0ffh,080h,000h,000h,000h,003h,0d1h,0aah,028h,0abh,046h,0d1h,0b3h,0cfh,0bbh,046h	; a990  ........(.F....F
	defb 0d1h,0b1h,086h,02fh,047h,0d7h,0d3h,0ffh,0a0h,03fh,0e7h,0f9h,097h,09fh,0c7h,0ffh	; a9a0  .../G....?......
	defb 0ffh,0e0h,000h,000h,000h,00bh,0e8h,0f6h,028h,0dah,08fh,0e8h,099h,0c6h,073h,04fh	; a9b0  ........(.....sO
	defb 0e8h,0f7h,04bh,09eh,083h,039h,093h,0feh,0c0h,01fh,0e7h,0f9h,053h,09fh,0c7h,0ffh	; a9c0  ..K..9......S...
	defb 0ffh,0c0h,000h,000h,000h,007h,0e8h,0d5h,0e7h,056h,08fh,0e8h,0d8h,020h,076h,08fh	; a9d0  .........V... v.
	defb 0e8h,0aah,085h,026h,080h,0feh,033h,0ffh,080h,01fh,0e7h,0fbh,026h,09fh,0c7h,0ffh	; a9e0  ...&..3.....&...
	defb 0ffh,0c0h,000h,000h,000h,00ah,0e8h,0fch,060h,07eh,08fh,0e8h,0fch,020h,01eh,08fh	; a9f0  ........`~... ..
	defb 0e8h,0a8h,000h,02eh,087h,039h,093h,0fdh,002h,00fh,0e7h,0f9h,025h,09fh,0c7h,0ffh	; aa00  .....9......%...
	defb 0ffh,0e0h,000h,000h,000h,001h,0e8h,0f6h,0c8h,0deh,08fh,0e8h,0d4h,020h,056h,08fh	; aa10  ............. V.
	defb 0e8h,0dch,000h,076h,08fh,0d7h,0d3h,0fdh,080h,08fh,0e7h,0fbh,054h,09fh,0c7h,0ffh	; aa20  ...v........T...
	defb 0ffh,0a0h,000h,000h,000h,003h,0d0h,0f2h,0c0h,09eh,08fh,0e8h,0f4h,040h,05eh,08fh	; aa30  .............@^.
	defb 0e8h,0dch,000h,05eh,08fh,0ffh,0c3h,0fbh,001h,007h,0e7h,0f9h,049h,09fh,0c7h,0ffh	; aa40  ...^........I...
	defb 0ffh,080h,000h,000h,000h,005h,0d0h,076h,06ch,0ddh,01fh,0f4h,07ah,068h,03dh,01fh	; aa50  .......vl...zh=.
	defb 0f4h,06ch,028h,0adh,00fh,0ffh,0c3h,0fbh,082h,087h,0e7h,0f9h,089h,0dfh,0c7h,0ffh	; aa60  .l(.............
	defb 0ffh,0c0h,000h,000h,000h,000h,0d0h,079h,0bbh,03dh,01fh,0f4h,07ah,030h,0bdh,01fh	; aa70  .......y.=..z0..
	defb 0f4h,05ah,010h,0b5h,01fh,0ffh,0e3h,0fbh,005h,007h,0e7h,0f9h,095h,09fh,0c7h,0ffh	; aa80  .Z..............
	defb 0ffh,080h,000h,000h,000h,002h,0c0h,078h,010h,03dh,01fh,0f4h,078h,000h,03dh,01fh	; aa90  .......x.=..x.=.
	defb 0f4h,07ah,000h,02dh,01fh,0ffh,0e3h,0fah,080h,007h,0e7h,0fbh,052h,09fh,0c7h,0ffh	; aaa0  .z.-........R...
	defb 0ffh,0c0h,000h,000h,000h,000h,080h,03dh,07dh,07ah,01fh,0f4h,03ch,030h,07ah,01fh	; aab0  .......=}z..<0z.
	defb 0f4h,02dh,010h,07ah,01fh,0ffh,0e3h,0fbh,040h,007h,0e7h,0f9h,023h,0dfh,0c7h,0ffh	; aac0  .-.z....@...#...
	defb 0ffh,0c0h,000h,000h,000h,005h,098h,03fh,0bbh,0fah,01fh,0f0h,03ch,07ch,07ah,01fh	; aad0  .......?....<|z.
	defb 0f0h,03ch,078h,05ah,01fh,0dfh,0e3h,0fbh,081h,007h,0e7h,0f9h,024h,09fh,0c7h,0ffh	; aae0  .<xZ........$...
	defb 0ffh,0f0h,000h,000h,000h,009h,0bdh,01dh,002h,074h,05eh,0f4h,01ch,000h,074h,05eh	; aaf0  .........t^...t^
	defb 0f4h,01eh,020h,0d4h,01fh,0dfh,0e3h,0fbh,040h,087h,0e7h,0fbh,054h,09fh,0c7h,0ffh	; ab00  .. .....@...T...
	defb 0ffh,0e0h,000h,000h,000h,009h,0bdh,01eh,0b8h,0f4h,06eh,0ech,01eh,030h,0f4h,06eh	; ab10  ..........n..0.n
	defb 0ech,01fh,011h,0b4h,01fh,0dfh,0e3h,0fbh,0a0h,007h,0e7h,0f9h,089h,09fh,0c7h,0ffh	; ab20  ................
	defb 0ffh,0e8h,000h,000h,000h,00bh,0fdh,00fh,081h,0e8h,06eh,0ech,00fh,001h,0e8h,06eh	; ab30  ..........n....n
	defb 0ech,00fh,083h,0e8h,01eh,08bh,0e3h,0fdh,0c0h,00fh,0e7h,0f9h,049h,09fh,0c7h,0ffh	; ab40  ............I...
	defb 0ffh,0f4h,001h,000h,000h,00bh,0fdh,00fh,0d3h,0e8h,034h,058h,00fh,093h,0e8h,034h	; ab50  ..........4X...4
	defb 058h,00fh,0c7h,0e8h,01fh,027h,0e3h,0fdh,0a8h,00fh,0e7h,0f9h,052h,09fh,0c7h,0ffh	; ab60  X....'......R...
	defb 0ffh,0f4h,001h,000h,000h,097h,0fdh,007h,0ffh,0d0h,0d9h,036h,007h,0ffh,0d0h,0d9h	; ab70  ...........6....
	defb 036h,007h,0ffh,0d0h,00ch,071h,0c3h,0feh,0f0h,01fh,0e7h,0f9h,022h,09fh,0c3h,0ffh	; ab80  6....q......"...
	defb 0ffh,0fch,081h,082h,002h,02fh,0fdh,003h,0ffh,0a0h,063h,08ch,003h,0ffh,0a0h,063h	; ab90  ...../....c....c
	defb 08ch,003h,0ffh,0a0h,003h,076h,003h,0ffh,09dh,03fh,0e7h,0fdh,054h,09fh,0c3h,0ffh	; aba0  .....v...?..T...
	defb 0ffh,0feh,0d1h,072h,003h,0bfh,0fah,001h,0ffh,040h,019h,030h,001h,0ffh,040h,019h	; abb0  ...r.....@.0..@.
	defb 030h,001h,0ffh,040h,00eh,023h,083h,0ffh,0e0h,0ffh,0e7h,0fdh,089h,0bfh,0c3h,0ffh	; abc0  0..@.#..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0f7h,0fah,000h,07ch,001h,0e4h,04fh,000h,07ch,001h,0e4h	; abd0  ........|..O.|..
	defb 04fh,000h,07ch,000h,001h,054h,003h,0ffh,0ffh,0ffh,0e7h,0ffh,0ffh,0efh,0c1h,0ffh	; abe0  O.|..T..........
	defb 0ffh,0ffh,0ffh,0fch,07fh,0efh,0f4h,000h,000h,000h,018h,030h,000h,000h,000h,018h	; abf0  ...........0....
	defb 030h,000h,000h,000h,007h,057h,003h,0ffh,0ffh,0ffh,0e7h,0ffh,081h,047h,0c1h,0ffh	; ac00  0....W.......G..
	defb 0ffh,0ffh,0ffh,0fch,07fh,0cfh,0e8h,000h,038h,000h,000h,000h,000h,038h,000h,000h	; ac10  ........8....8..
	defb 000h,000h,038h,000h,002h,0dah,019h,0ffh,0ffh,0ffh,0c3h,0ffh,0f1h,0efh,098h,0ffh	; ac20  ..8.............
	defb 0ffh,0ffh,0ffh,0f8h,03fh,0a7h,080h,031h,010h,018h,0c0h,000h,031h,010h,018h,080h	; ac30  ....?..1....1...
	defb 000h,031h,010h,018h,0c0h,08ch,03dh,0ffh,0ffh,0ffh,0dbh,0feh,000h,03fh,0bch,07fh	; ac40  .1....=......?..
	defb 0ffh,0ffh,0ffh,0e1h,000h,000h,001h,0feh,040h,0ffh,038h,001h,0feh,040h,0ffh,038h	; ac50  ........@.8..@.8
	defb 001h,0feh,040h,0ffh,038h,000h,02ch,0ffh,0ffh,0ffh,0bdh,0ffh,0ffh,0ffh,02ch,03fh	; ac60  ..@.8.,.......,?
	defb 0ffh,0ffh,0ffh,003h,080h,000h,07fh,0ffh,0a3h,0ffh,0c6h,087h,0ffh,0a3h,0ffh,0c7h	; ac70  ................
	defb 007h,0ffh,0a3h,0ffh,0c3h,0a1h,018h,07fh,0ffh,0ffh,03ch,0fdh,0c0h,01fh,018h,08ch	; ac80  ..........<.....
	defb 0ffh,0ffh,0ffh,0f3h,09fh,0ffh,0ffh,0ffh,0d7h,0ffh,0f8h,03fh,0ffh,0d7h,0ffh,0f8h	; ac90  ...........?....
	defb 03fh,0ffh,0d7h,0ffh,0fch,007h,0c3h,01bh,0ffh,0f4h,099h,03dh,070h,01fh,0c3h,0e1h	; aca0  ?..........=p...
	defb 0ffh,0ffh,0ffh,0fdh,07fh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh	; acb0  ................
	defb 0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; acc0  ................

; ----------------------------------------------------------------------
; DATOS colores_del_marcador: -
;   0xacd0..0xadd0  (256 bytes)
DATA_colores_del_marcador:
	defb 038h,038h,078h,070h,078h,078h,078h,078h,070h,078h,078h,038h,078h,078h,078h,078h	; acd0  88xpxxxxpxx8xxxx
	defb 038h,070h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h	; ace0  8pxxxxxxxxxxxxxx
	defb 038h,038h,038h,070h,078h,078h,078h,060h,068h,078h,078h,038h,060h,068h,078h,078h	; acf0  888pxxx`hxx8`hxx
	defb 038h,060h,068h,078h,038h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,038h	; ad00  8`hx8xxxxxxxxxx8
	defb 038h,030h,030h,030h,030h,030h,078h,078h,078h,078h,038h,078h,078h,078h,078h,038h	; ad10  800000xxxx8xxxx8
	defb 070h,078h,078h,078h,078h,078h,078h,068h,028h,060h,038h,068h,028h,060h,078h,078h	; ad20  pxxxxxxh(`8h(`xx
	defb 038h,030h,032h,032h,032h,030h,078h,070h,070h,070h,078h,078h,078h,028h,028h,078h	; ad30  802220xpppxxx((x
	defb 078h,070h,070h,070h,078h,078h,078h,038h,038h,038h,038h,008h,048h,038h,038h,038h	; ad40  xpppxxx8888.H888
	defb 078h,030h,032h,032h,032h,030h,078h,030h,030h,030h,078h,078h,030h,030h,030h,078h	; ad50  x02220x000xx000x
	defb 078h,030h,030h,070h,078h,070h,078h,048h,028h,068h,038h,008h,030h,048h,038h,038h	; ad60  x00pxpxH(h8.0H88
	defb 078h,030h,032h,032h,032h,030h,078h,030h,030h,030h,078h,078h,030h,030h,030h,078h	; ad70  x02220x000xx000x
	defb 078h,030h,030h,030h,078h,078h,078h,048h,028h,068h,038h,008h,070h,048h,038h,038h	; ad80  x000xxxH(h8.pH88
	defb 078h,030h,032h,032h,032h,030h,078h,038h,030h,038h,038h,078h,078h,030h,078h,078h	; ad90  x02220x8088xx0xx
	defb 078h,078h,030h,078h,078h,070h,078h,048h,028h,068h,038h,008h,078h,048h,038h,038h	; ada0  xx0xxpxH(h8.xH88
	defb 078h,078h,078h,038h,038h,038h,038h,038h,038h,038h,038h,038h,078h,078h,078h,078h	; adb0  xxx888888888xxxx
	defb 078h,078h,078h,078h,078h,078h,078h,078h,028h,038h,038h,038h,048h,048h,038h,038h	; adc0  xxxxxxxx(888HH88

; ======================================================================
; CODIGO 0xadd0..0xae00  (48 bytes)
; ======================================================================


pide_la_clave:		; Y no sigue hasta que vale
	ld hl,0ae17h		;add0   ; la clave escrita
	push hl			;add3   ; guarda HL: el bucle lo gasta
	ld de,0ae18h		;add4
	ld bc,0000dh		;add7   ; 13 bytes
	ld (hl),020h		;adda   ; 0x20, en la clave escrita
	ldir		;addc   ; copia la clave escrita
	pop hl			;adde   ; HL otra vez: 14 vueltas
	ld b,00eh		;addf   ; 14 vueltas
pide_la_clave_1:
	push bc			;ade1   ; guarda BC mientras llama a escribe_los_textos y pide_una_letra
	push hl			;ade2   ; guarda HL mientras llama a escribe_los_textos y pide_una_letra
	ld ix,0ae00h		;ade3   ; Y lo que se va escribiendo
	call escribe_los_textos		;ade7   ; columna, linea y texto, hasta un 0xFF
pide_la_clave_2:
	call pide_una_letra		;adea   ; recorre el teclado
	and a			;aded   ; es cero? (recorre el teclado)
	jr z,pide_la_clave_2		;adee   ; si: atras, a 0xADEA: recorre el teclado
	pop hl			;adf0   ; HL otra vez, como en 0xADE2
	pop bc			;adf1   ; BC otra vez, como en 0xADE1
	cp 00dh		;adf2   ; 0x0D?
	jr z,pide_la_clave_3		;adf4   ; si: adelante, a 0xADFA: EVAMARIASEFUE, o el truco, POFAVO
	ld (hl),a			;adf6   ; lo guarda donde apunta HL
	inc hl			;adf7   ; HL al byte siguiente, para la proxima
	djnz pide_la_clave_1		;adf8   ; repite desde 0xADE1, 14 vueltas: Y lo que se va escribiendo
pide_la_clave_3:
	call mira_la_clave		;adfa   ; EVAMARIASEFUE, o el truco, POFAVO
	ret c			;adfd   ; sale de pide_la_clave si mira_la_clave vuelve con C
	jr pide_la_clave		;adfe   ; Y no sigue hasta que vale

; ----------------------------------------------------------------------
; DATOS textos_de_la_clave: Y lo que se va escribiendo
;   0xae00..0xae27  (39 bytes)
DATA_textos_de_la_clave:
	defb 008h,008h,007h,043h,04ch,041h,056h,045h,020h,044h,045h,020h,041h,043h,043h,045h	; ae00  ...CLAVE DE ACCE
	defb 053h,04fh,020h,0a0h,009h,00ah,047h,031h,032h,033h,034h,035h,036h,037h,038h,039h	; ae10  SO ...G123456789
	defb 041h,042h,043h,044h,045h,0a0h,0ffh	; ae20

; ======================================================================
; CODIGO 0xae27..0xae5e  (55 bytes)
; ======================================================================


mira_la_clave:		; EVAMARIASEFUE, o el truco, POFAVO
	ld hl,0ae5eh		;ae27   ; POFAVO y EVAMARIASEFUE
	ld a,002h		;ae2a
mira_la_clave_1:
	ex af,af'			;ae2c   ; guarda A en el otro juego: la clave escrita
	push hl			;ae2d   ; guarda HL mientras llama a compara_catorce
	ld de,0ae17h		;ae2e   ; la clave escrita
	call compara_catorce		;ae31   ; -
	pop hl			;ae34   ; HL otra vez, como en 0xAE2D
	jr c,mira_la_clave_2		;ae35   ; si: adelante, a 0xAE41: un ret al principio de la que quita energia
	ld bc,00011h		;ae37   ; 17: para sumarlo
	add hl,bc			;ae3a   ; HL + 17: para sumarlo
	ex af,af'			;ae3b   ; recupera el A guardado
	dec a			;ae3c
	jr nz,mira_la_clave_1		;ae3d   ; no: atras, a 0xAE2C: la clave escrita
	and a			;ae3f   ; sale sin acarreo, y con Z si A es cero
	ret			;ae40   ; sale con Z si A es cero, y sin acarreo de mira_la_clave
mira_la_clave_2:
	ex af,af'			;ae41   ; guarda A en el otro juego
	cp 002h		;ae42   ; 2?
	jr nz,mira_la_clave_3		;ae44   ; no: adelante, a 0xAE4E: con acarreo: la clave vale
	ld a,0c9h		;ae46   ; 0xC9, para un ret al principio de la que quita energia
	ld (02f59h),a		;ae48   ; un ret al principio de la que quita energia
	ld (03865h),a		;ae4b   ; y otro en la que cansa: ya no hay manera de perderla
mira_la_clave_3:
	scf			;ae4e   ; con acarreo: la clave vale
	ret			;ae4f   ; sale con acarreo de mira_la_clave
compara_catorce:		; -
	ld b,00eh		;ae50   ; 14 vueltas
compara_catorce_1:
	ld a,(de)			;ae52   ; lee el byte que toca
	cp (hl)			;ae53
	jr nz,compara_catorce_2		;ae54   ; no: adelante, a 0xAE5C
	inc hl			;ae56   ; HL al byte siguiente, para la proxima
	inc de			;ae57   ; DE al byte siguiente, para la proxima
	djnz compara_catorce_1		;ae58   ; repite desde 0xAE52, 14 vueltas
	scf			;ae5a   ; acarreo: compara_catorce dice que no
	ret			;ae5b   ; sale con acarreo de compara_catorce
compara_catorce_2:
	and a			;ae5c   ; sale sin acarreo, y con Z si A es cero
	ret			;ae5d   ; sale con Z si A es cero, y sin acarreo de compara_catorce

; ----------------------------------------------------------------------
; DATOS claves: POFAVO y EVAMARIASEFUE
;   0xae5e..0xae80  (34 bytes)
DATA_claves:
	defb 050h,04fh,046h,041h,056h,04fh,020h,020h,020h,020h,020h,020h,020h,020h,000h,001h	; ae5e  POFAVO        ..
	defb 002h,045h,056h,041h,04dh,041h,052h,049h,041h,053h,045h,046h,055h,045h,020h,080h	; ae6e  .EVAMARIASEFUE .
	defb 001h,002h	; ae7e

; ======================================================================
; CODIGO 0xae80..0xaea7  (39 bytes)
; ======================================================================


pide_una_letra:		; Recorre el teclado
	call espera_a_que_sueltes		;ae80   ; todas
pide_una_letra_1:
	ld hl,0aea7h		;ae83   ; bit y letra de cada tecla
	ld bc,00900h		;ae86
pide_una_letra_2:
	ld d,008h		;ae89
pide_una_letra_3:
	ld a,c			;ae8b
	in a,(0aah)		;ae8c   ; que fila del teclado
	and 0f0h		;ae8e   ; A: solo los bits de 0xF0
	add a,c			;ae90
	out (0aah),a		;ae91   ; que fila del teclado
	in a,(0a9h)		;ae93   ; la fila del teclado
	and (hl)			;ae95   ; A, solo lo comun con bit y letra de cada tecla
	inc hl			;ae96   ; HL al byte siguiente de bit y letra de cada tecla
	jr z,pide_una_letra_4		;ae97   ; si: adelante, a 0xAEA2: la letra pulsada
	inc hl			;ae99   ; HL al byte siguiente de bit y letra de cada tecla
	dec d			;ae9a
	jr nz,pide_una_letra_3		;ae9b   ; no: atras, a 0xAE8B: que fila del teclado
	inc c			;ae9d
	djnz pide_una_letra_2		;ae9e   ; repite desde 0xAE89, B vueltas: que fila del teclado
	jr pide_una_letra_1		;aea0   ; atras, a 0xAE83: bit y letra de cada tecla
pide_una_letra_4:
	ld a,(hl)			;aea2   ; lee bit y letra de cada tecla
	ld (0af61h),a		;aea3   ; guarda la letra pulsada
	ret			;aea6   ; fin de pide_una_letra

; ----------------------------------------------------------------------
; DATOS teclas_para_escribir: Bit y letra de cada tecla
;   0xaea7..0xaf61  (186 bytes)
DATA_teclas_para_escribir:
	defb 001h,030h,002h,031h,004h,032h,008h,033h,010h,034h,020h,035h,040h,036h,080h,037h	; aea7  .0.1.2.3.4 5@6.7
	defb 001h,038h,002h,039h,004h,000h,008h,000h,010h,000h,020h,000h,040h,000h,080h,000h	; aeb7  .8.9...... .@...
	defb 001h,000h,002h,000h,004h,000h,008h,000h,010h,000h,020h,000h,040h,041h,080h,042h	; aec7  .......... .@A.B
	defb 001h,043h,002h,044h,004h,045h,008h,046h,010h,047h,020h,048h,040h,049h,080h,04ah	; aed7  .C.D.E.F.G H@I.J
	defb 001h,04bh,002h,04ch,004h,04dh,008h,04eh,010h,04fh,020h,050h,040h,051h,080h,052h	; aee7  .K.L.M.N.O P@Q.R
	defb 001h,053h,002h,054h,004h,055h,008h,056h,010h,057h,020h,058h,040h,059h,080h,05ah	; aef7  .S.T.U.V.W X@Y.Z
	defb 001h,000h,002h,000h,004h,000h,008h,000h,010h,000h,020h,000h,040h,000h,080h,000h	; af07  .......... .@...
	defb 001h,000h,002h,000h,004h,000h,008h,000h,010h,000h,020h,000h,040h,000h,080h,00dh	; af17  .......... .@...
	defb 001h,020h,002h,000h,004h,000h,008h,000h,010h,000h,020h,000h,040h,000h,080h,000h	; af27  . ........ .@...
	defb 000h,05ah,058h,043h,056h,041h,053h,044h,046h,047h,051h,057h,045h,052h,054h,031h	; af37  .ZXCVASDFGQWERT1
	defb 032h,033h,034h,035h,030h,039h,038h,037h,036h,050h,04fh,049h,055h,059h,00dh,04ch	; af47  234509876POIUY.L
	defb 04bh,04ah,048h,020h,000h,04dh,04eh,042h,000h,000h	; af57  KJH .MNB..

; ----------------------------------------------------------------------
; DATOS letra_pulsada: -
;   0xaf61..0xaf62  (1 bytes)
DATA_letra_pulsada:
	defb 000h	; af61

; ----------------------------------------------------------------------
; DATOS resto_AF62: Nadie lo lee
;   0xaf62..0xafc8  (102 bytes)
DATA_resto_AF62:
	defb 095h,0f5h,0fdh,0bfh,099h,06fh,0ffh,0ffh,0ffh,0ffh,0fdh,0bfh,099h,06fh,0efh,05fh	; af62  .....o.......o._
	defb 0c0h,09eh,0a3h,04eh,082h,0e7h,0a3h,04eh,082h,0e7h,0a3h,0adh,001h,03fh,0d7h,09ch	; af72  ...N...N.....?..
	defb 038h,07fh,0fah,0ffh,041h,067h,0ffh,0ffh,0ffh,0ffh,0fah,0ffh,041h,067h,0deh,05fh	; af82  8...Ag......Ag._
	defb 0c4h,0deh,0dfh,0ffh,0aeh,0ffh,0dfh,0ffh,0aeh,0ffh,0dfh,0deh,052h,0bfh,0dfh,098h	; af92  ............R...
	defb 07ch,035h,0cdh,0fch,097h,0e3h,0ffh,0ffh,0ffh,0ffh,0cdh,0fch,097h,0e3h,07fh,0dbh	; afa2  |5..............
	defb 086h,0f8h,0f6h,0f3h,0d9h,0ffh,0f6h,0f3h,0d9h,0ffh,0f6h,074h,091h,01fh,06fh,03ch	; afb2  ...........t..o<
	defb 03ah,0dfh,09ch,070h,0ffh,073h	; afc2
