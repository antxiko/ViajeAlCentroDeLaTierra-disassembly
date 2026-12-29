; ==========================================================================
; VIAJE AL CENTRO DE LA TIERRA - MSX (Topo Soft) - la fase 1: el paseo y el mapa
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x01060


; ======================================================================
; CODIGO 0x1060..0x1063  (3 bytes)
; ======================================================================


empieza:		; -
	jp arranque		;1060   ; pantalla, tablas y el paseo

; ----------------------------------------------------------------------
; DATOS letras_repetidas: Ristras del teclado: relleno
;   0x1063..0x110e  (171 bytes)
DATA_letras_repetidas:
	defb 041h,041h,041h,041h,053h,044h,046h,047h,048h,04ah,04bh,04ch,051h,051h,051h,051h	; 1063  AAAASDFGHJKLQQQQ
	defb 051h,057h,045h,052h,054h,059h,055h,049h,04fh,050h,050h,050h,041h,041h,041h,041h	; 1073  QWERTYUIOPPPAAAA
	defb 041h,053h,044h,046h,047h,048h,04ah,04ah,05ah,05ah,058h,043h,056h,042h,04eh,04dh	; 1083  ASDFGHJJZZXCVBNM
	defb 051h,057h,045h,052h,054h,059h,055h,041h,041h,041h,041h,041h,053h,044h,046h,047h	; 1093  QWERTYUAAAAASDFG
	defb 048h,04ah,04bh,04ch,04ch,051h,051h,057h,045h,052h,054h,059h,055h,04fh,050h,04bh	; 10a3  HJKLLQQWERTYUOPK
	defb 04ah,04ch,04bh,04ah,048h,047h,046h,044h,04dh,04eh,042h,056h,043h,058h,058h,058h	; 10b3  JLKJHGFDMNBVCXXX
	defb 05ah,05ah,058h,043h,041h,053h,044h,046h,047h,047h,048h,04ah,04bh,04bh,04ch,04dh	; 10c3  ZZXCASDFGGHJKKLM
	defb 04eh,056h,051h,057h,045h,052h,054h,059h,059h,055h,055h,049h,04fh,050h,04ch,04bh	; 10d3  NVQWERTYYUUIOPLK
	defb 04ah,048h,047h,048h,046h,047h,044h,046h,044h,053h,041h,05ah,058h,043h,056h,042h	; 10e3  JHGHFGDFDSAZXCVB
	defb 04eh,04dh,04dh,04eh,042h,056h,043h,058h,05ah,04ch,04bh,04ah,048h,047h,046h,044h	; 10f3  NMMNBVCXZLKJHGFD
	defb 053h,041h,050h,04fh,049h,055h,055h,059h,054h,059h,052h	; 1103  SAPOIUUYTYR

; ----------------------------------------------------------------------
; DATOS colores_del_destello: Ocho, uno por pasada
;   0x110e..0x1116  (8 bytes)
DATA_colores_del_destello:
	defb 043h,003h,042h,002h,041h,001h,040h,000h	; 110e  C.B.A.@.

; ======================================================================
; CODIGO 0x1116..0x12df  (457 bytes)
; ======================================================================


punto_del_bufer:		; HL, su byte, y E, su bit
	push bc			;1116   ; guarda BC mientras llama a linea_del_bufer
	call linea_del_bufer		;1117   ; HL, el byte de la linea B y la columna C
	pop bc			;111a   ; BC otra vez, como en 0x1116
	ld a,c			;111b
	and 007h		;111c   ; A: solo los bits de 7
	inc a			;111e
	push bc			;111f   ; guarda BC: el bucle lo gasta
	ld b,a			;1120
	ld a,001h		;1121
punto_del_bufer_1:
	rrca			;1123   ; A: gira a la derecha
	djnz punto_del_bufer_1		;1124   ; repite desde 0x1123, B vueltas
	ld e,a			;1126
	pop bc			;1127   ; BC otra vez, como en 0x111F
	ret			;1128   ; fin de punto_del_bufer
linea_del_bufer:		; HL, el byte de la linea B y la columna C
	ld l,b			;1129
	ld h,000h		;112a   ; H a cero, para multiplicar solo L
	add hl,hl			;112c   ; HL x 2, y quedan 1
	add hl,hl			;112d   ; HL x 2, y ya esta
	push hl			;112e   ; guarda HL, que saldra en DE
	add hl,hl			;112f   ; HL x 2, y ya esta
	ld e,l			;1130
	ld d,h			;1131   ; H a cero, para multiplicar solo L, a D
	add hl,hl			;1132   ; HL x 2, y ya esta
	add hl,de			;1133   ; HL + DE
	pop de			;1134   ; DE, con lo que habia en HL
	add hl,de			;1135   ; HL + DE
	ld de,08000h		;1136   ; el bufer de puntos
	add hl,de			;1139   ; HL + el bufer de puntos
	ld b,000h		;113a   ; B a cero: solo cuenta C
	srl c		;113c   ; entre 8: el bufer de puntos
	srl c		;113e   ; entre 8: el bufer de puntos
	srl c		;1140   ; entre 8: el bufer de puntos
	add hl,bc			;1142   ; el bufer de puntos + BC
	ret			;1143   ; fin de linea_del_bufer
color_de_una_casilla:		; Su sitio en la tabla de colores
	sla b		;1144   ; B: x 2
	sla b		;1146   ; B: x 2
	sla b		;1148   ; B: x 2
	call punto_a_vram		;114a   ; de B y C a HL
	set 5,h		;114d   ; pone el bit 5 de H
	ret			;114f   ; fin de color_de_una_casilla
casilla_a_vram:		; Igual, con C en casillas
	srl c		;1150   ; C: entre 2
	srl c		;1152   ; C: entre 2
	srl c		;1154   ; C: entre 2
punto_a_vram:		; De B y C a HL
	ld l,000h		;1156
	ld h,c			;1158
	srl h		;1159   ; H: entre 2
	rr l		;115b   ; L: a la derecha, con el acarreo
	srl h		;115d   ; H: entre 2
	rr l		;115f   ; L: a la derecha, con el acarreo
	ld a,b			;1161
	and 0c0h		;1162   ; A: solo los bits de 0xC0
	rrca			;1164   ; A: gira a la derecha
	rrca			;1165   ; A: gira a la derecha
	rrca			;1166   ; A: gira a la derecha
	or h			;1167
	ld h,a			;1168
	ld a,b			;1169
	and 03fh		;116a   ; A: solo los bits de 0x3F
	or l			;116c
	ld l,a			;116d
	ret			;116e   ; fin de punto_a_vram
sube_el_dibujo:		; Los puntos: 160 lineas de 28 bytes
	di			;116f   ; sin interrupciones mientras: el bufer de puntos
	ld hl,08000h		;1170   ; el bufer de puntos
	ld de,00080h		;1173
	ld b,040h		;1176   ; 64 vueltas
	call sube_por_columnas		;1178   ; puntos
	ld hl,08700h		;117b
	ld de,00880h		;117e
	ld b,040h		;1181   ; 64 vueltas
	call sube_por_columnas		;1183   ; puntos
	ld hl,08e00h		;1186
	ld de,01080h		;1189
	ld b,020h		;118c   ; 32 vueltas
	call sube_por_columnas		;118e   ; puntos
	ei			;1191   ; vuelven las interrupciones, y con ellas la musica
	ret			;1192   ; fin de sube_el_dibujo
sube_los_colores:		; 20 filas de 28
	di			;1193   ; sin interrupciones mientras: el bufer de colores
	ld hl,09180h		;1194   ; el bufer de colores
	ld de,02080h		;1197
	ld a,008h		;119a
	call sube_colores_por_columnas		;119c   ; cada color, ocho veces
	ld hl,09260h		;119f
	ld de,02880h		;11a2
	ld a,008h		;11a5
	call sube_colores_por_columnas		;11a7   ; cada color, ocho veces
	ld hl,09340h		;11aa
	ld de,03080h		;11ad
	ld a,004h		;11b0
	call sube_colores_por_columnas		;11b2   ; cada color, ocho veces
	ei			;11b5   ; vuelven las interrupciones, y con ellas la musica
	ret			;11b6   ; fin de sube_los_colores
sube_por_columnas:		; Puntos
	ld c,01ch		;11b7
sube_por_columnas_1:
	push hl			;11b9   ; guarda HL mientras llama a apunta_para_escribir
	ex de,hl			;11ba   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;11bb   ; HL, la direccion de la VRAM
	ex de,hl			;11be   ; HL pasa a DE: HL, la direccion de la VRAM
	push bc			;11bf   ; guarda BC: el bucle lo gasta
	push de			;11c0   ; guarda DE, que saldra en HL
	ld de,0001ch		;11c1   ; 28: para sumarlo
	ld c,098h		;11c4
sube_por_columnas_2:
	ld a,(hl)			;11c6   ; lee el byte que toca
	out (c),a		;11c7
	add hl,de			;11c9   ; HL + 28: para sumarlo
	djnz sube_por_columnas_2		;11ca   ; repite desde 0x11C6, B vueltas
	pop hl			;11cc   ; HL, con lo que habia en DE
	ld bc,00040h		;11cd   ; 64: para sumarlo
	add hl,bc			;11d0   ; HL + 64: para sumarlo
	ex de,hl			;11d1   ; HL pasa a DE, y al reves
	pop bc			;11d2   ; BC otra vez, como en 0x11BF
	pop hl			;11d3   ; HL otra vez, como en 0x11B9
	inc hl			;11d4   ; HL al byte siguiente, para la proxima
	dec c			;11d5
	jr nz,sube_por_columnas_1		;11d6   ; no: atras, a 0x11B9: HL, la direccion de la VRAM
	ret			;11d8   ; fin de sube_por_columnas
sube_colores_por_columnas:		; Cada color, ocho veces
	ld (011e7h),a		;11d9   ; guarda el color, dentro del or
	ld b,01ch		;11dc   ; 28 vueltas
sube_colores_por_columnas_1:
	push hl			;11de   ; guarda HL mientras llama a apunta_para_escribir
	ex de,hl			;11df   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;11e0   ; HL, la direccion de la VRAM
	ex de,hl			;11e3   ; HL pasa a DE: HL, la direccion de la VRAM
	push bc			;11e4   ; guarda BC: el bucle lo gasta
	push de			;11e5   ; guarda DE, que saldra en HL
	ld b,000h		;11e6   ; el numero se escribe aqui desde 0x11D9
	ld de,0001ch		;11e8   ; 28: para sumarlo
sube_colores_por_columnas_2:
	ld c,008h		;11eb
sube_colores_por_columnas_3:
	ld a,(hl)			;11ed   ; lee el byte que toca: a la VRAM
	out (098h),a		;11ee   ; a la VRAM
	dec c			;11f0
	jr nz,sube_colores_por_columnas_3		;11f1   ; no: atras, a 0x11ED: a la VRAM
	add hl,de			;11f3   ; HL + 28: para sumarlo
	djnz sube_colores_por_columnas_2		;11f4   ; repite desde 0x11EB, 256 vueltas: a la VRAM
	pop hl			;11f6   ; HL, con lo que habia en DE
	ld bc,00040h		;11f7   ; 64: para sumarlo
	add hl,bc			;11fa   ; HL + 64: para sumarlo
	ex de,hl			;11fb   ; HL pasa a DE, y al reves
	pop bc			;11fc   ; BC otra vez, como en 0x11E4
	pop hl			;11fd   ; HL otra vez, como en 0x11DE
	inc hl			;11fe   ; HL al byte siguiente, para la proxima
	djnz sube_colores_por_columnas_1		;11ff   ; repite desde 0x11DE, 28 vueltas: HL, la direccion de la VRAM
	ret			;1201   ; fin de sube_colores_por_columnas
lee_el_mando:		; E: derecha, izquierda, abajo, arriba y fuego
	ld a,(01000h)		;1202   ; si se juega con la palanca
	and a			;1205   ; es cero? (si se juega con la palanca)
	jr z,lee_el_teclado		;1206   ; si: E, las cinco teclas
	jp lee_la_palanca		;1208   ; E, igual que el teclado
lee_el_teclado:		; E, las cinco teclas
	ld ix,01002h		;120b   ; las teclas del juego
	ld e,000h		;120f
	ld b,005h		;1211   ; 5 vueltas
una_del_mando:		; De cinco
	call mira_una_tecla		;1213   ; Z si esta pulsada
	jr nz,una_del_mando_1		;1216   ; no: adelante, a 0x121E
	scf			;1218   ; acarreo: una_del_mando dice que no
	rl e		;1219   ; E: a la izquierda, con el acarreo
	jp una_del_mando_2		;121b   ; adelante, a 0x1221: la tecla de pausa
una_del_mando_1:
	and a			;121e   ; mira si A es cero
	rl e		;121f   ; E: a la izquierda, con el acarreo
una_del_mando_2:
	inc ix		;1221   ; IX al byte siguiente: la tecla de pausa
	inc ix		;1223   ; IX al byte siguiente: la tecla de pausa
	djnz una_del_mando		;1225   ; repite desde 0x1213, 5 vueltas: Z si esta pulsada
una_del_mando_3:
	ld ix,0100ch		;1227   ; la tecla de pausa
	call mira_una_tecla		;122b   ; Z si esta pulsada
	jr nz,una_del_mando_4		;122e   ; no: adelante, a 0x1232
	set 5,e		;1230   ; pone el bit 5 de E
una_del_mando_4:
	ld a,e			;1232
	ret			;1233   ; fin de una_del_mando
mira_una_tecla:		; Z si esta pulsada
	ld a,(ix+000h)		;1234   ; la fila de la tecla
	out (0aah),a		;1237   ; que fila del teclado
	in a,(0a9h)		;1239   ; la fila del teclado
	and (ix+001h)		;123b   ; el bit de la tecla
	ret			;123e   ; fin de mira_una_tecla
lee_la_palanca:		; E, igual que el teclado
	ld a,007h		;123f
	out (0a0h),a		;1241   ; elige el registro del PSG
	in a,(0a2h)		;1243   ; lee del PSG
	or 0c0h		;1245   ; A, con los bits de 0xC0 puestos
	push af			;1247   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	ld a,007h		;1248
	out (0a0h),a		;124a   ; elige el registro del PSG
	pop af			;124c   ; A y banderas otra vez: su valor
	out (0a1h),a		;124d   ; su valor
	ld a,00eh		;124f
	out (0a0h),a		;1251   ; elige el registro del PSG
	in a,(0a2h)		;1253   ; lee del PSG
	ld e,000h		;1255
	rra			;1257   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,lee_la_palanca_1		;1258   ; si: adelante, a 0x125C
	set 3,e		;125a   ; pone el bit 3 de E
lee_la_palanca_1:
	rra			;125c   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,lee_la_palanca_2		;125d   ; si: adelante, a 0x1261
	set 2,e		;125f   ; pone el bit 2 de E
lee_la_palanca_2:
	rra			;1261   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,lee_la_palanca_3		;1262   ; si: adelante, a 0x1266
	set 1,e		;1264   ; pone el bit 1 de E
lee_la_palanca_3:
	rra			;1266   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,lee_la_palanca_4		;1267   ; si: adelante, a 0x126B
	set 0,e		;1269   ; pone el bit 0 de E
lee_la_palanca_4:
	rra			;126b   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,lee_la_palanca_5		;126c   ; si: adelante, a 0x1270
	set 4,e		;126e   ; pone el bit 4 de E
lee_la_palanca_5:
	ld a,e			;1270
	jr una_del_mando_3		;1271   ; atras, a 0x1227: la tecla de pausa
colores_del_bloque_grande:		; Cuatro por cuatro, al bufer
	push hl			;1273   ; guarda HL: hace falta para otra cosa (0 vueltas)
	exx			;1274   ; cambia al otro juego de registros: 0 vueltas
	pop hl			;1275   ; HL otra vez: 0 vueltas
	ld b,000h		;1276   ; 0 vueltas
	ld a,004h		;1278   ; el numero se escribe aqui desde 0x12A2 y 0x12AA: cuatro por cuatro, al bufer
colores_del_bloque_grande_1:
	ex af,af'			;127a   ; guarda A en el otro juego: con la tabla
	ld a,(hl)			;127b   ; lee el byte que toca: con la tabla
	call color_del_msx		;127c   ; con la tabla de 0x1536
	ld (de),a			;127f   ; lo guarda donde apunta DE: con la tabla
	inc hl			;1280   ; HL al byte siguiente, para la proxima
	inc de			;1281   ; DE al byte siguiente, que es el que toca
	ld a,(hl)			;1282   ; lee el byte que toca: con la tabla
	call color_del_msx		;1283   ; con la tabla de 0x1536
	ld (de),a			;1286   ; lo guarda donde apunta DE: con la tabla
	inc hl			;1287   ; HL al byte siguiente, para la proxima
	inc de			;1288   ; DE al byte siguiente, que es el que toca
	ld a,(hl)			;1289   ; lee el byte que toca: con la tabla
	call color_del_msx		;128a   ; con la tabla de 0x1536
	ld (de),a			;128d   ; lo guarda donde apunta DE: con la tabla
	inc hl			;128e   ; HL al byte siguiente, para la proxima
	inc de			;128f   ; DE al byte siguiente, que es el que toca
	ld a,(hl)			;1290   ; lee el byte que toca: con la tabla
	call color_del_msx		;1291   ; con la tabla de 0x1536
	ld (de),a			;1294   ; lo guarda donde apunta DE: con la tabla
	inc hl			;1295   ; HL al byte siguiente, para la proxima
	inc de			;1296   ; DE al byte siguiente, para la proxima
	ex af,af'			;1297   ; recupera el A guardado
	ld c,018h		;1298
	ex de,hl			;129a   ; HL pasa a DE, y al reves
	add hl,bc			;129b   ; HL + BC
	ex de,hl			;129c   ; HL pasa a DE, y al reves
	dec a			;129d   ; el numero se escribe aqui desde 0x12A2 y 0x12AA - 1
	jr nz,colores_del_bloque_grande_1		;129e   ; no: atras, a 0x127A: con la tabla
	exx			;12a0   ; vuelve a los de antes
	ret			;12a1   ; fin de colores_del_bloque_grande
colores_de_un_bloque_de_otro_alto:		; A filas
	ld (01279h),a		;12a2   ; guarda cuantas filas de colores, dentro del ld
	call colores_del_bloque_grande		;12a5   ; cuatro por cuatro, al bufer
	ld a,004h		;12a8   ; 4, para cuantas filas de colores, dentro del ld
	ld (01279h),a		;12aa   ; guarda cuantas filas de colores, dentro del ld
	ret			;12ad   ; fin de colores_de_un_bloque_de_otro_alto
ensenia_un_dibujo:		; B lineas de C columnas, a la VRAM
	push bc			;12ae   ; guarda BC mientras llama a apunta_para_escribir y linea_siguiente_en_la_vram
	push hl			;12af   ; guarda HL mientras llama a apunta_para_escribir
	di			;12b0   ; sin interrupciones mientras: HL, la direccion de la VRAM
ensenia_un_dibujo_1:
	call apunta_para_escribir		;12b1   ; HL, la direccion de la VRAM
	ld a,(de)			;12b4   ; lee el byte que toca: a la VRAM
	out (098h),a		;12b5   ; a la VRAM
	inc de			;12b7   ; DE al byte siguiente, para la proxima
	ld a,l			;12b8
	add a,040h		;12b9   ; A + 0x40
	ld l,a			;12bb
	ld a,h			;12bc
	adc a,000h		;12bd   ; A + 0, con el acarreo
	ld h,a			;12bf
	dec c			;12c0
	jr nz,ensenia_un_dibujo_1		;12c1   ; no: atras, a 0x12B1: HL, la direccion de la VRAM
	pop hl			;12c3   ; HL otra vez: al acabar una casilla pasa a la de al lado
	call linea_siguiente_en_la_vram		;12c4   ; al acabar una casilla pasa a la de al lado
	pop bc			;12c7   ; BC otra vez, como en 0x12AE
	djnz ensenia_un_dibujo		;12c8   ; repite desde 0x12AE, B vueltas: HL, la direccion de la VRAM
	ei			;12ca   ; vuelven las interrupciones, y con ellas la musica
	ret			;12cb   ; fin de ensenia_un_dibujo
copia_al_bufer:		; B lineas de C columnas
	push bc			;12cc   ; guarda BC: hace falta para otra cosa
	push hl			;12cd   ; guarda HL: hace falta para otra cosa
copia_al_bufer_1:
	ld a,(de)			;12ce   ; lee el byte que toca
	ld (hl),a			;12cf   ; lo guarda donde apunta HL
	inc hl			;12d0   ; HL al byte siguiente, para la proxima
	inc de			;12d1   ; DE al byte siguiente, para la proxima
	dec c			;12d2
	jp nz,copia_al_bufer_1		;12d3   ; no: atras, a 0x12CE
	pop hl			;12d6   ; HL otra vez, como en 0x12CD
	ld bc,0001ch		;12d7   ; 28: para sumarlo
	add hl,bc			;12da   ; HL + 28: para sumarlo
	pop bc			;12db   ; BC otra vez, como en 0x12CC
	djnz copia_al_bufer		;12dc   ; repite desde 0x12CC, B vueltas
	ret			;12de   ; fin de copia_al_bufer

; ----------------------------------------------------------------------
; DATOS trozo_12DF: Un trozo de programa que nadie ejecuta
;   0x12df..0x12f8  (25 bytes)
DATA_trozo_12DF:
	defb 0c5h,0e5h,0f3h,0cdh,0b8h,014h,07bh,0d3h,098h,0cdh,01eh,013h,010h,0f5h,0e1h,001h	; 12df  ......{.........
	defb 040h,000h,009h,0c1h,00dh,020h,0e9h,0fbh,0c9h	; 12ef  @.... ...

; ======================================================================
; CODIGO 0x12f8..0x1413  (283 bytes)
; ======================================================================


llena_un_rectangulo:		; B filas de C casillas, del color A
	di			;12f8   ; sin interrupciones mientras: HL, la direccion de la VRAM
llena_un_rectangulo_1:
	push bc			;12f9   ; guarda BC mientras llama a apunta_para_escribir y linea_siguiente_en_la_vram
	push hl			;12fa   ; guarda HL mientras llama a apunta_para_escribir
llena_un_rectangulo_2:
	call apunta_para_escribir		;12fb   ; HL, la direccion de la VRAM
	ld de,00040h		;12fe
	push bc			;1301   ; guarda BC: el bucle lo gasta
	ld b,008h		;1302   ; 8 vueltas
llena_un_rectangulo_3:
	out (098h),a		;1304   ; a la VRAM
	ex (sp),hl			;1306   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;1307   ; tiempo muerto: el VDP no va mas deprisa
	djnz llena_un_rectangulo_3		;1308   ; repite desde 0x1304, 8 vueltas: a la VRAM
	pop bc			;130a   ; BC otra vez, como en 0x1301
	add hl,de			;130b   ; HL + DE
	dec c			;130c
	jr nz,llena_un_rectangulo_2		;130d   ; no: atras, a 0x12FB: HL, la direccion de la VRAM
	pop hl			;130f   ; HL otra vez: al acabar una casilla pasa a la de al lado
	ld de,00007h		;1310   ; 7: para sumarlo
	add hl,de			;1313   ; HL + 7: para sumarlo
	push af			;1314   ; guarda A y banderas mientras llama a linea_siguiente_en_la_vram
	call linea_siguiente_en_la_vram		;1315   ; al acabar una casilla pasa a la de al lado
	pop af			;1318   ; A y banderas otra vez, como en 0x1314
	pop bc			;1319   ; BC otra vez, como en 0x12F9
	djnz llena_un_rectangulo_1		;131a   ; repite desde 0x12F9, B vueltas: HL, la direccion de la VRAM
	ei			;131c   ; vuelven las interrupciones, y con ellas la musica
	ret			;131d   ; fin de llena_un_rectangulo
linea_siguiente_en_la_vram:		; Al acabar una casilla pasa a la de al lado
	inc l			;131e
	ld a,l			;131f
	and 03fh		;1320   ; A: solo los bits de 0x3F
	ret nz			;1322   ; sale de linea_siguiente_en_la_vram si no es cero
	ld a,l			;1323
	sub 040h		;1324   ; A - 0x40
	ld l,a			;1326
	ld a,008h		;1327
	add a,h			;1329
	ld h,a			;132a
	ret			;132b   ; fin de linea_siguiente_en_la_vram
ensenia_los_colores:		; B filas de C, pasados a los del MSX
	di			;132c   ; sin interrupciones mientras: HL, la direccion de la VRAM
	push bc			;132d   ; guarda BC mientras llama a apunta_para_escribir y color_del_msx
	push hl			;132e   ; guarda HL mientras llama a apunta_para_escribir y color_del_msx
ensenia_los_colores_1:
	call apunta_para_escribir		;132f   ; HL, la direccion de la VRAM
	ld b,008h		;1332   ; 8 vueltas
ensenia_los_colores_2:
	ld a,(de)			;1334   ; lee el byte que toca: con la tabla
	call color_del_msx		;1335   ; con la tabla de 0x1536
	out (098h),a		;1338   ; a la VRAM
	djnz ensenia_los_colores_2		;133a   ; repite desde 0x1334, 8 vueltas: con la tabla
	inc de			;133c   ; DE al byte siguiente, para la proxima
	ld a,l			;133d
	add a,040h		;133e   ; A + 0x40
	ld l,a			;1340
	ld a,h			;1341
	adc a,000h		;1342   ; A + 0, con el acarreo
	ld h,a			;1344
	dec c			;1345
	jr nz,ensenia_los_colores_1		;1346   ; no: atras, a 0x132F: HL, la direccion de la VRAM
	pop hl			;1348   ; HL otra vez, como en 0x132E
	ld a,008h		;1349
	add a,l			;134b
	ld l,a			;134c
	pop bc			;134d   ; BC otra vez, como en 0x132D
	djnz ensenia_los_colores		;134e   ; repite desde 0x132C, B vueltas: HL, la direccion de la VRAM
	ei			;1350   ; vuelven las interrupciones, y con ellas la musica
	ret			;1351   ; fin de ensenia_los_colores
espera_un_rato:		; A veces 16 KB
	ld hl,08000h		;1352   ; el bufer de puntos
	ld de,08000h		;1355   ; el bufer de puntos
	ld bc,04000h		;1358   ; 16384 bytes
	ldir		;135b   ; copia el bufer de puntos en: el bufer de puntos
	dec a			;135d
	jr nz,espera_un_rato		;135e   ; no: A veces 16 KB
	ret			;1360   ; fin de espera_un_rato
numero_al_azar:		; Sumando bytes de la memoria de 0x2000 a 0x3FFF
	push hl			;1361   ; guarda HL: hace falta para otra cosa (por donde va el dado)
	ld hl,(01874h)		;1362   ; por donde va el dado
	ld a,h			;1365   ; por donde va el dado, byte alto, a A
	and 01fh		;1366   ; por donde va el dado, byte alto: solo los bits de 0x1F
	or 020h		;1368   ; por donde va el dado, byte alto, con los bits de 0x20 puestos
	ld h,a			;136a   ; por donde va el dado, byte alto, a H
	ld a,000h		;136b
	xor (hl)			;136d
	inc hl			;136e   ; HL al byte siguiente, que es el que toca
	xor (hl)			;136f
	inc hl			;1370   ; HL al byte siguiente, que es el que toca
	xor (hl)			;1371
	inc hl			;1372   ; HL al byte siguiente, para la proxima
	add a,h			;1373   ; A + por donde va el dado, byte alto
	sub l			;1374
	ld (01874h),hl		;1375   ; guarda por donde va el dado
	pop hl			;1378   ; HL otra vez, como en 0x1361
	xor 0aah		;1379   ; A, con los bits de 0xAA del reves
	ret			;137b   ; fin de numero_al_azar
pantalla_de_un_color:		; Borra los puntos y pone el color A
	ld hl,00000h		;137c
	xor a			;137f   ; A a cero, para 6
	call llena_un_trozo		;1380   ; 6
	ld a,011h		;1383
solo_los_colores:		; -
	ld hl,02000h		;1385
llena_un_trozo:		; 6.144 bytes
	di			;1388   ; sin interrupciones mientras: HL, la direccion de la VRAM
	call apunta_para_escribir		;1389   ; HL, la direccion de la VRAM
	ld bc,01800h		;138c
llena_un_trozo_1:
	out (098h),a		;138f   ; a la VRAM
	dec bc			;1391   ; BC, al byte de antes
	ld e,a			;1392
	ld a,b			;1393   ; queda algo en BC?
	or c			;1394   ; cero si los dos bytes de BC lo son
	ld a,e			;1395
	jr nz,llena_un_trozo_1		;1396   ; no: atras, a 0x138F: a la VRAM
	ei			;1398   ; vuelven las interrupciones, y con ellas la musica
	ret			;1399   ; fin de llena_un_trozo
guarda_el_dibujo:		; En 0x93B0
	ld hl,08000h		;139a   ; el bufer de puntos
	ld de,093b0h		;139d   ; el dibujo guardado
	ld bc,01180h		;13a0   ; 4480 bytes
	ldir		;13a3   ; copia el bufer de puntos en: el dibujo guardado
	ret			;13a5   ; fin de guarda_el_dibujo
aparece_poco_a_poco:		; En ocho pasadas, un punto de cada ocho en cada una
	call guarda_el_dibujo		;13a6   ; en 0x93B0
	ld hl,08000h		;13a9   ; el bufer de puntos
	ld de,08001h		;13ac
	ld (hl),0ffh		;13af   ; 0xFF, en el bufer de puntos
	ld bc,0117fh		;13b1   ; 4479 bytes
	ldir		;13b4   ; copia el bufer de puntos
	call sube_el_dibujo		;13b6   ; los puntos
	jr se_borra_poco_a_poco_1		;13b9   ; adelante, a 0x13BF: 8 vueltas
se_borra_poco_a_poco:		; Lo mismo, al reves
	di			;13bb   ; sin interrupciones mientras: en
	call guarda_el_dibujo		;13bc   ; en 0x93B0
se_borra_poco_a_poco_1:
	ld b,008h		;13bf   ; 8 vueltas
	ld a,001h		;13c1   ; 1, para la columna en curso
	ld (01870h),a		;13c3   ; guarda la columna en curso
se_borra_poco_a_poco_2:
	push bc			;13c6   ; guarda BC mientras llama a sube_el_dibujo
	ld hl,08000h		;13c7   ; el bufer de puntos
	exx			;13ca   ; cambia al otro juego de registros: el dibujo guardado
	ld hl,093b0h		;13cb   ; el dibujo guardado
	exx			;13ce   ; vuelve a los de antes: la columna en curso
	ld a,(01870h)		;13cf   ; la columna en curso
	ld d,a			;13d2   ; la columna en curso, a D
	ld c,0a0h		;13d3
se_borra_poco_a_poco_3:
	ld b,01ch		;13d5   ; 28 vueltas
se_borra_poco_a_poco_4:
	ld a,d			;13d7   ; la columna en curso, a A
	exx			;13d8   ; cambia al otro juego de registros
	and (hl)			;13d9   ; la columna en curso, solo lo comun con el dibujo guardado
	inc hl			;13da   ; HL al byte siguiente, para la proxima
	exx			;13db   ; vuelve a los de antes
	ld e,a			;13dc   ; la columna en curso, a E
	ld a,d			;13dd   ; la columna en curso, a A
	xor (hl)			;13de   ; la columna en curso, comparado, bit a bit, con el dibujo guardado
	or e			;13df   ; la columna en curso, junto con la columna en curso
	ld (hl),a			;13e0   ; lo guarda donde apunta HL
	inc hl			;13e1   ; HL al byte siguiente, para la proxima
	djnz se_borra_poco_a_poco_4		;13e2   ; repite desde 0x13D7, 28 vueltas
	dec c			;13e4
	jr nz,se_borra_poco_a_poco_3		;13e5   ; no: atras, a 0x13D5: 28 vueltas
	ld a,(01870h)		;13e7   ; la columna en curso
	rrca			;13ea   ; entre 2: la columna en curso
	ld (01870h),a		;13eb   ; guarda la columna en curso
	call sube_el_dibujo		;13ee   ; los puntos
	pop bc			;13f1   ; BC otra vez, como en 0x13C6
	djnz se_borra_poco_a_poco_2		;13f2   ; repite desde 0x13C6, 8 vueltas: el bufer de puntos
	ei			;13f4   ; vuelven las interrupciones, y con ellas la musica
	ret			;13f5   ; fin de se_borra_poco_a_poco
espera_una_tecla:		; Hasta que haya alguna
	call hay_alguna_tecla		;13f6   ; las nueve filas
	ret nz			;13f9   ; sale de espera_una_tecla si hay_alguna_tecla vuelve con NZ
	jr espera_una_tecla		;13fa   ; hasta que haya alguna
espera_que_suelten:		; Hasta que no haya ninguna
	call hay_alguna_tecla		;13fc   ; las nueve filas
	ret z			;13ff   ; sale de espera_que_suelten si hay_alguna_tecla vuelve con Z
	jr espera_que_suelten		;1400   ; hasta que no haya ninguna
hay_alguna_tecla:		; Las nueve filas
	ld c,0f0h		;1402
hay_alguna_tecla_1:
	ld a,c			;1404
	out (0aah),a		;1405   ; que fila del teclado
	in a,(0a9h)		;1407   ; la fila del teclado
	cp 0ffh		;1409   ; es 0xFF? (la fila del teclado)
	ret nz			;140b   ; sale de hay_alguna_tecla si no es igual (la fila del teclado)
	inc c			;140c
	ld a,0f9h		;140d
	cp c			;140f
	ret z			;1410   ; sale de hay_alguna_tecla si es igual
	jr hay_alguna_tecla_1		;1411   ; atras, a 0x1404: que fila del teclado

; ----------------------------------------------------------------------
; DATOS trozo_1413: Un trozo de programa que nadie ejecuta
;   0x1413..0x1449  (54 bytes)
DATA_trozo_1413:
	defb 03eh,0f3h,0d3h,0aah,0dbh,0a9h,0cbh,06fh,0c0h,0cdh,0fch,013h,0f3h,0cdh,0f6h,013h	; 1413  >......o........
	defb 0fbh,0c9h,0c5h,0e5h,021h,000h,058h,011h,001h,058h,001h,0ffh,002h,036h,00fh,0edh	; 1423  ....!.X..X...6..
	defb 0b0h,0e1h,0c1h,011h,000h,040h,0c5h,07eh,023h,046h,023h,012h,013h,010h,0fch,0c1h	; 1433  .....@.~#F#.....
	defb 00bh,078h,0b1h,020h,0f1h,0c9h	; 1443

; ======================================================================
; CODIGO 0x1449..0x146d  (36 bytes)
; ======================================================================


prepara_la_pantalla:		; Registros, puntos, colores y casillas
	call pon_los_registros		;1449   ; los ocho del VDP
	call borra_los_puntos		;144c   ; A cero
	call casillas_en_orden		;144f   ; por columnas dentro de cada tercio
	ld b,0f1h		;1452
	call llena_los_colores		;1454   ; con el valor B
	jp enciende_la_pantalla		;1457   ; registro 1
pon_los_registros:		; Los ocho del VDP
	ld c,099h		;145a
	ld hl,0146dh		;145c   ; del 7 al 0
	ld b,008h		;145f
pon_los_registros_1:
	outi		;1461
	ld a,b			;1463
	or 080h		;1464   ; A, con los bits de 0x80 puestos
	out (c),a		;1466
	and 07fh		;1468   ; A: solo los bits de 0x7F
	jr nz,pon_los_registros_1		;146a   ; no: atras, a 0x1461
	ret			;146c   ; fin de pon_los_registros

; ----------------------------------------------------------------------
; DATOS valores_del_vdp: Del 7 al 0
;   0x146d..0x1475  (8 bytes)
DATA_valores_del_vdp:
	defb 001h,007h,036h,003h,0ffh,006h,080h,002h	; 146d  ..6.....

; ======================================================================
; CODIGO 0x1475..0x14c7  (82 bytes)
; ======================================================================


borra_los_puntos:		; A cero
	ld hl,00000h		;1475
	ld de,04000h		;1478
	ld b,000h		;147b   ; 0 vueltas
	jr llena_de_un_valor		;147d   ; DE veces B, desde HL
llena_los_colores:		; Con el valor B
	ld hl,02000h		;147f
	ld de,01800h		;1482
	ld b,011h		;1485   ; 17 vueltas
llena_de_un_valor:		; DE veces B, desde HL
	call apunta_para_escribir		;1487   ; HL, la direccion de la VRAM
	ld c,098h		;148a
llena_de_un_valor_1:
	out (c),b		;148c
	dec de			;148e   ; DE, una vuelta menos
	ld a,d			;148f   ; queda algo en DE?
	or e			;1490   ; cero si los dos bytes de DE lo son
	jr nz,llena_de_un_valor_1		;1491   ; no: atras, a 0x148C
	ret			;1493   ; fin de llena_de_un_valor
casillas_en_orden:		; Por columnas dentro de cada tercio
	ld hl,01800h		;1494
	call apunta_para_escribir		;1497   ; HL, la direccion de la VRAM
	ld a,098h		;149a
	ld b,003h		;149c   ; 3 vueltas
casillas_en_orden_1:
	xor a			;149e   ; A a cero, y sin acarreo
casillas_en_orden_2:
	out (c),a		;149f
	add a,008h		;14a1   ; A + 8
	jr nc,casillas_en_orden_2		;14a3   ; no: atras, a 0x149F
	inc a			;14a5
	cp 008h		;14a6   ; 8?
	jr nz,casillas_en_orden_2		;14a8   ; no: atras, a 0x149F
	djnz casillas_en_orden_1		;14aa   ; repite desde 0x149E, 3 vueltas
	ret			;14ac   ; fin de casillas_en_orden
enciende_la_pantalla:		; Registro 1
	ld c,099h		;14ad
	ld b,0e2h		;14af
	out (c),b		;14b1
	ld b,081h		;14b3
	out (c),b		;14b5
	ret			;14b7   ; fin de enciende_la_pantalla
apunta_para_escribir:		; HL, la direccion de la VRAM
	push af			;14b8   ; guarda A y banderas: hace falta para otra cosa (al VDP)
	in a,(099h)		;14b9   ; al VDP
	ld a,l			;14bb
	out (099h),a		;14bc   ; al VDP
	ld a,h			;14be
	and 07fh		;14bf   ; A: solo los bits de 0x7F
	or 040h		;14c1   ; bit 6: es para escribir
	out (099h),a		;14c3   ; al VDP
	pop af			;14c5   ; A y banderas otra vez, como en 0x14B8
	ret			;14c6   ; fin de apunta_para_escribir

; ----------------------------------------------------------------------
; DATOS trozo_14C7: Un trozo de programa que nadie ejecuta
;   0x14c7..0x14d2  (11 bytes)
DATA_trozo_14C7:
	defb 0dbh,099h,07dh,0d3h,099h,07ch,0e6h,03fh,0d3h,099h,0c9h	; 14c7  ..}..|.?...

; ======================================================================
; CODIGO 0x14d2..0x1536  (100 bytes)
; ======================================================================


sube_a_la_vram:		; BC bytes de la memoria
	ex de,hl			;14d2   ; HL pasa a DE, y al reves
	di			;14d3   ; sin interrupciones mientras: HL, la direccion de la VRAM
	call apunta_para_escribir		;14d4   ; HL, la direccion de la VRAM
sube_a_la_vram_1:
	ld a,(de)			;14d7   ; lee el byte que toca: a la VRAM
	out (098h),a		;14d8   ; a la VRAM
	ex (sp),hl			;14da   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;14db   ; tiempo muerto: el VDP no va mas deprisa
	inc de			;14dc   ; DE al byte siguiente, para la proxima
	dec bc			;14dd   ; BC, una vuelta menos
	ld a,b			;14de   ; queda algo en BC?
	or c			;14df   ; cero si los dos bytes de BC lo son
	jr nz,sube_a_la_vram_1		;14e0   ; no: atras, a 0x14D7: a la VRAM
	ei			;14e2   ; vuelven las interrupciones, y con ellas la musica
	ret			;14e3   ; fin de sube_a_la_vram
llena_la_vram:		; BC bytes de A
	di			;14e4   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex af,af'			;14e5   ; guarda A en el otro juego: HL, la direccion de la VRAM
	call apunta_para_escribir		;14e6   ; HL, la direccion de la VRAM
llena_la_vram_1:
	ex af,af'			;14e9   ; recupera el A guardado: a la VRAM
	out (098h),a		;14ea   ; a la VRAM
	ex af,af'			;14ec   ; guarda A en el otro juego
	dec bc			;14ed   ; BC, una vuelta menos
	ld a,b			;14ee   ; queda algo en BC?
	or c			;14ef   ; cero si los dos bytes de BC lo son
	jr nz,llena_la_vram_1		;14f0   ; no: atras, a 0x14E9: a la VRAM
	ei			;14f2   ; vuelven las interrupciones, y con ellas la musica
	ret			;14f3   ; fin de llena_la_vram
pon_la_interrupcion:		; Un jp a la nuestra en 0x0038
	di			;14f4   ; sin interrupciones mientras: la rutina: solo mira al VDP
	ld a,0c3h		;14f5
	ld (00038h),a		;14f7
	ld hl,interrupcion		;14fa   ; la rutina: solo mira al VDP
	ld (00039h),hl		;14fd
	ei			;1500   ; vuelven las interrupciones, y con ellas la musica
	ret			;1501   ; fin de pon_la_interrupcion
interrupcion:		; Solo mira al VDP: en esta fase no hay sonido
	di			;1502   ; sin interrupciones mientras: al VDP
	push af			;1503   ; guarda A y banderas: hace falta para otra cosa (al VDP)
	in a,(099h)		;1504   ; al VDP
	pop af			;1506   ; A y banderas otra vez, como en 0x1503
	ei			;1507   ; vuelven las interrupciones, y con ellas la musica
	ret			;1508   ; fin de interrupcion
color_del_msx:		; Con la tabla de 0x1536
	push hl			;1509   ; guarda HL: hace falta para otra cosa
	push bc			;150a   ; guarda BC: hace falta para otra cosa
	ld b,a			;150b
	and 007h		;150c   ; A: solo los bits de 7
	ld c,a			;150e
	ld a,b			;150f
	and 078h		;1510   ; A: solo los bits de 0x78
	rrca			;1512   ; A: gira a la derecha
	rrca			;1513   ; A: gira a la derecha
	rrca			;1514   ; A: gira a la derecha
	ld l,a			;1515
	and 008h		;1516   ; A: solo los bits de 8
	or c			;1518
	ld c,a			;1519
	ld a,l			;151a
	ld hl,01536h		;151b   ; dieciseis
	add a,l			;151e   ; A + dieciseis, byte bajo
	ld l,a			;151f
	jr nc,color_del_msx_1		;1520   ; no: adelante, a 0x1523: dieciseis
	inc h			;1522
color_del_msx_1:
	ld b,(hl)			;1523
	ld hl,01536h		;1524   ; dieciseis
	ld a,c			;1527
	add a,l			;1528   ; A + dieciseis, byte bajo
	ld l,a			;1529
	jr nc,color_del_msx_2		;152a   ; no: adelante, a 0x152D
	inc h			;152c
color_del_msx_2:
	ld a,(hl)			;152d   ; lee el byte que toca
	rlca			;152e   ; A: gira a la izquierda
	rlca			;152f   ; A: gira a la izquierda
	rlca			;1530   ; A: gira a la izquierda
	rlca			;1531   ; A: gira a la izquierda
	or b			;1532
	pop bc			;1533   ; BC otra vez, como en 0x150A
	pop hl			;1534   ; HL otra vez, como en 0x1509
	ret			;1535   ; fin de color_del_msx

; ----------------------------------------------------------------------
; DATOS colores_del_spectrum: Dieciseis: los del Spectrum, en el MSX
;   0x1536..0x1546  (16 bytes)
DATA_colores_del_spectrum:
	defb 001h,004h,006h,00dh,00ch,005h,00ah,00eh,001h,004h,006h,008h,002h,007h,00bh,00fh	; 1536  ................

; ======================================================================
; CODIGO 0x1546..0x1567  (33 bytes)
; ======================================================================


repite_o_pasa:		; S, otra vez la fase; N, la siguiente
	xor a			;1546   ; A a cero, para borra los puntos y pone el color A
	call pantalla_de_un_color		;1547   ; borra los puntos y pone el color A
	ld ix,01567h		;154a   ; S REPITE LA FASE, N PASA A LA SIGUIENTE
	call escribe_los_textos		;154e   ; columna, linea y texto, hasta un 0xFF
repite_o_pasa_1:
	ld a,0f5h		;1551
	out (0aah),a		;1553   ; que fila del teclado
	in a,(0a9h)		;1555   ; la fila del teclado
	and 001h		;1557   ; A: solo los bits de 1
	ret z			;1559   ; sale de repite_o_pasa si es cero: la fila del teclado
	ld a,0f4h		;155a
	out (0aah),a		;155c   ; que fila del teclado
	in a,(0a9h)		;155e   ; la fila del teclado
	and 008h		;1560   ; A: solo los bits de 8
	jp z,carga_la_siguiente		;1562   ; si: se muda a 0xFF00 para leer encima de si misma
	jr repite_o_pasa_1		;1565   ; atras, a 0x1551: que fila del teclado

; ----------------------------------------------------------------------
; DATOS textos_de_elegir: S REPITE LA FASE, N PASA A LA SIGUIENTE
;   0x1567..0x15a0  (57 bytes)
DATA_textos_de_elegir:
	defb 000h,002h,005h,050h,055h,04ch,053h,041h,03ah,0a0h,001h,005h,044h,020h,053h,020h	; 1567  ...PULSA:...D S 
	defb 052h,045h,050h,049h,054h,045h,020h,04ch,041h,020h,046h,041h,053h,0c5h,001h,007h	; 1577  REPITE LA FAS...
	defb 042h,020h,04eh,020h,050h,041h,053h,041h,020h,041h,020h,04ch,041h,020h,053h,049h	; 1587  B N PASA A LA SI
	defb 047h,055h,049h,045h,04eh,054h,045h,0a0h,0ffh	; 1597  GUIENTE..

; ======================================================================
; CODIGO 0x15a0..0x15b0  (16 bytes)
; ======================================================================


ensenia_la_clave:		; EVAMARIASEFUE, la de la fase 2
	ld ix,015b0h		;15a0   ; CODIGO PARA LA SIGUIENTE FASE
	call escribe_los_textos		;15a4   ; columna, linea y texto, hasta un 0xFF
	call espera_que_suelten		;15a7   ; hasta que no haya ninguna
	call espera_una_tecla		;15aa   ; hasta que haya alguna
	jp repite_o_pasa		;15ad   ; S, otra vez la fase

; ----------------------------------------------------------------------
; DATOS textos_de_la_clave: CODIGO PARA LA SIGUIENTE FASE: EVAMARIASEFUE
;   0x15b0..0x15ed  (61 bytes)
DATA_textos_de_la_clave:
	defb 000h,008h,005h,020h,043h,04fh,044h,049h,047h,04fh,020h,050h,041h,052h,041h,020h	; 15b0  ... CODIGO PARA 
	defb 04ch,041h,020h,053h,049h,047h,055h,049h,045h,04eh,054h,045h,020h,046h,041h,053h	; 15c0  LA SIGUIENTE FAS
	defb 045h,0a0h,000h,00ah,047h,020h,020h,020h,020h,020h,020h,020h,020h,045h,056h,041h	; 15d0  E...G        EVA
	defb 04dh,041h,052h,049h,041h,053h,045h,046h,055h,045h,020h,0a0h,0ffh	; 15e0  MARIASEFUE ..

; ======================================================================
; CODIGO 0x15ed..0x160f  (34 bytes)
; ======================================================================


carga_la_siguiente:		; Se muda a 0xFF00 para leer encima de si misma
	xor a			;15ed   ; A a cero, para borra los puntos y pone el color A
	call pantalla_de_un_color		;15ee   ; borra los puntos y pone el color A
	ld ix,01664h		;15f1   ; -
	call escribe_los_textos		;15f5   ; columna, linea y texto, hasta un 0xFF
	call espera_que_suelten		;15f8   ; hasta que no haya ninguna
	call espera_una_tecla		;15fb   ; hasta que haya alguna
	call espera_que_suelten		;15fe   ; hasta que no haya ninguna
	ld hl,0160fh		;1601   ; se copia a 0xFF00
	ld de,0ff00h		;1604
	ld bc,00055h		;1607   ; 85 bytes
	ldir		;160a   ; copia se copia
	jp 0ff00h		;160c

; ----------------------------------------------------------------------
; DATOS lector_mudado: Se copia a 0xFF00: lee la fase 2 encima de esta
;   0x160f..0x1664  (85 bytes)
DATA_lector_mudado:
	defb 0ddh,021h,0f0h,0ffh,011h,001h,000h,03eh,0ffh,037h,0cdh,062h,005h,030h,0f1h,03ah	; 160f  .!.....>.7.b.0.:
	defb 0f0h,0ffh,0feh,002h,020h,0eah,0ddh,021h,060h,010h,0ddh,0e5h,011h,000h,040h,03eh	; 161f  .... ..!`.....@>
	defb 0ffh,037h,0cdh,062h,005h,0ddh,0e1h,030h,0d7h,011h,000h,040h,001h,000h,040h,0ddh	; 162f  .7.b...0...@..@.
	defb 009h,03eh,0ffh,037h,0ddh,0e5h,0cdh,062h,005h,0ddh,0e1h,030h,0c3h,000h,011h,068h	; 163f  .>.7...b...0...h
	defb 01fh,001h,000h,040h,0ddh,009h,03eh,0ffh,037h,0ddh,0e5h,0cdh,062h,005h,0ddh,0e1h	; 164f  ...@..>.7...b...
	defb 0dah,060h,010h,018h,0abh	; 165f

; ----------------------------------------------------------------------
; DATOS textos_de_la_cinta: -
;   0x1664..0x16a1  (61 bytes)
DATA_textos_de_la_cinta:
	defb 004h,006h,004h,020h,020h,020h,020h,050h,055h,04ch,053h,041h,020h,055h,04eh,041h	; 1664  ...    PULSA UNA
	defb 020h,054h,045h,043h,04ch,041h,0a0h,008h,008h,004h,020h,020h,020h,020h,020h,020h	; 1674   TECLA....      
	defb 020h,0d9h,004h,00ah,044h,050h,04fh,04eh,020h,045h,04eh,020h,04dh,041h,052h,043h	; 1684   ...DPON EN MARC
	defb 048h,041h,020h,045h,04ch,020h,043h,041h,053h,045h,054h,0c5h,0ffh	; 1694  HA EL CASET..

; ======================================================================
; CODIGO 0x16a1..0x1722  (129 bytes)
; ======================================================================


una_letra:		; Sus ocho puntos y su color
	push hl			;16a1   ; guarda HL, que saldra en DE
	ld de,0151ah		;16a2
	cp 041h		;16a5   ; 0x41?
	jr nc,una_letra_1		;16a7   ; no: adelante, a 0x16B3
	ld de,0174ah		;16a9
	cp 020h		;16ac   ; 0x20?
	jr z,una_letra_1		;16ae   ; si: adelante, a 0x16B3
	ld de,0167ah		;16b0   ; 5754: para sumarlo
una_letra_1:
	ld l,a			;16b3
	ld h,000h		;16b4   ; H a cero, para multiplicar solo L
	add hl,hl			;16b6   ; HL x 2, y quedan 2
	add hl,hl			;16b7   ; HL x 2, y quedan 1
	add hl,hl			;16b8   ; HL x 2, y ya esta
	add hl,de			;16b9   ; HL + 5754: para sumarlo
	pop de			;16ba   ; DE, con lo que habia en HL
	push de			;16bb   ; guarda DE, que saldra en HL
	ld bc,00008h		;16bc
	call sube_a_la_vram		;16bf   ; BC bytes de la memoria
	exx			;16c2   ; cambia al otro juego de registros
	push bc			;16c3   ; guarda BC: hace falta para otra cosa
	exx			;16c4   ; vuelve a los de antes
	pop bc			;16c5   ; BC otra vez, como en 0x16C3
	pop hl			;16c6   ; HL, con lo que habia en DE
	ld a,h			;16c7
	add a,020h		;16c8   ; A + 0x20
	ld h,a			;16ca
	ld a,c			;16cb
	call color_del_msx		;16cc   ; con la tabla de 0x1536
	ld bc,00008h		;16cf
	call llena_la_vram		;16d2   ; BC bytes de A
	ret			;16d5   ; fin de una_letra
escribe_un_texto:		; El color, y letras hasta la que lleva el bit 7
	call casilla_a_vram		;16d6   ; igual, con C en casillas
	ld a,(de)			;16d9   ; lee el byte que toca
	exx			;16da   ; cambia al otro juego de registros
	ld c,a			;16db
	exx			;16dc   ; vuelve a los de antes
	inc de			;16dd   ; DE al byte siguiente, que es el que toca
escribe_un_texto_1:
	ld a,(de)			;16de   ; lee el byte que toca
	res 7,a		;16df   ; quita el bit 7 de A
	push hl			;16e1   ; guarda HL mientras llama a una_letra
	push de			;16e2   ; guarda DE mientras llama a una_letra
	call una_letra		;16e3   ; sus ocho puntos y su color
	pop de			;16e6   ; DE otra vez, como en 0x16E2
	pop hl			;16e7   ; HL otra vez, como en 0x16E1
	ld bc,00040h		;16e8   ; 64: para sumarlo
	ld a,h			;16eb
	or 007h		;16ec   ; A, con los bits de 7 puestos
	add hl,bc			;16ee   ; HL + 64: para sumarlo
	cp h			;16ef   ; A, contra 64: para sumarlo, byte alto
	jr nc,escribe_un_texto_2		;16f0   ; no: adelante, a 0x16FD
	res 6,l		;16f2   ; quita el bit 6 de 64: para sumarlo, byte bajo
	res 7,l		;16f4   ; quita el bit 7 de 64: para sumarlo, byte bajo
	and 018h		;16f6   ; A: solo los bits de 0x18
	ld h,a			;16f8
	ld a,008h		;16f9
	add a,l			;16fb
	ld l,a			;16fc
escribe_un_texto_2:
	ld a,(de)			;16fd   ; lee el byte que toca
	inc de			;16fe   ; DE al byte siguiente, para la proxima
	bit 7,a		;16ff   ; bit 7 de A?
	jr z,escribe_un_texto_1		;1701   ; no: atras, a 0x16DE: sus ocho puntos y su color
	ret			;1703   ; fin de escribe_un_texto
escribe_los_textos:		; Columna, linea y texto, hasta un 0xFF
	ld a,(ix+000h)		;1704   ; la columna del texto
	cp 0ffh		;1707   ; es 0xFF? (la columna del texto)
	ret z			;1709   ; sale de escribe_los_textos si es igual (la columna del texto)
	add a,a			;170a   ; x 8: la columna del texto
	add a,a			;170b   ; x 8: la columna del texto
	add a,a			;170c   ; x 8: la columna del texto
	ld c,a			;170d   ; la columna del texto + la + + la columna del, a C
	ld a,(ix+001h)		;170e   ; su linea
	add a,a			;1711   ; x 8: su linea
	add a,a			;1712   ; x 8: su linea
	add a,a			;1713   ; x 8: su linea
	ld b,a			;1714   ; su linea + su linea + su + su linea + su linea +, a B
	push ix		;1715   ; IX pasa a DE
	pop de			;1717   ; y ya esta en DE
	inc de			;1718   ; DE al byte siguiente, para la proxima
	inc de			;1719   ; DE al byte siguiente, para la proxima
	call escribe_un_texto		;171a   ; el color, y letras hasta la que lleva el bit 7
	push de			;171d   ; DE pasa a IX
	pop ix		;171e   ; y ya esta en IX
	jr escribe_los_textos		;1720   ; columna, linea y texto, hasta un 0xFF

; ----------------------------------------------------------------------
; DATOS letras: De la A a la Z, y las cifras, ocho bytes cada una
;   0x1722..0x1852  (304 bytes)
DATA_letras:
	defb 000h,01eh,03eh,024h,06eh,07eh,0e6h,0ceh,000h,07ch,076h,036h,03ch,066h,06eh,0fch	; 1722  ..>$n~...|v6<fn.
	defb 000h,03ch,076h,0e0h,0e0h,0e0h,0ech,078h,000h,07ch,076h,036h,036h,066h,06eh,0fch	; 1732  .<v....x.|v66fn.
	defb 000h,07eh,076h,030h,03ch,060h,06eh,0feh,000h,07eh,076h,030h,03ch,060h,060h,0f0h	; 1742  .~v0<`n..~v0<``.
	defb 000h,03ch,076h,0e0h,0eeh,0e6h,0ech,07ch,000h,076h,076h,024h,07ch,064h,06eh,0eeh	; 1752  .<v....|.vv$|dn.
	defb 000h,03ch,038h,018h,018h,030h,030h,078h,000h,01eh,01ch,00ch,00ch,06ch,078h,038h	; 1762  .<8..00x.....lx8
	defb 000h,076h,076h,02ch,078h,07ch,06eh,0e6h,000h,078h,070h,030h,030h,060h,066h,0feh	; 1772  .vv,x|n..xp00`f.
	defb 000h,063h,077h,03eh,03eh,06ah,062h,0e7h,000h,076h,074h,03ch,03ch,06ch,064h,0eeh	; 1782  .cw>>jb..vt<<ld.
	defb 000h,03ch,076h,0e6h,0e6h,0eeh,0ech,078h,000h,07ch,076h,036h,03ch,060h,060h,0e0h	; 1792  .<v....x.|v6<``.
	defb 000h,03ch,076h,0e6h,0c6h,0d6h,0ech,07ah,000h,07ch,076h,036h,03ch,06ch,066h,0e6h	; 17a2  .<v....z.|v6<lf.
	defb 000h,03ch,076h,0e0h,07ch,00eh,0ech,078h,000h,07eh,05ah,018h,018h,030h,030h,078h	; 17b2  .<v.|..x.~Z..00x
	defb 000h,066h,066h,066h,0ceh,0cch,0fch,070h,000h,066h,066h,0e6h,0eeh,0ech,078h,030h	; 17c2  .fff...p.ff...x0
	defb 000h,066h,066h,0e6h,0c6h,0d6h,0feh,06ch,000h,076h,076h,03ch,018h,03ch,06eh,0e6h	; 17d2  .ff....l.vv<.<n.
	defb 000h,076h,076h,03ch,018h,038h,030h,078h,000h,07eh,04eh,01ch,018h,038h,072h,07eh	; 17e2  .vv<.80x.~N..8r~
	defb 000h,000h,000h,000h,000h,00ch,01ch,018h,000h,03ch,076h,0eeh,0f6h,0eeh,0ech,078h	; 17f2  .........<v....x
	defb 000h,018h,038h,078h,018h,030h,030h,078h,000h,03ch,07eh,06eh,01ch,038h,072h,07eh	; 1802  ..8x.00x.<~n.8r~
	defb 000h,03ch,06eh,006h,01ch,006h,06eh,03ch,000h,01ch,03ch,06ch,05eh,07eh,018h,03ch	; 1812  .<n...n<..<l^~.<
	defb 000h,07ch,066h,060h,07ch,00eh,0ech,078h,000h,03ch,076h,0e0h,0fch,0ceh,0ech,078h	; 1822  .|f`|..x.<v....x
	defb 000h,07eh,06eh,00ch,01ch,038h,030h,078h,000h,03ch,076h,066h,0fch,0ceh,0ech,078h	; 1832  .~n..80x.<vf...x
	defb 000h,03ch,076h,0e6h,07eh,00eh,0ech,078h,000h,000h,000h,000h,000h,000h,000h,000h	; 1842  .<v.~..x........

; ----------------------------------------------------------------------
; DATOS variables_de_la_fase: Del paseo, de la arena y de la mano
;   0x1852..0x1883  (49 bytes)
DATA_variables_de_la_fase:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1852  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1862  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,004h,000h,08eh,002h,007h	; 1872  ................
	defb 007h	; 1882

; ----------------------------------------------------------------------
; DATOS texto_que_no_sale: BIEN y MUY MALO, sin acabar: nadie lo escribe
;   0x1883..0x1892  (15 bytes)
DATA_texto_que_no_sale:
	defb 042h,049h,045h,04eh,020h,020h,020h,020h,007h,007h,04dh,055h,059h,020h,04dh	; 1883  BIEN    ..MUY M

; ----------------------------------------------------------------------
; DATOS dibujos_del_paseante: Donde esta cada uno
;   0x1892..0x189e  (12 bytes)
DATA_dibujos_del_paseante:
	defb 041h,04ch,0d7h,067h,0f7h,068h,017h,06ah,037h,06bh,097h,06bh	; 1892  AL.g.h.j7k.k

; ----------------------------------------------------------------------
; DATOS resto_189E: Nadie lo lee
;   0x189e..0x18ac  (14 bytes)
DATA_resto_189E:
	defb 087h,06ch,077h,06dh,087h,06ch,067h,06eh,057h,06fh,047h,070h,057h,06fh	; 189e  .lwm.lgnWoGpWo

; ======================================================================
; CODIGO 0x18ac..0x1941  (149 bytes)
; ======================================================================


arranque:		; Pantalla, tablas y el paseo
	di			;18ac   ; sin interrupciones mientras: la pila que habia
	ld (01941h),sp		;18ad   ; guarda la pila que habia
	ld sp,00fffh		;18b1
	call pon_la_interrupcion		;18b4   ; un jp a la nuestra en 0x0038
	call prepara_la_pantalla		;18b7   ; registros, puntos, colores y casillas
	ld sp,00fffh		;18ba
	ld a,092h		;18bd   ; 0x92, para los pasos que quedan
	ld (01943h),a		;18bf   ; guarda los pasos que quedan
	call pantalla_de_un_color		;18c2   ; borra los puntos y pone el color A
	call tabla_de_bytes_girados		;18c5   ; 256, en 0x7F00
	call borra_el_bufer		;18c8   ; los puntos a cero, y los colores a blanco sobre negro
	call prepara_el_paseo		;18cb   ; donde empieza y el guion
una_pantalla_del_paseo:		; Monta la calle y anda por ella
	ld sp,00fffh		;18ce
	call monta_la_calle		;18d1   ; las 35 piezas de esta pantalla, al bufer
un_paso_del_paseo:		; Hasta que se acaban los 146
	call mueve_y_pinta_al_paseante		;18d4   ; -
	call tapa_la_puerta		;18d7   ; dos piezas por delante, en la primera pantalla
	di			;18da   ; sin interrupciones mientras: 20 filas de 28
	call sube_los_colores		;18db   ; 20 filas de 28
	call sube_el_dibujo		;18de   ; los puntos
	ld a,(01943h)		;18e1   ; los pasos que quedan
	dec a			;18e4   ; los pasos que quedan - 1
	ld (01943h),a		;18e5   ; guarda los pasos que quedan
	jp z,acaba_el_paseo		;18e8   ; si: el salon, el papel, y empieza el puzle
	ei			;18eb   ; vuelven las interrupciones, y con ellas la musica
	call repon_lo_de_detras		;18ec   ; todo lo guardado, del ultimo al primero
	ld hl,00000h		;18ef
	ld de,00000h		;18f2
	ld bc,00fa0h		;18f5   ; 4000 bytes
	ldir		;18f8   ; copia BC bytes de HL a DE
	jr un_paso_del_paseo		;18fa   ; hasta que se acaban los 146
acaba_el_paseo:		; El salon, el papel, y empieza el puzle
	di			;18fc   ; sin interrupciones mientras: lo mismo, al reves
	call se_borra_poco_a_poco		;18fd   ; lo mismo, al reves
acaba_el_paseo_1:
	ld a,004h		;1900
	call espera_un_rato		;1902   ; A veces 16 KB
	call borra_el_bufer		;1905   ; los puntos a cero, y los colores a blanco sobre negro
	call ensenia_el_salon		;1908   ; Y las siete imagenes en que coge el papel
	ld a,006h		;190b
	call espera_un_rato		;190d   ; A veces 16 KB
	ld b,008h		;1910   ; 8 vueltas
	ld hl,0110eh		;1912   ; ocho, uno por pasada
acaba_el_paseo_2:
	push hl			;1915   ; guarda HL mientras llama a color_del_msx y solo_los_colores
	push bc			;1916   ; guarda BC mientras llama a color_del_msx y solo_los_colores
	ld a,(hl)			;1917   ; lee ocho, uno por pasada
	call color_del_msx		;1918   ; con la tabla de 0x1536
	call solo_los_colores		;191b   ; -
	ld a,001h		;191e
	call espera_un_rato		;1920   ; A veces 16 KB
	pop bc			;1923   ; BC otra vez, como en 0x1916
	pop hl			;1924   ; HL otra vez: -
	inc hl			;1925   ; HL al byte siguiente, para la proxima
	djnz acaba_el_paseo_2		;1926   ; repite desde 0x1915, 8 vueltas: con la tabla
	ld a,011h		;1928
	call solo_los_colores		;192a   ; -
	ld a,00ah		;192d
	call espera_un_rato		;192f   ; A veces 16 KB
	call puzle		;1932   ; lo pinta y no acaba hasta que las doce estan en su sitio
	call pantalla_de_un_color		;1935   ; borra los puntos y pone el color A
	call ensenia_la_clave		;1938   ; EVAMARIASEFUE, la de la fase 2
	call pantalla_de_un_color		;193b   ; borra los puntos y pone el color A
	jp acaba_el_paseo_1		;193e   ; atras, a 0x1900: A veces 16 KB

; ----------------------------------------------------------------------
; DATOS cuenta_del_paseo: La pila de antes, y los pasos que quedan
;   0x1941..0x1944  (3 bytes)
DATA_cuenta_del_paseo:
	defb 000h,000h,000h	; 1941

; ======================================================================
; CODIGO 0x1944..0x1a7d  (313 bytes)
; ======================================================================


borra_el_bufer:		; Los puntos a cero, y los colores a blanco sobre negro
	ld hl,08000h		;1944   ; el bufer de puntos
	ld de,08001h		;1947
	ld (hl),000h		;194a   ; 0, en el bufer de puntos
	ld bc,0117fh		;194c   ; 4479 bytes
	ldir		;194f   ; copia el bufer de puntos
	ld hl,09180h		;1951   ; el bufer de colores
	ld de,09181h		;1954
	ld bc,0022fh		;1957   ; 559 bytes
	ld (hl),0f1h		;195a   ; 0xF1, en el bufer de colores
	ldir		;195c   ; copia el bufer de colores
	ret			;195e   ; fin de borra_el_bufer
mueve_la_arena:		; Diez granos, y cuando no quedan baraja otra vez
	ld a,(01876h)		;195f   ; lo que falta para dar la vuelta al reloj
	and a			;1962   ; es cero? (lo que falta para dar la vuelta al reloj)
	jp nz,da_la_vuelta_al_reloj		;1963   ; no: en tres dibujos, y vuelta a barajar
	ld a,(01877h)		;1966   ; la cuenta de los granos
	inc a			;1969   ; la cuenta de los granos + 1
	cp 006h		;196a   ; la cuenta de los granos: 6?
	jr c,mueve_la_arena_1		;196c   ; si: adelante, a 0x196F: la cuenta de los granos
	xor a			;196e   ; A a cero, para la cuenta de los granos
mueve_la_arena_1:
	ld (01877h),a		;196f   ; guarda la cuenta de los granos
	ld a,0ffh		;1972   ; 0xFF, para si ya ha soltado un grano
	jr nz,mueve_la_arena_2		;1974   ; no: adelante, a 0x1977: si ya ha soltado un grano
	xor a			;1976   ; A a cero, para si ya ha soltado un grano
mueve_la_arena_2:
	ld (01878h),a		;1977   ; guarda si ya ha soltado un grano
	ld b,00ah		;197a   ; 10 vueltas
	ld ix,02541h		;197c   ; los granos que caen
mueve_la_arena_3:
	push bc			;1980   ; guarda BC mientras llama a punto_del_bufer
	ld a,(ix+000h)		;1981   ; la columna del grano
	cp 0ffh		;1984   ; es 0xFF? (la columna del grano)
	jr z,suelta_un_grano		;1986   ; si: uno de cada seis cuadros
	ld c,a			;1988   ; la columna del grano, a C
	ld b,(ix+001h)		;1989   ; la linea del grano
	inc b			;198c   ; la linea del grano + 1
	call punto_del_bufer		;198d   ; HL, su byte, y E, su bit
	and (hl)			;1990
	jr z,cae_un_grano		;1991   ; si: -
	inc c			;1993
	call punto_del_bufer		;1994   ; HL, su byte, y E, su bit
	and (hl)			;1997
	jr z,cae_un_grano		;1998   ; si: -
	dec c			;199a
	dec c			;199b
	call punto_del_bufer		;199c   ; HL, su byte, y E, su bit
	and (hl)			;199f
	jr z,cae_un_grano		;19a0   ; si: -
	ld (ix+000h),0ffh		;19a2   ; la columna del grano: 0xFF
mueve_la_arena_4:
	pop bc			;19a6   ; BC otra vez, como en 0x1980
	inc ix		;19a7   ; IX al byte siguiente
	inc ix		;19a9   ; IX al byte siguiente
	djnz mueve_la_arena_3		;19ab   ; repite desde 0x1980, B vueltas: la columna del grano
	ret			;19ad   ; fin de mueve_la_arena
cae_un_grano:		; -
	ld a,e			;19ae
	or (hl)			;19af
	ld (hl),a			;19b0   ; lo guarda donde apunta HL
	ld e,c			;19b1
	ld c,(ix+000h)		;19b2   ; la columna del grano
	ld b,(ix+001h)		;19b5   ; la linea del grano
	ld (ix+000h),e		;19b8   ; guarda la columna del grano
	inc (ix+001h)		;19bb   ; la linea del grano, uno mas
	call punto_del_bufer		;19be   ; HL, su byte, y E, su bit
	xor (hl)			;19c1
	ld (hl),a			;19c2   ; lo guarda donde apunta HL: HL, su byte, y E, su bit
	jr mueve_la_arena_4		;19c3   ; atras, a 0x19A6
suelta_un_grano:		; Uno de cada seis cuadros
	ld a,(01878h)		;19c5   ; si ya ha soltado un grano
	and a			;19c8   ; es cero? (si ya ha soltado un grano)
	jr nz,mueve_la_arena_4		;19c9   ; no: atras, a 0x19A6
	ld a,0ffh		;19cb   ; 0xFF, para si ya ha soltado un grano
	ld (01878h),a		;19cd   ; guarda si ya ha soltado un grano
	ld a,(01a7dh)		;19d0   ; por que columna cae el grano
	inc a			;19d3   ; por que columna cae el grano + 1
	cp 003h		;19d4   ; por que columna cae el grano: 3?
	jr c,suelta_un_grano_1		;19d6   ; si: adelante, a 0x19D9: por que columna cae el grano
	xor a			;19d8   ; A a cero, para por que columna cae el grano
suelta_un_grano_1:
	ld (01a7dh),a		;19d9   ; guarda por que columna cae el grano
	add a,0c7h		;19dc   ; A + 0xC7
	ld c,a			;19de
	ld b,022h		;19df
	call punto_del_bufer		;19e1   ; HL, su byte, y E, su bit
	and (hl)			;19e4
	jr nz,mueve_la_arena_4		;19e5   ; no: atras, a 0x19A6
	ld a,e			;19e7
	or (hl)			;19e8
	ld (hl),a			;19e9   ; lo guarda donde apunta HL
	ld (ix+000h),c		;19ea   ; guarda la columna del grano
	ld (ix+001h),b		;19ed   ; guarda la linea del grano
	push ix		;19f0   ; guarda IX mientras llama a baja_el_nivel
	call baja_el_nivel		;19f2   ; quita arena de arriba y la pone abajo
	pop ix		;19f5   ; IX otra vez, como en 0x19F0
	jr mueve_la_arena_4		;19f7   ; atras, a 0x19A6
baja_el_nivel:		; Quita arena de arriba y la pone abajo
	ld ix,02577h		;19f9   ; el nivel de la arena
	ld de,00005h		;19fd
	ld a,(01879h)		;1a00   ; el lado que toca bajar
	xor 080h		;1a03   ; el lado que toca bajar, con los bits de 0x80 del reves
	ld (01879h),a		;1a05   ; guarda el lado que toca bajar
baja_el_nivel_1:
	ld hl,01879h		;1a08   ; el lado que toca bajar
	bit 7,(hl)		;1a0b   ; bit 7 del lado que toca bajar?
	jr z,baja_el_nivel_2		;1a0d   ; no: adelante, a 0x1A1D: lo que falta a la derecha
	ld a,(ix+003h)		;1a0f   ; lo que falta a la izquierda
	and a			;1a12   ; es cero? (lo que falta a la izquierda)
	jr nz,baja_el_nivel_5		;1a13   ; no: adelante, a 0x1A57: lo que falta a la izquierda, uno menos
	ld a,(ix+004h)		;1a15   ; lo que falta a la derecha
	and a			;1a18   ; es cero? (lo que falta a la derecha)
	jr nz,baja_el_nivel_6		;1a19   ; no: adelante, a 0x1A6A: lo que falta a la derecha, uno menos
	jr baja_el_nivel_3		;1a1b   ; adelante, a 0x1A29: por que fila de arena va
baja_el_nivel_2:
	ld a,(ix+004h)		;1a1d   ; lo que falta a la derecha
	and a			;1a20   ; es cero? (lo que falta a la derecha)
	jr nz,baja_el_nivel_6		;1a21   ; no: adelante, a 0x1A6A: lo que falta a la derecha, uno menos
	ld a,(ix+003h)		;1a23   ; lo que falta a la izquierda
	and a			;1a26   ; es cero? (lo que falta a la izquierda)
	jr nz,baja_el_nivel_5		;1a27   ; no: adelante, a 0x1A57: lo que falta a la izquierda, uno menos
baja_el_nivel_3:
	ld hl,(0187ah)		;1a29   ; por que fila de arena va
	inc hl			;1a2c   ; HL al byte siguiente de por que fila de arena va
	inc hl			;1a2d   ; HL al byte siguiente de por que fila de arena va
	ld (0187ah),hl		;1a2e   ; guarda por que fila de arena va
	ld a,(0187ch)		;1a31   ; la linea de la arena
	inc a			;1a34   ; la linea de la arena + 1
	ld (0187ch),a		;1a35   ; guarda la linea de la arena
	ld (ix+000h),a		;1a38   ; guarda la linea de arriba
	ld (ix+001h),0c8h		;1a3b   ; la columna, a la izquierda: 0xC8
	ld (ix+002h),0c9h		;1a3f   ; la columna, a la derecha: 0xC9
	ld a,(hl)			;1a43   ; lee por que fila de arena va
	and a			;1a44   ; mira si A es cero
	jr z,baja_el_nivel_4		;1a45   ; si: adelante, a 0x1A51: lo que falta para dar la vuelta al reloj
	ld (ix+003h),a		;1a47   ; guarda lo que falta a la izquierda
	inc hl			;1a4a   ; HL al byte siguiente de por que fila de arena va
	ld a,(hl)			;1a4b   ; lee por que fila de arena va
	ld (ix+004h),a		;1a4c   ; guarda lo que falta a la derecha
	jr baja_el_nivel_1		;1a4f   ; atras, a 0x1A08: el lado que toca bajar
baja_el_nivel_4:
	ld a,006h		;1a51   ; 6, para lo que falta para dar la vuelta al reloj
	ld (01876h),a		;1a53   ; guarda lo que falta para dar la vuelta al reloj
	ret			;1a56   ; fin de baja_el_nivel
baja_el_nivel_5:
	dec (ix+003h)		;1a57   ; lo que falta a la izquierda, uno menos
	ld c,(ix+001h)		;1a5a   ; la columna, a la izquierda
	ld b,(ix+000h)		;1a5d   ; la linea de arriba
	call punto_del_bufer		;1a60   ; HL, su byte, y E, su bit
	cpl			;1a63
	and (hl)			;1a64
	ld (hl),a			;1a65   ; lo guarda donde apunta HL: HL, su byte, y E, su bit
	dec (ix+001h)		;1a66   ; la columna, a la izquierda, uno menos
	ret			;1a69   ; fin de baja_el_nivel
baja_el_nivel_6:
	dec (ix+004h)		;1a6a   ; lo que falta a la derecha, uno menos
	ld c,(ix+002h)		;1a6d   ; la columna, a la derecha
	ld b,(ix+000h)		;1a70   ; la linea de arriba
	call punto_del_bufer		;1a73   ; HL, su byte, y E, su bit
	cpl			;1a76
	and (hl)			;1a77
	ld (hl),a			;1a78   ; lo guarda donde apunta HL: HL, su byte, y E, su bit
	inc (ix+002h)		;1a79   ; la columna, a la derecha, uno mas
	ret			;1a7c   ; fin de baja_el_nivel

; ----------------------------------------------------------------------
; DATOS cuadros_por_grano: -
;   0x1a7d..0x1a7e  (1 bytes)
DATA_cuadros_por_grano:
	defb 000h	; 1a7d

; ======================================================================
; CODIGO 0x1a7e..0x1b5c  (222 bytes)
; ======================================================================


da_la_vuelta_al_reloj:		; En tres dibujos, y vuelta a barajar
	ld a,(01876h)		;1a7e   ; lo que falta para dar la vuelta al reloj
	dec a			;1a81   ; lo que falta para dar la vuelta al reloj - 1
	ld (01876h),a		;1a82   ; guarda lo que falta para dar la vuelta al reloj
	res 0,a		;1a85   ; quita el bit 0 de lo que falta para dar la vuelta al reloj
	ld e,a			;1a87   ; lo que falta para dar la vuelta al reloj, a E
	ld d,000h		;1a88   ; D a cero: solo cuenta E
	ld hl,00000h		;1a8a   ; 0: a lo que se suma
	add hl,de			;1a8d   ; 0: a lo que se suma + DE
	ld e,(hl)			;1a8e   ; E, byte bajo de la direccion leida
	inc hl			;1a8f   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;1a90   ; D, byte alto: -
	ld bc,04006h		;1a91
	ld hl,08016h		;1a94
	ld de,03d37h		;1a97   ; -
	call copia_al_bufer		;1a9a   ; B lineas de C columnas
	ld a,(01876h)		;1a9d   ; lo que falta para dar la vuelta al reloj
	and a			;1aa0   ; es cero? (lo que falta para dar la vuelta al reloj)
	ret nz			;1aa1   ; sale de da_la_vuelta_al_reloj si no es cero: lo que falta para dar la vuelta al reloj
	call reloj_lleno		;1aa2   ; -
	xor a			;1aa5   ; A a cero, para el paso del paseante, y si hay que pintar
	ld (01867h),a		;1aa6   ; guarda el paso del paseante, y si hay que pintar
	jp baraja_las_piezas		;1aa9   ; doscientos cincuenta y seis movimientos al azar
reloj_lleno:		; -
	ld hl,02541h		;1aac   ; los granos que caen
	ld de,02542h		;1aaf
	ld bc,00035h		;1ab2   ; 53 bytes
	ld (hl),0ffh		;1ab5   ; 0xFF, en los granos que caen
	ldir		;1ab7   ; copia los granos que caen
	xor a			;1ab9   ; A a cero, para si ya ha soltado un grano
	ld (01878h),a		;1aba   ; guarda si ya ha soltado un grano
	ld (01879h),a		;1abd   ; guarda el lado que toca bajar
	ld a,00ch		;1ac0   ; 0x0C, para la linea de la arena
	ld (0187ch),a		;1ac2   ; guarda la linea de la arena
	ld hl,0257ch		;1ac5   ; cuantos granos caben en cada fila del reloj
	ld (0187ah),hl		;1ac8   ; guarda por que fila de arena va
	ld ix,02577h		;1acb   ; el nivel de la arena
	ld (ix+000h),a		;1acf   ; guarda la linea de arriba
	ld (ix+001h),0c8h		;1ad2   ; la columna, a la izquierda: 0xC8
	ld (ix+002h),0c9h		;1ad6   ; la columna, a la derecha: 0xC9
	ld a,(hl)			;1ada   ; lee cuantos granos caben en cada fila del reloj
	ld (ix+003h),a		;1adb   ; guarda lo que falta a la izquierda
	inc hl			;1ade   ; HL al byte siguiente de cuantos granos caben en cada fila del reloj
	ld a,(hl)			;1adf   ; lee cuantos granos caben en cada fila del reloj
	ld (ix+004h),a		;1ae0   ; guarda lo que falta a la derecha
	ret			;1ae3   ; fin de reloj_lleno
monta_la_calle:		; Las 35 piezas de esta pantalla, al bufer
	exx			;1ae4   ; cambia al otro juego de registros: el bufer de colores
	ld de,09180h		;1ae5   ; el bufer de colores
	exx			;1ae8   ; vuelve a los de antes: el bufer de puntos
	ld de,08000h		;1ae9   ; el bufer de puntos
	ld hl,(01872h)		;1aec   ; por donde va la calle
	ld bc,00705h		;1aef
	call filas_de_piezas		;1af2   ; cinco de siete
	ret			;1af5   ; fin de monta_la_calle
filas_de_piezas:		; Cinco de siete
	push bc			;1af6   ; guarda BC mientras llama a dibujo_de_la_pieza y pinta_una_pieza
	exx			;1af7   ; cambia al otro juego de registros
	push de			;1af8   ; guarda DE, que saldra en HL
	exx			;1af9   ; vuelve a los de antes
	push de			;1afa   ; guarda DE mientras llama a dibujo_de_la_pieza y pinta_una_pieza
filas_de_piezas_1:
	push bc			;1afb   ; guarda BC mientras llama a dibujo_de_la_pieza y pinta_una_pieza
	ld a,(hl)			;1afc   ; lee el byte que toca
	push hl			;1afd   ; guarda HL mientras llama a dibujo_de_la_pieza y pinta_una_pieza
	call dibujo_de_la_pieza		;1afe   ; 144 bytes cada una
	call pinta_una_pieza		;1b01   ; sus 32 lineas y sus colores
	ld hl,0fc84h		;1b04   ; 0xFC84: a lo que se suma
	add hl,de			;1b07   ; 0xFC84: a lo que se suma + DE
	ex de,hl			;1b08   ; HL pasa a DE, y al reves
	exx			;1b09   ; cambia al otro juego de registros
	ld hl,0ff94h		;1b0a   ; 0xFF94: a lo que se suma
	add hl,de			;1b0d   ; 0xFF94: a lo que se suma + 0xFC84: a lo que se suma
	ex de,hl			;1b0e   ; HL pasa a DE, y al reves
	exx			;1b0f   ; vuelve a los de antes
	pop hl			;1b10   ; HL otra vez: la columna en curso
	inc hl			;1b11   ; HL al byte siguiente, para la proxima
	pop bc			;1b12   ; BC otra vez: la columna en curso
	djnz filas_de_piezas_1		;1b13   ; repite desde 0x1AFB, B vueltas: 144 bytes cada
	ld (01870h),hl		;1b15   ; guarda la columna en curso
	pop de			;1b18   ; DE otra vez, como en 0x1AFA
	ld hl,00380h		;1b19   ; 0x0380: a lo que se suma
	add hl,de			;1b1c   ; 0x0380: a lo que se suma + DE
	ex de,hl			;1b1d   ; HL pasa a DE, y al reves
	exx			;1b1e   ; cambia al otro juego de registros
	pop hl			;1b1f   ; HL, con lo que habia en DE
	ld de,00070h		;1b20   ; 112: para sumarlo
	add hl,de			;1b23   ; HL + 112: para sumarlo
	ex de,hl			;1b24   ; HL pasa a DE, y al reves
	exx			;1b25   ; vuelve a los de antes: la columna en curso
	pop bc			;1b26   ; BC otra vez: la columna en curso
	ld hl,(01870h)		;1b27   ; la columna en curso
	dec c			;1b2a
	jr nz,filas_de_piezas		;1b2b   ; no: cinco de siete
	ret			;1b2d   ; fin de filas_de_piezas
pinta_una_pieza:		; Sus 32 lineas y sus colores
	call copia_32_por_32		;1b2e   ; cuatro bytes por linea
	jp colores_del_bloque_grande		;1b31   ; cuatro por cuatro, al bufer
copia_32_por_32:		; Cuatro bytes por linea
	ld a,020h		;1b34
copia_de_cuatro:		; A lineas
	ldi		;1b36   ; copia un byte
	ldi		;1b38   ; copia un byte
	ldi		;1b3a   ; copia un byte
	ldi		;1b3c   ; copia un byte
	ld bc,00018h		;1b3e   ; 24: para sumarlo
	ex de,hl			;1b41   ; HL pasa a DE, y al reves
	add hl,bc			;1b42   ; HL + 24: para sumarlo
	ex de,hl			;1b43   ; HL pasa a DE, y al reves
	dec a			;1b44
	jr nz,copia_de_cuatro		;1b45   ; no: A lineas
	ret			;1b47   ; fin de copia_de_cuatro
dibujo_de_la_pieza:		; 144 bytes cada una
	ld a,(hl)			;1b48   ; lee el byte que toca
dibujo_de_la_pieza_a:		; Lo mismo, con la pieza ya en A
	ld l,a			;1b49
	ld h,000h		;1b4a   ; H a cero, para multiplicar solo L
	ld b,004h		;1b4c   ; 4 vueltas
dibujo_de_la_pieza_a_1:
	add hl,hl			;1b4e   ; HL x 2, y ya esta
	djnz dibujo_de_la_pieza_a_1		;1b4f   ; repite desde 0x1B4E, 4 vueltas
	push hl			;1b51   ; guarda HL, que saldra en BC
	add hl,hl			;1b52   ; HL x 2, y quedan 2
	add hl,hl			;1b53   ; HL x 2, y quedan 1
	add hl,hl			;1b54   ; HL x 2, y ya esta
	pop bc			;1b55   ; BC, con lo que habia en HL
	add hl,bc			;1b56   ; HL + BC
	ld bc,03ee7h		;1b57
	add hl,bc			;1b5a   ; HL + cincuenta y ocho, de 32 por 32
	ret			;1b5b   ; fin de dibujo_de_la_pieza_a

; ----------------------------------------------------------------------
; DATOS trozo_1B5C: Un trozo de programa que nadie ejecuta
;   0x1b5c..0x1b66  (10 bytes)
DATA_trozo_1B5C:
	defb 078h,085h,0feh,0a0h,0d8h,03eh,0a0h,090h,06fh,0c9h	; 1b5c  x....>..o.

; ======================================================================
; CODIGO 0x1b66..0x1ce7  (385 bytes)
; ======================================================================


pinta_la_figura:		; Con mascara, y corrida lo que haga falta
	call guarda_lo_de_detras		;1b66   ; de la figura, para reponerlo
	ld (0186eh),bc		;1b69   ; guarda el sitio de la figura
	push hl			;1b6d   ; guarda HL, que saldra en BC
	push de			;1b6e   ; guarda DE mientras llama a linea_del_bufer
	call linea_del_bufer		;1b6f   ; HL, el byte de la linea B y la columna C
	pop de			;1b72   ; DE otra vez: para los bordes
	call prepara_la_mascara		;1b73   ; para los bordes
	ld a,(0186eh)		;1b76   ; el sitio de la figura
	pop bc			;1b79   ; BC, con lo que habia en HL
	and 007h		;1b7a   ; el sitio de la figura: solo los bits de 7
	sub 008h		;1b7c   ; el sitio de la figura - 8
	cpl			;1b7e
	add a,a			;1b7f   ; el sitio de la figura + el sitio de la figura
	add a,a			;1b80   ; el sitio de la figura + el sitio de la + el sitio de la figura + el sitio de la
	ld (pinta_la_figura_3+1),a		;1b81   ; guarda cuanto se corre la mascara, dentro del jr
	ld (pinta_la_figura_6+1),a		;1b84   ; guarda cuanto se corre el dibujo, dentro del jr
	push bc			;1b87   ; guarda BC: hace falta para otra cosa
	exx			;1b88   ; cambia al otro juego de registros
	pop bc			;1b89   ; BC otra vez: la mascara del borde
pinta_la_figura_1:
	push bc			;1b8a   ; guarda BC: hace falta para otra cosa (la mascara del borde)
	ld e,b			;1b8b
	exx			;1b8c   ; vuelve a los de antes: la mascara del borde
	ld a,(0186ch)		;1b8d   ; la mascara del borde
	ld b,a			;1b90   ; la mascara del borde, a B
	ld c,000h		;1b91
	push hl			;1b93   ; guarda HL: hace falta para otra cosa
	push hl			;1b94   ; guarda HL: hace falta para otra cosa
pinta_la_figura_2:
	ld a,(de)			;1b95   ; lee el byte que toca
pinta_la_figura_3:
	jr pinta_la_figura_3		;1b96   ; adelante, a 0x1B96
pinta_la_figura_4:
	srl a		;1b98   ; A: entre 2
	rr c		;1b9a   ; C: a la derecha, con el acarreo
	srl a		;1b9c   ; A: entre 2
	rr c		;1b9e   ; C: a la derecha, con el acarreo
	srl a		;1ba0   ; A: entre 2
	rr c		;1ba2   ; C: a la derecha, con el acarreo
	srl a		;1ba4   ; A: entre 2
	rr c		;1ba6   ; C: a la derecha, con el acarreo
	srl a		;1ba8   ; A: entre 2
	rr c		;1baa   ; C: a la derecha, con el acarreo
	srl a		;1bac   ; A: entre 2
	rr c		;1bae   ; C: a la derecha, con el acarreo
	srl a		;1bb0   ; A: entre 2
	rr c		;1bb2   ; C: a la derecha, con el acarreo
	or b			;1bb4
	and (hl)			;1bb5
	ld (hl),a			;1bb6   ; lo guarda donde apunta HL
	inc hl			;1bb7   ; HL al byte siguiente, para la proxima
	ld b,c			;1bb8
	ld c,000h		;1bb9
	inc de			;1bbb   ; DE al byte siguiente, para la proxima
	exx			;1bbc   ; cambia al otro juego de registros: la mascara del borde, del reves
	dec b			;1bbd
	exx			;1bbe   ; vuelve a los de antes: la mascara del borde, del reves
	jr nz,pinta_la_figura_2		;1bbf   ; no: atras, a 0x1B95
	ld a,(0186ah)		;1bc1   ; la mascara del borde, del reves
	or b			;1bc4   ; la mascara del borde, del reves, junto con B
	and (hl)			;1bc5   ; la mascara del borde, del reves, solo lo comun con .
	ld (hl),a			;1bc6   ; lo guarda donde apunta HL: la mascara del borde, del reves
	pop hl			;1bc7   ; HL otra vez, como en 0x1B94
	exx			;1bc8   ; cambia al otro juego de registros
	ld b,e			;1bc9
	exx			;1bca   ; vuelve a los de antes
	ld bc,00000h		;1bcb
pinta_la_figura_5:
	ld a,(de)			;1bce   ; lee el byte que toca
pinta_la_figura_6:
	jr pinta_la_figura_6		;1bcf   ; adelante, a 0x1BCF
pinta_la_figura_7:
	srl a		;1bd1   ; A: entre 2
	rr c		;1bd3   ; C: a la derecha, con el acarreo
	srl a		;1bd5   ; A: entre 2
	rr c		;1bd7   ; C: a la derecha, con el acarreo
	srl a		;1bd9   ; A: entre 2
	rr c		;1bdb   ; C: a la derecha, con el acarreo
	srl a		;1bdd   ; A: entre 2
	rr c		;1bdf   ; C: a la derecha, con el acarreo
	srl a		;1be1   ; A: entre 2
	rr c		;1be3   ; C: a la derecha, con el acarreo
	srl a		;1be5   ; A: entre 2
	rr c		;1be7   ; C: a la derecha, con el acarreo
	srl a		;1be9   ; A: entre 2
	rr c		;1beb   ; C: a la derecha, con el acarreo
	or b			;1bed
	or (hl)			;1bee
	ld (hl),a			;1bef   ; lo guarda donde apunta HL
	inc hl			;1bf0   ; HL al byte siguiente, para la proxima
	ld b,c			;1bf1
	ld c,000h		;1bf2
	inc de			;1bf4   ; DE al byte siguiente, para la proxima
	exx			;1bf5   ; cambia al otro juego de registros
	dec b			;1bf6
	exx			;1bf7   ; vuelve a los de antes
	jr nz,pinta_la_figura_5		;1bf8   ; no: atras, a 0x1BCE
	ld a,b			;1bfa
	or (hl)			;1bfb
	ld (hl),a			;1bfc   ; lo guarda donde apunta HL
	ld bc,0001ch		;1bfd   ; 28: para sumarlo
	pop hl			;1c00   ; HL otra vez, como en 0x1B93
	add hl,bc			;1c01   ; HL + 28: para sumarlo
	exx			;1c02   ; cambia al otro juego de registros
	pop bc			;1c03   ; BC otra vez, como en 0x1B8A
	dec c			;1c04
	jr nz,pinta_la_figura_1		;1c05   ; no: atras, a 0x1B8A: la mascara del borde
	exx			;1c07   ; vuelve a los de antes
	ret			;1c08   ; fin de pinta_la_figura
prepara_la_mascara:		; Para los bordes
	push bc			;1c09   ; guarda BC: el bucle lo gasta
	ld a,(0186eh)		;1c0a   ; el sitio de la figura
	cpl			;1c0d
	and 007h		;1c0e   ; el sitio de la figura: solo los bits de 7
	ld c,0feh		;1c10
	ld b,a			;1c12   ; el sitio de la figura, a B
	and a			;1c13   ; mira si A es cero
	jr z,prepara_la_mascara_2		;1c14   ; si: adelante, a 0x1C1A: la mascara del borde
prepara_la_mascara_1:
	sla c		;1c16   ; C: x 2
	djnz prepara_la_mascara_1		;1c18   ; repite desde 0x1C16, B vueltas: la mascara del borde
prepara_la_mascara_2:
	ld a,c			;1c1a
	ld (0186ch),a		;1c1b   ; guarda la mascara del borde
	cpl			;1c1e
	ld (0186ah),a		;1c1f   ; guarda la mascara del borde, del reves
	pop bc			;1c22   ; BC otra vez, como en 0x1C09
	ret			;1c23   ; fin de prepara_la_mascara
guarda_lo_de_detras:		; De la figura, para reponerlo
	push ix		;1c24   ; guarda IX mientras llama a linea_del_bufer
	push bc			;1c26   ; guarda BC mientras llama a linea_del_bufer
	push de			;1c27   ; guarda DE mientras llama a linea_del_bufer
	push hl			;1c28   ; guarda HL mientras llama a linea_del_bufer
	inc h			;1c29
	ex de,hl			;1c2a   ; HL pasa a DE, y al reves
	push de			;1c2b   ; guarda DE mientras llama a linea_del_bufer
	call linea_del_bufer		;1c2c   ; HL, el byte de la linea B y la columna C
	pop de			;1c2f   ; DE otra vez: por donde van las fichas de lo guardado
	ld c,e			;1c30
	ld b,d			;1c31
	ld ix,(0185ah)		;1c32   ; por donde van las fichas de lo guardado
	ld de,(0185ch)		;1c36   ; por donde van los puntos guardados
	ld (ix+000h),e		;1c3a   ; guarda el sitio de lo guardado
	ld (ix+001h),d		;1c3d   ; guarda el sitio, byte alto
	ld (ix+002h),c		;1c40   ; guarda su ancho
	ld (ix+003h),b		;1c43   ; guarda su alto
	ld (ix+004h),l		;1c46   ; guarda donde se guardo
	ld (ix+005h),h		;1c49   ; guarda donde se guardo, byte alto
guarda_lo_de_detras_1:
	push bc			;1c4c   ; guarda BC: el bucle lo gasta
	push hl			;1c4d   ; guarda HL: el bucle lo gasta
guarda_lo_de_detras_2:
	ld a,(hl)			;1c4e   ; lee el byte que toca
	ld (de),a			;1c4f   ; lo guarda en por donde van los puntos guardados
	inc hl			;1c50   ; HL al byte siguiente, para la proxima
	inc de			;1c51   ; DE al byte siguiente de por donde van los puntos guardados
	djnz guarda_lo_de_detras_2		;1c52   ; repite desde 0x1C4E, B vueltas
	pop hl			;1c54   ; HL otra vez, como en 0x1C4D
	ld bc,0001ch		;1c55   ; 28: para sumarlo
	add hl,bc			;1c58   ; HL + 28: para sumarlo
	pop bc			;1c59   ; BC otra vez: por donde van los puntos guardados
	dec c			;1c5a
	jr nz,guarda_lo_de_detras_1		;1c5b   ; no: atras, a 0x1C4C
	ld (0185ch),de		;1c5d   ; guarda por donde van los puntos guardados
	ld bc,00006h		;1c61   ; 6: para sumarlo
	add ix,bc		;1c64   ; IX, 6 mas: a lo que sigue
	ld (0185ah),ix		;1c66   ; guarda por donde van las fichas de lo guardado
	ld a,(0185eh)		;1c6a   ; cuantas figuras hay guardadas
	inc a			;1c6d   ; cuantas figuras hay guardadas + 1
	ld (0185eh),a		;1c6e   ; guarda cuantas figuras hay guardadas
	pop hl			;1c71   ; HL otra vez, como en 0x1C28
	pop de			;1c72   ; DE otra vez, como en 0x1C27
	pop bc			;1c73   ; BC otra vez, como en 0x1C26
	pop ix		;1c74   ; IX otra vez, como en 0x1C24
	ret			;1c76   ; fin de guarda_lo_de_detras
repon_lo_de_detras:		; Todo lo guardado, del ultimo al primero
	ld ix,(0185ah)		;1c77   ; por donde van las fichas de lo guardado
	ld a,(0185eh)		;1c7b   ; cuantas figuras hay guardadas
	and a			;1c7e   ; es cero? (cuantas figuras hay guardadas)
	ret z			;1c7f   ; sale de repon_lo_de_detras si es cero: cuantas figuras hay guardadas
	ld b,a			;1c80
repon_lo_de_detras_1:
	push bc			;1c81   ; guarda BC: el bucle lo gasta
	ld h,(ix-001h)		;1c82   ; donde se guardo, byte alto
	ld l,(ix-002h)		;1c85   ; donde se guardo
	ld b,(ix-003h)		;1c88   ; su alto
	ld c,(ix-004h)		;1c8b   ; su ancho
	ld d,(ix-005h)		;1c8e   ; el sitio, byte alto
	ld e,(ix-006h)		;1c91   ; el sitio de lo guardado
repon_lo_de_detras_2:
	push bc			;1c94   ; guarda BC: el bucle lo gasta
	push hl			;1c95   ; guarda HL: el bucle lo gasta
repon_lo_de_detras_3:
	ld a,(de)			;1c96   ; lee el byte que toca
	ld (hl),a			;1c97   ; lo guarda donde apunta HL
	inc hl			;1c98   ; HL al byte siguiente, para la proxima
	inc de			;1c99   ; DE al byte siguiente, para la proxima
	djnz repon_lo_de_detras_3		;1c9a   ; repite desde 0x1C96, B vueltas
	pop hl			;1c9c   ; HL otra vez, como en 0x1C95
	ld bc,0001ch		;1c9d   ; 28: para sumarlo
	add hl,bc			;1ca0   ; HL + 28: para sumarlo
	pop bc			;1ca1   ; BC otra vez, como en 0x1C94
	dec c			;1ca2
	jr nz,repon_lo_de_detras_2		;1ca3   ; no: atras, a 0x1C94
	ld bc,0fffah		;1ca5   ; 6 menos, al sumarlo
	add ix,bc		;1ca8   ; IX, 6 menos: a lo que sigue
	pop bc			;1caa   ; BC otra vez: seis bytes cada
	djnz repon_lo_de_detras_1		;1cab   ; repite desde 0x1C81, B vueltas: donde se guardo, byte alto
nada_guardado:		; -
	ld hl,025a7h		;1cad   ; seis bytes cada una
	ld (0185ah),hl		;1cb0   ; guarda por donde van las fichas de lo guardado
	ld hl,025d1h		;1cb3   ; lo que habia detras de la figura
	ld (0185ch),hl		;1cb6   ; guarda por donde van los puntos guardados
	xor a			;1cb9   ; A a cero, para cuantas figuras hay guardadas
	ld (0185eh),a		;1cba   ; guarda cuantas figuras hay guardadas
	ret			;1cbd   ; fin de nada_guardado
prepara_el_paseo:		; Donde empieza y el guion
	ld hl,067b3h		;1cbe
	ld (01872h),hl		;1cc1   ; guarda por donde va la calle
	ld bc,05050h		;1cc4
	ld (01865h),bc		;1cc7   ; guarda la columna del paseante
	xor a			;1ccb   ; A a cero, para lo que le queda de hacerlo
	ld (01860h),a		;1ccc   ; guarda lo que le queda de hacerlo
	cpl			;1ccf
	ld (01863h),a		;1cd0   ; guarda si mira a la derecha
	ld a,003h		;1cd3   ; 3, para lo que anda en cada paso, y si hay mano
	ld (01864h),a		;1cd5   ; guarda lo que anda en cada paso, y si hay mano
	ld hl,0187dh		;1cd8
	ld (01861h),hl		;1cdb   ; guarda por donde va el guion
	ld hl,067d7h		;1cde   ; cuatro dibujos de 48 lineas, con su mascara
	ld (01868h),hl		;1ce1   ; guarda el dibujo del paseante, y hacia donde no puede volver
	jp nada_guardado		;1ce4   ; -

; ----------------------------------------------------------------------
; DATOS trozo_1CE7: Un trozo de programa que nadie ejecuta
;   0x1ce7..0x1ed6  (495 bytes)
DATA_trozo_1CE7:
	defb 006h,006h,0ddh,021h,0b9h,029h,0c5h,0ddh,07eh,000h,0cbh,0bfh,0cdh,0c8h,01eh,0ddh	; 1ce7  ...!.)..~.......
	defb 04eh,006h,0ddh,046h,00ch,021h,010h,002h,0cdh,066h,01bh,0ddh,023h,0c1h,010h,0e6h	; 1cf7  N..F.!...f..#...
	defb 011h,0f7h,034h,0edh,04bh,056h,018h,021h,030h,003h,0cdh,05ch,01bh,0c3h,066h,01bh	; 1d07  ..4.KV.!0..\..f.
	defb 0ddh,021h,0b9h,029h,02ah,054h,018h,006h,006h,03eh,000h,05eh,0ddh,073h,000h,0ddh	; 1d17  .!.)*T...>.^.s..
	defb 077h,006h,0ddh,077h,012h,0ddh,036h,00ch,038h,0ddh,023h,023h,0c6h,018h,010h,0ebh	; 1d27  w..w..6.8.##....
	defb 001h,038h,058h,0edh,043h,056h,018h,0afh,032h,058h,018h,021h,0d1h,029h,011h,0d2h	; 1d37  .8X.CV..2X.!.)..
	defb 029h,001h,005h,000h,036h,000h,0edh,0b0h,0c9h,0cdh,017h,01dh,0cdh,044h,019h,0cdh	; 1d47  )...6........D..
	defb 0adh,01ch,0cdh,0e7h,01ch,0cdh,002h,012h,0cbh,043h,0c4h,0c1h,01dh,0cbh,04bh,0c4h	; 1d57  .........C....K.
	defb 0deh,01dh,0cbh,053h,0c4h,018h,01eh,0cbh,05bh,0c4h,0fbh,01dh,0cbh,063h,0c4h,035h	; 1d67  ...S....[....c.5
	defb 01eh,0cdh,093h,011h,0cdh,06fh,011h,0cdh,077h,01ch,03eh,0dfh,0dbh,0feh,0cbh,067h	; 1d77  .....o..w.>....g
	defb 0c8h,03ah,058h,018h,0feh,006h,020h,0cah,011h,0d1h,029h,02ah,054h,018h,006h,006h	; 1d87  .:X... ...)*T...
	defb 01ah,0beh,020h,011h,013h,023h,010h,0f8h,011h,081h,018h,021h,040h,049h,008h,03eh	; 1d97  .. ..#.....!@I.>
	defb 047h,008h,0c3h,0d6h,016h,011h,08bh,018h,021h,040h,049h,008h,03eh,047h,008h,0cdh	; 1da7  G.......!@I.>G..
	defb 0d6h,016h,03eh,014h,0cdh,052h,013h,0c3h,0bah,018h,03ah,056h,018h,0feh,0c0h,0d0h	; 1db7  ..>..R....:V....
	defb 0c6h,002h,032h,056h,018h,03ah,059h,018h,0a7h,0c8h,0ddh,02ah,052h,018h,0ddh,07eh	; 1dc7  ..2V.:Y....*R..~
	defb 000h,0c6h,002h,0ddh,077h,000h,0c9h,03ah,056h,018h,0feh,004h,0d8h,0d6h,002h,032h	; 1dd7  ....w..:V......2
	defb 056h,018h,03ah,059h,018h,0a7h,0c8h,0ddh,02ah,052h,018h,0ddh,07eh,000h,0d6h,002h	; 1de7  V.:Y....*R..~...
	defb 0ddh,077h,000h,0c9h,03ah,057h,018h,0feh,004h,0d8h,0d6h,002h,032h,057h,018h,03ah	; 1df7  .w..:W......2W.:
	defb 059h,018h,0a7h,0c8h,0ddh,02ah,052h,018h,0ddh,07eh,006h,0d6h,002h,0ddh,077h,006h	; 1e07  Y....*R..~....w.
	defb 0c9h,03ah,057h,018h,0feh,080h,0d0h,0c6h,002h,032h,057h,018h,03ah,059h,018h,0a7h	; 1e17  .:W......2W.:Y..
	defb 0c8h,0ddh,02ah,052h,018h,0ddh,07eh,006h,0c6h,002h,0ddh,077h,006h,0c9h,0cdh,0fch	; 1e27  ..*R..~....w....
	defb 013h,02ah,052h,018h,07dh,0a7h,020h,035h,07ch,0a7h,020h,031h,03ah,057h,018h,0e6h	; 1e37  .*R.}. 5|. 1:W..
	defb 0f8h,0feh,038h,0c0h,0ddh,021h,0bfh,029h,006h,006h,03ah,056h,018h,0e6h,0f8h,04fh	; 1e47  ..8..!.)..:V...O
	defb 0ddh,0cbh,0fah,07eh,020h,008h,0ddh,07eh,000h,0e6h,0f8h,0b9h,028h,005h,0ddh,023h	; 1e57  ...~ ..~....(..#
	defb 010h,0eeh,0c9h,0ddh,022h,052h,018h,03eh,0ffh,032h,059h,018h,0c9h,0afh,032h,059h	; 1e67  ...."R.>.2Y...2Y
	defb 018h,0ddh,02ah,052h,018h,0ddh,07eh,006h,0e6h,0f8h,0feh,078h,020h,01ch,006h,006h	; 1e77  ..*R..~....x ...
	defb 00eh,000h,021h,0d1h,029h,0ddh,07eh,000h,0e6h,0f8h,0b9h,020h,006h,07eh,0a7h,020h	; 1e87  ..!.).~.... .~. 
	defb 009h,018h,018h,023h,079h,0c6h,018h,04fh,010h,0ebh,0ddh,036h,006h,038h,0ddh,07eh	; 1e97  ...#y..O...6.8.~
	defb 00ch,0ddh,077h,000h,021h,000h,000h,022h,052h,018h,0c9h,0ddh,07eh,0fah,077h,0ddh	; 1ea7  ..w.!.."R...~.w.
	defb 0cbh,0fah,0feh,021h,000h,000h,022h,052h,018h,03ah,058h,018h,03ch,032h,058h,018h	; 1eb7  ...!.."R.:X.<2X.
	defb 0c9h,06fh,026h,000h,029h,029h,029h,029h,029h,011h,010h,023h,019h,0ebh,0c9h	; 1ec7  .o&.)))))..#...

; ======================================================================
; CODIGO 0x1ed6..0x2319  (1091 bytes)
; ======================================================================


anda_a_la_derecha:		; -
	ld a,(01865h)		;1ed6   ; la columna del paseante
	cp 0c8h		;1ed9   ; la columna del paseante: 0xC8?
	jr nc,pantalla_siguiente		;1edb   ; no: A la penultima llega y baja unos puntos
	ld hl,01864h		;1edd   ; lo que anda en cada paso, y si hay mano
	add a,(hl)			;1ee0   ; la columna del paseante + lo que anda en cada paso, y si hay mano
	ld (01865h),a		;1ee1   ; guarda la columna del paseante
	xor a			;1ee4   ; A a cero, para si mira a la derecha
	ld (01863h),a		;1ee5   ; guarda si mira a la derecha
	ld hl,01892h		;1ee8   ; donde esta cada uno
anda_a_la_derecha_1:
	ld a,(01867h)		;1eeb   ; el paso del paseante, y si hay que pintar
	inc a			;1eee   ; el paso del paseante, y si hay que pintar + 1
	and 003h		;1eef   ; el paso del paseante, y si hay que pintar: solo los bits de 3
	ld (01867h),a		;1ef1   ; guarda el paso del paseante, y si hay que pintar
	ld de,00002h		;1ef4   ; 2: para sumarlo
	inc a			;1ef7   ; el paso del paseante, y si hay que pintar + 1
anda_a_la_derecha_2:
	add hl,de			;1ef8   ; donde esta cada uno + 2: para sumarlo
	dec a			;1ef9   ; el paso del paseante, y si hay que pintar - 1
	jr nz,anda_a_la_derecha_2		;1efa   ; no: atras, a 0x1EF8
	ld e,(hl)			;1efc   ; E, byte bajo de donde esta cada uno
	inc hl			;1efd   ; HL al byte siguiente de donde esta cada uno
	ld d,(hl)			;1efe   ; D, byte alto de donde esta cada uno
	ld (01868h),de		;1eff   ; guarda el dibujo del paseante, y hacia donde no puede volver
	ret			;1f03   ; fin de anda_a_la_derecha
pantalla_siguiente:		; A la penultima llega y baja unos puntos
	ld hl,(01872h)		;1f04   ; por donde va la calle
	ld de,00024h		;1f07   ; 36: para sumarlo
	add hl,de			;1f0a   ; por donde va la calle + 36: para sumarlo
	ld (01872h),hl		;1f0b   ; guarda por donde va la calle
	ld a,004h		;1f0e   ; 4, para la columna del paseante
	ld (01865h),a		;1f10   ; guarda la columna del paseante
	ld hl,067b3h		;1f13
	ld c,0e0h		;1f16
	ld a,(01872h)		;1f18   ; por donde va la calle
	cp l			;1f1b   ; por donde va la calle, contra L
	jr z,pantalla_siguiente_1		;1f1c   ; si: adelante, a 0x1F21: la linea del paseante
	jp una_pantalla_del_paseo		;1f1e   ; monta la calle y anda por ella
pantalla_siguiente_1:
	ld a,(01866h)		;1f21   ; la linea del paseante
	add a,c			;1f24   ; la linea del paseante + C
	ld (01866h),a		;1f25   ; guarda la linea del paseante
	call se_borra_poco_a_poco		;1f28   ; lo mismo, al reves
	call monta_la_calle		;1f2b   ; las 35 piezas de esta pantalla, al bufer
	call sube_los_colores		;1f2e   ; 20 filas de 28
	jp una_pantalla_del_paseo		;1f31   ; monta la calle y anda por ella
anda_a_la_izquierda:		; -
	ld a,(01865h)		;1f34   ; la columna del paseante
	cp 003h		;1f37   ; la columna del paseante: 3?
	jr c,pantalla_anterior		;1f39   ; si: -
	ld hl,01864h		;1f3b   ; lo que anda en cada paso, y si hay mano
	sub (hl)			;1f3e   ; la columna del paseante - lo que anda en cada paso, y si hay mano
	ld (01865h),a		;1f3f   ; guarda la columna del paseante
	ld a,0ffh		;1f42   ; 0xFF, para si mira a la derecha
	ld (01863h),a		;1f44   ; guarda si mira a la derecha
	ld hl,01892h		;1f47   ; donde esta cada uno
	jp anda_a_la_derecha_1		;1f4a   ; atras, a 0x1EEB: el paso del paseante, y si hay que pintar
pantalla_anterior:		; -
	ld a,(01872h)		;1f4d   ; por donde va la calle
	ld hl,067b3h		;1f50   ; 0x67B3: a lo que se suma
	cp l			;1f53   ; por donde va la calle, contra 0x67B3: a lo que se suma, byte bajo
	jr z,vuelve_a_la_primera		;1f54   ; si: -
	ld hl,(01872h)		;1f56   ; por donde va la calle
	ld de,0ffdch		;1f59   ; 36 menos, al sumarlo
	add hl,de			;1f5c   ; por donde va la calle + 36 menos, al sumarlo
	ld (01872h),hl		;1f5d   ; guarda por donde va la calle
	ld a,0c6h		;1f60   ; 0xC6, para la columna del paseante
	ld (01865h),a		;1f62   ; guarda la columna del paseante
	jp una_pantalla_del_paseo		;1f65   ; monta la calle y anda por ella
vuelve_a_la_primera:		; -
	ld bc,(01865h)		;1f68   ; la columna del paseante
	ld hl,(01868h)		;1f6c   ; el dibujo del paseante, y hacia donde no puede volver
	ld a,(01863h)		;1f6f   ; si mira a la derecha
	call pinta_al_paseante		;1f72   ; girandolo si va a la izquierda
	call se_borra_poco_a_poco		;1f75   ; lo mismo, al reves
	call repon_lo_de_detras		;1f78   ; todo lo guardado, del ultimo al primero
	ld a,002h		;1f7b
	call espera_un_rato		;1f7d   ; A veces 16 KB
	ld hl,(01872h)		;1f80   ; por donde va la calle
	ld de,0ffdch		;1f83   ; 36 menos, al sumarlo
	add hl,de			;1f86   ; por donde va la calle + 36 menos, al sumarlo
	ld (01872h),hl		;1f87   ; guarda por donde va la calle
	ld a,070h		;1f8a   ; 0x70, para la linea del paseante
	ld (01866h),a		;1f8c   ; guarda la linea del paseante
	ld a,0c6h		;1f8f   ; 0xC6, para la columna del paseante
	ld (01865h),a		;1f91   ; guarda la columna del paseante
	call monta_la_calle		;1f94   ; las 35 piezas de esta pantalla, al bufer
	call sube_los_colores		;1f97   ; 20 filas de 28
	call aparece_poco_a_poco		;1f9a   ; en ocho pasadas, un punto de cada ocho en cada una
	jp una_pantalla_del_paseo		;1f9d   ; monta la calle y anda por ella
mueve_y_pinta_al_paseante:		; -
	call sigue_el_guion		;1fa0   ; parejas
	ld bc,(01865h)		;1fa3   ; la columna del paseante
	ld hl,(01868h)		;1fa7   ; el dibujo del paseante, y hacia donde no puede volver
	ld a,(01863h)		;1faa   ; si mira a la derecha
	jp pinta_al_paseante		;1fad   ; girandolo si va a la izquierda
sigue_el_guion:		; Parejas: cuanto tiempo y que hace; 0, quieto; 1, a la derecha; 2, a la izquierda
	ld a,(01860h)		;1fb0   ; lo que le queda de hacerlo
	and a			;1fb3   ; es cero? (lo que le queda de hacerlo)
	jr z,sigue_el_guion_1		;1fb4   ; si: adelante, a 0x1FCA: por donde va el guion
	dec a			;1fb6
	ld (01860h),a		;1fb7   ; guarda lo que le queda de hacerlo
	ld a,(0185fh)		;1fba   ; lo que hace el paseante
	and a			;1fbd   ; es cero? (lo que hace el paseante)
	ret z			;1fbe   ; sale de sigue_el_guion si es cero: lo que hace el paseante
	cp 001h		;1fbf   ; 1?
	jp z,anda_a_la_derecha		;1fc1   ; si: -
	cp 002h		;1fc4   ; 2?
	jp z,anda_a_la_izquierda		;1fc6   ; si: -
	ret			;1fc9   ; fin de sigue_el_guion
sigue_el_guion_1:
	ld hl,(01861h)		;1fca   ; por donde va el guion
	ld a,(hl)			;1fcd   ; lee por donde va el guion
	ld (01860h),a		;1fce   ; guarda lo que le queda de hacerlo
	inc hl			;1fd1   ; HL al byte siguiente de por donde va el guion
	ld a,(hl)			;1fd2   ; lee por donde va el guion
	ld (0185fh),a		;1fd3   ; guarda lo que hace el paseante
	inc hl			;1fd6   ; HL al byte siguiente de por donde va el guion
	ld (01861h),hl		;1fd7   ; guarda por donde va el guion
	jr sigue_el_guion		;1fda   ; parejas
piezas_en_su_sitio:		; -
	ld hl,02b03h		;1fdc   ; las piezas en orden
	ld de,02af7h		;1fdf   ; las piezas del puzle
	ld bc,0000bh		;1fe2   ; 11 bytes
	ldir		;1fe5   ; copia las piezas en orden en: las piezas del puzle
	xor a			;1fe7   ; A a cero, para lo que anda en cada paso, y si hay mano
	ld (de),a			;1fe8   ; lo guarda en las piezas del puzle
baraja_las_piezas:		; Doscientos cincuenta y seis movimientos al azar
	xor a			;1fe9   ; A a cero, para lo que anda en cada paso, y si hay mano
	ld (01864h),a		;1fea   ; guarda lo que anda en cada paso, y si hay mano
	ld hl,02af7h		;1fed   ; las piezas del puzle
	ld b,000h		;1ff0   ; 0 vueltas
baraja_las_piezas_1:
	ld c,000h		;1ff2
baraja_las_piezas_2:
	ld a,(hl)			;1ff4   ; lee las piezas del puzle
	and a			;1ff5   ; mira si A es cero
	jr z,baraja_las_piezas_3		;1ff6   ; si: adelante, a 0x2004: la columna en curso
	inc hl			;1ff8   ; HL al byte siguiente de las piezas del puzle
	inc c			;1ff9
	ld a,004h		;1ffa
	cp c			;1ffc
	jr nz,baraja_las_piezas_2		;1ffd   ; no: atras, a 0x1FF4
	inc b			;1fff   ; 0 vueltas + 1
	dec a			;2000
	cp b			;2001   ; A, contra 0 vueltas
	jr nz,baraja_las_piezas_1		;2002   ; no: atras, a 0x1FF2
baraja_las_piezas_3:
	ld (01870h),bc		;2004   ; guarda la columna en curso
	ld a,0ffh		;2008   ; 0xFF, para el dibujo del paseante
	ld (01868h),a		;200a   ; guarda el dibujo del paseante, y hacia donde no puede volver
	ld bc,06020h		;200d
	ld (01856h),bc		;2010   ; guarda la mano
	call nada_guardado		;2014   ; -
	ld b,000h		;2017   ; 0 vueltas
baraja_las_piezas_4:
	push bc			;2019   ; guarda BC mientras llama a numero_al_azar y pinta_las_piezas
	ld a,(01871h)		;201a   ; la linea en curso
	add a,a			;201d   ; x 4: la linea en curso
	add a,a			;201e   ; x 4: la linea en curso
	ld e,a			;201f   ; la linea en curso + la linea + la linea en curso, a E
	ld a,(01870h)		;2020   ; la columna en curso
	add a,e			;2023   ; la columna en curso + la linea en curso + la linea + la linea
	ld e,a			;2024   ; la columna en curso + la linea en curso + la linea, a E
	ld d,000h		;2025   ; D a cero: solo cuenta E
	ld ix,02af7h		;2027   ; las piezas del puzle
	add ix,de		;202b   ; IX + DE
baraja_las_piezas_5:
	call numero_al_azar		;202d   ; sumando bytes de la memoria de 0x2000 a 0x3FFF
	ld hl,01868h		;2030   ; el dibujo del paseante, y hacia donde no puede volver
	and (hl)			;2033   ; A, solo lo comun con el dibujo del paseante
	bit 0,a		;2034   ; bit 0 de A?
	jr nz,baraja_las_piezas_8		;2036   ; si: adelante, a 0x2065: la columna en curso
	bit 1,a		;2038   ; bit 1 de A?
	jr nz,baraja_las_piezas_10		;203a   ; si: adelante, a 0x209D: la linea en curso
	bit 2,a		;203c   ; bit 2 de A?
	jr nz,baraja_las_piezas_9		;203e   ; si: adelante, a 0x2081: la columna en curso
	bit 3,a		;2040   ; bit 3 de A?
	jp nz,baraja_las_piezas_11		;2042   ; si: adelante, a 0x20BA: la linea en curso
	jr baraja_las_piezas_5		;2045   ; atras, a 0x202D: sumando bytes de la memoria
baraja_las_piezas_6:
	ld a,(01867h)		;2047   ; el paso del paseante, y si hay que pintar
	and a			;204a   ; es cero? (el paso del paseante, y si hay que pintar)
	jr nz,baraja_las_piezas_7		;204b   ; no: adelante, a 0x2061
	ld bc,(01870h)		;204d   ; la columna en curso
	push bc			;2051   ; guarda BC mientras llama a pinta_las_piezas y sube_el_dibujo
	call pinta_las_piezas		;2052   ; las doce, y la mano encima
	di			;2055   ; sin interrupciones mientras: los puntos
	call sube_el_dibujo		;2056   ; los puntos
	call repon_lo_de_detras		;2059   ; todo lo guardado, del ultimo al primero
	pop bc			;205c   ; BC otra vez: la columna en curso
	ld (01870h),bc		;205d   ; guarda la columna en curso
baraja_las_piezas_7:
	pop bc			;2061   ; BC otra vez, como en 0x2019
	djnz baraja_las_piezas_4		;2062   ; repite desde 0x2019, 256 vueltas: la linea en curso
	ret			;2064   ; fin de baraja_las_piezas
baraja_las_piezas_8:
	ld a,(01870h)		;2065   ; la columna en curso
	cp 003h		;2068   ; la columna en curso: 3?
	jr z,baraja_las_piezas_5		;206a   ; si: atras, a 0x202D: sumando bytes de la memoria
	inc a			;206c   ; la columna en curso + 1
	ld (01870h),a		;206d   ; guarda la columna en curso
	ld a,(ix+001h)		;2070   ; la de la derecha
	ld (ix+000h),a		;2073   ; guarda la pieza de este hueco
	ld (ix+001h),000h		;2076   ; la de la derecha, a cero
	ld a,0fbh		;207a   ; 0xFB, para el dibujo del paseante
	ld (01868h),a		;207c   ; guarda el dibujo del paseante, y hacia donde no puede volver
	jr baraja_las_piezas_6		;207f   ; atras, a 0x2047: el paso del paseante, y si hay que pintar
baraja_las_piezas_9:
	ld a,(01870h)		;2081   ; la columna en curso
	cp 000h		;2084   ; la columna en curso: 0?
	jr z,baraja_las_piezas_5		;2086   ; si: atras, a 0x202D: sumando bytes de la memoria
	dec a			;2088   ; la columna en curso - 1
	ld (01870h),a		;2089   ; guarda la columna en curso
	ld a,(ix-001h)		;208c   ; la de la izquierda
	ld (ix+000h),a		;208f   ; guarda la pieza de este hueco
	ld (ix-001h),000h		;2092   ; la de la izquierda, a cero
	ld a,0feh		;2096   ; 0xFE, para el dibujo del paseante
	ld (01868h),a		;2098   ; guarda el dibujo del paseante, y hacia donde no puede volver
	jr baraja_las_piezas_6		;209b   ; atras, a 0x2047: el paso del paseante, y si hay que pintar
baraja_las_piezas_10:
	ld a,(01871h)		;209d   ; la linea en curso
	cp 000h		;20a0   ; la linea en curso: 0?
	jp z,baraja_las_piezas_5		;20a2   ; si: atras, a 0x202D: sumando bytes de la memoria
	dec a			;20a5   ; la linea en curso - 1
	ld (01871h),a		;20a6   ; guarda la linea en curso
	ld a,(ix-004h)		;20a9   ; la de arriba
	ld (ix+000h),a		;20ac   ; guarda la pieza de este hueco
	ld (ix-004h),000h		;20af   ; la de arriba, a cero
	ld a,0f7h		;20b3   ; 0xF7, para el dibujo del paseante
	ld (01868h),a		;20b5   ; guarda el dibujo del paseante, y hacia donde no puede volver
	jr baraja_las_piezas_6		;20b8   ; atras, a 0x2047: el paso del paseante, y si hay que pintar
baraja_las_piezas_11:
	ld a,(01871h)		;20ba   ; la linea en curso
	cp 002h		;20bd   ; la linea en curso: 2?
	jp z,baraja_las_piezas_5		;20bf   ; si: atras, a 0x202D: sumando bytes de la memoria
	inc a			;20c2   ; la linea en curso + 1
	ld (01871h),a		;20c3   ; guarda la linea en curso
	ld a,(ix+004h)		;20c6   ; la de abajo
	ld (ix+000h),a		;20c9   ; guarda la pieza de este hueco
	ld (ix+004h),000h		;20cc   ; la de abajo, a cero
	ld a,0fdh		;20d0   ; 0xFD, para el dibujo del paseante
	ld (01868h),a		;20d2   ; guarda el dibujo del paseante, y hacia donde no puede volver
	jp baraja_las_piezas_6		;20d5   ; atras, a 0x2047: el paso del paseante, y si hay que pintar
puzle:		; Lo pinta y no acaba hasta que las doce estan en su sitio
	ld a,0ffh		;20d8   ; 0xFF, para el paso del paseante, y si hay que pintar
	ld (01867h),a		;20da   ; guarda el paso del paseante, y si hay que pintar
	call piezas_en_su_sitio		;20dd   ; -
	ld hl,08000h		;20e0   ; el bufer de puntos
	ld de,08001h		;20e3
	ld (hl),0ffh		;20e6   ; 0xFF, en el bufer de puntos
	ld bc,01180h		;20e8   ; 4480 bytes
	ldir		;20eb   ; copia el bufer de puntos
	call sube_el_dibujo		;20ed   ; los puntos
	ld hl,08380h		;20f0
	ld de,030f7h		;20f3   ; -
	ld bc,01014h		;20f6   ; el rato que se espera
	call copia_al_bufer		;20f9   ; B lineas de C columnas
	ld hl,08540h		;20fc
	ld de,03237h		;20ff   ; -
	ld bc,06002h		;2102
	call copia_al_bufer		;2105   ; B lineas de C columnas
	ld hl,08552h		;2108
	ld de,032f7h		;210b   ; -
	ld bc,06002h		;210e
	call copia_al_bufer		;2111   ; B lineas de C columnas
	ld hl,08fc0h		;2114
	ld de,033b7h		;2117   ; -
	ld bc,01014h		;211a   ; el rato que se espera
	call copia_al_bufer		;211d   ; B lineas de C columnas
	ld hl,08016h		;2120
	ld de,03d37h		;2123   ; -
	ld bc,04006h		;2126
	call copia_al_bufer		;2129   ; B lineas de C columnas
	ld hl,02080h		;212c
	ld bc,0141ch		;212f
	ld a,070h		;2132
	call color_del_msx		;2134   ; con la tabla de 0x1536
	call llena_un_rectangulo		;2137   ; B filas de C casillas, del color A
	ld hl,02600h		;213a
	ld bc,00806h		;213d
	ld de,03eb7h		;2140   ; -
	call ensenia_los_colores		;2143   ; B filas de C, pasados a los del MSX
	call reloj_lleno		;2146   ; -
	call nada_guardado		;2149   ; -
una_vuelta_del_puzle:		; Mano, arena y piezas
	call lee_el_mando		;214c   ; E
	bit 0,e		;214f   ; bit 0 de E?
	call nz,mano_a_la_derecha		;2151   ; -
	bit 1,e		;2154   ; bit 1 de E?
	call nz,mano_a_la_izquierda		;2156   ; -
	bit 2,e		;2159   ; bit 2 de E?
	call nz,mano_abajo		;215b   ; -
	bit 3,e		;215e   ; bit 3 de E?
	call nz,mano_arriba		;2160   ; -
	bit 4,e		;2163   ; bit 4 de E?
	call nz,empuja_la_pieza		;2165   ; al hueco, si lo tiene al lado
	call mueve_la_arena		;2168   ; diez granos, y cuando no quedan baraja otra vez
	ld a,0ffh		;216b   ; 0xFF, para lo que anda en cada paso, y si hay mano
	ld (01864h),a		;216d   ; guarda lo que anda en cada paso, y si hay mano
	call pinta_las_piezas		;2170   ; las doce, y la mano encima
	di			;2173   ; sin interrupciones mientras: los puntos
	call sube_el_dibujo		;2174   ; los puntos
	call repon_lo_de_detras		;2177   ; todo lo guardado, del ultimo al primero
	ld a,0f0h		;217a
	out (0aah),a		;217c   ; que fila del teclado
	in a,(0a9h)		;217e   ; la fila del teclado
	bit 0,a		;2180   ; bit 0 de A?
	jp z,00040h		;2182
	ld hl,02b03h		;2185   ; las piezas en orden
	ld de,02af7h		;2188   ; las piezas del puzle
	ld b,00bh		;218b   ; 11 vueltas
una_vuelta_del_puzle_1:
	ld a,(de)			;218d   ; lee las piezas del puzle
	cp (hl)			;218e   ; A, contra las piezas en orden
	jr nz,una_vuelta_del_puzle		;218f   ; no: mano, arena y piezas
	inc hl			;2191   ; HL al byte siguiente de las piezas en orden
	inc de			;2192   ; DE al byte siguiente de las piezas del puzle
	djnz una_vuelta_del_puzle_1		;2193   ; repite desde 0x218D, 11 vueltas
	ret			;2195   ; fin de una_vuelta_del_puzle
mano_a_la_derecha:		; -
	ld a,(01856h)		;2196   ; la mano
	cp 088h		;2199   ; la mano: 0x88?
	ret nc			;219b   ; sale de mano_a_la_derecha si es mayor o igual (la mano)
	add a,008h		;219c   ; la mano + 8
	ld (01856h),a		;219e   ; guarda la mano
	ret			;21a1   ; fin de mano_a_la_derecha
mano_a_la_izquierda:		; -
	ld a,(01856h)		;21a2   ; la mano
	cp 004h		;21a5   ; la mano: 4?
	ret c			;21a7   ; sale de mano_a_la_izquierda si es menor (la mano)
	sub 008h		;21a8   ; la mano - 8
	ld (01856h),a		;21aa   ; guarda la mano
	ret			;21ad   ; fin de mano_a_la_izquierda
mano_abajo:		; -
	ld a,(01857h)		;21ae   ; la linea de la mano
	cp 090h		;21b1   ; la linea de la mano: 0x90?
	ret nc			;21b3   ; sale de mano_abajo si es mayor o igual (la linea de la mano)
	add a,008h		;21b4   ; la linea de la mano + 8
	ld (01857h),a		;21b6   ; guarda la linea de la mano
	ret			;21b9   ; fin de mano_abajo
mano_arriba:		; -
	ld a,(01857h)		;21ba   ; la linea de la mano
	cp 048h		;21bd   ; la linea de la mano: 0x48?
	ret c			;21bf   ; sale de mano_arriba si es menor (la linea de la mano)
	sub 008h		;21c0   ; la linea de la mano - 8
	ld (01857h),a		;21c2   ; guarda la linea de la mano
	ret			;21c5   ; fin de mano_arriba
empuja_la_pieza:		; Al hueco, si lo tiene al lado
	ld a,(01857h)		;21c6   ; la linea de la mano
	sub 030h		;21c9   ; la linea de la mano - 0x30
	and 0e0h		;21cb   ; la linea de la mano: solo los bits de 0xE0
	rlca			;21cd   ; la linea de la mano: gira a la izquierda
	rlca			;21ce   ; la linea de la mano: gira a la izquierda
	rlca			;21cf   ; la linea de la mano: gira a la izquierda
	cp 003h		;21d0   ; la linea de la mano: 3?
	ret nc			;21d2   ; sale de empuja_la_pieza si es mayor o igual
	add a,a			;21d3   ; la linea de la mano + la linea de la mano
	add a,a			;21d4   ; la linea de la mano + la linea de la + la linea de la mano + la linea de la
	ld c,a			;21d5   ; la linea de la mano + la + la linea de la mano +, a C
	ld a,(01856h)		;21d6   ; la mano
	sub 010h		;21d9   ; la mano - 0x10
	and 0e0h		;21db   ; la mano: solo los bits de 0xE0
	rlca			;21dd   ; la mano: gira a la izquierda
	rlca			;21de   ; la mano: gira a la izquierda
	rlca			;21df   ; la mano: gira a la izquierda
	cp 004h		;21e0   ; la mano: 4?
	ret nc			;21e2   ; sale de empuja_la_pieza si es mayor o igual
	ld e,a			;21e3   ; la mano, a E
	add a,c			;21e4   ; la mano + la linea de la mano + la + la linea de
	push bc			;21e5   ; guarda BC: hace falta para otra cosa (las piezas del puzle)
	ld c,a			;21e6   ; la mano + la linea de la mano + la + la, a C
	ld b,000h		;21e7
	ld ix,02af7h		;21e9   ; las piezas del puzle
	add ix,bc		;21ed   ; IX + BC
	pop bc			;21ef   ; BC otra vez: la pieza de este hueco
	ld a,(ix+000h)		;21f0   ; la pieza de este hueco
	and a			;21f3   ; es cero? (la pieza de este hueco)
	ret z			;21f4   ; sale de empuja_la_pieza si es cero: la pieza de este hueco
	ld a,e			;21f5   ; la mano, a A
	cp 003h		;21f6   ; la mano: 3?
	jr z,empuja_la_pieza_1		;21f8   ; si: adelante, a 0x220B: la de la izquierda
	ld a,(ix+001h)		;21fa   ; la de la derecha
	and a			;21fd   ; es cero? (la de la derecha)
	jr nz,empuja_la_pieza_1		;21fe   ; no: adelante, a 0x220B: la de la izquierda
	ld a,(ix+000h)		;2200   ; la pieza de este hueco
	ld (ix+001h),a		;2203   ; guarda la de la derecha
	ld (ix+000h),000h		;2206   ; la pieza de este hueco, a cero
	ret			;220a   ; fin de empuja_la_pieza
empuja_la_pieza_1:
	ld a,e			;220b   ; la mano, a A
	cp 000h		;220c   ; la mano: 0?
	jr z,empuja_la_pieza_2		;220e   ; si: adelante, a 0x2221: la de arriba
	ld a,(ix-001h)		;2210   ; la de la izquierda
	and a			;2213   ; es cero? (la de la izquierda)
	jr nz,empuja_la_pieza_2		;2214   ; no: adelante, a 0x2221: la de arriba
	ld a,(ix+000h)		;2216   ; la pieza de este hueco
	ld (ix-001h),a		;2219   ; guarda la de la izquierda
	ld (ix+000h),000h		;221c   ; la pieza de este hueco, a cero
	ret			;2220   ; fin de empuja_la_pieza
empuja_la_pieza_2:
	ld a,c			;2221
	cp 000h		;2222   ; 0?
	jr z,empuja_la_pieza_3		;2224   ; si: adelante, a 0x2237: la de abajo
	ld a,(ix-004h)		;2226   ; la de arriba
	and a			;2229   ; es cero? (la de arriba)
	jr nz,empuja_la_pieza_3		;222a   ; no: adelante, a 0x2237: la de abajo
	ld a,(ix+000h)		;222c   ; la pieza de este hueco
	ld (ix-004h),a		;222f   ; guarda la de arriba
	ld (ix+000h),000h		;2232   ; la pieza de este hueco, a cero
	ret			;2236   ; fin de empuja_la_pieza
empuja_la_pieza_3:
	ld a,c			;2237
	cp 008h		;2238   ; 8?
	ret z			;223a   ; sale de empuja_la_pieza si es igual
	ld a,(ix+004h)		;223b   ; la de abajo
	and a			;223e   ; es cero? (la de abajo)
	ret nz			;223f   ; sale de empuja_la_pieza si no es cero: la de abajo
	ld a,(ix+000h)		;2240   ; la pieza de este hueco
	ld (ix+004h),a		;2243   ; guarda la de abajo
	ld (ix+000h),000h		;2246   ; la pieza de este hueco, a cero
	ret			;224a   ; fin de empuja_la_pieza
pinta_las_piezas:		; Las doce, y la mano encima
	ld hl,03010h		;224b
	ld (01870h),hl		;224e   ; guarda la columna en curso
	ld ix,02af7h		;2251   ; las piezas del puzle
	ld c,003h		;2255
pinta_las_piezas_1:
	ld b,004h		;2257   ; 4 vueltas
pinta_las_piezas_2:
	push bc			;2259   ; guarda BC mientras llama a dibujo_del_trozo y linea_del_bufer
	call dibujo_del_trozo		;225a   ; 128 bytes cada uno
	push hl			;225d   ; guarda HL mientras llama a linea_del_bufer
	ld bc,(01870h)		;225e   ; la columna en curso
	call linea_del_bufer		;2262   ; HL, el byte de la linea B y la columna C
	ex de,hl			;2265   ; HL pasa a DE: HL, el byte de la linea B y la columna C
	pop hl			;2266   ; HL otra vez: cuatro bytes por linea
	call copia_32_por_32		;2267   ; cuatro bytes por linea
	ld a,(01870h)		;226a   ; la columna en curso
	add a,020h		;226d   ; la columna en curso + 0x20
	ld (01870h),a		;226f   ; guarda la columna en curso
	pop bc			;2272   ; BC otra vez: la linea en curso
	inc ix		;2273   ; IX al byte siguiente
	djnz pinta_las_piezas_2		;2275   ; repite desde 0x2259, 4 vueltas: 128 bytes cada uno
	ld a,(01871h)		;2277   ; la linea en curso
	add a,020h		;227a   ; la linea en curso + 0x20
	ld (01871h),a		;227c   ; guarda la linea en curso
	ld a,010h		;227f   ; 0x10, para la columna en curso
	ld (01870h),a		;2281   ; guarda la columna en curso
	dec c			;2284
	jr nz,pinta_las_piezas_1		;2285   ; no: atras, a 0x2257: 4 vueltas
	ld a,(01864h)		;2287   ; lo que anda en cada paso, y si hay mano
	and a			;228a   ; es cero? (lo que anda en cada paso, y si hay mano)
	ret z			;228b   ; sale de pinta_las_piezas si es cero: lo que anda en cada paso, y si hay mano
	ld bc,(01856h)		;228c   ; la mano
	ld hl,00b60h		;2290
	ld de,034f7h		;2293   ; con su mascara
	jp pinta_la_figura		;2296   ; con mascara, y corrida lo que haga falta
dibujo_del_trozo:		; 128 bytes cada uno
	ld a,(ix+000h)		;2299   ; la pieza de este hueco
	ld l,a			;229c   ; la pieza de este hueco, a L
	ld h,000h		;229d   ; H a cero, para multiplicar solo L
	add hl,hl			;229f   ; x 128: la pieza de este hueco
	add hl,hl			;22a0   ; x 128: la pieza de este hueco
	add hl,hl			;22a1   ; x 128: la pieza de este hueco
	add hl,hl			;22a2   ; x 128: la pieza de este hueco
	add hl,hl			;22a3   ; HL x 2, y quedan 2
	add hl,hl			;22a4   ; HL x 2, y quedan 1
	add hl,hl			;22a5   ; HL x 2, y ya esta
	ld de,05f87h		;22a6   ; doce, de 32 por 32
	add hl,de			;22a9   ; HL + doce, de 32 por 32
	ret			;22aa   ; fin de dibujo_del_trozo
ensenia_el_salon:		; Y las siete imagenes en que coge el papel
	ld hl,06c57h		;22ab   ; los puntos
	ld de,081c0h		;22ae
	ld bc,00fc0h		;22b1   ; 4032 bytes
	ldir		;22b4   ; copia los puntos
	ld bc,001f8h		;22b6
	ld de,091b8h		;22b9
ensenia_el_salon_1:
	ld a,(hl)			;22bc   ; lee los puntos
	call color_del_msx		;22bd   ; con la tabla de 0x1536
	ld (de),a			;22c0   ; lo guarda donde apunta DE: con la tabla
	inc hl			;22c1   ; HL al byte siguiente, para la proxima
	inc de			;22c2   ; DE al byte siguiente, para la proxima
	dec bc			;22c3   ; BC, una vuelta menos
	ld a,b			;22c4   ; queda algo en BC?
	or c			;22c5   ; cero si los dos bytes de BC lo son
	jr nz,ensenia_el_salon_1		;22c6   ; no: atras, a 0x22BC: con la tabla
	di			;22c8   ; sin interrupciones mientras: los puntos
	call sube_el_dibujo		;22c9   ; los puntos
	call sube_los_colores		;22cc   ; 20 filas de 28
	ld hl,02319h		;22cf   ; una por imagen
	ld (01868h),hl		;22d2   ; guarda el dibujo del paseante, y hacia donde no puede volver
	xor a			;22d5   ; A a cero, para la columna en curso
	ld (01870h),a		;22d6   ; guarda la columna en curso
	ld b,007h		;22d9   ; 7 vueltas
ensenia_el_salon_2:
	push bc			;22db   ; guarda BC mientras llama a copia_de_cuatro y colores_de_un_bloque_de_otro_alto
	ld a,(01870h)		;22dc   ; la columna en curso
	inc a			;22df   ; la columna en curso + 1
	ld (01870h),a		;22e0   ; guarda la columna en curso
	ld b,a			;22e3   ; la columna en curso, a B
	ld de,000d8h		;22e4   ; 216: para sumarlo
	ld hl,02a37h		;22e7   ; 0x2A37: a lo que se suma
ensenia_el_salon_3:
	add hl,de			;22ea   ; 0x2A37: a lo que se suma + 216: para sumarlo
	djnz ensenia_el_salon_3		;22eb   ; repite desde 0x22EA, B vueltas: A lineas
	ld de,089ach		;22ed
	ld a,030h		;22f0
	call copia_de_cuatro		;22f2   ; A lineas
	exx			;22f5   ; cambia al otro juego de registros: A filas
	ld de,092c0h		;22f6
	exx			;22f9   ; vuelve a los de antes: A filas
	ld a,006h		;22fa
	call colores_de_un_bloque_de_otro_alto		;22fc   ; A filas
	call sube_el_dibujo		;22ff   ; los puntos
	call sube_los_colores		;2302   ; 20 filas de 28
	ld hl,(01868h)		;2305   ; el dibujo del paseante, y hacia donde no puede volver
	ld a,(hl)			;2308   ; lee el dibujo del paseante, y hacia donde no puede volver
	inc hl			;2309   ; HL al byte siguiente de el dibujo del paseante
	ld (01868h),hl		;230a   ; guarda el dibujo del paseante, y hacia donde no puede volver
	ld a,001h		;230d
	call espera_un_rato		;230f   ; A veces 16 KB
	pop bc			;2312   ; BC otra vez: un rectangulo que crece, y el mapa entero
	djnz ensenia_el_salon_2		;2313   ; repite desde 0x22DB, 7 vueltas: la columna en curso
	call agranda_el_mapa		;2315   ; un rectangulo que crece, y el mapa entero
	ret			;2318   ; fin de ensenia_el_salon

; ----------------------------------------------------------------------
; DATOS esperas_del_salon: Una por imagen
;   0x2319..0x2320  (7 bytes)
DATA_esperas_del_salon:
	defb 0c1h,0c1h,0c1h,014h,014h,014h,0c6h	; 2319

; ======================================================================
; CODIGO 0x2320..0x23f0  (208 bytes)
; ======================================================================


agranda_el_mapa:		; Un rectangulo que crece, y el mapa entero
	ld a,006h		;2320
	call espera_un_rato		;2322   ; A veces 16 KB
	ld bc,00a10h		;2325
	ld (01865h),bc		;2328   ; guarda la columna del paseante
	ld hl,00202h		;232c
	ld (0186ah),hl		;232f   ; guarda la mascara del borde, del reves
agranda_el_mapa_1:
	ld bc,(01865h)		;2332   ; la columna del paseante
	call color_de_una_casilla		;2336   ; su sitio en la tabla de colores
	ld bc,(0186ah)		;2339   ; la mascara del borde, del reves
	ld a,011h		;233d
	call llena_un_rectangulo		;233f   ; B filas de C casillas, del color A
	ld a,001h		;2342
	call espera_un_rato		;2344   ; A veces 16 KB
	ld a,(0186ah)		;2347   ; la mascara del borde, del reves
	cp 014h		;234a   ; la mascara del borde, del reves: 0x14?
	jr nc,agranda_el_mapa_2		;234c   ; no: adelante, a 0x236F: -
	add a,002h		;234e   ; la mascara del borde, del reves + 2
	ld (0186ah),a		;2350   ; guarda la mascara del borde, del reves
	ld a,(01865h)		;2353   ; la columna del paseante
	dec a			;2356   ; la columna del paseante - 1
	ld (01865h),a		;2357   ; guarda la columna del paseante
	ld a,(0186bh)		;235a   ; el alto del rectangulo
	cp 010h		;235d   ; el alto del rectangulo: 0x10?
	jr nc,agranda_el_mapa_1		;235f   ; no: atras, a 0x2332: la columna del paseante
	add a,002h		;2361   ; el alto del rectangulo + 2
	ld (0186bh),a		;2363   ; guarda el alto del rectangulo
	ld a,(01866h)		;2366   ; la linea del paseante
	dec a			;2369   ; la linea del paseante - 1
	ld (01866h),a		;236a   ; guarda la linea del paseante
	jr agranda_el_mapa_1		;236d   ; atras, a 0x2332: la columna del paseante
agranda_el_mapa_2:
	ld hl,041d8h		;236f
	ld de,030f7h		;2372   ; -
	ld bc,01814h		;2375
	call ensenia_un_dibujo		;2378   ; B lineas de C columnas, a la VRAM
	ld hl,041f0h		;237b
	ld de,03237h		;237e   ; -
	ld bc,06002h		;2381
	call ensenia_un_dibujo		;2384   ; B lineas de C columnas, a la VRAM
	ld hl,04668h		;2387
	ld de,032f7h		;238a   ; -
	ld bc,06002h		;238d
	call ensenia_un_dibujo		;2390   ; B lineas de C columnas, a la VRAM
	ld de,033b7h		;2393   ; -
	ld hl,051c8h		;2396
	ld bc,01014h		;2399   ; el rato que se espera
	call ensenia_un_dibujo		;239c   ; B lineas de C columnas, a la VRAM
	ld ix,02b03h		;239f   ; las piezas en orden
	ld hl,02848h		;23a3
	ld (01870h),hl		;23a6   ; guarda la columna en curso
	ld c,003h		;23a9
agranda_el_mapa_3:
	ld b,004h		;23ab   ; 4 vueltas
agranda_el_mapa_4:
	push bc			;23ad   ; guarda BC mientras llama a dibujo_del_trozo y casilla_a_vram
	call dibujo_del_trozo		;23ae   ; 128 bytes cada uno
	push hl			;23b1   ; guarda HL, que saldra en DE
	ld bc,(01870h)		;23b2   ; la columna en curso
	call casilla_a_vram		;23b6   ; igual, con C en casillas
	pop de			;23b9   ; DE, con lo que habia en HL
	ld bc,02004h		;23ba
	call ensenia_un_dibujo		;23bd   ; B lineas de C columnas, a la VRAM
	ld a,(01870h)		;23c0   ; la columna en curso
	add a,020h		;23c3   ; la columna en curso + 0x20
	ld (01870h),a		;23c5   ; guarda la columna en curso
	inc ix		;23c8   ; IX al byte siguiente
	pop bc			;23ca   ; BC otra vez: la columna en curso
	djnz agranda_el_mapa_4		;23cb   ; repite desde 0x23AD, 4 vueltas: 128 bytes cada uno
	ld a,048h		;23cd   ; 0x48, para la columna en curso
	ld (01870h),a		;23cf   ; guarda la columna en curso
	ld a,(01871h)		;23d2   ; la linea en curso
	add a,020h		;23d5   ; la linea en curso + 0x20
	ld (01871h),a		;23d7   ; guarda la linea en curso
	dec c			;23da
	jr nz,agranda_el_mapa_3		;23db   ; no: atras, a 0x23AB: 4 vueltas
	ld hl,021d8h		;23dd
	ld a,070h		;23e0
	call color_del_msx		;23e2   ; con la tabla de 0x1536
	ld bc,01014h		;23e5   ; el rato que se espera
	call llena_un_rectangulo		;23e8   ; B filas de C casillas, del color A
	ld a,03ch		;23eb
	jp espera_un_rato		;23ed   ; A veces 16 KB

; ----------------------------------------------------------------------
; DATOS texto_de_prueba: ESTO ES UNA PRUEBA: nadie lo escribe
;   0x23f0..0x2404  (20 bytes)
DATA_texto_de_prueba:
	defb 012h,047h,045h,053h,054h,04fh,020h,045h,053h,020h,055h,04eh,041h,020h,050h,052h	; 23f0  .GESTO ES UNA PR
	defb 055h,045h,042h,041h	; 2400

; ======================================================================
; CODIGO 0x2404..0x246d  (105 bytes)
; ======================================================================


pinta_al_paseante:		; Girandolo si va a la izquierda
	ex de,hl			;2404   ; HL pasa a DE, y al reves
	ld hl,00330h		;2405
	push hl			;2408   ; guarda HL mientras llama a gira_la_figura
	and a			;2409   ; mira si A es cero
	call nz,gira_la_figura		;240a   ; con la tabla de 0x7F00
	pop hl			;240d   ; HL otra vez, como en 0x2408
	jp pinta_la_figura		;240e   ; con mascara, y corrida lo que haga falta
gira_la_figura:		; Con la tabla de 0x7F00
	push bc			;2411   ; guarda BC: el bucle lo gasta
	ex de,hl			;2412   ; HL pasa a DE, y al reves
	ld d,07fh		;2413
	ld ix,029d7h		;2415   ; la figura girada
	ld b,060h		;2419   ; 96 vueltas
gira_la_figura_1:
	ld e,(hl)			;241b
	ld a,(de)			;241c   ; lee el byte que toca
	ld (ix+002h),a		;241d
	inc hl			;2420   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;2421
	ld a,(de)			;2422   ; lee el byte que toca: el bit de la tecla
	ld (ix+001h),a		;2423   ; guarda el bit de la tecla
	inc hl			;2426   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;2427
	ld a,(de)			;2428   ; lee el byte que toca: la fila de la tecla
	ld (ix+000h),a		;2429   ; guarda la fila de la tecla
	inc hl			;242c   ; HL al byte siguiente, para la proxima
	inc ix		;242d   ; IX al byte siguiente
	inc ix		;242f   ; IX al byte siguiente
	inc ix		;2431   ; IX al byte siguiente
	djnz gira_la_figura_1		;2433   ; repite desde 0x241B, 96 vueltas
	ld de,029d7h		;2435   ; la figura girada
	pop bc			;2438   ; BC otra vez, como en 0x2411
	ret			;2439   ; fin de gira_la_figura
tabla_de_bytes_girados:		; 256, en 0x7F00
	ld c,000h		;243a
	ld hl,07f00h		;243c   ; la tabla de bytes girados
	ld e,000h		;243f
tabla_de_bytes_girados_1:
	ld b,008h		;2441   ; 8 vueltas
tabla_de_bytes_girados_2:
	rlc e		;2443   ; E: gira a la izquierda
	rra			;2445   ; A: a la derecha: el bit 0 sale al acarreo
	djnz tabla_de_bytes_girados_2		;2446   ; repite desde 0x2443, 8 vueltas
	ld (hl),a			;2448   ; lo guarda en la tabla de bytes girados
	inc hl			;2449   ; HL al byte siguiente de la tabla de bytes girados
	inc e			;244a
	dec c			;244b
	jr nz,tabla_de_bytes_girados_1		;244c   ; no: atras, a 0x2441: 8 vueltas
	ret			;244e   ; fin de tabla_de_bytes_girados
tapa_la_puerta:		; Dos piezas por delante, en la primera pantalla
	ld hl,067b3h		;244f
	ld a,(01872h)		;2452   ; por donde va la calle
	cp l			;2455   ; por donde va la calle, contra L
	ret nz			;2456   ; sale de tapa_la_puerta si no es igual (por donde va la calle)
	ld a,02ch		;2457
	call dibujo_de_la_pieza_a		;2459   ; lo mismo, con la pieza ya en A
	ld de,08720h		;245c
	call copia_32_por_32		;245f   ; cuatro bytes por linea
	ld a,033h		;2462
	call dibujo_de_la_pieza_a		;2464   ; lo mismo, con la pieza ya en A
	ld de,08aa0h		;2467
	jp copia_32_por_32		;246a   ; cuatro bytes por linea

; ----------------------------------------------------------------------
; DATOS resto_246D: Nadie lo lee
;   0x246d..0x2541  (212 bytes)
DATA_resto_246D:
	defb 0ffh,07fh,0fbh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,02ah,0a5h,055h,055h,057h,0fdh	; 246d  ..........*.UUW.
	defb 054h,0ffh,0bfh,0fdh,0ffh,0ffh,0ffh,0ffh,0fbh,0ffh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh	; 247d  T...............
	defb 055h,050h,000h,00ah,0aah,0a8h,0a1h,0ffh,0ffh,0fdh,0ffh,0efh,0ffh,07fh,0ffh,0ffh	; 248d  UP..............
	defb 0dfh,0feh,0ffh,0efh,0ffh,0ffh,060h,003h,0ffh,0c0h,00dh,054h,007h,0ffh,0bfh,0ffh	; 249d  ......`....T....
	defb 0ffh,0ffh,0ffh,0ffh,0fbh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,06fh,0fbh,0ffh,0ffh	; 24ad  ............o...
	defb 0c2h,0aah,077h,0ffh,0ffh,0fdh,0ffh,0efh,0ffh,07fh,0ffh,0ffh,0dfh,0ffh,0ffh,0efh	; 24bd  ..w.............
	defb 0ffh,0ffh,0efh,0ffh,0ffh,0dfh,0fch,001h,07fh,0ffh,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh	; 24cd  ................
	defb 0fbh,0ffh,0dfh,0ffh,0ffh,0efh,0ffh,0ffh,06fh,0fbh,0ffh,0dfh,0feh,0ffh,0f7h,0ffh	; 24dd  ........o.......
	defb 0ffh,0fdh,0ffh,0efh,0ffh,07fh,0fbh,0ffh,0dfh,0feh,0ffh,0ffh,0ffh,0ffh,06fh,0fbh	; 24ed  ..............o.
	defb 0ffh,0dfh,0feh,0ffh,0f7h,0ffh,0bfh,0fdh,0ffh,0efh,0ffh,07fh,0ffh,0ffh,0dfh,0feh	; 24fd  ................
	defb 0ffh,0efh,0ffh,0ffh,0efh,0fbh,0ffh,0dfh,0feh,0ffh,0f7h,0ffh,0bfh,0fdh,0ffh,0efh	; 250d  ................
	defb 0ffh,07fh,0fbh,0ffh,0dfh,0feh,0ffh,0efh,0ffh,0ffh,06fh,0ffh,0ffh,0ffh,0ffh,0ffh	; 251d  ..........o.....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh	; 252d  ................
	defb 06fh,0fbh,0ffh,0dfh	; 253d

; ----------------------------------------------------------------------
; DATOS granos_de_arena: Diez parejas, y FF
;   0x2541..0x2577  (54 bytes)
DATA_granos_de_arena:
	defb 0feh,0ffh,0f7h,0ffh,0bfh,0fdh,0ffh,0efh,0ffh,07fh,0fbh,0ffh,0dfh,0feh,0ffh,0ffh	; 2541  ................
	defb 0ffh,0ffh,0efh,0fbh,0ffh,0dfh,0feh,0ffh,0f7h,0ffh,0bfh,0fdh,0ffh,0efh,0ffh,07fh	; 2551  ................
	defb 0fbh,0ffh,0dfh,0feh,0ffh,0efh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2561  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2571

; ----------------------------------------------------------------------
; DATOS nivel_de_la_arena: Por donde va, y lo que falta a cada lado
;   0x2577..0x257c  (5 bytes)
DATA_nivel_de_la_arena:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh	; 2577

; ----------------------------------------------------------------------
; DATOS filas_de_arena: Cuantos granos caben en cada fila del reloj
;   0x257c..0x25a7  (43 bytes)
DATA_filas_de_arena:
	defb 00ch,00bh,00ch,00ah,00ch,00ah,00ch,00ah,00bh,00ah,00bh,009h,00bh,009h,00ah,008h	; 257c  ................
	defb 00ah,008h,009h,007h,009h,007h,008h,006h,008h,006h,007h,005h,006h,004h,005h,003h	; 258c  ................
	defb 004h,002h,003h,002h,002h,001h,001h,000h,001h,000h,000h	; 259c  ...........

; ----------------------------------------------------------------------
; DATOS fichas_de_lo_guardado: Seis bytes cada una
;   0x25a7..0x25d1  (42 bytes)
DATA_fichas_de_lo_guardado:
	defb 0ffh,0efh,0ffh,0ffh,06fh,0fbh,0ffh,0dfh,0feh,0ffh,0f7h,0ffh,0bfh,0fdh,0ffh,0efh	; 25a7  ....o...........
	defb 0ffh,07fh,0fbh,0ffh,0dfh,0feh,0ffh,0ffh,0ffh,0ffh,0efh,0fbh,0ffh,0dfh,0feh,0ffh	; 25b7  ................
	defb 0f7h,0ffh,0bfh,0fdh,0ffh,0efh,0ffh,07fh,0fbh,0ffh	; 25c7  ..........

; ----------------------------------------------------------------------
; DATOS puntos_guardados: Lo que habia detras de la figura
;   0x25d1..0x29d7  (1030 bytes)
DATA_puntos_guardados:
	defb 0dfh,0feh,0ffh,0efh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 25d1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,06fh,0fbh,0ffh,0dfh	; 25e1  ............o...
	defb 0feh,0ffh,0f7h,0ffh,0bfh,0fdh,0ffh,0efh,0ffh,07fh,0fbh,0ffh,0dfh,0feh,0ffh,0ffh	; 25f1  ................
	defb 0ffh,0ffh,06fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2601  ..o.............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0afh,0fbh,0ffh,0dfh,0feh,0ffh,0f7h,0ffh	; 2611  ................
	defb 0bfh,0fdh,0ffh,0efh,0ffh,07fh,0fbh,0ffh,0dfh,0feh,0ffh,0ffh,0ffh,0ffh,0cfh,0fbh	; 2621  ................
	defb 0ffh,0dfh,0feh,0ffh,0f7h,0ffh,0bfh,0fdh,0ffh,0efh,0ffh,07fh,0fbh,0ffh,0dfh,0feh	; 2631  ................
	defb 0ffh,0efh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2641  ................
	defb 000h,000h,000h,000h,000h,000h,000h,00fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2651  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2661  ................
	defb 0ffh,0f4h,0ffh,067h,0f9h,03fh,0d9h,0feh,04fh,0f4h,0ffh,027h,0fdh,03fh,0c9h,0feh	; 2671  ...g.?..O..'.?..
	defb 093h,0f5h,03fh,0ach,0ffh,0ffh,0ffh,0f4h,0ffh,0a7h,0fdh,03fh,0c9h,0feh,0cfh,0ech	; 2681  ..?........?....
	defb 0ffh,0a7h,0f9h,03fh,0c9h,0feh,093h,0f5h,03fh,0b4h,0ffh,0ffh,0ffh,0f4h,0ffh,027h	; 2691  ...?....?......'
	defb 0f9h,03fh,0e9h,0ffh,04fh,0e4h,0ffh,0a7h,0fbh,03fh,0e9h,0feh,093h,0f5h,03fh,0a4h	; 26a1  .?..O....?....?.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 26b1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 26c1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 26d1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 26e1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 26f1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2701  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2711  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2721  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2731  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,078h,060h,060h,060h,060h	; 2741  ...........x````
	defb 060h,060h,060h,060h,058h,060h,078h,078h,038h,060h,060h,060h,060h,060h,078h,078h	; 2751  ````X`xx8`````xx
	defb 078h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,038h,078h,060h,038h,060h	; 2761  x``````````8x`8`
	defb 060h,060h,060h,060h,078h,078h,078h,060h,060h,060h,060h,060h,060h,060h,060h,060h	; 2771  ````xxx`````````
	defb 070h,038h,020h,020h,020h,060h,060h,058h,060h,060h,060h,078h,078h,060h,068h,068h	; 2781  p8   ``X```xx`hh
	defb 068h,068h,028h,060h,060h,060h,060h,020h,020h,060h,020h,020h,020h,058h,018h,050h	; 2791  hh(````  `   X.P
	defb 010h,010h,078h,060h,060h,060h,068h,020h,028h,060h,060h,060h,020h,020h,060h,020h	; 27a1  ..x```h (```  ` 
	defb 060h,020h,020h,060h,020h,020h,060h,020h,078h,060h,020h,020h,060h,020h,020h,060h	; 27b1  `  `  ` x`  `  `
	defb 020h,060h,020h,020h,060h,020h,060h,020h,020h,060h,020h,020h,060h,020h,078h,060h	; 27c1   `  ` `  `  ` x`
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 27d1                  
	defb 020h,020h,020h,020h,020h,060h,060h,028h,068h,028h,068h,068h,068h,068h,068h,068h	; 27e1       ``(h(hhhhhh
	defb 068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,060h,0f3h,0cdh,0c0h,028h,021h	; 27f1  hhhhhhhhhh`...(!
	defb 000h,018h,07dh,0d3h,099h,07ch,0e6h,03fh,0f6h,040h,0d3h,099h,0e3h,0e3h,001h,000h	; 2801  ..}..|.?.@......
	defb 000h,079h,0d3h,098h,003h,078h,0feh,003h,020h,0f7h,021h,0dch,028h,011h,000h,000h	; 2811  .y...x.. .!.(...
	defb 001h,000h,018h,0ebh,07dh,0d3h,099h,07ch,0e6h,03fh,0f6h,040h,0d3h,099h,0e3h,0e3h	; 2821  ....}..|.?.@....
	defb 0ebh,07eh,0d3h,098h,023h,00bh,078h,0b1h,020h,0f7h,03eh,001h,047h,00eh,007h,078h	; 2831  .~..#.x. .>.G..x
	defb 0d3h,099h,079h,0f6h,080h,0d3h,099h,001h,000h,003h,011h,000h,020h,021h,0dch,040h	; 2841  ..y......... !.@
	defb 0c5h,07eh,0a7h,028h,02eh,0e5h,0c5h,047h,0e6h,007h,04fh,078h,0e6h,078h,00fh,00fh	; 2851  .~.(...G..Ox.x..
	defb 00fh,06fh,0e6h,008h,0b1h,04fh,07dh,021h,0b0h,028h,085h,06fh,07ch,0ceh,000h,067h	; 2861  .o...O}!.(.o|..g
	defb 046h,021h,0b0h,028h,079h,085h,06fh,07ch,0ceh,000h,067h,07eh,00fh,00fh,00fh,00fh	; 2871  F!.(y.o|..g~....
	defb 0b0h,0c1h,0e1h,001h,008h,000h,023h,0ebh,0c5h,0f5h,07dh,0d3h,099h,07ch,0e6h,03fh	; 2881  ......#...}..|.?
	defb 0f6h,040h,0d3h,099h,0e3h,0e3h,0f1h,004h,0d3h,098h,00dh,0c2h,099h,028h,005h,0c2h	; 2891  .@...........(..
	defb 099h,028h,0c1h,009h,0ebh,0c1h,00bh,078h,0b1h,020h,0a5h,0cdh,0cbh,028h,0c9h,001h	; 28a1  .(.....x. ...(..
	defb 004h,006h,00dh,00ch,007h,009h,00eh,001h,004h,006h,008h,002h,007h,00ah,00fh,0dbh	; 28b1  ................
	defb 099h,03eh,0a2h,0d3h,099h,03eh,081h,0d3h,099h,0c9h,0dbh,099h,0a7h,0f2h,0cbh,028h	; 28c1  .>...>.........(
	defb 0dbh,099h,03eh,0e2h,0d3h,099h,03eh,081h,0d3h,099h,0c9h,0ffh,0ffh,0ffh,0ffh,0ffh	; 28d1  ..>...>.........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch	; 28e1  ................
	defb 0f0h,0f0h,0f0h,0ffh,0ffh,0f8h,081h,00fh,07fh,037h,023h,0ffh,0c7h,003h,0f1h,0f8h	; 28f1  .........7#.....
	defb 0f8h,0fch,0fch,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,03fh,01fh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2901  .........?......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2911  ................
	defb 0e7h,0e0h,0c0h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2921  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2931  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0feh,0feh,0ffh,0ffh,0ffh,0f0h,081h	; 2941  ................
	defb 00fh,006h,004h,0ffh,0f8h,000h,03eh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,07fh,03fh,01fh	; 2951  ......>.......?.
	defb 00fh,087h,083h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e7h,0e1h,0e0h	; 2961  ................
	defb 0e0h,0c0h,0c0h,0ffh,0ffh,0ffh,0ffh,07fh,07fh,07fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2971  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2981  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2991  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f3h,0f0h,0f0h,0ffh,0ffh,0ffh,0ffh,0ffh	; 29a1  ................
	defb 0ffh,0ffh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h	; 29b1  ..?.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 29c1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 29d1

; ----------------------------------------------------------------------
; DATOS figura_girada: Donde se deja la figura al girarla
;   0x29d7..0x2af7  (288 bytes)
DATA_figura_girada:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 29d7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 29e7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 29f7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a07  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a17  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a27  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a37  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a47  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a57  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a67  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a77  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a87  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a97  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2aa7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2ab7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2ac7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2ad7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2ae7  ................

; ----------------------------------------------------------------------
; DATOS piezas_del_puzle: Doce, de cuatro en cuatro; 0 es el hueco
;   0x2af7..0x2b03  (12 bytes)
DATA_piezas_del_puzle:
	defb 001h,003h,003h,003h,003h,080h,000h,001h,002h,086h,08ch,0dch	; 2af7  ............

; ----------------------------------------------------------------------
; DATOS piezas_en_orden: Como tienen que quedar
;   0x2b03..0x2b0f  (12 bytes)
DATA_piezas_en_orden:
	defb 001h,002h,003h,004h,005h,006h,007h,008h,009h,00ah,00bh,000h	; 2b03  ............

; ----------------------------------------------------------------------
; DATOS mano_que_coge_el_papel: Siete dibujos de 48 lineas, con sus colores
;   0x2b0f..0x30f7  (1512 bytes)
DATA_mano_que_coge_el_papel:
	defb 007h,0f5h,07ch,09fh,005h,0e8h,07ah,00fh,00fh,0c5h,0bch,057h,00bh,0eeh,0fah,0bfh	; 2b0f  ..|...z....W....
	defb 017h,0fdh,077h,057h,013h,0f7h,0bah,0efh,037h,0fdh,077h,07fh,02fh,0efh,0bbh,0dfh	; 2b1f  ..wW....7.w./...
	defb 07fh,0eeh,0feh,0ffh,0dfh,0ffh,07fh,0dfh,0afh,0fdh,0fbh,0ffh,0d7h,0ffh,0feh,0ffh	; 2b2f  ................
	defb 0afh,0fdh,0ffh,0f7h,0d3h,0ffh,0fbh,0ffh,0abh,0ffh,0fbh,0f7h,0d7h,0ffh,0ffh,0ffh	; 2b3f  ................
	defb 0a9h,0ffh,0ffh,0ffh,055h,0ffh,0ffh,0ffh,0a9h,0ffh,0ffh,0ffh,0d1h,0ffh,0ffh,0ffh	; 2b4f  ....U...........
	defb 0ebh,0ffh,0ffh,0ffh,0d1h,0ffh,0ffh,0ffh,0eah,0ffh,0ffh,0ffh,054h,0ffh,0ffh,0ffh	; 2b5f  ............T...
	defb 0eah,0ffh,0ffh,0ffh,0d5h,0ffh,0ffh,0ffh,0aah,0ffh,0ffh,0ffh,0d7h,0ffh,0ffh,0ffh	; 2b6f  ................
	defb 0eeh,00fh,0ffh,0ffh,0d5h,040h,0ffh,0ffh,0aah,088h,00bh,0e7h,0d5h,055h,04bh,011h	; 2b7f  .....@.......UK.
	defb 0eah,0aah,0a5h,010h,0f5h,05dh,055h,008h,0feh,0fah,0afh,008h,07fh,0fdh,055h,098h	; 2b8f  .....]U.......U.
	defb 07bh,0ffh,0bdh,0e0h,07bh,0ffh,0ffh,000h,07bh,05fh,0f7h,0c1h,07fh,0ffh,0f8h,03fh	; 2b9f  {...{...{_.....?
	defb 077h,0adh,0f5h,003h,077h,0ffh,0e6h,0c5h,06fh,0ffh,0c1h,04bh,03fh,0e0h,0a0h,016h	; 2baf  w...w...o..K?...
	defb 000h,000h,050h,02ch,000h,001h,07ah,058h,000h,001h,087h,0b0h,000h,001h,0f8h,0e0h	; 2bbf  ..P,..zX........
	defb 010h,010h,010h,010h,020h,048h,048h,048h,020h,030h,030h,030h,020h,060h,060h,050h	; 2bcf  .... HHH 000 ``P
	defb 020h,020h,020h,050h,050h,050h,068h,038h,006h,0f5h,07ch,09fh,004h,068h,07ah,00fh	; 2bdf     PPPh8..|..hz.
	defb 00eh,045h,0bch,057h,009h,06eh,0fah,0bfh,01bh,0fdh,077h,057h,01ch,0f7h,0bah,0efh	; 2bef  .E.W.n....wW....
	defb 02ah,0fdh,077h,07fh,033h,0efh,0bbh,0dfh,06fh,0eeh,0feh,0ffh,0ffh,0ffh,07fh,0dfh	; 2bff  *.w.3...o.......
	defb 0bfh,0fdh,0fbh,0ffh,0dfh,0ffh,0feh,0ffh,0afh,0fdh,0ffh,0f7h,0d7h,0ffh,0fbh,0ffh	; 2c0f  ................
	defb 0ebh,0ffh,0fbh,0f7h,0d7h,0ffh,0ffh,0ffh,0a9h,0ffh,0ffh,0ffh,055h,0ffh,0ffh,0ffh	; 2c1f  ............U...
	defb 0a9h,0ffh,0ffh,0ffh,0d1h,0ffh,0ffh,0ffh,0e3h,0ffh,0ffh,0ffh,0d5h,0ffh,0ffh,0ffh	; 2c2f  ................
	defb 0eah,0ffh,0ffh,0ffh,054h,0ffh,0ffh,0ffh,0eah,0ffh,0ffh,0ffh,0d5h,0ffh,0ffh,0ffh	; 2c3f  ....T...........
	defb 0aah,0ffh,0ffh,0ffh,0d7h,0ffh,0ffh,0ffh,0ebh,0ffh,0ffh,0ffh,0d7h,07fh,0ffh,0ffh	; 2c4f  ................
	defb 0aeh,03fh,0ffh,007h,0d7h,05fh,0c0h,001h,0eah,0ach,000h,000h,0d5h,047h,001h,000h	; 2c5f  .?..._.......G..
	defb 0eah,0a9h,082h,0c0h,075h,054h,0e2h,0f0h,07eh,0a8h,07eh,0fch,07fh,055h,04dh,0ffh	; 2c6f  ....uT..~.~..UM.
	defb 07bh,0aah,0dfh,07fh,07fh,0d5h,0b5h,0bfh,077h,0eah,0a6h,065h,077h,0fdh,061h,0c5h	; 2c7f  {.......w..ew.a.
	defb 06fh,0feh,041h,022h,03fh,0efh,0e1h,00ah,000h,003h,0f2h,00ch,000h,001h,0cch,014h	; 2c8f  o.A"?...........
	defb 000h,001h,0a9h,01ch,000h,001h,0f4h,038h,010h,010h,010h,010h,020h,008h,048h,048h	; 2c9f  .......8.... .HH
	defb 020h,030h,030h,030h,020h,060h,010h,010h,020h,060h,050h,055h,050h,010h,030h,068h	; 2caf   000 `.. `PUP.0h
	defb 006h,0f5h,07ch,09fh,004h,068h,07ah,00fh,00ch,045h,0bch,057h,00eh,06eh,0fah,0bfh	; 2cbf  ..|..hz..E.W.n..
	defb 019h,07dh,077h,057h,01bh,0f7h,0bah,0efh,02eh,0fdh,077h,07fh,032h,0efh,0bbh,0dfh	; 2ccf  .}wW......w.2...
	defb 06bh,0eeh,0feh,0ffh,0efh,0ffh,07fh,0dfh,0bfh,0fdh,0fbh,0ffh,0dfh,0ffh,0feh,0ffh	; 2cdf  k...............
	defb 0afh,0fdh,0ffh,0f7h,0d7h,0ffh,0fbh,0ffh,0ebh,0ffh,0fbh,0f7h,0d7h,0ffh,0ffh,0ffh	; 2cef  ................
	defb 0a9h,0ffh,0ffh,0ffh,055h,0ffh,0ffh,0ffh,0a9h,0ffh,0ffh,0ffh,0d1h,0ffh,0ffh,0ffh	; 2cff  ....U...........
	defb 0ebh,0ffh,0ffh,0ffh,0d1h,0ffh,0ffh,0ffh,0eah,0ffh,0ffh,0ffh,054h,0ffh,0ffh,0ffh	; 2d0f  ............T...
	defb 0eah,0ffh,0ffh,0ffh,0d4h,0ffh,0ffh,0ffh,0aah,0ffh,0ffh,0ffh,0d4h,0ffh,0ffh,0ffh	; 2d1f  ................
	defb 0e9h,0ffh,0ffh,0ffh,0d7h,07fh,0ffh,08fh,0eah,0a7h,0ffh,000h,0f7h,050h,07fh,000h	; 2d2f  .............P..
	defb 0eah,0aah,009h,058h,0f5h,054h,059h,0eeh,0fah,0aah,0a9h,03ah,075h,055h,051h,018h	; 2d3f  ...X.TY....:uUQ.
	defb 07eh,0aah,0bbh,011h,07fh,0ddh,052h,031h,07bh,0feh,0b3h,0c3h,07fh,0ffh,0dah,005h	; 2d4f  ~.....R1{.......
	defb 077h,0ffh,0ffh,0c2h,077h,0ffh,0fch,0beh,06fh,0ffh,0ffh,04ah,03fh,0e0h,0f5h,01eh	; 2d5f  w...w...o..J?...
	defb 000h,000h,0ebh,010h,000h,001h,095h,0e0h,000h,001h,00ah,080h,000h,001h,001h,040h	; 2d6f  ...............@
	defb 010h,010h,010h,010h,020h,048h,048h,048h,020h,030h,030h,030h,020h,060h,060h,028h	; 2d7f  .... HHH 000 ``(
	defb 020h,020h,060h,068h,050h,050h,038h,038h,006h,0f5h,07ch,09fh,004h,068h,07ah,00fh	; 2d8f    `hPP88..|..hz.
	defb 00ch,045h,0bch,057h,00eh,06eh,0fah,0bfh,019h,07dh,077h,057h,01bh,0f7h,0bah,0efh	; 2d9f  .E.W.n...}wW....
	defb 02eh,0fdh,077h,07fh,032h,0efh,0bbh,0dfh,06bh,0eeh,0feh,0ffh,0efh,0ffh,07fh,0dfh	; 2daf  ..w.2...k.......
	defb 0bfh,0fdh,0fbh,0ffh,0dfh,0ffh,0feh,0ffh,0a7h,0fdh,0ffh,0f7h,0d3h,0ffh,0fbh,0ffh	; 2dbf  ................
	defb 0ebh,0ffh,0fbh,0f7h,0d5h,0ffh,0ffh,0ffh,0a9h,0ffh,0ffh,0ffh,055h,0ffh,0ffh,0ffh	; 2dcf  ............U...
	defb 0a9h,0ffh,0ffh,0ffh,0d1h,0ffh,0ffh,0ffh,0ebh,0ffh,0ffh,0ffh,0d1h,0ffh,0ffh,0c3h	; 2ddf  ................
	defb 0eah,0ffh,0feh,001h,054h,0ffh,0fch,035h,0eah,0ffh,0fch,0edh,0d4h,0ffh,0ffh,091h	; 2def  ....T..5........
	defb 0aah,0ffh,0feh,0e0h,0d4h,0ffh,0f3h,010h,0e9h,0feh,009h,008h,0d7h,044h,059h,008h	; 2dff  .............DY.
	defb 0ebh,0a2h,0adh,033h,0f7h,055h,055h,0fch,0eah,0aah,0adh,0b3h,0f5h,055h,057h,07ch	; 2e0f  ...3.UU......UW|
	defb 0fah,0aah,0efh,080h,075h,057h,0f8h,078h,07eh,0ffh,080h,088h,07fh,0dfh,014h,084h	; 2e1f  ....uW.x~.......
	defb 07bh,0feh,0abh,0a4h,07fh,0edh,057h,04dh,077h,0bah,0fbh,0afh,077h,0ffh,0fch,0d8h	; 2e2f  {.....WMw...w...
	defb 06fh,0ffh,0ffh,030h,03fh,0e0h,0f7h,0e0h,000h,000h,0dfh,0e0h,000h,001h,0afh,040h	; 2e3f  o..0?..........@
	defb 000h,001h,056h,080h,000h,001h,028h,000h,010h,010h,010h,010h,020h,048h,048h,048h	; 2e4f  ..V...(..... HHH
	defb 020h,030h,028h,028h,020h,060h,060h,028h,020h,020h,050h,050h,050h,050h,038h,038h	; 2e5f   0(( ``(  PPPP88
	defb 006h,0f5h,07ch,09fh,004h,068h,07ah,00fh,00ch,045h,0bch,057h,00eh,06eh,0fah,0bfh	; 2e6f  ..|..hz..E.W.n..
	defb 019h,07dh,077h,057h,01bh,0f7h,0bah,0efh,02eh,0fdh,077h,07fh,032h,0efh,0bbh,0dfh	; 2e7f  .}wW......w.2...
	defb 06bh,0eeh,0feh,0ffh,0efh,0ffh,07fh,0dfh,0bfh,0fdh,0fbh,0ffh,0dfh,0ffh,0feh,0ffh	; 2e8f  k...............
	defb 0afh,0fdh,0ffh,0f7h,0d7h,0ffh,0fbh,0ffh,0ebh,0ffh,0fbh,0f7h,0d3h,0ffh,0ffh,0ffh	; 2e9f  ................
	defb 0a9h,0ffh,0ffh,0ffh,055h,0ffh,0ffh,0ffh,0a9h,0ffh,0ffh,0ffh,0d1h,0ffh,0ffh,0ffh	; 2eaf  ....U...........
	defb 0ebh,0ffh,0ffh,0ffh,0d1h,0ffh,0ffh,0ffh,0eah,0ffh,0ffh,0ffh,054h,0ffh,0ffh,0ffh	; 2ebf  ............T...
	defb 0eah,0ffh,0ffh,0ffh,0d4h,0ffh,0ffh,0ffh,0aah,0ffh,0ffh,0e0h,0d4h,0ffh,0ffh,000h	; 2ecf  ................
	defb 0e9h,0ffh,0ffh,028h,0d7h,041h,0ffh,0f6h,0eah,0a2h,023h,03dh,0f7h,055h,052h,011h	; 2edf  ...(.A....#=.UR.
	defb 0eah,0aah,0aah,008h,0f5h,055h,05ah,008h,0fah,0aah,0aah,030h,075h,055h,05bh,0c0h	; 2eef  .....UZ....0uU[.
	defb 07eh,0feh,0afh,008h,07fh,0dfh,0fbh,054h,07bh,0ffh,0ffh,02fh,07fh,0feh,0ffh,070h	; 2eff  ~......T{../...p
	defb 077h,0feh,05fh,08fh,077h,0ffh,06bh,0f0h,06fh,0ffh,091h,080h,03fh,0e0h,0e0h,0c0h	; 2f0f  w._.w.k.o...?...
	defb 000h,000h,0ffh,0e0h,000h,001h,097h,0c0h,000h,001h,00ah,080h,000h,001h,001h,040h	; 2f1f  ...............@
	defb 010h,010h,010h,010h,020h,048h,048h,048h,020h,030h,028h,028h,020h,060h,060h,028h	; 2f2f  .... HHH 0(( ``(
	defb 020h,020h,060h,028h,050h,050h,030h,038h,006h,0f5h,07ch,09fh,004h,068h,07ah,00fh	; 2f3f    `(PP08..|..hz.
	defb 00ch,045h,0bch,057h,00eh,06eh,0fah,0bfh,019h,07dh,077h,057h,01bh,0f7h,0bah,0efh	; 2f4f  .E.W.n...}wW....
	defb 02eh,0fdh,077h,07fh,032h,0efh,0bbh,0dfh,06bh,0eeh,0feh,0ffh,0efh,0ffh,07fh,0dfh	; 2f5f  ..w.2...k.......
	defb 0bfh,0fdh,0fbh,0ffh,0dfh,0ffh,0feh,0ffh,0afh,0fdh,0ffh,0f7h,0d7h,0ffh,0fbh,0ffh	; 2f6f  ................
	defb 0ebh,0ffh,0fbh,0f7h,0d3h,0ffh,0ffh,0ffh,0abh,0ffh,0ffh,0ffh,051h,0ffh,0ffh,0ffh	; 2f7f  ............Q...
	defb 0a9h,0ffh,0ffh,0ffh,0d5h,0ffh,0ffh,0ffh,0a9h,0ffh,0ffh,0ffh,0d1h,0ffh,0ffh,0ffh	; 2f8f  ................
	defb 0a3h,0ffh,0ffh,0ffh,055h,0ffh,0ffh,0ffh,0aah,0ffh,0ffh,0ffh,0d4h,0ffh,0ffh,0ffh	; 2f9f  ....U...........
	defb 0aah,0ffh,0ffh,0ffh,055h,0ffh,0ffh,0ffh,0a9h,0ffh,0ffh,0ffh,057h,0ffh,0ffh,0ffh	; 2faf  ....U.......W...
	defb 0bfh,0ffh,0ffh,007h,055h,0ffh,0c0h,001h,0aeh,07ch,000h,000h,055h,01ah,000h,000h	; 2fbf  ....U....|..U...
	defb 0aah,08eh,000h,000h,055h,013h,000h,000h,06ah,0a9h,0c0h,000h,07dh,054h,0a0h,07fh	; 2fcf  ....U...j...}T..
	defb 07ah,0abh,0b0h,025h,07dh,055h,07fh,091h,077h,0aah,060h,0b9h,077h,0d6h,0c3h,081h	; 2fdf  z..%}U..w.`.w...
	defb 06fh,0e8h,08dh,083h,03fh,0fdh,0c3h,082h,000h,002h,0bch,083h,000h,001h,081h,09dh	; 2fef  o...?...........
	defb 000h,001h,087h,0e6h,000h,001h,01eh,03ch,010h,010h,010h,010h,020h,048h,048h,048h	; 2fff  .......<.... HHH
	defb 020h,030h,028h,028h,020h,060h,050h,050h,020h,020h,050h,055h,050h,050h,030h,068h	; 300f   0(( `PP  PUPP0h
	defb 005h,0f5h,07ch,09fh,007h,0e8h,07ah,00fh,009h,0c5h,0bch,057h,00ah,0eeh,0fah,0bfh	; 301f  ..|...z....W....
	defb 016h,0fdh,077h,057h,012h,0f7h,0bah,0efh,034h,0fdh,077h,07fh,02fh,0efh,0bbh,0dfh	; 302f  ..wW....4.w./...
	defb 04bh,0eeh,0feh,0ffh,0e7h,0ffh,07fh,0dfh,0bfh,0fdh,0fbh,0ffh,0cfh,0ffh,0feh,0ffh	; 303f  K...............
	defb 0a7h,0fdh,0ffh,0f7h,0d3h,0ffh,0fbh,0ffh,0ebh,0ffh,0fbh,0f7h,0d3h,0ffh,0ffh,0ffh	; 304f  ................
	defb 0abh,0ffh,0ffh,0ffh,055h,0ffh,0ffh,0ffh,0a9h,0ffh,0ffh,0ffh,0d5h,0ffh,0ffh,0ffh	; 305f  ....U...........
	defb 0a9h,0ffh,0ffh,0f1h,0d1h,0ffh,0ffh,0c9h,0abh,0ffh,0ffh,081h,051h,0ffh,0ffh,083h	; 306f  ............Q...
	defb 0a2h,0ffh,0ffh,00bh,0d4h,0ffh,0ffh,035h,0aah,0ffh,0f9h,0c5h,055h,0ffh,094h,08bh	; 307f  .......5....U...
	defb 0aah,0fch,02ch,087h,054h,0c1h,056h,04fh,0abh,0aah,0aah,07fh,0d7h,055h,05dh,057h	; 308f  ..,.T.VO.....U]W
	defb 0afh,0aah,0abh,000h,0d5h,055h,0ddh,000h,0aeh,0abh,0beh,000h,0d5h,055h,0f8h,000h	; 309f  .....U.......U..
	defb 0eah,0afh,0e0h,000h,0d5h,05fh,040h,0ffh,06bh,0fbh,0aah,025h,07fh,0ddh,055h,091h	; 30af  ....._@.k..%..U.
	defb 077h,0aah,0feh,039h,077h,0ffh,0feh,001h,06fh,0ffh,0fch,003h,03fh,0e0h,0f4h,002h	; 30bf  w..9w...o...?...
	defb 000h,000h,0c8h,003h,000h,001h,08ch,01dh,000h,001h,00bh,0e6h,000h,001h,004h,03ch	; 30cf  ...............<
	defb 010h,010h,010h,010h,020h,048h,048h,048h,020h,030h,028h,030h,020h,060h,060h,030h	; 30df  .... HHH 0(0 ``0
	defb 020h,020h,050h,055h,050h,050h,038h,068h	; 30ef    PUPP8h

; ----------------------------------------------------------------------
; DATOS mapa_borde_de_arriba: -
;   0x30f7..0x3237  (320 bytes)
DATA_mapa_borde_de_arriba:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 30f7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0d5h,0ffh,0ffh,0fah,02fh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3107  ........../.....
	defb 0ffh,0ffh,0ffh,0ffh,0feh,03fh,0ffh,0ffh,0ffh,0ffh,0a2h,0afh,0abh,0e4h,097h,0efh	; 3117  .....?..........
	defb 0ffh,05fh,0ffh,0dch,0ffh,0ffh,0ffh,0ffh,0d5h,05fh,0ffh,0ffh,0ffh,0ffh,041h,01bh	; 3127  ._......._....A.
	defb 055h,052h,02eh,097h,0feh,0b9h,0ffh,032h,05fh,0ffh,0ffh,0ffh,08ah,04fh,0ffh,0ffh	; 3137  UR.....2_....O..
	defb 0ffh,0fbh,080h,016h,002h,0a4h,015h,00bh,0f5h,074h,06eh,010h,0a7h,0ffh,0ffh,0efh	; 3147  .........tn.....
	defb 0a4h,027h,0ffh,0ffh,0ffh,0f5h,042h,00eh,080h,040h,00ah,011h,0aah,09ah,055h,018h	; 3157  .'....B..@....U.
	defb 00bh,0ffh,0f8h,0fah,0c2h,087h,0ffh,0ffh,0ffh,0ebh,080h,014h,000h,020h,025h,009h	; 3167  ............. %.
	defb 010h,020h,02ah,000h,005h,0ffh,0e5h,055h,0e0h,01fh,0ffh,0ffh,0feh,090h,000h,00ch	; 3177  . *....U........
	defb 000h,040h,002h,000h,000h,070h,040h,001h,042h,07fh,0eah,0aah,050h,02fh,0ffh,0ffh	; 3187  .@...p@.B...P/..
	defb 0fdh,021h,000h,008h,010h,000h,084h,000h,000h,020h,040h,000h,080h,0bfh,055h,050h	; 3197  .!....... @...UP
	defb 060h,01fh,0ffh,0ffh,0f6h,080h,000h,000h,050h,000h,0c4h,002h,000h,010h,020h,001h	; 31a7  `.......P..... .
	defb 001h,05eh,0a8h,0a0h,030h,02fh,0ffh,0ffh,0e1h,000h,014h,000h,0a0h,001h,0a2h,000h	; 31b7  .^..0/..........
	defb 000h,000h,020h,042h,085h,0adh,041h,040h,008h,017h,0ffh,0ffh,0c0h,040h,008h,000h	; 31c7  .. B..A@.....@..
	defb 000h,002h,0c0h,000h,000h,060h,000h,001h,002h,02ah,080h,080h,000h,007h,0ffh,0ffh	; 31d7  .....`...*......
	defb 0f0h,000h,005h,000h,000h,001h,042h,000h,000h,000h,008h,000h,004h,05ch,001h,040h	; 31e7  ......B......\.@
	defb 002h,00fh,0ffh,0ffh,0f0h,000h,00ah,080h,000h,000h,020h,000h,000h,000h,000h,020h	; 31f7  .......... .... 
	defb 000h,0b0h,000h,080h,000h,033h,0ffh,0ffh,0fbh,000h,001h,000h,000h,001h,000h,000h	; 3207  .....3..........
	defb 000h,000h,000h,020h,000h,068h,000h,040h,000h,001h,0ffh,0ffh,0feh,024h,000h,000h	; 3217  ... .h.@.....$..
	defb 000h,002h,080h,000h,000h,000h,000h,0c0h,000h,0a0h,000h,000h,000h,040h,0ffh,0ffh	; 3227  .............@..

; ----------------------------------------------------------------------
; DATOS mapa_borde_izquierdo: -
;   0x3237..0x32f7  (192 bytes)
DATA_mapa_borde_izquierdo:
	defb 0fch,000h,0e8h,040h,0f0h,000h,0f8h,000h,0e0h,000h,0c0h,000h,0e0h,000h,0c0h,000h	; 3237  ...@............
	defb 0e0h,000h,0f4h,000h,0feh,000h,0fdh,000h,0feh,000h,0fdh,000h,0ffh,000h,0feh,004h	; 3247  ................
	defb 0feh,018h,0ffh,000h,0ffh,0a0h,0ffh,040h,0ffh,088h,0ffh,080h,0ffh,040h,0ffh,080h	; 3257  .......@.....@..
	defb 0ffh,0c1h,0ffh,0a8h,0ffh,0d4h,0ffh,0a0h,0ffh,040h,0feh,080h,0ffh,000h,0fdh,000h	; 3267  .........@......
	defb 0feh,081h,0fdh,020h,0ffh,0c0h,0ffh,040h,0ffh,080h,0ffh,040h,0ffh,0a0h,0ffh,0d0h	; 3277  ... ...@...@....
	defb 0ffh,0e0h,0ffh,0f0h,0ffh,0e8h,0ffh,0d0h,0ffh,0e8h,0ffh,0d0h,0ffh,0a0h,0ffh,0c0h	; 3287  ................
	defb 0feh,0e0h,0ffh,030h,0feh,090h,0fdh,000h,0feh,000h,0fch,000h,0feh,000h,0fch,000h	; 3297  ...0............
	defb 0fah,000h,0fch,000h,0fah,000h,0f4h,000h,0eah,000h,0d0h,000h,0e0h,000h,0c0h,000h	; 32a7  ................
	defb 0a0h,000h,0d4h,000h,0a8h,000h,0d4h,000h,0e0h,000h,0e0h,000h,0f0h,030h,0e4h,040h	; 32b7  .............0.@
	defb 0fch,020h,0e9h,040h,0fah,0a0h,0f1h,000h,0f2h,0a2h,0f9h,040h,0f4h,038h,0fbh,020h	; 32c7  . .@.......@.8. 
	defb 0fch,030h,0feh,050h,0fch,0a0h,0ffh,040h,0ffh,080h,0ffh,040h,0ffh,0a0h,0ffh,0d0h	; 32d7  .0.P...@...@....
	defb 0ffh,0e0h,0ffh,0e8h,0ffh,0f5h,0ffh,0ebh,0ffh,0dfh,0ffh,0eah,0ffh,0f5h,0ffh,0d6h	; 32e7  ................

; ----------------------------------------------------------------------
; DATOS mapa_borde_derecho: -
;   0x32f7..0x33b7  (192 bytes)
DATA_mapa_borde_derecho:
	defb 05fh,0ffh,02fh,09fh,015h,02fh,022h,097h,000h,00bh,000h,013h,080h,08fh,051h,017h	; 32f7  _./../".......Q.
	defb 029h,00fh,070h,007h,028h,04bh,000h,013h,002h,083h,001h,041h,000h,0a1h,001h,075h	; 3307  ).p.(K.....A...u
	defb 000h,0abh,000h,047h,000h,0abh,008h,007h,004h,017h,00ah,02fh,004h,01fh,002h,0bfh	; 3317  ...G......./....
	defb 003h,05fh,001h,0bfh,002h,0ffh,000h,0dfh,085h,0efh,023h,09fh,04bh,047h,016h,097h	; 3327  ._........#.KG..
	defb 08dh,00bh,056h,093h,00dh,02bh,01eh,063h,02ch,0ebh,018h,053h,024h,0afh,050h,04bh	; 3337  ..V..+.c,..S$.PK
	defb 000h,003h,000h,02bh,000h,057h,000h,087h,00ch,05fh,002h,0bfh,001h,03fh,001h,07fh	; 3347  ...+.W..._...?..
	defb 000h,0ffh,001h,07fh,000h,07fh,000h,03fh,000h,01fh,000h,01fh,000h,07fh,001h,0ffh	; 3357  .......?........
	defb 003h,0bfh,006h,05fh,00ch,02fh,010h,01fh,020h,02fh,010h,01fh,040h,007h,000h,013h	; 3367  ..._./.. /..@...
	defb 001h,00bh,000h,007h,000h,0a7h,000h,04fh,000h,0a7h,000h,04fh,000h,027h,000h,00bh	; 3377  .......O...O.'..
	defb 000h,003h,000h,003h,000h,003h,000h,009h,000h,005h,000h,013h,02ah,02fh,055h,05fh	; 3387  ............*/U_
	defb 00ah,0bfh,001h,05fh,000h,0bfh,000h,03fh,000h,07fh,016h,03fh,028h,0bfh,011h,07fh	; 3397  ..._...?...?(...
	defb 020h,0ffh,001h,07fh,000h,0ffh,000h,07fh,000h,0bfh,01bh,03fh,004h,01fh,00eh,0bfh	; 33a7   ..........?....

; ----------------------------------------------------------------------
; DATOS mapa_borde_de_abajo: -
;   0x33b7..0x34f7  (320 bytes)
DATA_mapa_borde_de_abajo:
	defb 0ffh,0ffh,080h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,000h	; 33b7  .............. .
	defb 000h,000h,007h,05fh,0ffh,0ebh,048h,001h,000h,000h,000h,000h,000h,000h,000h,000h	; 33c7  ..._..H.........
	defb 000h,000h,040h,000h,048h,004h,00ah,0bfh,0ffh,0ffh,0b8h,002h,000h,000h,000h,000h	; 33d7  ..@.H...........
	defb 000h,000h,000h,000h,000h,000h,020h,000h,0b4h,008h,005h,07fh,0ffh,0ffh,0d5h,085h	; 33e7  ...... .........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,070h,001h,078h,014h,0aah,0ffh	; 33f7  ..........p.x...
	defb 0ffh,0ffh,0f5h,00ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,001h	; 3407  .............. .
	defb 0d4h,029h,055h,0ffh,0ffh,0ffh,0fah,094h,010h,000h,000h,000h,000h,000h,000h,000h	; 3417  .)U.............
	defb 000h,000h,000h,002h,0a8h,053h,0abh,0ffh,0ffh,0ffh,0fdh,04ah,010h,000h,000h,000h	; 3427  .....S.....J....
	defb 001h,000h,080h,000h,000h,001h,040h,0c0h,082h,0bfh,0f6h,0ffh,0ffh,0ffh,0feh,094h	; 3437  ......@.........
	defb 00ch,000h,001h,080h,011h,081h,000h,000h,000h,000h,0e0h,000h,005h,07fh,0ebh,07fh	; 3447  ................
	defb 0ffh,0ffh,0ffh,0aah,008h,000h,000h,000h,02bh,000h,000h,000h,000h,005h,050h,010h	; 3457  ........+.....P.
	defb 017h,0ffh,0feh,07fh,0ffh,0ffh,0ffh,0d5h,010h,000h,002h,000h,016h,082h,000h,000h	; 3467  ................
	defb 000h,02ah,0e0h,012h,05fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fah,0b0h,000h,021h,000h	; 3477  .*.._.........!.
	defb 02fh,040h,084h,000h,001h,055h,0c0h,000h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3487  /@...U..?.......
	defb 044h,000h,012h,000h,09fh,0a2h,00bh,000h,042h,0ffh,0e0h,008h,07fh,0ffh,0ffh,0ffh	; 3497  D.......B.......
	defb 0ffh,0ffh,0ffh,0ffh,0eah,020h,051h,00ah,07fh,0d5h,01eh,081h,005h,0ffh,0d5h,015h	; 34a7  ..... Q.........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,0a4h,015h,0ffh,0fah,0bfh,0a8h	; 34b7  ................
	defb 093h,0ffh,0aah,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f5h,070h,0bfh	; 34c7  ..............p.
	defb 0ffh,0ffh,0ffh,0f7h,04fh,0ffh,08fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 34d7  ....O...........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 34e7  ................

; ----------------------------------------------------------------------
; DATOS mano_con_la_pluma: Con su mascara
;   0x34f7..0x3d37  (2112 bytes)
DATA_mano_con_la_pluma:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h	; 34f7  ................
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3507  ................
	defb 0ffh,000h,000h,000h,000h,00fh,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 3517  ................
	defb 0f4h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,074h,0f0h,000h,000h,000h	; 3527  ...........t....
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,0a0h,00fh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; 3537  ................
	defb 007h,0a0h,00eh,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0f8h,000h,000h,0ffh,0ffh	; 3547  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,078h,000h,001h,0c0h,000h,000h,000h,000h,0ffh,0ffh	; 3557  ......x.........
	defb 0ffh,090h,000h,000h,03fh,0ffh,0ffh,0ffh,0ffh,000h,000h,003h,090h,000h,000h,038h	; 3567  ....?..........8
	defb 000h,000h,000h,000h,0ffh,0ffh,0fch,030h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,07fh	; 3577  .......0........
	defb 080h,00ch,030h,000h,000h,007h,080h,000h,000h,000h,0fch,07fh,0f0h,060h,008h,000h	; 3587  ..0..........`..
	defb 001h,0ffh,0ffh,0ffh,0ffh,03ch,060h,010h,060h,008h,000h,001h,0e0h,000h,000h,000h	; 3597  .....<`.`.......
	defb 0fbh,01fh,0ffh,0c0h,010h,000h,000h,03fh,0ffh,0ffh,0ffh,01bh,013h,09fh,0c0h,010h	; 35a7  .......?........
	defb 000h,000h,030h,000h,000h,000h,0fch,01ch,0e0h,000h,008h,000h,000h,00fh,0ffh,0ffh	; 35b7  ..0.............
	defb 0ffh,00ch,01ch,0e0h,000h,008h,000h,000h,008h,000h,000h,000h,0feh,00fh,0a0h,000h	; 35c7  ................
	defb 010h,000h,000h,00fh,0ffh,0ffh,0ffh,006h,00fh,0a0h,000h,010h,000h,000h,00ch,000h	; 35d7  ................
	defb 000h,000h,0ffh,0ffh,0f0h,000h,010h,000h,004h,007h,0ffh,0ffh,0ffh,001h,0ffh,0f0h	; 35e7  ................
	defb 000h,010h,000h,004h,004h,000h,000h,000h,0ffh,0ffh,0feh,000h,028h,000h,00ch,007h	; 35f7  ............(...
	defb 0ffh,0ffh,0ffh,000h,01fh,0feh,000h,028h,000h,00ch,004h,000h,000h,000h,0ffh,0ffh	; 3607  .......(........
	defb 0ffh,0e0h,078h,000h,00ch,003h,0ffh,0ffh,0ffh,000h,00fh,0ffh,0e0h,078h,000h,00ch	; 3617  ..x..........x..
	defb 002h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0feh,000h,018h,003h,0ffh,0ffh,0ffh,000h	; 3627  ................
	defb 00fh,0ffh,0ffh,0ceh,000h,018h,002h,000h,000h,000h,0ffh,0feh,07fh,0fbh,083h,0e4h	; 3637  ................
	defb 054h,003h,0ffh,0ffh,0ffh,000h,006h,07fh,0fbh,083h,0e4h,054h,002h,000h,000h,000h	; 3647  T..........T....
	defb 0ffh,0fch,04fh,0feh,060h,01eh,0b8h,001h,0ffh,0ffh,0ffh,000h,004h,04fh,0feh,060h	; 3657  ..O.`........O.`
	defb 01eh,0b8h,001h,000h,000h,000h,0ffh,0fch,057h,0ffh,098h,007h,0f0h,001h,0ffh,0ffh	; 3667  ........W.......
	defb 0ffh,000h,004h,057h,0ffh,098h,007h,0f0h,001h,000h,000h,000h,0ffh,0f8h,027h,0ffh	; 3677  ...W..........'.
	defb 0ceh,000h,0f0h,001h,0ffh,0ffh,0ffh,000h,008h,027h,0ffh,0ceh,000h,0f0h,001h,000h	; 3687  .........'......
	defb 000h,000h,0ffh,0f8h,023h,0ffh,0f9h,080h,060h,000h,0ffh,0ffh,0ffh,000h,008h,023h	; 3697  ....#...`......#
	defb 0ffh,0f9h,080h,060h,000h,080h,000h,000h,0ffh,0f8h,027h,0ffh,0f2h,060h,030h,000h	; 36a7  ...`......'..`0.
	defb 0ffh,0ffh,0ffh,000h,008h,027h,0ffh,0f2h,060h,030h,000h,080h,000h,000h,0ffh,0f8h	; 36b7  .....'..`0......
	defb 022h,07fh,0fbh,018h,020h,000h,0ffh,0ffh,0ffh,000h,008h,022h,07fh,0fbh,018h,020h	; 36c7  "... ......"... 
	defb 000h,080h,000h,000h,0ffh,0fch,0c2h,01fh,0e7h,0c6h,020h,000h,07fh,0ffh,0ffh,000h	; 36d7  .......... .....
	defb 00ch,0c2h,01fh,0e7h,0c6h,020h,000h,040h,000h,000h,0ffh,0fbh,081h,007h,0e7h,0f1h	; 36e7  ..... .@........
	defb 0b0h,000h,07fh,0ffh,0ffh,000h,00bh,081h,007h,0e7h,0f1h,0b0h,000h,040h,000h,000h	; 36f7  .............@..
	defb 0ffh,0feh,003h,005h,0cfh,0fch,070h,000h,07fh,0ffh,0ffh,000h,00eh,003h,005h,0cfh	; 3707  ......p.........
	defb 0fch,070h,000h,040h,000h,000h,0ffh,0f8h,001h,002h,06fh,0ffh,018h,000h,03fh,0ffh	; 3717  .p.@......o...?.
	defb 0ffh,000h,008h,001h,002h,06fh,0ffh,018h,000h,020h,000h,000h,0ffh,0f1h,001h,007h	; 3727  .....o... ......
	defb 09fh,0efh,0c6h,000h,03fh,0ffh,0ffh,000h,011h,001h,007h,09fh,0efh,0c6h,000h,020h	; 3737  ....?.......... 
	defb 000h,000h,0ffh,0f4h,001h,006h,06fh,0d7h,0f1h,080h,03fh,0ffh,0ffh,000h,074h,001h	; 3747  ......o...?...t.
	defb 006h,00fh,0d7h,0f1h,080h,020h,000h,000h,0ffh,0d0h,001h,01ch,015h,0c4h,0fch,060h	; 3757  ..... .........`
	defb 01fh,0ffh,0ffh,001h,0d0h,001h,01ch,005h,0c4h,0fch,060h,010h,000h,000h,0ffh,090h	; 3767  ..........`.....
	defb 001h,07bh,0e2h,075h,09fh,018h,01fh,0ffh,0ffh,001h,090h,001h,07bh,0e2h,075h,09fh	; 3777  .{.u........{.u.
	defb 018h,010h,000h,000h,0feh,020h,001h,0ech,0bfh,09eh,0bfh,0c6h,00fh,0ffh,0ffh,002h	; 3787  ..... ..........
	defb 020h,001h,0ech,0bfh,09eh,0bfh,0c6h,008h,000h,000h,0feh,020h,003h,0b0h,040h,077h	; 3797   .......... ..@w
	defb 09fh,0f1h,08fh,0ffh,0ffh,002h,020h,003h,0b0h,040h,077h,09fh,0f1h,088h,000h,000h	; 37a7  ...... ..@w.....
	defb 0feh,020h,002h,0c0h,000h,00dh,0ffh,0fch,0c7h,0ffh,0ffh,002h,020h,002h,0c0h,000h	; 37b7  . .......... ...
	defb 00dh,0ffh,0fch,0c4h,000h,000h,0feh,02dh,007h,000h,000h,000h,0ffh,0feh,027h,0ffh	; 37c7  .......-......'.
	defb 0ffh,002h,02dh,007h,000h,000h,000h,0ffh,0feh,024h,000h,000h,0ffh,070h,00eh,002h	; 37d7  ..-......$...p..
	defb 000h,000h,09fh,0ffh,09bh,0ffh,0ffh,001h,070h,00eh,002h,000h,000h,09fh,0ffh,09ah	; 37e7  ........p.......
	defb 000h,000h,0ffh,060h,00ah,000h,000h,000h,047h,0ffh,0e7h,0ffh,0ffh,001h,060h,00ah	; 37f7  ...`....G.....`.
	defb 000h,000h,000h,047h,0ffh,0e6h,000h,000h,0ffh,0f2h,005h,004h,000h,000h,049h,0ffh	; 3807  ...G..........I.
	defb 0fbh,0ffh,0ffh,000h,0f2h,005h,004h,000h,000h,049h,0ffh,0fbh,000h,000h,0ffh,0e4h	; 3817  .........I......
	defb 009h,002h,000h,000h,010h,07fh,0fdh,0ffh,0ffh,000h,0e4h,009h,002h,000h,000h,010h	; 3827  ................
	defb 07fh,0fdh,080h,000h,0ffh,0e0h,001h,004h,080h,000h,000h,09fh,0ffh,07fh,0ffh,000h	; 3837  ................
	defb 060h,001h,004h,080h,000h,000h,09fh,0ffh,040h,000h,0ffh,0e0h,000h,086h,000h,000h	; 3847  `.......@.......
	defb 020h,087h,0ffh,0bfh,0ffh,000h,020h,000h,086h,000h,000h,020h,087h,0ffh,0b0h,000h	; 3857   ..... .... ....
	defb 0ffh,0f0h,000h,087h,040h,000h,021h,020h,0ffh,0efh,0ffh,000h,030h,000h,087h,040h	; 3867  ....@.! ....0..@
	defb 000h,021h,020h,0ffh,0e8h,000h,0ffh,0f0h,000h,04fh,0f0h,000h,041h,008h,01fh,0f7h	; 3877  .! ......O..A...
	defb 0ffh,000h,030h,000h,04fh,0f0h,000h,041h,008h,01fh,0f6h,000h,0ffh,0f0h,000h,03ch	; 3887  ..0.O..A.......<
	defb 0bfh,000h,040h,05ch,007h,0fdh,0ffh,000h,070h,000h,03ch,0bfh,000h,040h,05ch,007h	; 3897  ..@\....p.<..@\.
	defb 0fdh,000h,0ffh,0d0h,000h,032h,007h,0f8h,040h,0f0h,001h,0ffh,0ffh,001h,0d0h,000h	; 38a7  .....2..@.......
	defb 032h,007h,0f8h,040h,0f0h,001h,0ffh,0c0h,0ffh,018h,000h,024h,000h,0ffh,043h,080h	; 38b7  2..@.......$..C.
	defb 000h,03fh,0ffh,003h,018h,000h,024h,000h,0ffh,043h,080h,000h,03fh,0e0h,0feh,018h	; 38c7  .?....$..C..?...
	defb 000h,020h,001h,003h,08eh,040h,000h,03fh,0ffh,002h,018h,000h,020h,001h,003h,08eh	; 38d7  . ...@.?.... ...
	defb 040h,000h,027h,0f8h,0feh,018h,000h,010h,080h,000h,098h,000h,000h,03fh,0ffh,002h	; 38e7  @.'..........?..
	defb 018h,000h,010h,080h,000h,098h,000h,000h,020h,07eh,0feh,00ah,000h,010h,000h,000h	; 38f7  ........ ~......
	defb 070h,000h,000h,03fh,0ffh,002h,00ah,000h,010h,000h,000h,070h,000h,000h,020h,007h	; 3907  p..?.......p.. .
	defb 0ffh,01ch,000h,031h,000h,001h,0c0h,000h,000h,03fh,0ffh,001h,01ch,000h,031h,000h	; 3917  ...1.....?....1.
	defb 001h,0c0h,000h,000h,020h,000h,0ffh,0aeh,000h,01bh,000h,003h,040h,000h,000h,03fh	; 3927  .... .......@..?
	defb 0ffh,001h,0aeh,000h,01bh,000h,003h,040h,000h,000h,020h,000h,0ffh,0fch,000h,00dh	; 3937  .......@.. .....
	defb 080h,00eh,080h,000h,000h,07fh,0ffh,000h,0fch,000h,00dh,080h,00eh,080h,000h,000h	; 3947  ................
	defb 040h,000h,0ffh,0fch,000h,007h,0e1h,038h,000h,000h,000h,07fh,0ffh,000h,03ch,000h	; 3957  @......8......<.
	defb 007h,0e1h,038h,000h,000h,000h,040h,000h,0ffh,0fch,000h,001h,0ffh,0e0h,000h,000h	; 3967  ..8...@.........
	defb 000h,07fh,0ffh,000h,004h,000h,001h,0ffh,0e0h,000h,000h,000h,040h,000h,0ffh,0feh	; 3977  ............@...
	defb 000h,000h,0f5h,078h,000h,000h,000h,07fh,0ffh,000h,006h,000h,000h,0f5h,078h,000h	; 3987  ...x..........x.
	defb 000h,000h,040h,000h,0ffh,0feh,000h,000h,038h,006h,000h,000h,000h,0ffh,0ffh,000h	; 3997  ..@.....8.......
	defb 006h,000h,000h,038h,006h,000h,000h,000h,080h,000h,0ffh,0feh,000h,000h,008h,000h	; 39a7  ...8............
	defb 000h,000h,000h,0ffh,0ffh,000h,006h,000h,000h,008h,000h,000h,000h,000h,080h,000h	; 39b7  ................
	defb 0ffh,0feh,000h,000h,002h,000h,000h,000h,000h,0ffh,0ffh,000h,00eh,000h,000h,002h	; 39c7  ................
	defb 000h,000h,000h,000h,080h,000h,0ffh,0f3h,000h,000h,000h,000h,000h,000h,000h,0ffh	; 39d7  ................
	defb 0ffh,000h,013h,000h,000h,000h,000h,000h,000h,000h,080h,000h,0ffh,0e3h,000h,000h	; 39e7  ................
	defb 000h,040h,000h,000h,001h,0ffh,0ffh,000h,023h,000h,000h,000h,040h,000h,000h,001h	; 39f7  .@......#...@...
	defb 000h,000h,0ffh,0e3h,000h,000h,000h,008h,000h,000h,001h,0ffh,0ffh,000h,023h,000h	; 3a07  ..............#.
	defb 000h,000h,008h,000h,000h,001h,000h,000h,0ffh,0e3h,000h,000h,000h,004h,000h,000h	; 3a17  ................
	defb 001h,0ffh,0ffh,000h,023h,000h,000h,000h,004h,000h,000h,001h,000h,000h,0ffh,0f7h	; 3a27  ....#...........
	defb 000h,000h,000h,000h,000h,000h,003h,0ffh,0ffh,000h,017h,000h,000h,000h,000h,000h	; 3a37  ................
	defb 000h,002h,000h,000h,0ffh,0fbh,000h,000h,000h,000h,000h,000h,003h,0ffh,0ffh,000h	; 3a47  ................
	defb 01bh,000h,000h,000h,000h,000h,000h,002h,000h,000h,0ffh,0ffh,000h,000h,000h,000h	; 3a57  ................
	defb 000h,000h,003h,0ffh,0ffh,000h,00fh,000h,000h,000h,000h,000h,000h,002h,000h,000h	; 3a67  ................
	defb 0ffh,0ffh,080h,000h,000h,000h,000h,000h,003h,0ffh,0ffh,000h,007h,080h,000h,000h	; 3a77  ................
	defb 000h,000h,000h,002h,000h,000h,0ffh,0ffh,080h,000h,000h,000h,000h,000h,007h,0ffh	; 3a87  ................
	defb 0ffh,000h,001h,080h,000h,000h,000h,000h,000h,004h,000h,000h,0ffh,0ffh,080h,000h	; 3a97  ................
	defb 000h,000h,000h,000h,007h,0ffh,0ffh,000h,001h,080h,000h,000h,000h,000h,000h,004h	; 3aa7  ................
	defb 000h,000h,0ffh,0ffh,080h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,000h,001h,080h	; 3ab7  ................
	defb 000h,000h,000h,000h,000h,004h,000h,000h,0ffh,0ffh,080h,000h,000h,000h,000h,000h	; 3ac7  ................
	defb 007h,0ffh,0ffh,000h,000h,080h,000h,000h,000h,000h,000h,004h,000h,000h,0ffh,0ffh	; 3ad7  ................
	defb 0c0h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,000h,000h,0c0h,000h,000h,000h,000h	; 3ae7  ................
	defb 000h,004h,000h,000h,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,000h	; 3af7  ................
	defb 000h,060h,000h,000h,000h,000h,000h,004h,000h,000h,0ffh,0ffh,0e0h,000h,000h,000h	; 3b07  .`..............
	defb 000h,000h,00fh,0ffh,0ffh,000h,000h,060h,000h,000h,000h,000h,000h,008h,000h,000h	; 3b17  .......`........
	defb 0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,00fh,0ffh,0ffh,000h,000h,070h,000h,000h	; 3b27  .............p..
	defb 000h,000h,000h,008h,000h,000h,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,00fh,0ffh	; 3b37  ................
	defb 0ffh,000h,000h,070h,000h,000h,000h,000h,000h,008h,000h,000h,0ffh,0ffh,0f8h,000h	; 3b47  ...p............
	defb 000h,000h,000h,000h,00fh,0ffh,0ffh,000h,000h,038h,000h,000h,000h,000h,000h,008h	; 3b57  .........8......
	defb 000h,000h,0ffh,0ffh,0e8h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,000h,000h,028h	; 3b67  ...............(
	defb 000h,000h,000h,000h,000h,010h,000h,000h,0ffh,0ffh,0f4h,000h,000h,000h,000h,000h	; 3b77  ................
	defb 01fh,0ffh,0ffh,000h,000h,034h,000h,000h,000h,000h,000h,010h,000h,000h,0ffh,0ffh	; 3b87  .....4..........
	defb 0f0h,000h,000h,000h,000h,000h,03fh,0ffh,0ffh,000h,000h,010h,000h,000h,000h,000h	; 3b97  ......?.........
	defb 000h,020h,000h,000h,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,03fh,0ffh,0ffh,000h	; 3ba7  . ..........?...
	defb 000h,018h,000h,000h,000h,000h,000h,020h,000h,000h,0ffh,0ffh,0f8h,000h,000h,000h	; 3bb7  ....... ........
	defb 000h,000h,07fh,0ffh,0ffh,000h,000h,018h,000h,000h,000h,000h,000h,040h,000h,000h	; 3bc7  .............@..
	defb 0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,000h,000h,008h,000h,000h	; 3bd7  ................
	defb 000h,000h,000h,040h,000h,000h,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,0ffh,0ffh	; 3be7  ...@............
	defb 0ffh,000h,000h,00ch,000h,000h,000h,000h,000h,080h,000h,000h,0ffh,0ffh,0fch,000h	; 3bf7  ................
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,00ch,000h,000h,000h,000h,000h,080h	; 3c07  ................
	defb 000h,000h,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,00ch	; 3c17  ................
	defb 000h,000h,000h,000h,000h,080h,000h,000h,0ffh,0ffh,0feh,000h,000h,000h,000h,001h	; 3c27  ................
	defb 0ffh,0ffh,0ffh,000h,000h,006h,000h,000h,000h,000h,001h,000h,000h,000h,0ffh,0ffh	; 3c37  ................
	defb 0feh,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,000h,000h,006h,000h,000h,000h,000h	; 3c47  ................
	defb 001h,000h,000h,000h,0ffh,0ffh,0feh,000h,000h,000h,000h,003h,0ffh,0ffh,0ffh,000h	; 3c57  ................
	defb 000h,006h,000h,000h,000h,000h,002h,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h	; 3c67  ................
	defb 000h,003h,0ffh,0ffh,0ffh,000h,000h,007h,000h,000h,000h,000h,002h,000h,000h,000h	; 3c77  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,000h,000h,00fh,000h,000h	; 3c87  ................
	defb 000h,000h,004h,000h,000h,000h,0ffh,0ffh,0fbh,000h,000h,000h,000h,007h,0ffh,0ffh	; 3c97  ................
	defb 0ffh,000h,000h,00bh,000h,000h,000h,000h,004h,000h,000h,000h,0ffh,0ffh,0f5h,080h	; 3ca7  ................
	defb 000h,000h,000h,00fh,0ffh,0ffh,0ffh,000h,000h,015h,080h,000h,000h,000h,008h,000h	; 3cb7  ................
	defb 000h,000h,0ffh,0ffh,0ffh,080h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,000h,000h,01fh	; 3cc7  ................
	defb 080h,000h,000h,000h,010h,000h,000h,000h,0ffh,0ffh,0f7h,0c0h,000h,000h,000h,01fh	; 3cd7  ................
	defb 0ffh,0ffh,0ffh,000h,000h,017h,0c0h,000h,000h,000h,010h,000h,000h,000h,0ffh,0ffh	; 3ce7  ................
	defb 0f3h,0e0h,000h,000h,000h,03fh,0ffh,0ffh,0ffh,000h,000h,033h,0e0h,000h,000h,000h	; 3cf7  .....?.....3....
	defb 020h,000h,000h,000h,0ffh,0ffh,0f0h,0f0h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,000h	; 3d07   ...............
	defb 000h,030h,0f0h,000h,000h,000h,070h,000h,000h,000h,0ffh,0ffh,0e0h,01ch,000h,000h	; 3d17  .0....p.........
	defb 000h,07fh,0ffh,0ffh,0ffh,000h,000h,020h,01ch,000h,000h,000h,078h,000h,000h,000h	; 3d27  ....... ....x...

; ----------------------------------------------------------------------
; DATOS reloj_de_arena: -
;   0x3d37..0x3eb7  (384 bytes)
DATA_reloj_de_arena:
	defb 027h,0bfh,0ffh,0feh,0efh,0deh,040h,002h,0beh,0ffh,0d7h,0ffh,040h,008h,057h,0f7h	; 3d37  '.....@.....@.W.
	defb 0ffh,0ffh,034h,025h,02bh,029h,02eh,0feh,000h,000h,000h,000h,000h,000h,015h,088h	; 3d47  ..4%+)..........
	defb 042h,099h,038h,0ach,000h,010h,000h,000h,01ch,000h,007h,010h,000h,000h,01ch,038h	; 3d57  B.8............8
	defb 00bh,010h,000h,000h,08ch,058h,006h,010h,000h,000h,0cch,030h,002h,010h,000h,000h	; 3d67  .....X.....0....
	defb 04ch,010h,000h,010h,000h,000h,04ch,000h,00bh,00fh,0ffh,0ffh,0f8h,058h,000h,00fh	; 3d77  L.....L......X..
	defb 0ffh,0ffh,0f8h,000h,006h,00fh,0ffh,0ffh,0f8h,030h,002h,00fh,0ffh,0ffh,0f8h,010h	; 3d87  .........0......
	defb 009h,007h,0ffh,0ffh,0f0h,048h,00bh,007h,0ffh,0ffh,0f0h,058h,015h,087h,0ffh,0ffh	; 3d97  .....H.....X....
	defb 0f0h,0ach,013h,083h,0ffh,0ffh,0e0h,09ch,015h,083h,0ffh,0ffh,0e0h,0ach,00bh,001h	; 3da7  ................
	defb 0ffh,0ffh,0c0h,058h,009h,001h,0ffh,0ffh,0c0h,048h,00bh,000h,0ffh,0ffh,080h,058h	; 3db7  ...X.....H.....X
	defb 006h,000h,0ffh,0ffh,080h,030h,002h,000h,07fh,0ffh,000h,010h,006h,000h,03fh,0feh	; 3dc7  .....0........?.
	defb 000h,030h,002h,000h,01fh,0fch,000h,010h,006h,000h,00fh,0f8h,000h,030h,000h,000h	; 3dd7  .0...........0..
	defb 007h,0f0h,000h,000h,015h,080h,007h,0f0h,000h,0ach,023h,0c0h,003h,0e0h,001h,01eh	; 3de7  ..........#.....
	defb 025h,0c0h,003h,060h,001h,02eh,012h,080h,006h,030h,000h,094h,000h,000h,004h,010h	; 3df7  %..`.....0......
	defb 000h,000h,002h,000h,008h,018h,000h,010h,006h,000h,010h,00ch,000h,030h,002h,000h	; 3e07  .............0..
	defb 020h,006h,000h,010h,006h,000h,040h,003h,000h,030h,002h,000h,080h,001h,080h,010h	; 3e17   .....@..0......
	defb 00bh,000h,080h,000h,080h,058h,007h,001h,000h,000h,0c0h,038h,00bh,001h,000h,000h	; 3e27  .....X.....8....
	defb 040h,058h,015h,082h,000h,000h,060h,0ach,013h,082h,000h,000h,020h,09ch,015h,084h	; 3e37  @X....`..... ...
	defb 000h,000h,030h,0ach,00bh,004h,000h,000h,030h,058h,009h,004h,000h,000h,010h,048h	; 3e47  ..0.....0X.....H
	defb 006h,008h,000h,000h,018h,030h,002h,008h,000h,000h,018h,010h,000h,008h,000h,000h	; 3e57  .....0..........
	defb 008h,000h,00bh,008h,000h,000h,008h,058h,000h,010h,000h,000h,00ch,000h,006h,010h	; 3e67  .......X........
	defb 000h,000h,00ch,030h,007h,010h,000h,000h,00ch,038h,00fh,010h,000h,000h,00ch,078h	; 3e77  ...0.....8.....x
	defb 00fh,010h,000h,000h,01ch,078h,000h,018h,000h,000h,03ch,000h,015h,08fh,0ffh,0ffh	; 3e87  .....x....<.....
	defb 0f8h,0ach,000h,000h,000h,000h,000h,000h,019h,07fh,0ffh,0fbh,077h,0eeh,020h,001h	; 3e97  ............w. .
	defb 07fh,07fh,0ebh,0ffh,020h,004h,02bh,0bbh,0ffh,0ffh,017h,05ah,095h,0d4h,097h,07eh	; 3ea7  .... .+....Z...~

; ----------------------------------------------------------------------
; DATOS colores_del_reloj: -
;   0x3eb7..0x3ee7  (48 bytes)
DATA_colores_del_reloj:
	defb 006h,006h,046h,046h,006h,006h,006h,047h,047h,047h,047h,006h,046h,047h,047h,047h	; 3eb7  ..FF...GGGG.FGGG
	defb 047h,046h,046h,047h,047h,047h,047h,046h,006h,047h,047h,047h,047h,006h,046h,047h	; 3ec7  GFFGGGGF.GGGG.FG
	defb 047h,047h,047h,046h,006h,047h,047h,047h,047h,006h,006h,047h,047h,047h,047h,047h	; 3ed7  GGGF.GGGG..GGGGG

; ----------------------------------------------------------------------
; DATOS piezas_de_la_calle: Cincuenta y ocho, de 32 por 32: 128 bytes de
;   puntos y 16 de colores
;   0x3ee7..0x5f87  (8352 bytes)
DATA_piezas_de_la_calle:
	defb 0ffh,0ffh,0feh,000h,004h,000h,002h,000h,080h,000h,082h,000h,049h,0a5h,05ah,000h	; 3ee7  ............I.Z.
	defb 0ffh,0ffh,0fch,000h,0feh,0ffh,0b0h,010h,0ffh,07fh,0f0h,030h,0f6h,077h,0b0h,008h	; 3ef7  ...........0.w..
	defb 0eeh,07fh,0b0h,010h,0deh,06fh,0b0h,000h,0feh,07fh,0b8h,000h,000h,000h,034h,000h	; 3f07  .....o........4.
	defb 0ffh,07fh,0b0h,000h,0feh,07fh,0b0h,000h,0ffh,07bh,0b0h,000h,0beh,077h,0b0h,000h	; 3f17  .........{...w..
	defb 07ah,06eh,0b0h,040h,0feh,07fh,0b0h,000h,000h,000h,0b0h,000h,0feh,07fh,0b3h,000h	; 3f27  zn.@............
	defb 0feh,06dh,0b6h,000h,0deh,07bh,0b0h,000h,0beh,077h,0f0h,000h,0ffh,07fh,05ch,000h	; 3f37  .m...{...w....\.
	defb 0f5h,0feh,02ah,000h,0eah,0d4h,076h,000h,096h,0a8h,097h,000h,0a9h,040h,02bh,000h	; 3f47  ..*...v......@+.
	defb 011h,04ah,0ddh,010h,082h,023h,0e2h,000h,072h,0cdh,0feh,000h,0b7h,0efh,07ch,000h	; 3f57  .J...#..r.....|.
	defb 038h,038h,038h,038h,068h,068h,038h,038h,078h,028h,038h,038h,060h,070h,030h,038h	; 3f67  8888hh88x(88`p08
	defb 0c1h,0ffh,0ffh,0c9h,0e3h,036h,009h,0e5h,0c5h,07fh,0feh,0c1h,0a3h,073h,09eh,0e3h	; 3f77  .....6.......s..
	defb 0c3h,067h,03eh,0a1h,0e5h,04fh,0feh,0c9h,0d1h,07fh,0feh,0c3h,0a3h,000h,000h,0a5h	; 3f87  .g>..O..........
	defb 0c7h,07eh,07eh,0c3h,0c3h,07eh,07ah,0e5h,0a5h,06eh,072h,0d1h,0c9h,05eh,066h,0a1h	; 3f97  .~~..~z..nr..^f.
	defb 0a1h,07eh,06eh,0c1h,0cbh,07eh,07eh,0c3h,0c5h,000h,000h,0e5h,0e1h,07eh,07eh,0c3h	; 3fa7  .~n..~~......~~.
	defb 0c1h,06eh,07eh,0a9h,0c3h,05eh,06eh,0c1h,0c1h,07ah,05ah,0e1h,0c1h,076h,076h,0c5h	; 3fb7  .n~..^n..zZ..vv.
	defb 0a5h,07eh,07eh,0e9h,0c9h,000h,000h,0d5h,0c5h,07fh,07eh,0c9h,0e9h,06eh,0ffh,0a1h	; 3fc7  .~~.......~..n..
	defb 0c1h,0d7h,0deh,0c1h,0a1h,0abh,0edh,0c5h,0c1h,064h,090h,0ech,0a1h,0b0h,0ech,049h	; 3fd7  .........d.....I
	defb 0cah,0d5h,0cah,0c3h,045h,0a1h,0b6h,0a1h,089h,0c7h,073h,044h,043h,0aeh,0bbh,0e4h	; 3fe7  ....E.....sDC...
	defb 030h,038h,038h,030h,030h,078h,038h,030h,030h,038h,038h,030h,030h,060h,050h,030h	; 3ff7  08800x8008800`P0
	defb 000h,07fh,0ffh,0ffh,010h,060h,004h,000h,000h,050h,080h,000h,000h,06bh,049h,0a5h	; 4007  .....`...P...kI.
	defb 000h,07fh,0ffh,0ffh,000h,01fh,0feh,0ffh,000h,015h,0ffh,07fh,000h,01dh,0f6h,077h	; 4017  ...............w
	defb 000h,015h,0eeh,07fh,001h,05dh,0deh,06fh,002h,015h,0feh,07fh,000h,014h,000h,000h	; 4027  .....].o........
	defb 000h,015h,0ffh,07fh,000h,015h,0feh,07fh,000h,015h,0ffh,07bh,000h,015h,0beh,077h	; 4037  ...........{...w
	defb 000h,015h,07ah,06eh,000h,01dh,0feh,07fh,000h,014h,000h,000h,000h,015h,0feh,07fh	; 4047  ..zn............
	defb 000h,08dh,0feh,06dh,040h,095h,0deh,07bh,000h,015h,0beh,077h,000h,01dh,0ffh,07fh	; 4057  ...m@..{...w....
	defb 000h,005h,0f5h,0feh,000h,017h,0eah,0d4h,000h,07fh,096h,0aah,000h,04bh,0a9h,040h	; 4067  .............K.@
	defb 000h,063h,011h,04ah,000h,055h,082h,023h,000h,07fh,072h,0cdh,000h,07fh,0b7h,0efh	; 4077  .c.J.U.#..r.....
	defb 038h,038h,038h,038h,038h,038h,068h,068h,038h,038h,078h,028h,038h,038h,050h,060h	; 4087  888888hh88x(88P`
	defb 0feh,000h,0c9h,096h,002h,000h,0e5h,069h,082h,010h,0c1h,0d5h,05ah,000h,0e3h,06bh	; 4097  .......i....Z..k
	defb 0fch,000h,0a1h,0ffh,0b0h,000h,0c9h,0bah,0f0h,000h,0c3h,055h,0b0h,000h,0a5h,0bah	; 40a7  ...........U....
	defb 0b0h,000h,0c3h,0ffh,0b0h,000h,0e5h,0ffh,0b8h,000h,0d1h,0f5h,034h,000h,0a1h,0aah	; 40b7  ............4...
	defb 0b0h,000h,0c1h,0d0h,0b0h,000h,0c3h,0ffh,0b4h,002h,0e5h,0fbh,0b0h,004h,0c3h,0a4h	; 40c7  ................
	defb 0b0h,000h,0e7h,080h,0b1h,080h,0e7h,040h,0b0h,080h,0d3h,0c0h,0b3h,000h,0c3h,081h	; 40d7  .......@........
	defb 0b6h,000h,0a1h,080h,0b0h,001h,0d1h,0c0h,0f0h,001h,024h,080h,05ch,001h,050h,0c0h	; 40e7  ..........$.\.P.
	defb 02bh,001h,0ffh,080h,076h,000h,0fbh,080h,097h,000h,0d1h,0c0h,02bh,000h,085h,0a0h	; 40f7  +...v.......+...
	defb 0ddh,080h,0cbh,0f8h,0e2h,080h,0c1h,0c8h,0feh,000h,081h,0a0h,07ch,000h,0c1h,0d0h	; 4107  ............|...
	defb 038h,038h,030h,050h,038h,038h,030h,038h,038h,038h,010h,038h,060h,038h,038h,038h	; 4117  880P880888.8`888
	defb 0dfh,07fh,000h,000h,002h,03fh,080h,000h,000h,01fh,0c0h,000h,082h,00fh,0f8h,000h	; 4127  .....?..........
	defb 06ch,0b7h,0fch,000h,090h,023h,0feh,001h,050h,021h,0ffh,042h,038h,071h,0ffh,0e5h	; 4137  l....#..P!.B8q..
	defb 0ffh,0ffh,0ffh,0f0h,0ffh,0ffh,0ffh,0f8h,02dh,047h,0ffh,0ffh,040h,007h,0ffh,0ffh	; 4147  ........-G..@...
	defb 002h,087h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,052h,00fh,0ffh,0ffh,000h,00fh,0ffh,0ffh	; 4157  ........R.......
	defb 07fh,0ffh,0ffh,0ffh,0c0h,02fh,0ffh,0ffh,0dfh,07fh,0ffh,0ffh,05dh,07fh,0ffh,0ffh	; 4167  ...../......]...
	defb 0d9h,05fh,0ffh,0ffh,053h,05fh,0ffh,0ffh,0dfh,07fh,0ffh,0ffh,040h,02fh,0ffh,0ffh	; 4177  ._..S_......@/..
	defb 0dfh,07fh,0ffh,0ffh,0dfh,07fh,0ffh,0ffh,05bh,05fh,0ffh,0ffh,057h,05fh,0ffh,0ffh	; 4187  ........[_..W_..
	defb 0dfh,07fh,0ffh,0ffh,040h,02fh,0ffh,0ffh,0dfh,07fh,0ffh,0ffh,05bh,07fh,0ffh,0ffh	; 4197  ....@/......[...
	defb 050h,050h,068h,068h,038h,038h,038h,030h,068h,028h,038h,038h,068h,038h,038h,038h	; 41a7  PPhh8880h(88h888
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,000h	; 41b7  ................
	defb 000h,000h,00fh,080h,000h,003h,0dfh,0c0h,000h,007h,0ffh,0c0h,000h,007h,0ffh,0e0h	; 41c7  ................
	defb 080h,00fh,0ffh,0e2h,040h,01fh,0ffh,0f5h,0a0h,0ffh,0ffh,0f8h,04ah,0ffh,0ffh,0fch	; 41d7  ....@.......J...
	defb 015h,0ffh,0ffh,0feh,083h,0ffh,0ffh,0feh,0cfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 41e7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 41f7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4207  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4217  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,03fh,0ffh,0ffh,0fdh,01fh,0ffh	; 4227  ..........?.....
	defb 068h,068h,068h,068h,030h,038h,038h,030h,038h,038h,038h,038h,038h,038h,038h,038h	; 4237  hhhh088088888888
	defb 000h,000h,000h,000h,000h,000h,080h,000h,000h,001h,0c0h,000h,000h,007h,0c0h,000h	; 4247  ................
	defb 000h,00fh,0e0h,080h,010h,0dfh,0f3h,040h,043h,0bfh,0fah,090h,087h,0ffh,0f8h,03ah	; 4257  .......@C......:
	defb 01fh,0ffh,0fdh,0f9h,03fh,0ffh,0fdh,0fch,03fh,0ffh,0feh,0ffh,07fh,0ffh,0ffh,0ffh	; 4267  ....?...?.......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4277  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4287  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4297  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 42a7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 42b7  ................
	defb 068h,068h,068h,068h,030h,028h,030h,030h,038h,038h,038h,038h,038h,038h,038h,038h	; 42c7  hhhh0(0088888888
	defb 0ffh,0ffh,0ffh,0ffh,040h,001h,000h,001h,0a6h,081h,0d1h,003h,0ffh,0ffh,0ffh,0ffh	; 42d7  ....@...........
	defb 022h,022h,022h,025h,0ffh,0ffh,0ffh,0ffh,011h,011h,011h,091h,0ffh,0ffh,0ffh,0ffh	; 42e7  """%............
	defb 00ah,012h,030h,08ah,00dh,038h,069h,0c6h,0f7h,0efh,0dfh,07dh,051h,042h,084h,012h	; 42f7  ..0..8i....}QB..
	defb 063h,0a7h,04dh,038h,0feh,07dh,0fbh,0efh,004h,090h,020h,082h,04eh,03ah,071h,0c7h	; 4307  c.M8.}.... .N:q.
	defb 070h,070h,074h,070h,09fh,09fh,01fh,09fh,006h,006h,006h,006h,082h,082h,082h,082h	; 4317  pptp............
	defb 047h,007h,00dh,005h,0f9h,0e9h,0f8h,0f8h,028h,024h,024h,060h,028h,020h,028h,028h	; 4327  G.......($$`( ((
	defb 071h,050h,074h,070h,09fh,0efh,09fh,09fh,042h,082h,007h,046h,003h,003h,002h,082h	; 4337  qPtp....B..F....
	defb 002h,002h,042h,042h,087h,047h,007h,007h,0ffh,0ffh,0ffh,0ffh,0fdh,07fh,07fh,0feh	; 4347  ..BB.G..........
	defb 010h,010h,010h,010h,010h,010h,010h,010h,050h,050h,050h,050h,050h,050h,050h,050h	; 4357  ........PPPPPPPP
	defb 0ffh,0ffh,0c5h,0ffh,040h,007h,081h,001h,0a6h,087h,0d1h,003h,0ffh,0ffh,0a1h,0ffh	; 4367  ....@...........
	defb 022h,023h,0c1h,024h,0ffh,0ffh,081h,0ffh,011h,012h,0c1h,091h,0ffh,0ffh,0a5h,0ffh	; 4377  "#.$............
	defb 00ah,011h,0ffh,08ah,00dh,039h,000h,0c6h,0f7h,0efh,0ffh,0fdh,051h,042h,0ffh,012h	; 4387  .....9......QB..
	defb 063h,0a7h,04dh,038h,0feh,07dh,0fbh,0efh,004h,090h,020h,082h,04fh,0ffh,0ffh,0f7h	; 4397  c.M8.}.... .O...
	defb 070h,070h,074h,070h,09fh,09fh,01fh,09fh,006h,006h,006h,006h,082h,082h,082h,082h	; 43a7  pptp............
	defb 047h,007h,00dh,005h,0f9h,0e9h,0f8h,0f9h,028h,024h,024h,060h,028h,020h,028h,028h	; 43b7  G.......($$`( ((
	defb 071h,050h,074h,071h,09fh,0efh,09fh,09fh,042h,082h,007h,046h,003h,003h,002h,083h	; 43c7  qPtq....B..F....
	defb 002h,002h,042h,042h,087h,047h,007h,007h,0ffh,0ffh,0ffh,0ffh,0fdh,07fh,07fh,0feh	; 43d7  ..BB.G..........
	defb 010h,010h,038h,010h,010h,010h,010h,010h,050h,050h,050h,050h,050h,050h,050h,050h	; 43e7  ..8.....PPPPPPPP
	defb 057h,05fh,0ffh,0ffh,05dh,07fh,0ffh,0ffh,05fh,07fh,0ffh,0ffh,040h,0afh,0ffh,0ffh	; 43f7  W_..]..._...@...
	defb 05fh,07fh,0ffh,0ffh,07bh,07fh,0ffh,0ffh,0d5h,05fh,0ffh,0ffh,059h,05fh,0ffh,0ffh	; 4407  _...{...._..Y_..
	defb 0cfh,07fh,0ffh,0ffh,040h,02fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a0h,00fh,0ffh,0ffh	; 4417  ....@/..........
	defb 0ffh,0ffh,0ffh,0ffh,0b0h,027h,0ffh,0ffh,0f8h,007h,0ffh,0ffh,0d4h,0d7h,0ffh,0ffh	; 4427  .....'..........
	defb 0ffh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,03fh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh	; 4437  ........?.......
	defb 03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,03fh,0ffh,0ffh,0ffh,03fh,0ffh,0ffh,0ffh	; 4447  ?.......?...?...
	defb 05fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,08fh,0ffh,0ffh,0ffh,00fh,0ffh,0ffh,0ffh	; 4457  _...............
	defb 00fh,0ffh,0ffh,0ffh,04fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4467  ....O...........
	defb 038h,028h,038h,038h,038h,038h,038h,038h,050h,070h,038h,038h,050h,070h,038h,038h	; 4477  8(888888Pp88Pp88
	defb 0ffh,0fah,08fh,0ffh,0ffh,0fbh,04fh,0ffh,0ffh,0ffh,08fh,0ffh,0ffh,0fdh,0dfh,0ffh	; 4487  ......O.........
	defb 0ffh,0ffh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f4h,00fh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4497  ..?.............
	defb 0ffh,0c2h,003h,0ffh,0ffh,020h,000h,0ffh,0fch,088h,004h,03fh,0f1h,000h,002h,04fh	; 44a7  ..... .....?...O
	defb 0ffh,0ffh,0ffh,0ffh,002h,028h,040h,008h,040h,010h,000h,080h,0ffh,0ffh,0ffh,0ffh	; 44b7  .....(@.@.......
	defb 0ffh,0ffh,0ffh,0ffh,0d5h,0aeh,0b5h,055h,0eah,011h,02bh,0a9h,0a0h,080h,006h,011h	; 44c7  .......U..+.....
	defb 040h,022h,000h,023h,080h,010h,000h,005h,0c8h,020h,010h,003h,080h,010h,020h,003h	; 44d7  @".#..... .... .
	defb 082h,000h,010h,083h,086h,000h,001h,001h,0c0h,000h,000h,041h,080h,008h,000h,003h	; 44e7  ...........A....
	defb 0c0h,005h,000h,001h,0b0h,002h,040h,04bh,0cah,044h,0b2h,0f5h,0fdh,0ffh,0ffh,0ffh	; 44f7  ......@K.D......
	defb 038h,038h,038h,078h,078h,078h,078h,078h,038h,038h,038h,038h,038h,038h,038h,038h	; 4507  888xxxxx88888888
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4517  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4527  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4537  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4547  ................
	defb 0ffh,0ffh,0ffh,0ffh,0cah,0adh,0cah,0aah,0a5h,000h,0a1h,011h,0c0h,010h,082h,010h	; 4557  ................
	defb 090h,028h,0c0h,004h,080h,080h,0a8h,080h,0ffh,0ffh,0ffh,0ffh,0d5h,0aah,0e8h,0abh	; 4567  .(..............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,06dh,0adh,0dbh,06eh,0d3h,0c7h,030h,0f8h	; 4577  ........m..n..0.
	defb 0fch,02dh,0c7h,084h,0d1h,02eh,0aeh,0ach,0aah,097h,02dh,054h,0d5h,056h,0aeh,0aah	; 4587  .-........-T.V..
	defb 038h,038h,038h,038h,038h,038h,038h,038h,078h,078h,078h,078h,030h,038h,030h,038h	; 4597  88888888xxxx0808
	defb 0ffh,0ffh,0ffh,0ffh,024h,048h,0d1h,00ah,08bh,000h,062h,084h,065h,0a0h,081h,041h	; 45a7  ....$H....b.e..A
	defb 080h,002h,000h,008h,00ah,045h,02ch,054h,0ffh,0fbh,0fbh,0ffh,0ffh,0ffh,0ffh,0ffh	; 45b7  .....E,T........
	defb 000h,000h,000h,018h,000h,000h,000h,032h,010h,008h,000h,068h,000h,000h,000h,0d4h	; 45c7  .......2...h....
	defb 000h,000h,001h,0e9h,000h,000h,003h,002h,000h,000h,007h,004h,020h,004h,00dh,02ch	; 45d7  ............ ..,
	defb 000h,000h,018h,010h,000h,000h,035h,060h,000h,000h,068h,0c0h,000h,000h,0c0h,080h	; 45e7  ......5`..h.....
	defb 080h,001h,0a3h,000h,0c0h,003h,00eh,000h,060h,006h,094h,000h,030h,00ch,028h,000h	; 45f7  ........`...0.(.
	defb 05ah,05ah,010h,000h,09ch,039h,0a2h,000h,0ceh,073h,040h,004h,00bh,0d0h,080h,000h	; 4607  ZZ...9...s@.....
	defb 0a5h,0a5h,000h,001h,070h,00eh,000h,001h,021h,084h,000h,001h,018h,018h,000h,001h	; 4617  ....p...!.......
	defb 030h,030h,030h,030h,038h,038h,038h,030h,038h,038h,030h,038h,030h,030h,038h,03ah	; 4627  000088808808008:
	defb 0ffh,0ffh,0ffh,0ffh,024h,048h,0d1h,00ah,08bh,000h,062h,084h,065h,0a0h,081h,041h	; 4637  ....$H....b.e..A
	defb 080h,002h,000h,008h,00ah,045h,02ch,054h,0ffh,0fbh,0fbh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4647  .....E,T........
	defb 0b0h,000h,000h,00fh,020h,000h,000h,004h,040h,000h,000h,002h,080h,080h,000h,001h	; 4657  .... ...@.......
	defb 000h,0c0h,000h,0c0h,000h,000h,000h,000h,010h,000h,000h,000h,000h,000h,000h,000h	; 4667  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h	; 4677  ................
	defb 000h,0c0h,000h,0c0h,000h,000h,000h,000h,010h,000h,000h,000h,016h,018h,059h,010h	; 4687  ..............Y.
	defb 0ffh,0ffh,0ffh,0f6h,00dh,038h,069h,0c6h,0f7h,0efh,0dfh,07dh,051h,042h,084h,012h	; 4697  .....8i....}QB..
	defb 063h,0a7h,04dh,038h,0feh,07dh,0fbh,0efh,004h,090h,020h,082h,04eh,03ah,071h,0c7h	; 46a7  c.M8.}.... .N:q.
	defb 030h,030h,030h,030h,038h,038h,038h,038h,038h,038h,038h,038h,010h,010h,010h,010h	; 46b7  000088888888....
	defb 0ffh,0ffh,0ffh,0ffh,024h,048h,0d1h,00ah,08bh,000h,062h,084h,065h,0a0h,081h,041h	; 46c7  ....$H....b.e..A
	defb 080h,002h,000h,008h,00ah,045h,02ch,054h,0ffh,0fbh,0fbh,0ffh,0ffh,0ffh,0ffh,0ffh	; 46d7  .....E,T........
	defb 0d8h,000h,000h,000h,04ch,000h,000h,000h,016h,000h,010h,008h,02bh,000h,000h,000h	; 46e7  ....L.......+...
	defb 097h,080h,000h,000h,040h,0c0h,000h,000h,020h,0e0h,000h,000h,034h,0b0h,020h,004h	; 46f7  ....@... ...4. .
	defb 008h,018h,000h,000h,006h,0ach,000h,000h,003h,016h,000h,000h,001h,003h,000h,000h	; 4707  ................
	defb 000h,0c5h,080h,001h,000h,070h,0c0h,003h,000h,029h,060h,006h,000h,014h,030h,00ch	; 4717  .....p...)`...0.
	defb 000h,008h,05ah,05ah,000h,045h,09ch,039h,020h,002h,0ceh,073h,080h,001h,00bh,0d0h	; 4727  ..ZZ.E.9 ..s....
	defb 080h,000h,0a5h,0a5h,080h,000h,070h,00eh,080h,000h,021h,084h,080h,000h,018h,018h	; 4737  ......p...!.....
	defb 030h,030h,030h,030h,030h,038h,038h,038h,038h,030h,038h,038h,03ah,038h,030h,030h	; 4747  000008888088:800
	defb 0ffh,0ffh,0ffh,0ffh,024h,048h,0d1h,00ah,08bh,000h,062h,084h,065h,0a0h,081h,041h	; 4757  ....$H....b.e..A
	defb 080h,002h,000h,008h,00ah,045h,02ch,054h,0ffh,0fbh,0fbh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4767  .....E,T........
	defb 000h,018h,010h,0dfh,000h,032h,020h,0e9h,000h,068h,0d0h,0f5h,000h,0d4h,080h,0a9h	; 4777  .....2 ..h......
	defb 001h,0e9h,000h,0d1h,003h,002h,000h,0e9h,007h,004h,000h,0ffh,00dh,02ch,0efh,0ffh	; 4787  .............,..
	defb 018h,010h,0d0h,009h,035h,060h,0e2h,020h,068h,0c0h,0d5h,050h,0c0h,080h,0aah,0a8h	; 4797  ....5`. h..P....
	defb 0a3h,000h,0d5h,054h,00eh,000h,0aah,0a8h,094h,000h,0d7h,054h,028h,000h,0ebh,0aah	; 47a7  ...T.......T(...
	defb 010h,001h,075h,050h,0a2h,001h,0eah,0a8h,040h,001h,0d5h,054h,080h,001h,0aah,0a8h	; 47b7  ..uP....@..T....
	defb 000h,001h,057h,054h,000h,001h,0ebh,0eah,000h,001h,0dfh,07ch,000h,001h,0ffh,0fbh	; 47c7  ..WT.......|....
	defb 030h,030h,030h,030h,038h,030h,038h,078h,030h,038h,078h,078h,038h,038h,078h,078h	; 47d7  0000808x08xx88xx
	defb 0ffh,0ffh,0feh,001h,004h,000h,002h,013h,080h,000h,082h,023h,049h,0a5h,05ah,003h	; 47e7  ...........#I.Z.
	defb 0ffh,0ffh,0fch,003h,0feh,0ffh,0b0h,003h,0ffh,07fh,0f0h,007h,0f6h,077h,0b0h,007h	; 47f7  .............w..
	defb 0eeh,07fh,0b0h,017h,0deh,06fh,0b0h,007h,0feh,07fh,0b8h,007h,000h,000h,034h,00fh	; 4807  .....o........4.
	defb 0ffh,07fh,0b0h,00fh,0feh,07fh,0b0h,00fh,0ffh,07bh,0b0h,00fh,0beh,077h,0b0h,000h	; 4817  .........{...w..
	defb 07ah,06eh,0b0h,040h,0feh,07fh,0b0h,000h,000h,000h,0b0h,000h,0feh,07fh,0b3h,000h	; 4827  zn.@............
	defb 0feh,06dh,0b6h,000h,0deh,07bh,0b0h,000h,0beh,077h,0f0h,000h,0ffh,07fh,05ch,000h	; 4837  .m...{...w....\.
	defb 0f5h,0feh,02ah,000h,0eah,0d4h,076h,000h,096h,0aah,097h,000h,0a9h,040h,02bh,000h	; 4847  ..*...v......@+.
	defb 011h,04ah,0ddh,010h,082h,023h,0e2h,000h,072h,0cdh,0feh,000h,0b7h,0efh,07ch,000h	; 4857  .J...#..r.....|.
	defb 038h,038h,038h,03ah,068h,068h,038h,03ah,078h,028h,038h,038h,050h,060h,020h,038h	; 4867  888:hh8:x(88P` 8
	defb 070h,070h,074h,070h,09fh,09fh,01fh,09fh,006h,006h,006h,006h,082h,082h,082h,082h	; 4877  pptp............
	defb 047h,007h,00dh,005h,0f9h,0e9h,0f8h,0f8h,028h,024h,024h,060h,028h,020h,028h,028h	; 4887  G.......($$`( ((
	defb 071h,050h,074h,070h,09fh,0efh,09fh,09fh,042h,082h,007h,046h,003h,003h,002h,082h	; 4897  qPtp....B..F....
	defb 002h,002h,042h,042h,087h,047h,007h,007h,0ffh,0ffh,0ffh,0ffh,0fdh,07fh,07fh,0feh	; 48a7  ..BB.G..........
	defb 0ebh,0fdh,0eeh,0f7h,0f7h,0ffh,0bfh,0fbh,0bdh,09dh,069h,0ffh,0f7h,0ffh,0bfh,0f7h	; 48b7  ..........i.....
	defb 0bbh,0ffh,0bfh,0ffh,0d7h,077h,03fh,0f7h,0bah,0efh,0bfh,0fbh,077h,0ffh,03eh,0f7h	; 48c7  .....w?.....w.>.
	defb 053h,09dh,0bdh,0fbh,0bbh,03bh,03bh,0f7h,0d3h,0ffh,03fh,0f3h,0b0h,000h,000h,003h	; 48d7  S....;;...?.....
	defb 0d3h,0ffh,03fh,0f7h,0bbh,0bfh,07dh,0f3h,0f3h,079h,0bbh,0f3h,0b3h,0f3h,03fh,0f3h	; 48e7  ..?...}..y....?.
	defb 050h,050h,050h,050h,050h,050h,050h,050h,030h,030h,030h,030h,030h,030h,030h,030h	; 48f7  PPPPPPPP00000000
	defb 080h,07fh,0ffh,0ffh,0c6h,060h,004h,000h,0cch,050h,080h,000h,0c0h,06bh,049h,0a5h	; 4907  .....`...P...kI.
	defb 0c0h,07fh,0ffh,0ffh,0c0h,01fh,0feh,0ffh,0e0h,015h,0ffh,07fh,0e0h,01dh,0f6h,077h	; 4917  ...............w
	defb 0e0h,015h,0eeh,07fh,0e0h,05dh,0deh,06fh,0e0h,015h,0feh,07fh,0f0h,014h,000h,000h	; 4927  .....].o........
	defb 0f0h,015h,0ffh,07fh,0f0h,015h,0feh,07fh,0f0h,015h,0ffh,07bh,000h,015h,0beh,077h	; 4937  ...........{...w
	defb 000h,015h,07ah,06eh,000h,01dh,0feh,07fh,000h,014h,000h,000h,000h,015h,0feh,07fh	; 4947  ..zn............
	defb 000h,08dh,0feh,06dh,040h,095h,0deh,07bh,080h,015h,0beh,077h,040h,01dh,0ffh,07fh	; 4957  ...m@..{...w@...
	defb 080h,005h,0f5h,0feh,020h,017h,0eah,0d4h,040h,07fh,096h,0aah,040h,04bh,0a9h,040h	; 4967  .... ...@...@K.@
	defb 080h,063h,011h,042h,000h,055h,082h,023h,000h,07fh,072h,0cdh,000h,07fh,0b7h,0efh	; 4977  .c.B.U.#..r.....
	defb 03ah,038h,038h,038h,03ah,038h,068h,068h,038h,038h,078h,028h,038h,038h,038h,030h	; 4987  :888:8hh88x(8880
	defb 0feh,000h,07fh,0ffh,002h,010h,000h,091h,082h,020h,000h,0c5h,05ah,000h,000h,0b1h	; 4997  ......... ..Z...
	defb 0fch,000h,000h,0d5h,0b0h,000h,000h,0e9h,0f0h,000h,000h,0d1h,0b0h,010h,000h,0ebh	; 49a7  ................
	defb 0b0h,000h,0d0h,009h,0b0h,001h,0e2h,020h,0b8h,001h,0d5h,054h,034h,001h,0aah,0a8h	; 49b7  ....... ...T4...
	defb 0b0h,001h,0d5h,054h,0b0h,001h,0aah,0a8h,0b0h,001h,0d7h,054h,0b0h,001h,0ebh,0a8h	; 49c7  ...T.......T....
	defb 0b0h,001h,075h,050h,0b0h,001h,0eah,0a8h,0b0h,001h,0d5h,054h,0b3h,001h,0aah,0a8h	; 49d7  ..uP.......T....
	defb 0b6h,001h,057h,054h,0b0h,001h,0ebh,0e8h,0f0h,001h,0dfh,07ch,05ch,001h,0ffh,0fbh	; 49e7  ..WT.......|\...
	defb 02ah,000h,07fh,0ffh,076h,010h,000h,091h,097h,020h,000h,0c5h,02bh,000h,000h,0b9h	; 49f7  *...v.... ..+...
	defb 0ddh,000h,000h,0d5h,0e2h,000h,000h,0e9h,0feh,000h,000h,0d1h,07ch,010h,000h,0e9h	; 4a07  ............|...
	defb 038h,038h,038h,078h,038h,038h,078h,078h,038h,038h,078h,078h,030h,038h,038h,078h	; 4a17  888x88xx88xx088x
	defb 0ffh,0ffh,0ffh,0ffh,0cah,0adh,0cah,0aah,0a5h,000h,0a1h,011h,0c0h,010h,082h,010h	; 4a27  ................
	defb 090h,028h,0c0h,004h,080h,080h,0a8h,080h,0ffh,0ffh,0ffh,0ffh,0d5h,0aah,0e8h,0abh	; 4a37  .(..............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,06dh,0adh,0dbh,06eh,0d3h,0c7h,030h,0f8h	; 4a47  ........m..n..0.
	defb 0fch,02dh,0c7h,084h,0d1h,02eh,0aeh,0ach,0aah,097h,02dh,054h,0d5h,056h,0aeh,0aah	; 4a57  .-........-T.V..
	defb 0eah,0f7h,02fh,052h,07fh,002h,083h,0f6h,000h,0fbh,058h,03ch,078h,0cbh,0a9h,0c0h	; 4a67  ../R......X<x...
	defb 0d6h,04bh,04bh,03ch,0a9h,03bh,096h,086h,0d4h,081h,0efh,052h,0eah,08ch,00eh,0aah	; 4a77  .KK<.;.....R....
	defb 054h,053h,0f7h,052h,03ah,05ah,016h,0bch,01dh,0ddh,053h,050h,0edh,01ah,0e9h,097h	; 4a87  TS.R:Z....SP....
	defb 02fh,06dh,014h,0e4h,090h,097h,064h,01ah,057h,0c8h,0d4h,0f5h,096h,0a8h,0f8h,0eah	; 4a97  /m....d.W.......
	defb 078h,078h,078h,078h,030h,038h,030h,038h,038h,038h,030h,038h,038h,030h,030h,038h	; 4aa7  xxxx080888088008
	defb 0d3h,0e3h,03fh,012h,0b3h,08fh,03ch,073h,0d2h,03fh,031h,0f3h,093h,0ffh,03fh,0f3h	; 4ab7  ..?...<s.?1...?.
	defb 0b8h,002h,002h,003h,090h,000h,000h,007h,0b8h,0feh,00fh,0e3h,0d1h,057h,006h,0f3h	; 4ac7  .............W..
	defb 0b2h,003h,020h,033h,0d2h,005h,020h,057h,0b0h,043h,008h,033h,0f2h,005h,020h,053h	; 4ad7  .. 3.. W.C.3.. S
	defb 0b2h,013h,000h,033h,0d2h,025h,020h,053h,0f2h,013h,028h,032h,0d2h,001h,020h,053h	; 4ae7  ...3.% S..(2.. S
	defb 0f3h,003h,010h,033h,0b2h,005h,030h,053h,0d2h,013h,020h,033h,0b2h,035h,022h,053h	; 4af7  ...3..0S.. 3.5"S
	defb 0d0h,003h,031h,033h,0f2h,005h,020h,057h,0b2h,043h,030h,033h,0d1h,0feh,01fh,0e7h	; 4b07  ..13.. W.C03....
	defb 0d0h,000h,000h,00bh,0f0h,000h,080h,017h,0feh,0ffh,0ffh,0ffh,081h,004h,005h,001h	; 4b17  ................
	defb 0ffh,0ffh,0ffh,07fh,0ffh,0fbh,05dh,06ah,0edh,056h,0b2h,0e2h,0c4h,042h,010h,046h	; 4b27  ......]j.V...B.F
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,070h,070h,070h,070h	; 4b37  000000000000pppp
	defb 0ffh,0ffh,0ffh,0d1h,0cah,0adh,06dh,0e9h,0a5h,000h,052h,0f5h,0c0h,010h,040h,0a9h	; 4b47  ......m...R...@.
	defb 090h,028h,048h,051h,080h,080h,052h,069h,0ffh,0ffh,0ffh,0ffh,0d5h,0aah,0f2h,0ffh	; 4b57  .(HQ..Ri........
	defb 0ffh,0ffh,0ffh,0f9h,0ffh,0ffh,0ffh,020h,06dh,0adh,0f5h,054h,0d3h,0c7h,0bah,0a8h	; 4b67  ....... m..T....
	defb 0fch,02dh,0d5h,054h,0d1h,02eh,0aah,0a8h,0aah,097h,0d7h,050h,0d5h,056h,0ebh,0aah	; 4b77  .-.T.......P.V..
	defb 0eah,0f7h,075h,050h,07fh,002h,0eah,0aah,000h,0fbh,0d5h,054h,078h,0cbh,0aah,0a8h	; 4b87  ..uP.......Tx...
	defb 0d6h,04bh,057h,050h,0a9h,03bh,0ebh,0e8h,0d4h,081h,0dfh,07ch,0eah,08ch,0ffh,0fbh	; 4b97  .KWP.;.....|....
	defb 054h,053h,07fh,0ffh,03ah,05ah,03ch,091h,01dh,0ddh,080h,0c1h,0edh,01ah,0ceh,0b1h	; 4ba7  TS..:Z<.........
	defb 02fh,06dh,0cbh,0d5h,090h,097h,01eh,0e9h,057h,0c8h,034h,0d1h,096h,0a8h,0eah,0ebh	; 4bb7  /m......W.4.....
	defb 078h,078h,078h,078h,030h,038h,078h,078h,038h,038h,078h,078h,038h,030h,038h,078h	; 4bc7  xxxx08xx88xx808x
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f3h,0ffh	; 4bd7  ................
	defb 0ffh,0ffh,09ch,05fh,0f2h,07fh,05ah,0a7h,09dh,0c5h,0b5h,07dh,06fh,00ah,0fbh,0cfh	; 4be7  ..._..Z....}o...
	defb 05bh,0a0h,08eh,053h,0aeh,0d5h,03dh,0aah,07bh,0abh,053h,07eh,0f7h,0fdh,0aeh,0b9h	; 4bf7  [..S..=.{.S~....
	defb 0b9h,0b6h,0bbh,05ah,06ch,01fh,0d4h,0f5h,0b5h,00eh,0e1h,06ah,050h,00dh,04ah,0bch	; 4c07  ...Zl......jP.J.
	defb 0ffh,0ffh,0ffh,0ffh,0cah,0adh,0cah,0bfh,0a5h,000h,0a1h,05fh,0c0h,010h,082h,0b7h	; 4c17  ..........._....
	defb 090h,028h,0c1h,05fh,080h,080h,0a8h,0bfh,0ffh,0ffh,0ffh,0ffh,0d5h,0aah,0e8h,0b7h	; 4c27  .(._............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,06dh,0adh,0dbh,06fh,0d3h,0c7h,030h,0ffh	; 4c37  ........m..o..0.
	defb 0fch,02dh,0c7h,0d7h,0d1h,02eh,0aeh,0bfh,0aah,097h,02dh,07fh,0d5h,056h,0aeh,0ffh	; 4c47  .-........-..V..
	defb 020h,020h,020h,020h,020h,020h,020h,020h,078h,078h,078h,078h,030h,038h,030h,038h	; 4c57          xxxx0808
	defb 0eah,0f7h,02fh,05bh,07fh,002h,083h,0f7h,000h,0fbh,058h,0bfh,078h,0cbh,0a9h,0efh	; 4c67  ../[......X.x...
	defb 0d6h,04bh,04bh,03fh,0a9h,03bh,096h,0bfh,0d4h,081h,0efh,05fh,0eah,08ch,00eh,0efh	; 4c77  .KK?.;....._....
	defb 054h,053h,0f7h,0ffh,03ah,05ah,016h,0dfh,01dh,0ddh,053h,07fh,0edh,01ah,0e9h,0ffh	; 4c87  TS..:Z....S.....
	defb 02fh,06dh,014h,0dfh,090h,097h,065h,0ffh,057h,0c8h,0d4h,0f7h,096h,0a8h,0f9h,0efh	; 4c97  /m....e.W.......
	defb 02dh,045h,0e1h,07fh,0a7h,0abh,016h,0efh,061h,0f6h,067h,07fh,0cch,007h,08dh,0b7h	; 4ca7  -E......a.g.....
	defb 04bh,010h,039h,07fh,0b0h,0b8h,0f5h,0afh,06ah,0b5h,0aah,077h,0d4h,0a5h,052h,0bfh	; 4cb7  K.9.....j..w..R.
	defb 0eah,0b5h,0aah,0ffh,0d7h,03dh,0d2h,0fbh,07ch,010h,07eh,02fh,003h,0c7h,030h,0fbh	; 4cc7  .....=..|.~/..0.
	defb 0fch,02dh,0c7h,0dfh,0d1h,02eh,0aeh,0bfh,0aah,097h,02dh,057h,0d5h,056h,0aeh,0bfh	; 4cd7  .-........-W.V..
	defb 038h,038h,030h,038h,038h,030h,030h,038h,038h,038h,030h,030h,030h,038h,038h,030h	; 4ce7  8808800888000880
	defb 0eah,0f7h,02fh,05bh,07fh,002h,083h,0f7h,000h,0fbh,05ah,0bfh,078h,0cbh,0a9h,0dfh	; 4cf7  ../[......Z.x...
	defb 0d6h,04bh,04bh,037h,0a9h,03bh,096h,0bfh,0d4h,081h,0efh,06bh,0eah,08ch,00eh,0ffh	; 4d07  .KK7.;.....k....
	defb 054h,053h,0f7h,057h,03ah,05ah,016h,0bfh,01dh,0ddh,053h,05fh,0edh,01eh,0e9h,097h	; 4d17  TS.W:Z....S_....
	defb 02fh,06dh,014h,0ffh,090h,097h,064h,05fh,057h,0c8h,0d4h,0fdh,096h,0a8h,0f8h,0efh	; 4d27  /m....d_W.......
	defb 0eah,0f7h,06fh,057h,07fh,003h,0c7h,0ffh,000h,038h,006h,03bh,078h,0e8h,030h,0cfh	; 4d37  ..oW.....8.;x.0.
	defb 0d4h,0d4h,0d9h,0bbh,0aeh,0a2h,0abh,00dh,0d6h,0d3h,0cbh,0dbh,0eah,0feh,0feh,0efh	; 4d47  ................
	defb 0c7h,0ffh,0ffh,0ffh,0a9h,0ffh,0fbh,0fbh,0d4h,0fdh,0f7h,0e7h,0e9h,0f9h,0fbh,0ffh	; 4d57  ................
	defb 0d5h,0fdh,0f3h,0fbh,0a8h,0f9h,0fbh,0efh,0d1h,0fdh,0f3h,0d7h,0ffh,059h,032h,0e7h	; 4d67  .............Y2.
	defb 038h,038h,030h,038h,038h,030h,030h,038h,030h,038h,038h,030h,030h,078h,068h,038h	; 4d77  8808800808800xh8
	defb 0ffh,0ffh,0ffh,0ffh,0aah,051h,055h,02ah,0f5h,025h,0a2h,050h,0c0h,009h,048h,000h	; 4d87  .....QU*.%.P..H.
	defb 0e0h,005h,080h,004h,0c0h,001h,080h,00ch,0a4h,001h,0a0h,000h,0e0h,011h,041h,040h	; 4d97  ..............A@
	defb 0c0h,021h,0a2h,085h,0d0h,011h,0c0h,00ah,0a8h,001h,0a0h,000h,0e0h,081h,0c0h,000h	; 4da7  .!..............
	defb 0c0h,001h,080h,000h,0d0h,001h,052h,010h,0a8h,051h,0c9h,02ah,0f5h,0bfh,0feh,0dfh	; 4db7  ......R..Q.*....
	defb 0ffh,0ffh,0ffh,0ffh,0d5h,0a6h,090h,049h,0cah,001h,023h,031h,0a0h,000h,006h,011h	; 4dc7  .......I..#1....
	defb 0c0h,022h,000h,023h,0e0h,010h,000h,005h,0a8h,020h,010h,003h,0c0h,010h,020h,003h	; 4dd7  .".#..... .... .
	defb 0e0h,000h,010h,083h,0c2h,000h,001h,001h,0e3h,000h,000h,041h,0e0h,008h,000h,003h	; 4de7  ...........A....
	defb 0a0h,005h,000h,001h,0e0h,002h,040h,04bh,0cah,044h,0b2h,0f5h,0fdh,0ffh,0ffh,0ffh	; 4df7  ......@K.D......
	defb 038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h	; 4e07  8888888888888888
	defb 0eah,0f7h,02fh,052h,07fh,002h,083h,0f2h,000h,0fbh,058h,03eh,078h,0cbh,0a9h,080h	; 4e17  ../R......X>x...
	defb 0d6h,04bh,04bh,04ch,0a9h,03bh,096h,0aah,0d4h,081h,0efh,056h,0eah,08ch,00eh,0dah	; 4e27  .KKL.;.....V....
	defb 054h,056h,057h,05ch,03ah,05ah,0b2h,080h,01dh,0dch,051h,0ffh,0c6h,00bh,0ffh,0ffh	; 4e37  TVW\:Z....Q.....
	defb 0c0h,07fh,0ffh,0ffh,047h,0ffh,0ffh,0ffh,09fh,0ffh,0ffh,0ffh,03fh,0ffh,0ffh,0ffh	; 4e47  ....G.......?...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f1h	; 4e57  ................
	defb 0ffh,0ffh,0f9h,001h,0ffh,0ffh,0c1h,083h,0ffh,0f9h,081h,005h,0ffh,0e1h,081h,081h	; 4e67  ................
	defb 0ffh,083h,005h,003h,0ffh,049h,001h,081h,0ffh,009h,081h,0c1h,0fdh,081h,001h,081h	; 4e77  .....I..........
	defb 0f1h,041h,081h,003h,0e1h,081h,081h,081h,0c1h,083h,0c1h,041h,0c1h,045h,083h,001h	; 4e87  .A.........A.E..
	defb 038h,038h,030h,038h,038h,030h,030h,038h,030h,030h,070h,070h,070h,070h,070h,070h	; 4e97  8808800800pppppp
	defb 0c1h,001h,023h,025h,080h,001h,001h,003h,041h,001h,001h,003h,080h,041h,001h,003h	; 4ea7  ..#%....A....A..
	defb 081h,000h,001h,003h,081h,001h,000h,003h,081h,000h,000h,003h,0c1h,083h,001h,003h	; 4eb7  ................
	defb 081h,041h,003h,007h,081h,081h,001h,023h,081h,000h,001h,005h,081h,001h,001h,083h	; 4ec7  .A.....#........
	defb 080h,000h,005h,0c3h,085h,001h,001h,003h,0c1h,001h,081h,003h,0a1h,001h,000h,003h	; 4ed7  ................
	defb 0a1h,001h,081h,007h,014h,001h,001h,00bh,0a1h,000h,081h,007h,0a1h,001h,000h,00bh	; 4ee7  ................
	defb 011h,001h,001h,007h,0a1h,001h,001h,003h,0a1h,001h,081h,003h,0c3h,001h,001h,003h	; 4ef7  ................
	defb 0ffh,0dfh,0ffh,0dfh,0d0h,000h,010h,001h,0ffh,0ffh,0ffh,0ffh,081h,001h,021h,003h	; 4f07  ..............!.
	defb 081h,001h,041h,003h,081h,001h,023h,003h,081h,021h,003h,007h,0c1h,009h,001h,00bh	; 4f17  ..A...#..!......
	defb 070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h	; 4f27  pppppppppppppppp
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4f37  ................
	defb 000h,000h,008h,001h,000h,000h,014h,001h,000h,000h,018h,003h,000h,000h,034h,007h	; 4f47  ..............4.
	defb 080h,080h,02ah,00fh,040h,040h,075h,04fh,0a0h,0a0h,00ah,09fh,04ah,04ah,094h,01fh	; 4f57  ..*.@@uO....JJ..
	defb 015h,015h,0cah,09fh,083h,083h,0e0h,03fh,0cfh,0cfh,0f0h,0ffh,0ffh,0ffh,0f1h,0ffh	; 4f67  .......?........
	defb 0ffh,0ffh,0fbh,0ffh,0ffh,0ffh,0f7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4f77  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4f87  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4f97  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4fa7  ................
	defb 068h,068h,068h,068h,030h,030h,030h,030h,038h,038h,038h,070h,038h,038h,038h,038h	; 4fb7  hhhh0000888p8888
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4fc7  ................
	defb 080h,000h,000h,000h,040h,000h,000h,000h,090h,000h,020h,009h,03ah,084h,030h,013h	; 4fd7  ....@..... .:.0.
	defb 0f9h,0c2h,068h,0c7h,0fch,0ech,055h,0fbh,0ffh,0feh,023h,0ffh,0ffh,0ffh,04fh,0ffh	; 4fe7  ..h...U...#...O.
	defb 0ffh,0ffh,00fh,0ffh,0ffh,0ffh,09fh,0ffh,0ffh,0ffh,0dfh,0ffh,0ffh,0ffh,0bfh,0ffh	; 4ff7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5007  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5017  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5027  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5037  ................
	defb 068h,068h,068h,068h,030h,030h,030h,030h,038h,038h,038h,038h,038h,038h,038h,038h	; 5047  hhhh000088888888
	defb 000h,000h,000h,003h,000h,0c2h,000h,00fh,001h,0e7h,080h,07fh,003h,0ffh,0c3h,0ffh	; 5057  ................
	defb 00fh,0ffh,0ffh,0ffh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5067  ....?...........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5077  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5087  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5097  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 50a7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 50b7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 50c7  ................
	defb 068h,068h,068h,068h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,078h	; 50d7  hhhh88888888888x
	defb 0eah,0f7h,02fh,057h,07fh,002h,083h,0fbh,000h,0fbh,058h,03fh,07ch,0cbh,0a9h,0cbh	; 50e7  ../W......X?|...
	defb 0f6h,04bh,04bh,03fh,0eah,03bh,096h,08fh,0d5h,001h,0efh,057h,0ebh,028h,00eh,0abh	; 50f7  .KK?.;.....W.(..
	defb 07ch,05bh,0e7h,05fh,000h,036h,096h,0bfh,0ffh,085h,053h,05bh,0ffh,0ffh,088h,0ffh	; 5107  |[._.6....S[....
	defb 0ffh,0ffh,0fch,02fh,0ffh,0ffh,0ffh,0d7h,0ffh,0ffh,0ffh,0fbh,0ffh,0ffh,0ffh,0ffh	; 5117  .../............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,08fh,0ffh,0ffh,0ffh	; 5127  ................
	defb 080h,09fh,0ffh,0ffh,0c1h,083h,0ffh,0ffh,0a0h,081h,09fh,0ffh,081h,081h,087h,0ffh	; 5137  ................
	defb 0c0h,0a0h,0c1h,0ffh,081h,080h,082h,0ffh,083h,081h,080h,0ffh,081h,080h,081h,0bfh	; 5147  ................
	defb 0c0h,081h,082h,08fh,081h,081h,081h,087h,082h,083h,0c1h,083h,080h,0c1h,0a2h,083h	; 5157  ................
	defb 038h,038h,030h,038h,038h,030h,030h,038h,070h,070h,030h,070h,070h,070h,070h,030h	; 5167  88088008pp0pppp0
	defb 0a4h,0c4h,080h,083h,0c0h,080h,080h,001h,040h,080h,080h,083h,0c0h,080h,082h,001h	; 5177  ........@.......
	defb 0c0h,080h,000h,081h,0c0h,000h,080h,081h,0c0h,000h,000h,081h,0c0h,080h,0c1h,083h	; 5187  ................
	defb 0e0h,0c0h,082h,081h,0c4h,080h,081h,081h,0a0h,080h,000h,081h,0c1h,080h,080h,081h	; 5197  ................
	defb 0c3h,0a0h,000h,001h,0c0h,080h,080h,0a1h,0c0h,081h,080h,083h,0c0h,000h,080h,085h	; 51a7  ................
	defb 0e0h,081h,080h,085h,050h,080h,080h,029h,0e0h,081h,000h,085h,0d0h,000h,080h,085h	; 51b7  ....P..)........
	defb 060h,080h,080h,089h,0c0h,080h,080h,085h,0c0h,081h,080h,085h,0c0h,080h,080h,0c3h	; 51c7  `...............
	defb 0fbh,0ffh,0fbh,0ffh,080h,008h,000h,00bh,0ffh,0ffh,0ffh,0ffh,0c0h,084h,080h,081h	; 51d7  ................
	defb 0c0h,082h,080h,081h,0c0h,0c4h,080h,081h,0e0h,0c0h,084h,081h,0d0h,080h,090h,083h	; 51e7  ................
	defb 070h,070h,070h,030h,070h,070h,070h,030h,070h,070h,070h,030h,070h,070h,070h,030h	; 51f7  ppp0ppp0ppp0ppp0
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0f2h,0ffh,0ffh,0ffh,0c5h	; 5207  ................
	defb 0ffh,0ffh,0ffh,0a0h,0f2h,07fh,0ffh,008h,09dh,0c5h,0beh,094h,06fh,00ah,0cdh,003h	; 5217  ............o...
	defb 05bh,0a0h,0fch,04dh,0aeh,0d4h,0f8h,09fh,07bh,069h,0f8h,036h,0f7h,04ch,0f0h,06eh	; 5227  [..M....{i.6.L.n
	defb 0b9h,036h,0f0h,07dh,06ch,017h,0f0h,07ah,0b4h,04ah,0e0h,0ddh,05bh,021h,0c0h,0beh	; 5237  .6.}l..z.J..[!..
	defb 054h,080h,085h,0d3h,0b6h,00dh,0d3h,0ech,058h,003h,083h,0b2h,0efh,08dh,047h,069h	; 5247  T.......X.....Gi
	defb 0bdh,086h,086h,0f5h,06ch,00fh,04fh,0f9h,0b5h,07eh,08dh,0f6h,010h,03dh,01bh,0bah	; 5257  ....l.O..~...=..
	defb 0a4h,0feh,01eh,01ch,0c5h,0f9h,028h,0e0h,02bh,0f4h,03ch,0beh,0a4h,0e0h,05ah,085h	; 5267  ......(.+.<...Z.
	defb 049h,0e8h,0b6h,04bh,007h,0b0h,0fbh,055h,05eh,059h,04ch,06bh,0f5h,02eh,086h,016h	; 5277  I..K...U^YLk....
	defb 060h,060h,060h,078h,060h,060h,07ch,038h,020h,060h,078h,030h,020h,078h,038h,030h	; 5287  ```x``|8 `x0 x80
	defb 0aah,007h,009h,09eh,040h,05ah,015h,0c1h,002h,074h,092h,0e2h,021h,0d8h,025h,065h	; 5297  ....@Z...t..!.%e
	defb 00fh,063h,0aah,0e4h,0f5h,0c5h,097h,0c5h,0bfh,088h,0cfh,093h,0f8h,015h,0c0h,02bh	; 52a7  .c.............+
	defb 0c7h,093h,067h,02ch,03bh,0ceh,0e9h,036h,055h,081h,0cbh,09ah,03fh,038h,009h,09dh	; 52b7  ..g,;..6U...?8..
	defb 000h,04fh,01ah,0c9h,03eh,055h,095h,06dh,02dh,04bh,0a2h,0e6h,057h,055h,0a5h,060h	; 52c7  .O..>U.m-K..WU.`
	defb 0eah,0f7h,02fh,052h,07fh,002h,083h,0f2h,000h,0fbh,058h,03eh,078h,0cbh,0a9h,0c0h	; 52d7  ../R......X>x...
	defb 0d6h,04bh,04bh,03ch,0a9h,03bh,096h,086h,0d4h,081h,0efh,052h,0eah,08ch,00eh,0aah	; 52e7  .KK<.;.....R....
	defb 054h,053h,0f7h,052h,03ah,05ah,016h,0bch,01dh,0ddh,053h,050h,0edh,01eh,0e9h,097h	; 52f7  TS.R:Z....SP....
	defb 02fh,06dh,014h,0e4h,090h,097h,064h,01ah,057h,0c8h,0d4h,0f5h,096h,0a8h,0f8h,0eah	; 5307  /m....d.W.......
	defb 078h,078h,030h,038h,038h,030h,038h,038h,038h,038h,030h,038h,038h,030h,030h,038h	; 5317  xx08808888088008
	defb 02dh,045h,0e0h,074h,0a7h,0abh,016h,06ah,061h,0f6h,067h,074h,0cch,007h,08dh,03ah	; 5327  -E.t...ja.gt...:
	defb 04bh,010h,039h,00dh,0b0h,0b8h,0f5h,006h,06ah,0b5h,0aah,071h,0d4h,0a5h,052h,0ach	; 5337  K.9.....j..q..R.
	defb 0eah,0b5h,0aah,0d2h,0d7h,03dh,0d2h,0fah,07ch,010h,07eh,006h,003h,0c7h,030h,0f8h	; 5347  .....=..|.~...0.
	defb 0fch,02dh,0c7h,084h,0d1h,02eh,0aeh,0ach,0aah,097h,02dh,054h,0d5h,056h,0aeh,0aah	; 5357  .-........-T.V..
	defb 0eah,0f7h,06fh,052h,07fh,003h,0c7h,0f2h,000h,038h,006h,03eh,078h,0e8h,030h,0c0h	; 5367  ..oR.....8.>x.0.
	defb 0d4h,0d4h,0d9h,0bch,0aeh,0a2h,0abh,006h,0d6h,0d3h,0cbh,0d2h,0eah,0feh,0feh,0eah	; 5377  ................
	defb 0c7h,0ffh,0ffh,0f4h,0a9h,0ffh,0fbh,0f8h,0d4h,0fdh,0f7h,0e0h,0e9h,0f9h,0fbh,0fch	; 5387  ................
	defb 0d5h,0fdh,0f3h,0f2h,0a8h,0f9h,0fbh,0eah,0d1h,0fdh,0f3h,0d2h,0ffh,059h,032h,0e4h	; 5397  .............Y2.
	defb 038h,038h,030h,030h,030h,038h,038h,030h,030h,038h,038h,030h,030h,078h,068h,038h	; 53a7  8800088008800xh8
	defb 0ffh,0ffh,0ffh,0ffh,0cah,0adh,0cah,0aah,0a5h,000h,0a1h,011h,0c0h,010h,082h,010h	; 53b7  ................
	defb 090h,028h,0c0h,004h,080h,080h,0a8h,080h,0ffh,0ffh,0ffh,0ffh,0d5h,0aah,0e8h,0abh	; 53c7  .(..............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,06dh,0adh,0dbh,06eh,0d3h,0c7h,030h,0f8h	; 53d7  ........m..n..0.
	defb 0fch,02dh,0c7h,084h,0d1h,02eh,0aeh,0ach,0aah,097h,02dh,054h,0d5h,056h,0aeh,0aah	; 53e7  .-........-T.V..
	defb 02dh,044h,0e0h,074h,0a6h,009h,096h,04ah,061h,0e2h,067h,065h,0ceh,003h,009h,032h	; 53f7  -D.t...Ja.ge...2
	defb 049h,0d8h,035h,009h,0b4h,012h,07dh,006h,060h,087h,00ah,071h,0d0h,03eh,0e6h,08ch	; 5407  I.5...}.`..q.>..
	defb 0e1h,07dh,052h,096h,0c6h,000h,006h,03eh,078h,020h,02ch,006h,003h,0a0h,020h,0f8h	; 5417  .}R....>x ,... .
	defb 0fch,020h,026h,004h,0d0h,0a0h,008h,08ch,0a0h,090h,048h,014h,0c0h,050h,040h,00eh	; 5427  . &.......H..P@.
	defb 078h,078h,078h,078h,030h,038h,030h,038h,070h,078h,078h,038h,078h,078h,078h,070h	; 5437  xxxx0808pxx8xxxp
	defb 0e8h,050h,044h,056h,07fh,010h,041h,0eeh,000h,018h,040h,03eh,078h,08fh,0a1h,0c0h	; 5447  .PDV..A...@>x...
	defb 0d6h,080h,008h,03ch,0a0h,067h,02ah,00eh,0c0h,007h,012h,016h,0e8h,08ah,002h,02eh	; 5457  ...<.g*.........
	defb 070h,04ah,082h,016h,03ah,048h,092h,03ch,015h,0c8h,088h,050h,0edh,00ch,0b9h,0b3h	; 5467  pJ..:H.<...P....
	defb 02fh,06fh,0a4h,0e7h,090h,0a7h,004h,009h,057h,012h,054h,072h,096h,090h,03eh,0c5h	; 5477  /o......W.Tr..>.
	defb 0eah,0f7h,02fh,052h,07fh,002h,083h,0f2h,000h,0fbh,058h,03eh,078h,0cbh,0a9h,0c0h	; 5487  ../R......X>x...
	defb 0d6h,04bh,04bh,03ch,0a9h,03bh,096h,086h,0d4h,081h,0efh,052h,0eah,08ch,00eh,0aah	; 5497  .KK<.;.....R....
	defb 054h,053h,0f7h,052h,03ah,05ah,016h,0bch,01dh,0ddh,053h,050h,0edh,01eh,0e9h,097h	; 54a7  TS.R:Z....SP....
	defb 02fh,06dh,014h,0e4h,090h,097h,064h,01ah,057h,0c8h,0d4h,0f5h,096h,0a8h,0f8h,0eah	; 54b7  /m....d.W.......
	defb 070h,078h,078h,070h,030h,078h,078h,038h,038h,038h,030h,038h,038h,030h,030h,038h	; 54c7  pxxp0xx888088008
	defb 02dh,045h,0e0h,074h,0a7h,0abh,016h,06ah,061h,0f6h,067h,074h,0cch,007h,08dh,03ah	; 54d7  -E.t...ja.gt...:
	defb 04bh,010h,039h,00dh,0b0h,0b8h,0f5h,006h,06ah,0b5h,0aah,071h,0d4h,0a5h,052h,0ach	; 54e7  K.9.....j..q..R.
	defb 0eah,0b5h,0aah,0d2h,0d7h,03dh,0d2h,0fah,07ch,010h,07eh,006h,003h,0c7h,030h,0f8h	; 54f7  .....=..|.~...0.
	defb 0fch,02dh,0c7h,084h,0d1h,02eh,0aeh,0ach,0aah,097h,02dh,054h,0d5h,056h,0aeh,0aah	; 5507  .-........-T.V..
	defb 0eah,0f7h,02fh,052h,07fh,002h,083h,0f2h,000h,0fbh,058h,03eh,078h,0cbh,0a9h,0c0h	; 5517  ../R......X>x...
	defb 0d6h,04bh,04bh,03ch,0a9h,03bh,096h,086h,0d4h,081h,0efh,052h,0eah,08ch,00eh,0aah	; 5527  .KK<.;.....R....
	defb 054h,053h,0f7h,052h,03ah,05ah,016h,0bch,01dh,0ddh,053h,050h,0edh,01eh,0e9h,097h	; 5537  TS.R:Z....SP....
	defb 02fh,06dh,014h,0e4h,090h,097h,064h,01ah,057h,0c8h,0d4h,0f5h,096h,0a8h,0f8h,0eah	; 5547  /m....d.W.......
	defb 038h,038h,030h,030h,030h,038h,038h,030h,038h,038h,030h,038h,038h,030h,030h,038h	; 5557  8800088088088008
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,04fh,0ffh,0ffh,0ffh,083h,0ffh,0ffh,0ffh	; 5567  ........O.......
	defb 005h,0ffh,0ffh,0ffh,010h,0ffh,0ffh,0ffh,009h,07fh,0ffh,0ffh,0c0h,0bfh,0ffh,0ffh	; 5577  ................
	defb 072h,03fh,0ffh,0ffh,0d9h,01fh,0ffh,0ffh,0fdh,05fh,0ffh,0ffh,074h,02fh,0ffh,0ffh	; 5587  r?......._..t/..
	defb 09eh,017h,0ffh,0ffh,01eh,02fh,0f2h,07fh,0abh,007h,09dh,0c5h,0edh,09bh,06fh,00ah	; 5597  ...../........o.
	defb 00bh,0e1h,05bh,0a0h,067h,04bh,0aeh,0d5h,059h,0c1h,07bh,0abh,044h,0e2h,0f7h,0fdh	; 55a7  ..[.gK..Y.{.D...
	defb 06ah,061h,0b9h,0b6h,076h,0f2h,06ch,017h,03ah,0b1h,0b7h,06eh,03eh,0d8h,05ch,0adh	; 55b7  ja..v.l.:..n>.\.
	defb 01ch,0f8h,07fh,07fh,007h,014h,09fh,0a1h,07dh,03ch,02fh,0d9h,061h,05ah,007h,0ebh	; 55c7  ........}</.aZ..
	defb 0d2h,06dh,017h,099h,0aah,0dfh,00dh,0f7h,0d6h,032h,09ah,07fh,068h,061h,074h,0afh	; 55d7  .m.......2..hat.
	defb 078h,038h,038h,038h,038h,078h,020h,020h,030h,078h,020h,020h,038h,038h,078h,020h	; 55e7  x8888x  0x  88x 
	defb 079h,090h,0e1h,01fh,083h,0a8h,058h,095h,047h,049h,02eh,02bh,0a6h,0a4h,01bh,097h	; 55f7  y.....X.GI.+....
	defb 027h,055h,0c6h,0ebh,0a3h,0e9h,0a3h,0bfh,0c9h,0f3h,010h,07bh,0d4h,003h,0a8h,00fh	; 5607  'U.........{....
	defb 034h,0e6h,0c9h,0ebh,064h,097h,073h,0ddh,039h,0d3h,081h,0abh,081h,090h,01ch,0ffh	; 5617  4...d.s.9.......
	defb 0e3h,058h,0f2h,005h,096h,0a9h,0aah,07fh,097h,045h,0d2h,0b5h,056h,0a5h,0aah,0efh	; 5627  .X.......E..V...
	defb 093h,0d5h,0d4h,0d7h,058h,064h,0e4h,07fh,0a9h,038h,0f9h,02bh,0cbh,080h,032h,0b7h	; 5637  ....Xd...8.+..2.
	defb 06bh,067h,086h,09bh,0abh,0aah,073h,01fh,0cbh,02dh,008h,0cdh,099h,0ceh,0a8h,0a7h	; 5647  kg....s..-......
	defb 0d0h,00dh,049h,0dbh,0e3h,0c6h,091h,0afh,006h,0a7h,060h,0f5h,08dh,053h,0c2h,00fh	; 5657  ..I.......`..S..
	defb 0eeh,090h,018h,07fh,037h,053h,0e9h,0fdh,091h,096h,0b3h,05bh,050h,0e7h,0f6h,0adh	; 5667  ....7S.....[P...
	defb 038h,030h,038h,078h,038h,038h,030h,038h,030h,038h,030h,030h,038h,030h,038h,030h	; 5677  808x880808008080
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0f2h,0ffh,0ffh,0ffh,0c5h	; 5687  ................
	defb 0ffh,0ffh,0ffh,0a0h,0ffh,0ffh,0ffh,008h,0ffh,0ffh,0feh,094h,0ffh,0ffh,0fdh,003h	; 5697  ................
	defb 0ffh,0ffh,0fch,04dh,0ffh,0ffh,0f8h,09fh,0ffh,0ffh,0f8h,036h,0ffh,0ffh,0f0h,06eh	; 56a7  ...M.......6...n
	defb 0ffh,0ffh,0f0h,07dh,0ffh,0ffh,0f0h,07ah,0ffh,0ffh,0e0h,0ddh,0ffh,0ffh,0c0h,0beh	; 56b7  ...}...z........
	defb 0ffh,0ffh,085h,0d3h,0bfh,0ffh,0d3h,0ech,05fh,0ffh,083h,0b2h,0efh,0ffh,047h,069h	; 56c7  ........_.....Gi
	defb 0bdh,09eh,086h,0f5h,06ch,01fh,04fh,0f9h,0b5h,07eh,08dh,0f6h,010h,03dh,01bh,0bah	; 56d7  ....l.O..~...=..
	defb 0a4h,0feh,01eh,01ch,0c5h,0f9h,028h,0e0h,02bh,0f4h,03ch,0beh,0a4h,0e0h,05ah,085h	; 56e7  ......(.+.<...Z.
	defb 049h,0e8h,0b6h,04bh,007h,0b0h,0fbh,055h,05eh,059h,04ch,06bh,0f5h,02eh,086h,016h	; 56f7  I..K...U^YLk....
	defb 038h,038h,060h,078h,060h,060h,078h,038h,020h,060h,078h,030h,020h,078h,038h,070h	; 5707  88`x``x8 `x0 x8p
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5717  ................
	defb 07fh,0ffh,0ffh,0ffh,0ffh,0dfh,0efh,0ffh,0ffh,0ffh,0ffh,03fh,07fh,0dfh,0eeh,07bh	; 5727  ...........?...{
	defb 07fh,0ffh,0ffh,0fbh,0ffh,0dfh,0efh,0ffh,092h,009h,000h,084h,07fh,0dfh,0efh,0fbh	; 5737  ................
	defb 0ffh,0dfh,0efh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0fbh,07fh,0dfh,0efh,0fbh	; 5747  ................
	defb 0ffh,0ffh,0ffh,0ffh,07fh,0dfh,0efh,0fbh,043h,0e1h,0ffh,0fah,07ch,0deh,06fh,09bh	; 5757  ........C...|.o.
	defb 043h,0c1h,0eeh,07ah,0c0h,0c0h,069h,09eh,040h,0e0h,07eh,01ah,040h,0c0h,068h,07ah	; 5767  C..z..i.@.~.@.hz
	defb 07dh,0deh,0efh,0fbh,002h,021h,010h,010h,07fh,0dfh,0efh,0fbh,05fh,0cfh,0efh,0fah	; 5777  }....!......_...
	defb 040h,0c0h,068h,01ah,040h,0c0h,068h,01ah,070h,0f8h,078h,01bh,04ch,0c6h,068h,03ah	; 5787  @.h.@.h.p.x.L.h:
	defb 038h,038h,038h,068h,038h,038h,038h,038h,038h,038h,038h,038h,078h,038h,038h,078h	; 5797  888h88888888x88x
	defb 0fah,091h,008h,095h,0feh,0d1h,008h,095h,0fbh,091h,008h,095h,0fah,0d9h,018h,095h	; 57a7  ................
	defb 0beh,0d5h,009h,095h,0fah,0d9h,018h,095h,0fbh,095h,018h,095h,0beh,0d9h,009h,095h	; 57b7  ................
	defb 0beh,0d9h,008h,0b5h,0ffh,0b1h,018h,095h,0feh,0d9h,008h,095h,0feh,0d1h,018h,095h	; 57c7  ................
	defb 0bbh,0d9h,018h,095h,0bah,0b1h,009h,09dh,0beh,0ddh,009h,095h,0ffh,0b9h,018h,095h	; 57d7  ................
	defb 0fah,091h,008h,095h,0fah,0d9h,008h,095h,0ffh,0d9h,018h,095h,0beh,0f1h,008h,0b5h	; 57e7  ................
	defb 0fah,095h,008h,095h,0bbh,0d9h,018h,095h,0feh,0d9h,009h,095h,0fah,0b5h,028h,095h	; 57f7  ..............(.
	defb 0fbh,099h,018h,095h,0bah,0d1h,028h,095h,0bbh,099h,008h,095h,0ffh,0d9h,018h,095h	; 5807  ......(.........
	defb 0fah,095h,019h,095h,0fbh,0d9h,008h,095h,0fah,091h,008h,095h,0feh,0d1h,008h,095h	; 5817  ................
	defb 038h,030h,038h,078h,038h,030h,038h,078h,038h,038h,038h,078h,038h,030h,038h,078h	; 5827  808x808x888x808x
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5837  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0bfh,0feh,0ffh,0ffh	; 5847  ................
	defb 07fh,0ffh,0ffh,0feh,0ffh,0ffh,07fh,0fdh,07fh,0ffh,0ffh,0ffh,0bfh,0feh,0ffh,0deh	; 5857  ................
	defb 07bh,0b7h,07eh,0fdh,0b6h,0feh,0efh,07eh,07fh,0efh,07bh,0edh,0b7h,056h,0d7h,076h	; 5867  {.~....~..{..V.v
	defb 06ah,0afh,06ah,0adh,0b5h,056h,0d5h,05eh,06ah,0afh,062h,08dh,0b1h,056h,0d4h,056h	; 5877  j.j..V.^j.b..V.V
	defb 062h,027h,040h,08dh,0a5h,00eh,0d2h,02eh,060h,047h,048h,085h,0b0h,006h,0c0h,00eh	; 5887  b'@.....`GH.....
	defb 020h,00fh,040h,005h,0bfh,0feh,07fh,0fch,009h,028h,0b4h,091h,040h,084h,001h,004h	; 5897   .@......(..@...
	defb 002h,0a0h,005h,041h,086h,0b0h,00fh,061h,004h,010h,008h,020h,04ch,018h,018h,030h	; 58a7  ...A...a... L..0
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h	; 58b7  0000000000000000
	defb 041h,0c0h,0e8h,0fah,040h,0e0h,07bh,09ah,0f0h,0d8h,06fh,03fh,05ch,0ceh,06ch,01ah	; 58c7  A...@.{...o?\.l.
	defb 047h,0c3h,0e8h,09ah,040h,0c0h,06eh,01ah,040h,0c0h,068h,01ah,07fh,0dfh,0efh,0fbh	; 58d7  G...@.n.@.h.....
	defb 000h,000h,008h,000h,07fh,0dfh,0efh,0fbh,040h,0c0h,06fh,0fah,040h,0e0h,07eh,01ah	; 58e7  ........@.o.@.~.
	defb 043h,0c1h,0e8h,07ah,05ch,0ceh,069h,0dah,070h,0f8h,07fh,01bh,060h,0d0h,068h,01bh	; 58f7  C..z\.i.p...`.h.
	defb 040h,0c0h,068h,01ah,04ah,0c5h,068h,01ah,050h,0e8h,078h,01ah,040h,0e0h,078h,01ah	; 5907  @.h.J.h.P.x.@.x.
	defb 040h,0c0h,068h,01ah,040h,0c0h,068h,01ah,07fh,0dfh,0efh,0fbh,000h,000h,000h,000h	; 5917  @.h.@.h.........
	defb 0ffh,0ffh,0ffh,0ffh,093h,049h,0a6h,094h,028h,0d4h,06dh,029h,000h,000h,000h,000h	; 5927  .....I..(.m)....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5937  ................
	defb 078h,038h,038h,078h,078h,038h,038h,078h,078h,038h,038h,078h,030h,030h,030h,030h	; 5947  x88xx88xx88x0000
	defb 004h,010h,008h,020h,006h,030h,00ch,060h,023h,0e1h,007h,0c0h,000h,082h,001h,000h	; 5957  ... .0.`#.......
	defb 080h,000h,000h,000h,07fh,0feh,077h,0fch,0bdh,0d6h,041h,07ch,06ah,08ah,040h,014h	; 5967  ......w...A|j.@.
	defb 024h,006h,000h,00ch,020h,00ah,042h,01ch,020h,006h,040h,084h,020h,006h,041h,00ch	; 5977  $... .B. .@. .A.
	defb 020h,00ah,042h,014h,022h,006h,041h,00ch,000h,082h,040h,00ch,021h,007h,040h,004h	; 5987   .B.".A...@.!.@.
	defb 020h,00eh,040h,014h,020h,006h,040h,08ch,020h,00ah,060h,00ch,021h,006h,041h,014h	; 5997   .@. .@. .`.!.A.
	defb 021h,08eh,040h,00ch,020h,086h,040h,004h,020h,00eh,040h,00ch,024h,006h,040h,00ch	; 59a7  !.@. .@. .@.$.@.
	defb 022h,006h,0c0h,00ch,020h,006h,040h,004h,000h,00eh,0c0h,00ch,020h,00eh,044h,004h	; 59b7  "... .@..... .D.
	defb 036h,0feh,07bh,07ch,000h,000h,000h,000h,00fh,0e0h,01fh,0e0h,01eh,084h,03ah,008h	; 59c7  6.{|..........:.
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h	; 59d7  0000000000000000
	defb 0ffh,0ffh,0ffh,0ffh,077h,0d5h,0ddh,0d7h,0eah,0aeh,0aeh,0a9h,07fh,05dh,055h,075h	; 59e7  ....w........]Uu
	defb 0efh,0feh,0ffh,0f9h,0ffh,0ffh,0ffh,0ffh,000h,003h,0a0h,004h,005h,001h,0d4h,041h	; 59f7  ...............A
	defb 0aah,02bh,0aah,0aah,055h,043h,0d5h,055h,0aah,0abh,0aah,0aah,055h,053h,055h,05dh	; 5a07  .+..UC.U....USU]
	defb 0aah,0abh,0b2h,0aah,055h,053h,0d5h,055h,0aah,0aah,0aah,0aah,055h,053h,055h,055h	; 5a17  ....US.U....USUU
	defb 0aah,0a3h,0aah,0aah,055h,053h,0d5h,055h,0bah,0ebh,0aeh,0efh,0ffh,0d3h,0ffh,07fh	; 5a27  ....US.U........
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,08ch,0aah,028h,02ah,055h,011h,055h,055h	; 5a37  ..........(*U.UU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,054h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 5a47  ....UUUT....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,057h,055h,054h	; 5a57  ....UUUU....UWUT
	defb 070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h	; 5a67  pppppppppppppppp
	defb 00fh,0f8h,01fh,0f0h,000h,000h,000h,000h,03fh,0feh,07fh,0fch,03dh,0d6h,056h,0ach	; 5a77  ........?...=.V.
	defb 02ah,08ah,040h,014h,024h,006h,040h,00ch,020h,04ah,040h,016h,020h,086h,042h,08ch	; 5a87  *.@.$.@. J@. .B.
	defb 020h,046h,001h,00ch,020h,08ah,042h,014h,020h,006h,040h,00ch,000h,002h,040h,00ch	; 5a97   F.. .B. .@...@.
	defb 020h,007h,040h,004h,020h,00eh,040h,004h,020h,006h,040h,00ch,020h,00ah,040h,014h	; 5aa7   .@. .@. .@. .@.
	defb 021h,006h,041h,00ch,021h,08eh,040h,08ch,020h,086h,040h,004h,020h,00eh,040h,00ch	; 5ab7  !.A.!.@. .@. .@.
	defb 024h,006h,040h,00ch,022h,006h,040h,00ch,020h,006h,040h,004h,000h,00eh,000h,00ch	; 5ac7  $.@.".@. .@.....
	defb 020h,00eh,044h,004h,036h,0feh,07fh,07ch,000h,000h,030h,000h,000h,000h,001h,004h	; 5ad7   .D.6..|..0.....
	defb 012h,0a0h,004h,040h,006h,0b0h,00dh,060h,004h,010h,008h,020h,00ch,018h,018h,032h	; 5ae7  ...@...`... ...2
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h	; 5af7  0000000000000000
	defb 0aah,0aah,0aah,0aah,055h,05fh,057h,055h,0bbh,0feh,0ebh,0eah,0ffh,0ffh,0ffh,0ffh	; 5b07  ....U_WU........
	defb 0ffh,0ffh,0ffh,0ffh,000h,003h,000h,000h,022h,013h,0d4h,08ah,0d5h,0abh,0abh,055h	; 5b17  ........"......U
	defb 0ffh,0ffh,0ffh,0eah,000h,000h,000h,01dh,0ffh,0fdh,0ffh,0fah,000h,000h,000h,00dh	; 5b27  ................
	defb 0fdh,0ffh,0ffh,0fah,000h,000h,000h,00dh,0ffh,0ffh,0ffh,0fah,040h,001h,004h,00dh	; 5b37  ............@...
	defb 0ffh,0ffh,0ffh,0feh,048h,093h,04ah,045h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5b47  ....H.JE........
	defb 000h,000h,000h,003h,091h,025h,054h,0d1h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,08eh	; 5b57  .....%T.........
	defb 0ffh,0ffh,0ffh,04eh,077h,07fh,0fdh,0fch,0feh,0f7h,0bfh,098h,05fh,0d5h,0f7h,0d4h	; 5b67  ...Nw......._...
	defb 0aah,0bbh,0ffh,09ah,055h,057h,0bfh,0d4h,0aah,0aah,0ebh,09ah,057h,05dh,075h,0d5h	; 5b77  ....UW......W]u.
	defb 070h,070h,070h,070h,078h,078h,078h,078h,078h,078h,078h,078h,030h,030h,030h,078h	; 5b87  ppppxxxxxxxx000x
	defb 0beh,0d9h,009h,095h,0beh,0d9h,008h,0b5h,0ffh,0b1h,018h,095h,0feh,0d9h,008h,095h	; 5b97  ................
	defb 0feh,0d1h,018h,095h,0bbh,0d9h,018h,095h,0bah,0b1h,009h,09dh,0beh,0ddh,009h,095h	; 5ba7  ................
	defb 0ffh,0b9h,018h,095h,0fah,091h,008h,095h,0fah,0d9h,008h,095h,0ffh,0d9h,018h,095h	; 5bb7  ................
	defb 0beh,0f1h,008h,0b5h,0fah,095h,008h,095h,0bbh,0d9h,018h,095h,0feh,0d9h,009h,095h	; 5bc7  ................
	defb 0fah,0b5h,028h,095h,0fbh,099h,018h,095h,0bah,0d1h,028h,095h,0bbh,099h,008h,095h	; 5bd7  ..(.......(.....
	defb 0ffh,0d9h,018h,095h,0fah,095h,019h,095h,0fbh,0d9h,008h,095h,0fah,091h,008h,095h	; 5be7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0dfh,0feh,088h,041h,0beh,0f5h,052h,000h,0ffh,0ffh,0ffh,0ffh	; 5bf7  .......A..R.....
	defb 0ffh,0ffh,0ffh,050h,0beh,0f5h,008h,000h,0bbh,0aah,0a0h,080h,0ffh,0ffh,0ffh,0ffh	; 5c07  ...P............
	defb 038h,030h,038h,078h,038h,038h,038h,078h,038h,038h,038h,078h,038h,038h,078h,078h	; 5c17  808x888x888x88xx
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0aah,0aah,0aah,0a9h,0ffh,0ffh,0ffh,0ffh	; 5c27  ................
	defb 0d3h,0a6h,079h,0f7h,0a0h,040h,080h,049h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 5c37  ..y..@.I........
	defb 000h,000h,000h,000h,0aah,0aah,0aah,0a9h,0ffh,0ffh,0ffh,0ffh,08ah,0eah,04ah,067h	; 5c47  ..............Jg
	defb 004h,000h,000h,000h,000h,000h,000h,002h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 5c57  ................
	defb 0aah,0aah,0aah,0a9h,0ffh,0ffh,0ffh,0ffh,09bh,034h,0bbh,037h,000h,080h,044h,008h	; 5c67  .........4.7..D.
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0aah,0aah,0aah,0a9h	; 5c77  ................
	defb 0ffh,0ffh,0ffh,0ffh,08bh,062h,05bh,011h,010h,080h,0a0h,088h,000h,000h,000h,000h	; 5c87  .....b[.........
	defb 0ffh,0ffh,0ffh,0ffh,000h,080h,000h,088h,055h,055h,075h,056h,0ffh,0ffh,0ffh,0ffh	; 5c97  ........UUuV....
	defb 078h,078h,078h,078h,038h,038h,038h,038h,078h,078h,078h,078h,038h,038h,038h,038h	; 5ca7  xxxx8888xxxx8888
	defb 0ffh,0ffh,0ffh,0ffh,077h,0d5h,0ddh,0d7h,0eah,0aeh,0aeh,0a9h,07fh,05dh,055h,075h	; 5cb7  ....w........]Uu
	defb 0efh,0feh,0ffh,0f9h,0ffh,0ffh,0ffh,0ffh,000h,003h,0a0h,004h,005h,001h,0d4h,041h	; 5cc7  ...............A
	defb 0aah,02bh,0aah,0aah,055h,043h,0d5h,055h,0aah,0abh,0aah,0aah,055h,053h,055h,05dh	; 5cd7  .+..UC.U....USU]
	defb 0aah,0abh,0b2h,0aah,055h,053h,0d5h,055h,0aah,0aah,0aah,0aah,055h,053h,055h,055h	; 5ce7  ....US.U....USUU
	defb 0aah,0a3h,0aah,0aah,055h,053h,0d5h,055h,0bah,0ebh,0aeh,0efh,0ffh,0d3h,0ffh,07fh	; 5cf7  ....US.U........
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,08ch,0aah,028h,02ah,055h,011h,055h,055h	; 5d07  ..........(*U.UU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,054h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 5d17  ....UUUT....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,057h,055h,054h	; 5d27  ....UUUU....UWUT
	defb 070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h	; 5d37  pppppppppppppppp
	defb 0aah,0aah,0bah,0aah,0f5h,075h,0d5h,055h,0eeh,0beh,0afh,0aah,0ffh,0ffh,0fdh,0f5h	; 5d47  .....u.U........
	defb 0ffh,0ffh,0ffh,0ffh,0c0h,027h,000h,005h,0a2h,082h,0a0h,020h,0d5h,053h,055h,055h	; 5d57  .....'..... .SUU
	defb 0aah,02bh,0aah,0aah,055h,043h,0d5h,055h,0aah,0abh,0aah,0aah,055h,053h,055h,05dh	; 5d67  .+..UC.U....USU]
	defb 0aah,0abh,0b2h,0aah,055h,053h,0d5h,055h,0aah,0aah,0aah,0aah,055h,053h,055h,055h	; 5d77  ....US.U....USUU
	defb 0aah,0abh,0aah,0aah,077h,053h,075h,055h,0bbh,0fbh,0eeh,0efh,0ffh,0ffh,0ffh,07fh	; 5d87  ....wSuU........
	defb 000h,020h,00ch,030h,050h,000h,002h,015h,0aah,0aah,028h,09ah,055h,011h,055h,05dh	; 5d97  . .0P.....(.U.U]
	defb 0aah,0aah,0aah,09ah,055h,055h,055h,01ch,0aah,0aah,0aah,0beh,055h,055h,055h,01dh	; 5da7  ....UUU.....UUU.
	defb 0aah,0aah,0aah,09ah,055h,055h,055h,05dh,0aah,0aah,0aah,09ah,055h,057h,055h,01ch	; 5db7  ....UUU]....UWU.
	defb 070h,070h,030h,030h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h	; 5dc7  pp00pppppppppppp
	defb 0aah,0aah,0aah,0aah,055h,0f5h,0f5h,075h,0bfh,0eeh,0eeh,0beh,0ffh,0ffh,0ffh,0ffh	; 5dd7  ....U..u........
	defb 0ffh,0ffh,0ffh,0ffh,001h,0c0h,0c0h,020h,088h,0a2h,0a2h,088h,054h,0d5h,0d5h,055h	; 5de7  ....... ....T..U
	defb 0aah,0eah,0eah,0aah,0d4h,0ffh,0ffh,0ffh,0aah,0c0h,040h,000h,054h,0ffh,0ffh,0ffh	; 5df7  ..........@.T...
	defb 0aah,090h,010h,011h,054h,0ffh,0ffh,0ffh,0aah,080h,000h,000h,054h,0ffh,0ffh,0ffh	; 5e07  ....T.......T...
	defb 0eah,081h,001h,000h,054h,0ffh,0ffh,0ffh,0fdh,082h,002h,086h,0ffh,0ffh,0ffh,0ffh	; 5e17  ....T...........
	defb 001h,0ffh,0ffh,0ffh,005h,000h,000h,000h,0abh,030h,030h,042h,055h,0ffh,0ffh,0ffh	; 5e27  .........00BU...
	defb 0aah,0ffh,0ffh,0ffh,055h,0a7h,0ffh,0ffh,0aah,0c7h,0fbh,0bfh,055h,07fh,055h,055h	; 5e37  ....U.......U.UU
	defb 0aah,04fh,0aah,0aah,075h,06dh,055h,055h,0beh,0ceh,0aah,0aah,0ffh,0edh,055h,055h	; 5e47  .O..umUU......UU
	defb 070h,070h,070h,070h,070h,078h,078h,078h,030h,078h,078h,078h,030h,038h,038h,030h	; 5e57  pppppxxx0xxx0880
	defb 004h,010h,008h,020h,046h,030h,00ch,060h,023h,0e1h,007h,0c0h,040h,082h,001h,000h	; 5e67  ... F0.`#...@...
	defb 000h,000h,000h,000h,03fh,0feh,07fh,0fch,03dh,0d6h,046h,0ach,02ah,08ah,040h,014h	; 5e77  ....?...=.F.*.@.
	defb 024h,006h,040h,00ch,020h,04ah,040h,016h,020h,086h,042h,08ch,020h,046h,021h,00ch	; 5e87  $.@. J@. .B. F!.
	defb 020h,08ah,042h,014h,020h,006h,040h,00ch,000h,002h,040h,00ch,020h,007h,040h,004h	; 5e97   .B. .@...@. .@.
	defb 020h,00eh,040h,004h,020h,006h,040h,00ch,020h,00ah,060h,014h,021h,006h,041h,00ch	; 5ea7   .@. .@. .`.!.A.
	defb 021h,08eh,040h,08ch,020h,086h,040h,004h,020h,00eh,040h,00ch,024h,006h,040h,00ch	; 5eb7  !.@. .@. .@.$.@.
	defb 022h,006h,0c0h,00ch,020h,006h,040h,004h,080h,00eh,0c0h,00ch,0a0h,00eh,044h,004h	; 5ec7  "... .@.......D.
	defb 0b6h,0feh,07bh,07ch,040h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h	; 5ed7  ..{|@...........
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h	; 5ee7  0000000000000000
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5ef7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5f07  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5f17  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5f27  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5f37  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5f47  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5f57  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5f67  ................
	defb 078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h	; 5f77  xxxxxxxxxxxxxxxx

; ----------------------------------------------------------------------
; DATOS trozos_del_mapa: Doce, de 32 por 32; el primero es el hueco
;   0x5f87..0x6587  (1536 bytes)
DATA_trozos_del_mapa:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5f87  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5f97  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5fa7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5fb7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5fc7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5fd7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5fe7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5ff7  ................
	defb 098h,001h,0c0h,010h,005h,003h,020h,001h,002h,083h,060h,000h,001h,071h,047h,000h	; 6007  ...... ...`..qG.
	defb 000h,051h,0c5h,001h,003h,02eh,03bh,031h,000h,019h,0cch,001h,000h,013h,064h,000h	; 6017  .Q....;1......d.
	defb 001h,095h,0d4h,0c1h,003h,0efh,07ah,0a1h,006h,02ah,02ah,001h,002h,0efh,07bh,0a0h	; 6027  ......z..**...{.
	defb 001h,095h,054h,0c1h,000h,013h,064h,001h,000h,019h,0cch,001h,000h,06eh,03bh,001h	; 6037  ..T...d......n;.
	defb 000h,051h,0c5h,001h,000h,071h,047h,00dh,000h,003h,060h,001h,000h,003h,020h,001h	; 6047  .Q...qG...`... .
	defb 000h,001h,0c0h,00dh,000h,000h,082h,021h,000h,012h,000h,0a1h,000h,016h,080h,04bh	; 6057  .......!.......K
	defb 000h,010h,002h,05dh,000h,001h,000h,01bh,000h,000h,000h,0bdh,000h,014h,004h,0ffh	; 6067  ...]............
	defb 000h,000h,004h,0ffh,000h,001h,031h,075h,000h,002h,002h,06bh,000h,000h,004h,0d5h	; 6077  ......1u...k....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,001h	; 6087  ................
	defb 000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h	; 6097  ................
	defb 000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h	; 60a7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,001h,000h,000h,000h,001h	; 60b7  ................
	defb 018h,000h,000h,001h,000h,000h,019h,081h,000h,000h,020h,061h,080h,000h,006h,001h	; 60c7  .......... a....
	defb 000h,000h,08bh,081h,000h,002h,025h,071h,080h,00ch,0c3h,0a9h,011h,024h,05dh,051h	; 60d7  ......%q.....$]Q
	defb 0c4h,081h,0fah,0adh,062h,00bh,0fdh,057h,0b9h,013h,0fah,0abh,054h,097h,0ddh,055h	; 60e7  ....b..W....T..U
	defb 0aah,026h,0eah,0abh,057h,0cfh,055h,05fh,0eah,0aah,0aah,0abh,055h,075h,057h,0ffh	; 60f7  .&..W.U_....UuW.
	defb 000h,000h,000h,000h,000h,000h,030h,003h,000h,000h,000h,000h,000h,000h,000h,001h	; 6107  ......0.........
	defb 000h,000h,030h,001h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,001h	; 6117  ..0.............
	defb 000h,000h,000h,001h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,001h	; 6127  ................
	defb 000h,000h,000h,041h,000h,000h,001h,031h,000h,000h,006h,009h,000h,000h,030h,0c1h	; 6137  ...A...1......0.
	defb 003h,0a3h,001h,0a3h,0b7h,0c0h,07dh,079h,0aah,0b1h,0fah,0afh,01dh,07bh,0edh,057h	; 6147  ......}y.....{.W
	defb 04fh,01eh,0fbh,0ebh,021h,0b5h,055h,05dh,008h,0eah,0aah,0abh,0e6h,0d7h,0f5h,07dh	; 6157  O...!.U].......}
	defb 01dh,0abh,0bah,0ffh,0f7h,05fh,077h,0dfh,0fah,0aeh,0bfh,0b7h,055h,075h,05fh,05fh	; 6167  ....._w.....Uu__
	defb 0aah,0aeh,0afh,0bfh,0d5h,057h,055h,055h,06ah,0aeh,0bah,0abh,0f5h,05dh,05dh,0d5h	; 6177  .....WUUj....]].
	defb 000h,000h,064h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6187  ..d.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6197  ................
	defb 000h,000h,000h,000h,000h,008h,000h,000h,000h,00fh,010h,000h,000h,007h,048h,000h	; 61a7  ..............H.
	defb 000h,0a7h,0b0h,000h,000h,05fh,0e8h,000h,080h,02fh,0f4h,000h,030h,01fh,0e8h,000h	; 61b7  ....._.../..0...
	defb 000h,0efh,0f4h,000h,004h,0bfh,0f0h,000h,000h,07fh,0e8h,000h,000h,0ffh,0f4h,000h	; 61c7  ................
	defb 0e5h,07fh,0eah,000h,0dfh,0ffh,0e0h,000h,0aah,0bfh,0e0h,000h,055h,067h,040h,000h	; 61d7  ............Ug@.
	defb 0aah,0bah,0b8h,000h,0d5h,075h,040h,000h,06ah,0abh,008h,000h,0d5h,055h,082h,000h	; 61e7  .....u@.j....U..
	defb 0eah,0aah,0e2h,000h,055h,055h,0b0h,000h,0aeh,0aah,0f8h,000h,055h,075h,058h,000h	; 61f7  ....UU......UuX.
	defb 023h,02fh,0ffh,0ffh,000h,001h,003h,0d5h,000h,002h,04fh,0abh,000h,004h,0f7h,0d5h	; 6207  #/........O.....
	defb 000h,009h,0aah,0abh,000h,00bh,075h,055h,000h,052h,0bah,0afh,000h,083h,055h,057h	; 6217  ......uU.R....UW
	defb 000h,086h,0abh,0afh,000h,02fh,057h,05fh,000h,05bh,0b6h,0abh,000h,05dh,0dbh,055h	; 6227  ...../W_.[...].U
	defb 000h,01ah,0feh,0ebh,000h,05dh,0f5h,055h,000h,01ah,0eah,0afh,000h,01dh,055h,055h	; 6237  .....].U......UU
	defb 000h,02ah,0ebh,0abh,000h,007h,055h,05bh,000h,083h,0aah,0adh,000h,051h,055h,05fh	; 6247  .*....U[.....QU_
	defb 000h,051h,0eah,0bdh,000h,023h,0d5h,0efh,000h,00bh,03eh,0ffh,000h,006h,035h,07fh	; 6257  .Q...#....>...5.
	defb 000h,000h,03ah,0afh,000h,010h,09fh,05dh,000h,00ch,01fh,0afh,000h,000h,05fh,055h	; 6267  ..:....]......_U
	defb 000h,000h,05dh,0abh,000h,000h,006h,0d5h,000h,001h,021h,0abh,000h,000h,088h,055h	; 6277  ..].......!....U
	defb 0ffh,0ffh,0ffh,0ffh,05dh,055h,055h,05dh,0aah,0aah,0bah,0ebh,0ddh,055h,07fh,05dh	; 6287  ....]UU].....U.]
	defb 0aah,0aah,0abh,07fh,057h,05dh,057h,0e7h,0aah,0feh,0abh,0fbh,055h,07dh,057h,0d7h	; 6297  ....W]W.....U}W.
	defb 0aah,0bbh,0afh,0bfh,055h,05dh,057h,0fdh,0aah,0dah,0fah,0fdh,055h,07dh,06fh,0f9h	; 62a7  ....U]W.....U}o.
	defb 0aeh,0abh,0b7h,0fbh,075h,0d5h,0edh,0f9h,0eeh,0aah,0bbh,0fdh,055h,055h,057h,07bh	; 62b7  ....u.......UUW{
	defb 0abh,0aah,0ebh,0ffh,055h,055h,05fh,075h,0aah,0aah,0aah,0ffh,05dh,055h,05dh,0b7h	; 62c7  ....UU_u....]U].
	defb 0aeh,0abh,0aah,0fbh,055h,0d5h,055h,0b7h,0aah,0aah,0afh,07bh,0b5h,055h,0d6h,0ddh	; 62d7  ....U.U....{.U..
	defb 05bh,0aah,0adh,0bbh,0afh,055h,077h,075h,0dah,0aah,0aah,0abh,07dh,057h,05dh,055h	; 62e7  [....Uwu....}W]U
	defb 0eah,0aah,0aah,0abh,057h,075h,055h,055h,0ach,0aah,0aah,0abh,057h,05dh,055h,0d5h	; 62f7  ....WuUU....W]U.
	defb 0ffh,0ffh,0ffh,0ffh,0f5h,05fh,055h,075h,0eah,0bbh,0aah,0bfh,075h,077h,055h,059h	; 6307  ....._Uu....uwUY
	defb 0bah,0eah,0aah,0adh,055h,075h,055h,05dh,0abh,0fah,0eah,0adh,0f5h,097h,055h,05fh	; 6317  ....UuU]......U_
	defb 0f8h,0eah,0eah,0bfh,07dh,0d5h,055h,05dh,0fah,0bfh,0aah,0bbh,0bdh,077h,057h,077h	; 6327  ....}.U].....wWw
	defb 0feh,0aah,0aah,0bdh,07dh,05fh,05fh,051h,0bah,0bbh,0b5h,0b3h,0f5h,05dh,05ah,025h	; 6337  ....}__Q.....]Z%
	defb 07ah,0b7h,0afh,0a9h,05fh,0ddh,055h,0c5h,0fah,0eah,0aah,0a1h,0d7h,095h,075h,0d1h	; 6347  z..._.U.......u.
	defb 0beh,0eah,0aah,0bbh,0dbh,055h,055h,059h,0bfh,0aah,0aah,0b9h,0d5h,055h,055h,059h	; 6357  .....UUY.....UUY
	defb 0eeh,0aah,0aah,0f1h,055h,055h,055h,05bh,0aah,0aah,0aah,0b1h,055h,055h,055h,061h	; 6367  ....UUU[....UUUa
	defb 0abh,0eah,0aeh,0c1h,056h,0b5h,057h,091h,0bdh,06ah,0aeh,001h,07bh,0d7h,057h,001h	; 6377  ....V.W..j..{.W.
	defb 0ffh,0ffh,0feh,0e4h,055h,057h,078h,000h,0aah,0aah,0a8h,000h,055h,057h,072h,000h	; 6387  ....UWx.....UWr.
	defb 06ah,0aah,0c0h,000h,0b5h,055h,060h,000h,0eah,0aah,0e4h,000h,055h,055h,0a0h,000h	; 6397  j....U`.....UU..
	defb 0aah,0aah,0e4h,000h,0d5h,055h,0a0h,000h,07ah,0aah,0f2h,000h,08fh,055h,070h,000h	; 63a7  .....U..z....Up.
	defb 007h,0eah,0f8h,000h,033h,0d5h,058h,000h,088h,0eah,0bch,000h,000h,0d5h,058h,000h	; 63b7  ....3.X.......X.
	defb 006h,00eh,0b1h,000h,0a0h,083h,062h,000h,000h,009h,0a4h,000h,000h,057h,040h,000h	; 63c7  ......b......W@.
	defb 000h,00ah,0c8h,000h,000h,047h,090h,000h,000h,021h,080h,000h,000h,018h,024h,000h	; 63d7  .....G...!....$.
	defb 001h,002h,088h,000h,040h,000h,000h,000h,000h,000h,000h,000h,000h,060h,000h,000h	; 63e7  ....@........`..
	defb 080h,004h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 63f7  ..@.............
	defb 075h,05fh,0ffh,0ffh,000h,000h,022h,055h,000h,006h,010h,06bh,000h,000h,011h,077h	; 6407  u_...."U...k...w
	defb 000h,020h,008h,03bh,000h,020h,00ah,06dh,000h,0c0h,012h,07bh,000h,0e0h,024h,0edh	; 6417  . .;. .m...{..$.
	defb 000h,010h,000h,0d7h,000h,000h,009h,0adh,000h,000h,001h,0ebh,000h,000h,001h,0dfh	; 6427  ................
	defb 000h,000h,008h,061h,000h,000h,004h,001h,000h,000h,001h,087h,000h,000h,000h,071h	; 6437  ...a...........q
	defb 000h,000h,008h,001h,000h,000h,000h,043h,000h,000h,000h,001h,000h,000h,000h,001h	; 6447  .......C........
	defb 000h,000h,000h,001h,000h,000h,000h,001h,000h,000h,000h,001h,000h,000h,000h,001h	; 6457  ................
	defb 000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h	; 6467  ................
	defb 000h,000h,000h,001h,000h,000h,000h,001h,000h,000h,000h,001h,000h,000h,000h,000h	; 6477  ................
	defb 0ffh,0ffh,0ffh,0ffh,05bh,0d5h,05dh,055h,0adh,06ah,0bah,0abh,057h,0f5h,0edh,055h	; 6487  ....[.]U.j..W..U
	defb 0aah,0aah,0aeh,0abh,055h,055h,055h,055h,0aah,0aeh,0aah,0abh,055h,057h,075h,055h	; 6497  ....UUUU....UWuU
	defb 0aeh,0ach,0ceh,0abh,05dh,050h,00dh,055h,0afh,0a0h,067h,0ebh,0d8h,040h,00bh,0d5h	; 64a7  ....]P.U..g..@..
	defb 0e0h,004h,001h,0abh,003h,011h,040h,0d5h,018h,060h,024h,07fh,060h,000h,000h,01bh	; 64b7  ......@..`$.`...
	defb 000h,008h,001h,081h,048h,001h,000h,029h,000h,000h,001h,005h,000h,040h,030h,001h	; 64c7  ....H..).....@0.
	defb 088h,000h,000h,021h,000h,001h,000h,001h,000h,000h,000h,000h,000h,000h,000h,001h	; 64d7  ...!............
	defb 000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,001h	; 64e7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 64f7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0f7h,0fdh,057h,001h,0ebh,09ah,0abh,001h,055h,075h,055h,081h	; 6507  ......W.....UuU.
	defb 0aah,0aah,0abh,0c1h,055h,055h,057h,0c1h,0aah,0aah,0aah,0c1h,055h,055h,055h,081h	; 6517  ....UUW.....UUU.
	defb 0aah,0aah,0abh,081h,055h,055h,054h,001h,0aah,0aah,0bah,000h,055h,055h,076h,001h	; 6527  ....UUT.....UUv.
	defb 0abh,0eah,0deh,001h,055h,0d5h,0eah,001h,0aah,0ebh,059h,001h,055h,05eh,09eh,001h	; 6537  ....U.....Y.U^..
	defb 0beh,0f5h,00fh,001h,0e0h,000h,020h,001h,040h,060h,010h,001h,00dh,097h,088h,001h	; 6547  ...... .@`......
	defb 010h,000h,006h,001h,0a0h,040h,001h,001h,000h,00dh,000h,000h,000h,000h,000h,001h	; 6557  .....@..........
	defb 000h,000h,000h,001h,000h,000h,000h,001h,000h,000h,000h,001h,000h,000h,000h,000h	; 6567  ................
	defb 000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h	; 6577  ................

; ----------------------------------------------------------------------
; DATOS resto_6587: Nadie lo lee
;   0x6587..0x676b  (484 bytes)
DATA_resto_6587:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6587  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6597  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 65a7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 65b7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 65c7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 65d7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 65e7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 65f7  ................
	defb 01ch,031h,062h,064h,06dh,059h,012h,02ch,018h,018h,038h,068h,008h,008h,028h,01eh	; 6607  .1bdmY.,..8h..(.
	defb 03ch,07eh,046h,004h,008h,012h,033h,07fh,03eh,073h,067h,00eh,006h,063h,073h,03eh	; 6617  <~F...3.>sg..cs>
	defb 00ch,01ah,036h,066h,046h,07fh,00ch,00ch,07eh,063h,060h,07eh,001h,061h,07eh,03ch	; 6627  ..6fF...~c`~.a~<
	defb 01eh,023h,040h,05eh,063h,041h,063h,03eh,07eh,07eh,002h,004h,008h,010h,010h,018h	; 6637  .#@^cAc>~~......
	defb 03eh,063h,063h,03eh,07fh,063h,063h,03eh,03eh,063h,041h,063h,03dh,001h,062h,03ch	; 6647  >cc>.cc>>cAc=.b<
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6657  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6667  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6677  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,01ch,038h,032h,032h,036h,022h,0a2h,0c1h	; 6687  .........8226"..
	defb 01ch,03ah,033h,033h,036h,021h,0a3h,0ceh,01eh,03fh,071h,060h,060h,060h,031h,01eh	; 6697  .:336!...?q```1.
	defb 01ch,03ah,031h,031h,031h,023h,0aeh,0cch,01eh,03eh,061h,060h,058h,061h,03fh,01eh	; 66a7  .:111#...>a`Xa?.
	defb 01eh,039h,030h,030h,034h,020h,0a0h,0c0h,01eh,03fh,071h,060h,062h,065h,033h,01eh	; 66b7  .9004 ...?q`be3.
	defb 061h,0a2h,062h,032h,026h,022h,0a3h,0c3h,008h,000h,008h,018h,018h,018h,019h,036h	; 66c7  a.b2&".........6
	defb 002h,003h,003h,003h,023h,063h,047h,03eh,010h,032h,034h,028h,034h,034h,0a7h,0c3h	; 66d7  ....#cG>.24(44..
	defb 038h,070h,060h,060h,040h,042h,0a1h,07eh,061h,0a3h,072h,036h,036h,022h,0a3h,0c3h	; 66e7  8p``@B.~a.r66"..
	defb 061h,0a3h,062h,032h,032h,026h,0a7h,0c3h,039h,047h,0beh,081h,081h,0c3h,07eh,03ch	; 66f7  a.b22&..9G....~<
	defb 01ch,03ah,033h,033h,032h,024h,0a0h,0c0h,03ch,062h,0c5h,0c5h,0c5h,0c6h,066h,03bh	; 6707  .:332$..<b....f;
	defb 01ch,039h,031h,033h,02eh,02ch,0a5h,0c3h,03eh,07fh,063h,030h,006h,061h,079h,03eh	; 6717  .913.,..>.c0.ay>
	defb 01bh,07eh,0d8h,098h,018h,018h,038h,030h,031h,072h,062h,062h,062h,062h,072h,03ch	; 6727  .~....801rbbbbr<
	defb 031h,072h,062h,062h,062h,062h,034h,018h,031h,072h,062h,06ah,06ah,06ah,03ch,018h	; 6737  1rbbbb4.1rbjjj<.
	defb 0c1h,0c3h,066h,02ch,018h,034h,062h,0c1h,0c6h,0c6h,04ch,02ch,008h,018h,050h,060h	; 6747  ..f,.4b...L,..P`
	defb 07ch,0feh,0c4h,008h,010h,066h,0feh,07ch,059h,0adh,072h,032h,032h,026h,0a7h,0c3h	; 6757  |....f.|Y.r22&..
	defb 0f3h,0e1h,0fbh,0c9h	; 6767

; ----------------------------------------------------------------------
; DATOS calle: Tres pantallas de 36 piezas; se empieza por la ultima
;   0x676b..0x67d7  (108 bytes)
DATA_calle:
	defb 000h,001h,002h,003h,004h,005h,006h,007h,007h,007h,008h,009h,00ah,00bh,00ch,00dh	; 676b  ................
	defb 00eh,00fh,017h,01ah,01bh,010h,011h,012h,013h,018h,01ah,01ch,014h,015h,014h,016h	; 677b  ................
	defb 019h,01ah,01ch,000h,01eh,005h,006h,006h,01eh,006h,01fh,017h,00ah,039h,039h,039h	; 678b  .............999
	defb 039h,039h,020h,01ah,022h,025h,028h,00ah,02ah,021h,01ah,023h,026h,029h,01ah,023h	; 679b  99 ."%(.*!.#&).#
	defb 021h,01ah,027h,027h,019h,01ah,027h,000h,02bh,02ch,02dh,02dh,02ch,02bh,02bh,02eh	; 67ab  !.''..'.+,--,++.
	defb 02ch,02fh,02fh,02ch,02eh,02eh,030h,02ch,031h,031h,02ch,036h,036h,032h,033h,038h	; 67bb  ,//,..0,11,66238
	defb 038h,033h,036h,037h,034h,034h,034h,034h,034h,034h,034h,000h	; 67cb  83674444444.

; ----------------------------------------------------------------------
; DATOS paseante: Cuatro dibujos de 48 lineas, con su mascara
;   0x67d7..0x6c57  (1152 bytes)
DATA_paseante:
	defb 0feh,00fh,0ffh,000h,000h,000h,0fdh,0f7h,0ffh,001h,0f0h,000h,0fdh,077h,0ffh,001h	; 67d7  .............w..
	defb 070h,000h,0fdh,0f7h,0ffh,001h,0f0h,000h,0fdh,077h,0ffh,001h,070h,000h,0fdh,077h	; 67e7  p........w..p..w
	defb 0ffh,001h,070h,000h,0fdh,0e3h,0ffh,001h,0e0h,000h,0fbh,0fdh,0ffh,003h,0fch,000h	; 67f7  ..p.............
	defb 0fdh,05bh,0ffh,001h,058h,000h,0fah,045h,0ffh,002h,044h,000h,0fah,0bdh,0ffh,002h	; 6807  .[..X..E..D.....
	defb 0bch,000h,0fdh,0cbh,0ffh,001h,0c8h,000h,0fdh,07bh,0ffh,001h,078h,000h,0fdh,0d7h	; 6817  .........{..x...
	defb 0ffh,001h,0d0h,000h,0fbh,02bh,0ffh,003h,028h,000h,0fah,025h,0ffh,002h,024h,000h	; 6827  .....+..(..%..$.
	defb 0fah,015h,0ffh,002h,014h,000h,0fah,01dh,0ffh,002h,01ch,000h,0fah,01eh,0ffh,002h	; 6837  ................
	defb 01eh,000h,0fah,016h,0ffh,002h,016h,000h,0fbh,036h,0ffh,003h,036h,000h,0fbh,01ah	; 6847  .........6..6...
	defb 0ffh,003h,01ah,000h,0fbh,086h,0ffh,003h,086h,000h,0fah,08bh,07fh,002h,08bh,000h	; 6857  ................
	defb 0fah,042h,0bfh,002h,042h,080h,0fah,034h,0bfh,002h,034h,080h,0fah,01fh,07fh,002h	; 6867  .B..B..4..4.....
	defb 01fh,000h,0f4h,004h,0ffh,004h,004h,000h,0f4h,00dh,0ffh,004h,00ch,000h,0f4h,01dh	; 6877  ................
	defb 0ffh,004h,01ch,000h,0e8h,075h,0ffh,008h,074h,000h,0e9h,0c5h,0ffh,009h,0c4h,000h	; 6887  .....u..t.......
	defb 0f7h,00eh,0ffh,007h,00eh,000h,0f9h,00eh,0ffh,001h,00eh,000h,0fdh,00eh,0ffh,001h	; 6897  ................
	defb 00eh,000h,0fdh,01ah,0ffh,001h,01ah,000h,0fbh,09ah,0ffh,003h,09ah,000h,0fbh,011h	; 68a7  ................
	defb 07fh,003h,011h,000h,0f6h,031h,07fh,006h,031h,000h,0edh,039h,07fh,00dh,039h,000h	; 68b7  .....1..1..9..9.
	defb 0e8h,051h,07fh,008h,051h,000h,0d8h,051h,07fh,018h,051h,000h,0b0h,091h,07fh,030h	; 68c7  .Q..Q..Q..Q....0
	defb 091h,000h,061h,068h,09fh,061h,008h,080h,072h,0e8h,0efh,072h,008h,0e0h,07dh,0ebh	; 68d7  ..ah.a..r..r..}.
	defb 0efh,07ch,00bh,0e0h,09eh,0efh,0dfh,01eh,00fh,0c0h,0eeh,0eeh,03fh,00eh,00eh,000h	; 68e7  .|..........?...
	defb 0fdh,0f7h,0ffh,001h,0f0h,000h,0fdh,077h,0ffh,001h,070h,000h,0fdh,0f7h,0ffh,001h	; 68f7  .......w..p.....
	defb 0f0h,000h,0fdh,077h,0ffh,001h,070h,000h,0fdh,077h,0ffh,001h,070h,000h,0fdh,0e3h	; 6907  ...w..p..w..p...
	defb 0ffh,001h,0e0h,000h,0fbh,0fdh,0ffh,003h,0fch,000h,0fdh,05bh,0ffh,001h,058h,000h	; 6917  ...........[..X.
	defb 0fah,045h,0ffh,002h,044h,000h,0fah,0bdh,0ffh,002h,0bch,000h,0fdh,0cbh,0ffh,001h	; 6927  .E..D...........
	defb 0c8h,000h,0fbh,07bh,0ffh,003h,078h,000h,0fbh,0d7h,0ffh,003h,0d0h,000h,0fah,04bh	; 6937  ...{..x........K
	defb 0ffh,002h,048h,000h,0f4h,02bh,0ffh,004h,028h,000h,0f4h,035h,0ffh,004h,034h,000h	; 6947  ..H..+..(..5..4.
	defb 0f4h,06dh,0ffh,004h,06ch,000h,0f4h,02dh,0ffh,004h,02ch,000h,0f4h,026h,0ffh,004h	; 6957  .m..l..-..,..&..
	defb 026h,000h,0fah,066h,0ffh,002h,066h,000h,0fah,032h,0ffh,002h,032h,000h,0fah,05ah	; 6967  &..f..f..2..2..Z
	defb 0ffh,002h,05ah,000h,0fbh,00eh,0ffh,003h,00eh,000h,0fbh,006h,0ffh,003h,006h,000h	; 6977  ..Z.............
	defb 0fah,0cah,0ffh,002h,0cah,000h,0fah,032h,0ffh,002h,032h,000h,0f4h,00eh,0ffh,004h	; 6987  .......2..2.....
	defb 00eh,000h,0f4h,006h,0ffh,004h,006h,000h,0f4h,00dh,0ffh,004h,00ch,000h,0f4h,07dh	; 6997  ...............}
	defb 0ffh,004h,07ch,000h,0f5h,0c5h,0ffh,005h,0c4h,000h,0fbh,002h,0ffh,003h,002h,000h	; 69a7  ..|.............
	defb 0fdh,082h,0ffh,001h,082h,000h,0feh,082h,0ffh,000h,082h,000h,0feh,0c1h,07fh,000h	; 69b7  ................
	defb 0c1h,000h,0ffh,061h,07fh,000h,061h,000h,0ffh,071h,07fh,000h,071h,000h,0ffh,061h	; 69c7  ...a..a..q..q..a
	defb 07fh,000h,061h,000h,0ffh,042h,0ffh,000h,042h,000h,0feh,0c2h,0ffh,000h,0c2h,000h	; 69d7  ..a..B..B.......
	defb 0feh,086h,0ffh,000h,086h,000h,0feh,086h,0ffh,000h,086h,000h,0fdh,00ah,0ffh,001h	; 69e7  ................
	defb 00ah,000h,0fbh,0ddh,0ffh,003h,0dch,000h,0fbh,0f5h,0ffh,003h,0f4h,000h,0fch,0f8h	; 69f7  ................
	defb 0ffh,000h,0f8h,000h,0ffh,03bh,07fh,000h,03bh,000h,0ffh,0c7h,07fh,000h,007h,000h	; 6a07  .....;..;.......
	defb 0feh,00fh,0ffh,000h,000h,000h,0fdh,0f7h,0ffh,001h,0f0h,000h,0fdh,077h,0ffh,001h	; 6a17  .............w..
	defb 070h,000h,0fdh,0f7h,0ffh,001h,0f0h,000h,0fdh,077h,0ffh,001h,070h,000h,0fdh,077h	; 6a27  p........w..p..w
	defb 0ffh,001h,070h,000h,0fdh,0e3h,0ffh,001h,0e0h,000h,0fbh,0fdh,0ffh,003h,0fch,000h	; 6a37  ..p.............
	defb 0fdh,05bh,0ffh,001h,058h,000h,0fah,045h,0ffh,002h,044h,000h,0fah,0bdh,0ffh,002h	; 6a47  .[..X..E..D.....
	defb 0bch,000h,0fdh,0cbh,0ffh,001h,0c8h,000h,0fbh,07bh,0ffh,003h,078h,000h,0fbh,0d7h	; 6a57  .........{..x...
	defb 0ffh,003h,0d0h,000h,0f4h,0d7h,0ffh,004h,0d0h,000h,0e8h,06bh,0ffh,008h,068h,000h	; 6a67  ...........k..h.
	defb 0e8h,05bh,0ffh,008h,058h,000h,0d0h,05bh,0ffh,010h,058h,000h,0d0h,00dh,0ffh,010h	; 6a77  .[..X..[..X.....
	defb 00ch,000h,0d0h,08dh,0ffh,010h,08ch,000h,0d0h,086h,0ffh,010h,086h,000h,0d1h,087h	; 6a87  ................
	defb 07fh,011h,087h,000h,0d0h,086h,0bfh,010h,086h,080h,0e9h,04eh,0bfh,009h,04eh,080h	; 6a97  ...........N..N.
	defb 0e8h,067h,07fh,008h,067h,000h,0f4h,034h,0ffh,004h,034h,000h,0f6h,035h,0ffh,006h	; 6aa7  .g..g..4..4..5..
	defb 034h,000h,0f5h,055h,0ffh,005h,054h,000h,0f5h,09dh,0ffh,005h,09ch,000h,0f4h,0fdh	; 6ab7  4..U..T.........
	defb 0ffh,004h,0fch,000h,0f4h,075h,0ffh,004h,074h,000h,0e9h,0c2h,0ffh,009h,0c2h,000h	; 6ac7  .....u..t.......
	defb 0f7h,002h,0ffh,007h,002h,000h,0f9h,081h,07fh,001h,081h,000h,0fdh,0c1h,07fh,001h	; 6ad7  ................
	defb 0c1h,000h,0fdh,060h,0bfh,001h,060h,080h,0fdh,0a8h,0bfh,001h,0a8h,080h,0fdh,014h	; 6ae7  ...`..`.........
	defb 05fh,001h,014h,040h,0fdh,018h,05fh,001h,018h,040h,0fah,014h,05fh,002h,014h,040h	; 6af7  _..@.._..@.._..@
	defb 0fah,014h,05fh,002h,014h,040h,0f4h,024h,02fh,004h,024h,020h,0f4h,054h,02fh,004h	; 6b07  .._..@.$/.$ .T/.
	defb 044h,020h,0e8h,05ah,02fh,008h,042h,020h,0dch,0bah,02fh,01ch,082h,020h,0deh,0bah	; 6b17  D .Z/.B ../.. ..
	defb 0f7h,01eh,082h,0f0h,0e7h,0dbh,0f7h,007h,0c3h,0f0h,0f9h,0dbh,08fh,001h,0c3h,080h	; 6b27  ................
	defb 0fdh,0f7h,0ffh,001h,0f0h,000h,0fdh,077h,0ffh,001h,070h,000h,0fdh,0f7h,0ffh,001h	; 6b37  .......w..p.....
	defb 0f0h,000h,0fdh,077h,0ffh,001h,070h,000h,0fdh,077h,0ffh,001h,070h,000h,0fdh,0e3h	; 6b47  ...w..p..w..p...
	defb 0ffh,001h,0e0h,000h,0fbh,0fdh,0ffh,003h,0fch,000h,0fdh,05bh,0ffh,001h,058h,000h	; 6b57  ...........[..X.
	defb 0fah,045h,0ffh,002h,044h,000h,0fah,0bdh,0ffh,002h,0bch,000h,0fdh,0cbh,0ffh,001h	; 6b67  .E..D...........
	defb 0c8h,000h,0fbh,07bh,0ffh,003h,078h,000h,0fbh,0d7h,0ffh,003h,0d0h,000h,0fah,04bh	; 6b77  ...{..x........K
	defb 0ffh,002h,048h,000h,0f6h,02bh,0ffh,006h,028h,000h,0f4h,035h,0ffh,004h,034h,000h	; 6b87  ..H..+..(..5..4.
	defb 0f4h,02dh,0ffh,004h,02ch,000h,0f4h,02dh,0ffh,004h,02ch,000h,0f4h,066h,0ffh,004h	; 6b97  .-..,..-..,..f..
	defb 066h,000h,0f4h,022h,0ffh,004h,022h,000h,0f4h,062h,0ffh,004h,062h,000h,0fah,022h	; 6ba7  f..".."..b..b.."
	defb 0ffh,002h,022h,000h,0fah,026h,0ffh,002h,026h,000h,0fah,012h,0ffh,002h,012h,000h	; 6bb7  .."..&..&.......
	defb 0fbh,00ah,0ffh,003h,00ah,000h,0fbh,01ah,0ffh,003h,01ah,000h,0fah,0adh,0ffh,002h	; 6bc7  ................
	defb 0ach,000h,0fah,045h,0ffh,002h,044h,000h,0f4h,02eh,0ffh,004h,02eh,000h,0f4h,03eh	; 6bd7  ...E..D........>
	defb 0ffh,004h,03eh,000h,0ech,0e7h,07fh,00ch,0e7h,000h,0efh,085h,07fh,00fh,085h,000h	; 6be7  ..>.............
	defb 0f1h,005h,0bfh,001h,005h,080h,0fdh,004h,0bfh,001h,004h,080h,0feh,084h,0bfh,000h	; 6bf7  ................
	defb 084h,080h,0feh,085h,07fh,000h,085h,000h,0feh,083h,07fh,000h,083h,000h,0feh,0c2h	; 6c07  ................
	defb 0ffh,000h,0c2h,000h,0fdh,062h,0ffh,001h,062h,000h,0fah,042h,0ffh,002h,042h,000h	; 6c17  .....b..b..B..B.
	defb 0f6h,042h,0ffh,006h,042h,000h,0f7h,042h,0ffh,007h,042h,000h,0f9h,0c2h,0ffh,001h	; 6c27  .B..B..B..B.....
	defb 0c2h,000h,0fdh,0c2h,0ffh,001h,0c2h,000h,0feh,0c2h,0ffh,000h,0c2h,000h,0ffh,062h	; 6c37  ...............b
	defb 0ffh,000h,062h,000h,0ffh,07fh,07fh,000h,07fh,000h,0ffh,06fh,07fh,000h,06fh,000h	; 6c47  ..b........o..o.

; ----------------------------------------------------------------------
; DATOS salon: Los puntos: el sillon, la chimenea y la ventana
;   0x6c57..0x7c17  (4032 bytes)
DATA_salon:
	defb 0f5h,0fdh,003h,081h,040h,006h,015h,0bfh,020h,07eh,0c1h,041h,00bh,0c1h,07ah,017h	; 6c57  ....@... ~.A..z.
	defb 0a7h,0ffh,0ffh,0ffh,0ffh,0fbh,0bbh,0ffh,0ffh,0efh,0ffh,0fah,078h,0beh,003h,0c2h	; 6c67  ............x...
	defb 080h,00fh,000h,000h,070h,07eh,0a0h,082h,093h,0a0h,0bch,00fh,0cfh,0ffh,0ffh,0ffh	; 6c77  ....p~..........
	defb 0ffh,0fbh,0ffh,0ddh,0dfh,07eh,0f7h,0edh,0d0h,0fdh,003h,081h,000h,07fh,0ffh,0ffh	; 6c87  .....~..........
	defb 0eah,07eh,0c0h,043h,00bh,0c1h,07ah,017h,097h,0ffh,0ffh,0ffh,0ffh,0feh,0eeh,0feh	; 6c97  .~.C..z.........
	defb 0ffh,0b5h,0efh,0f6h,0e9h,0feh,003h,042h,000h,07fh,0ffh,0ffh,0f5h,07fh,0a0h,082h	; 6ca7  .......B........
	defb 003h,0a0h,0bch,02fh,0cfh,0ffh,0ffh,0ffh,0ffh,0fbh,07fh,0f7h,0ffh,0ffh,0ffh,0ffh	; 6cb7  .../............
	defb 050h,0fdh,006h,085h,000h,00fh,000h,000h,068h,07fh,0c0h,001h,003h,041h,07ah,01fh	; 6cc7  P.......h....Az.
	defb 08fh,0ffh,0ffh,0ffh,0ffh,0f7h,0ffh,0bfh,07dh,0ebh,0beh,0fah,0e9h,0fah,007h,002h	; 6cd7  ........}.......
	defb 000h,006h,050h,031h,033h,07fh,0a0h,000h,083h,0a0h,0bch,02fh,0c7h,0ffh,0ffh,0ffh	; 6ce7  ..P13....../....
	defb 0ffh,0fdh,0fdh,0ffh,0efh,0f7h,077h,0fdh,0e0h,0bch,006h,000h,000h,006h,044h,07ah	; 6cf7  ......w.......Dz
	defb 0b6h,07fh,0c0h,001h,003h,0d1h,07ah,01fh,0cfh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0feh	; 6d07  ......z.........
	defb 0dbh,0bfh,0ffh,05bh,051h,0fah,005h,002h,000h,006h,042h,0b9h,035h,03fh,060h,000h	; 6d17  ...[Q.....B.5?`.
	defb 003h,0a0h,0bch,02fh,08fh,0ffh,0ffh,0ffh,0ffh,0f7h,0dfh,0efh,065h,07fh,0dah,0afh	; 6d27  .../........e...
	defb 0e2h,0fch,006h,000h,001h,006h,015h,0f4h,030h,03fh,040h,001h,003h,0d1h,07ah,01fh	; 6d37  ........0?@...z.
	defb 0c7h,0ffh,0ffh,0ffh,0ffh,0fbh,02fh,0bfh,0f3h,0ffh,0ech,03ah,065h,0bah,00ch,004h	; 6d47  ....../....:e...
	defb 001h,006h,002h,0a8h,030h,03fh,020h,000h,003h,0a0h,0bch,02fh,08bh,0ffh,0ffh,0ffh	; 6d57  ....0? ..../....
	defb 0ffh,0feh,09dh,06dh,0dfh,07fh,0feh,0f7h,0d2h,0fch,008h,000h,001h,006h,004h,000h	; 6d67  ...m............
	defb 030h,03fh,040h,020h,083h,0c1h,07ah,01fh,0cfh,0ffh,0ffh,0ffh,0ffh,0ffh,0efh,097h	; 6d77  0?@ ..z.........
	defb 0bah,0bdh,0ebh,0abh,060h,0f8h,004h,000h,003h,006h,000h,000h,030h,01fh,020h,000h	; 6d87  ....`.......0. .
	defb 003h,0e0h,0bch,00fh,08fh,0ffh,0ffh,0ffh,0ffh,0f7h,057h,0cfh,077h,0afh,0fdh,07dh	; 6d97  ..........W.w..}
	defb 0e2h,0b4h,008h,000h,043h,006h,058h,000h,0b4h,09fh,000h,000h,003h,0c1h,07ah,01fh	; 6da7  ....C.X.......z.
	defb 08fh,0ffh,0ffh,0ffh,0ffh,0fbh,0feh,0fbh,0bfh,0d3h,06bh,0ffh,050h,0f8h,000h,001h	; 6db7  ..........k.P...
	defb 003h,006h,007h,04bh,031h,05fh,010h,008h,003h,0a0h,0fch,01fh,0c7h,0ffh,0ffh,0ffh	; 6dc7  ...K1_..........
	defb 0ffh,0f7h,0bdh,0deh,0f5h,078h,0b7h,0d7h,0e1h,0b0h,000h,002h,087h,006h,000h,016h	; 6dd7  .....x..........
	defb 030h,00fh,008h,000h,003h,0c1h,07ah,03fh,0cfh,0ffh,0ffh,0ffh,0ffh,0fbh,05ah,0bbh	; 6de7  0.....z?......Z.
	defb 0aeh,0aeh,07fh,07ah,050h,0b8h,000h,000h,007h,006h,000h,078h,030h,00eh,010h,000h	; 6df7  ...zP......x0...
	defb 003h,0e4h,0fch,01fh,0c7h,0ffh,0ffh,0ffh,0ffh,0fdh,0f7h,0d7h,055h,0f5h,0dbh,0b4h	; 6e07  ............U...
	defb 0e0h,0f4h,040h,000h,007h,006h,000h,000h,030h,007h,0f7h,000h,003h,0c1h,05ah,01fh	; 6e17  ..@.....0.....Z.
	defb 08fh,0ffh,0ffh,0ffh,0ffh,0eeh,0abh,0ebh,0ebh,0fah,0aeh,0e1h,051h,0b8h,000h,000h	; 6e27  ............Q...
	defb 00fh,006h,000h,000h,030h,007h,0ffh,000h,003h,0a4h,0fch,03fh,0c7h,0ffh,0ffh,0ffh	; 6e37  ....0......?....
	defb 0ffh,0fdh,076h,0f7h,0f5h,0ffh,057h,05fh,0e0h,0f0h,004h,000h,00fh,006h,000h,000h	; 6e47  ..v...W_........
	defb 030h,007h,0feh,000h,083h,0c1h,07ah,05fh,04fh,0ffh,0ffh,0ffh,0ffh,0f6h,0fbh,02fh	; 6e57  0.....z_O....../
	defb 0fbh,0ffh,0afh,0aah,054h,0b8h,088h,000h,01fh,006h,000h,000h,030h,003h,0ffh,000h	; 6e67  ....T.......0...
	defb 003h,0e0h,0fch,03fh,08fh,0ffh,0ffh,0ffh,0ffh,0ddh,0fdh,0dfh,06bh,06fh,03ah,0ddh	; 6e77  ...?........ko:.
	defb 0e0h,0f1h,004h,000h,01fh,006h,008h,000h,030h,003h,0deh,081h,003h,0d1h,05ah,01fh	; 6e87  ........0.....Z.
	defb 0c7h,0ffh,0ffh,0ffh,0ffh,0fbh,0fah,0b7h,0dfh,0f5h,0b5h,0beh,040h,0f8h,08ch,008h	; 6e97  ............@...
	defb 03fh,006h,008h,000h,030h,001h,0feh,040h,041h,0a0h,0fch,03fh,08fh,0ffh,0ffh,0ffh	; 6ea7  ?...0..@A..?....
	defb 0ffh,0d7h,0edh,06ah,0bbh,05dh,023h,03fh,0e0h,0b1h,014h,010h,07fh,006h,008h,000h	; 6eb7  ...j.]#?........
	defb 030h,001h,0eeh,080h,081h,0d1h,074h,05fh,0cfh,0ffh,0ffh,0ffh,0ffh,0ebh,07eh,0bch	; 6ec7  0.....t_......~.
	defb 064h,0a2h,05dh,07fh,0d0h,0b0h,00ch,008h,07fh,006h,018h,000h,030h,000h,0feh,041h	; 6ed7  d.].........0..A
	defb 041h,0a0h,0fah,03fh,0c7h,0ffh,0ffh,0ffh,0ffh,0d7h,0bfh,05bh,0cch,065h,004h,0f7h	; 6ee7  A..?.......[.e..
	defb 064h,0d1h,014h,010h,000h,006h,018h,000h,030h,000h,06eh,080h,0a1h,0c0h,074h,05fh	; 6ef7  d.......0.n...t_
	defb 04fh,0ffh,0ffh,0ffh,0ffh,0eah,06ah,0fch,09eh,099h,0f1h,05fh,0d2h,0b2h,008h,021h	; 6f07  O.....j...._...!
	defb 028h,006h,018h,000h,030h,000h,077h,0c0h,041h,0e2h,0bah,03fh,0c7h,0ffh,0ffh,0ffh	; 6f17  (...0.w.A..?....
	defb 0ffh,0bdh,055h,0d7h,06dh,043h,0fdh,02bh,0e0h,0d0h,008h,043h,028h,006h,03ch,000h	; 6f27  ..U.mC.+...C(.<.
	defb 030h,000h,03bh,0a0h,081h,0c0h,07ch,01fh,08fh,0ffh,0ffh,0ffh,0ffh,0ffh,087h,069h	; 6f37  0.;...|........i
	defb 0b9h,007h,0fch,086h,050h,0bah,018h,0a7h,07ch,006h,03ch,000h,030h,000h,017h,0c0h	; 6f47  ....P...|.<.0...
	defb 041h,0a2h,03eh,03fh,0cfh,0ffh,0ffh,0ffh,0ffh,0bdh,0fdh,0e0h,097h,017h,0beh,0f9h	; 6f57  A.>?............
	defb 0e0h,0dch,008h,04fh,07ch,006h,07eh,000h,030h,000h,01bh,0e0h,081h,0c1h,06ch,01fh	; 6f67  ...O|.~.0.....l.
	defb 0c7h,0ffh,0ffh,0ffh,0ffh,056h,0afh,0b4h,0c8h,04dh,0eeh,048h,040h,0cah,018h,09fh	; 6f77  .....V...M.H@...
	defb 038h,006h,0ffh,000h,030h,000h,00dh,050h,041h,0e0h,0bch,01fh,0cfh,0ffh,0ffh,0ffh	; 6f87  8...0..PA.......
	defb 0ffh,024h,055h,0e1h,093h,08ah,0fdh,039h,0c4h,09ch,029h,01fh,038h,006h,0ffh,000h	; 6f97  .$U....9..).8...
	defb 030h,000h,00fh,060h,081h,0d1h,07ah,03fh,08fh,0ffh,0ffh,0ffh,0ffh,089h,0fah,0d7h	; 6fa7  0..`..z?........
	defb 00dh,04ch,054h,07eh,0e8h,088h,018h,03fh,038h,006h,07eh,000h,030h,000h,007h,060h	; 6fb7  .LT~...?8.~.0..`
	defb 041h,0a0h,0bch,05fh,0d7h,0ffh,0ffh,0ffh,0ffh,033h,0c9h,0ach,0e6h,0a3h,02ah,0feh	; 6fc7  A.._.....3....*.
	defb 054h,0d8h,028h,07fh,020h,006h,05ah,000h,030h,000h,0fch,030h,021h,0d0h,07eh,03fh	; 6fd7  T.(. .Z.0..0!.~?
	defb 08fh,0ffh,0ffh,0ffh,0feh,0eeh,0aeh,079h,013h,028h,0f9h,07fh,0e8h,0a8h,010h,0ffh	; 6fe7  .......y.(......
	defb 0feh,006h,05ah,000h,030h,004h,0feh,030h,041h,0e0h,0bdh,05fh,047h,0ffh,0ffh,0ffh	; 6ff7  ..Z.0..0A.._G...
	defb 0ffh,0dfh,046h,0c1h,03dh,0d0h,003h,0e5h,050h,0d8h,030h,0bfh,0ffh,006h,0feh,0d8h	; 7007  ..F.=...P.0.....
	defb 030h,005h,0ffh,018h,061h,0d0h,05eh,03fh,08fh,0ffh,0ffh,0ffh,0feh,00bh,091h,026h	; 7017  0...a.^?.......&
	defb 0ffh,007h,0eah,0aeh,068h,098h,051h,03fh,0ffh,006h,0ffh,0f8h,030h,01fh,0ffh,098h	; 7027  ....h.Q?....0...
	defb 041h,0e0h,0bdh,01fh,0c7h,0ffh,0ffh,0ffh,0fdh,0ddh,042h,089h,0ffh,087h,0f3h,010h	; 7037  A.........B.....
	defb 0d0h,08ch,0b3h,0bfh,0ffh,006h,0ffh,0fch,030h,03fh,0ffh,0cch,061h,0d0h,05eh,03fh	; 7047  ........0?..a.^?
	defb 08fh,0ffh,0ffh,0ffh,0ffh,0e7h,085h,00bh,0c7h,0cah,0f9h,0e9h,060h,098h,063h,03fh	; 7057  ............`.c?
	defb 0ffh,006h,0ffh,0feh,030h,07fh,0ffh,0f6h,031h,0a8h,03eh,01fh,047h,0ffh,0ffh,0ffh	; 7067  ....0...1.>.G...
	defb 0feh,0b7h,06eh,067h,099h,0cdh,0d0h,013h,0d0h,0d8h,0efh,03fh,0ffh,006h,0ffh,0ffh	; 7077  ..ng.......?....
	defb 030h,0ffh,0ffh,0dfh,021h,0d0h,05dh,01fh,08fh,0ffh,0ffh,0ffh,0f9h,072h,0f1h,0b6h	; 7087  0...!.]......r..
	defb 034h,0f8h,0bbh,043h,0e0h,08ch,0fah,01fh,0ffh,00fh,0ffh,0ffh,078h,0ffh,0ffh,0f7h	; 7097  4..C........x...
	defb 0f9h,0e8h,03eh,03fh,04fh,0ffh,0ffh,0ffh,0fah,051h,007h,05fh,07eh,0f5h,053h,093h	; 70a7  ..>?O....Q._~.S.
	defb 050h,09fh,0ach,000h,000h,000h,000h,000h,000h,000h,016h,0fch,09fh,0e0h,05ch,01fh	; 70b7  P.............\.
	defb 085h,0ffh,0ffh,0ffh,0f5h,0a7h,08dh,01eh,062h,0f8h,097h,06ah,060h,0deh,0f6h,01fh	; 70c7  ........b..j`...
	defb 0ffh,0f0h,0ffh,0ffh,087h,0ffh,0ffh,0efh,0f7h,0e0h,03dh,03fh,0cfh,0ffh,0ffh,0ffh	; 70d7  ..........=?....
	defb 0ffh,00fh,0e6h,0bch,0b9h,07fh,035h,0f9h,0d0h,0afh,0e7h,03fh,0ffh,0f9h,0ffh,0ffh	; 70e7  ......5....?....
	defb 0cfh,0ffh,0ffh,0deh,0ffh,0d0h,05eh,01fh,087h,0ffh,0ffh,0ffh,0efh,097h,053h,0fdh	; 70f7  ......^.......S.
	defb 0b5h,0b1h,0e7h,0a8h,060h,09fh,0c7h,03fh,0ffh,0f9h,0ffh,0ffh,0cfh,0ffh,0ffh,0cdh	; 7107  ....`..?........
	defb 07dh,0e0h,0bdh,01fh,0cdh,0ffh,0ffh,0ffh,0d5h,0bah,090h,01eh,0a9h,070h,005h,059h	; 7117  }............p.Y
	defb 0d0h,0dfh,0c7h,03fh,0ffh,0f9h,0ffh,0ffh,0cfh,0ffh,0ffh,0ceh,0bbh,0e0h,05eh,03fh	; 7127  ...?..........^?
	defb 0c7h,0ffh,0ffh,0ffh,0cbh,0b5h,033h,0bfh,0d1h,0ffh,00eh,032h,0e1h,0cch,0d7h,03fh	; 7137  ......3....2...?
	defb 0ffh,0f9h,0ffh,0ffh,0cfh,0ffh,0ffh,0dch,03dh,0d0h,03dh,01fh,08fh,0ffh,0ffh,0ffh	; 7147  ........=.=.....
	defb 0a1h,028h,067h,07fh,042h,07ch,0cbh,0e6h,050h,09eh,0e7h,03fh,0ffh,0f9h,0ffh,0ffh	; 7157  .(g.B|..P..?....
	defb 0cfh,0ffh,0ffh,0c8h,039h,0e8h,05eh,03fh,047h,0ffh,0ffh,0f7h,083h,010h,0c5h,0fah	; 7167  ....9.^?G.......
	defb 0bdh,01fh,027h,005h,0e0h,0ceh,0d7h,03fh,0ffh,0f9h,0ffh,0ffh,0cfh,0ffh,0ffh,0f5h	; 7177  ..'....?........
	defb 032h,0d0h,0beh,01fh,08fh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0f4h,000h,007h,0ffh,0ffh	; 7187  2...............
	defb 0d0h,096h,0e7h,03fh,0ffh,0f9h,0ffh,0ffh,0ffh,0ffh,0ffh,0eeh,039h,0e0h,05ch,03fh	; 7197  ...?........9.\?
	defb 08fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,060h,0ceh,0d7h,03fh	; 71a7  ............`..?
	defb 0ffh,0f9h,0ffh,0ffh,005h,0ffh,0ffh,0edh,032h,0e8h,03dh,03fh,0c7h,0ffh,0ffh,040h	; 71b7  ........2.=?...@
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0d0h,0d6h,0a7h,03fh,0ffh,0f9h,0ffh,0f8h	; 71c7  ...........?....
	defb 00fh,0ffh,0ffh,0eeh,099h,0d0h,05eh,01fh,08dh,0ffh,0ffh,0a9h,036h,0a5h,0b5h,0f5h	; 71d7  ......^.....6...
	defb 05ah,0a6h,094h,02ch,060h,0ceh,097h,03fh,0ffh,0f9h,0ffh,0e4h,030h,07fh,0ffh,0edh	; 71e7  Z..,`..?....0...
	defb 014h,0e0h,03dh,03eh,0c7h,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 71f7  ..=>............
	defb 0e8h,0c6h,027h,03fh,0ffh,0f9h,0ffh,0d0h,0c0h,0bfh,0ffh,0eeh,099h,0d0h,05ah,01fh	; 7207  ..'?..........Z.
	defb 0c5h,0ffh,0ffh,0cdh,0b3h,06ch,055h,0edh,0b6h,00bh,05dh,0aeh,0d0h,08fh,017h,03fh	; 7217  .....lU...]....?
	defb 0ffh,0f9h,0ffh,0a1h,0fch,01fh,0ffh,0ffh,015h,0e8h,03dh,03eh,08fh,0ffh,0ffh,000h	; 7227  ..........=>....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,068h,0c6h,087h,03fh,0ffh,0f9h,0ffh,080h	; 7237  ........h..?....
	defb 003h,0ffh,0feh,001h,098h,0f4h,05ch,01fh,0cfh,0ffh,0ffh,000h,000h,000h,000h,000h	; 7247  ......\.........
	defb 000h,000h,000h,000h,0d0h,08fh,007h,03fh,0ffh,0f9h,0ffh,000h,000h,007h,0f0h,00fh	; 7257  .......?........
	defb 0d4h,068h,03ah,02fh,0c7h,0ffh,0ffh,080h,000h,000h,000h,000h,000h,000h,000h,000h	; 7267  .h:/............
	defb 068h,0d7h,087h,03fh,0ffh,0f9h,0ffh,080h,000h,000h,000h,030h,018h,0f0h,05ch,01fh	; 7277  h..?.......0..\.
	defb 087h,0ffh,0ffh,080h,000h,000h,000h,000h,000h,000h,000h,000h,0c4h,0cfh,007h,03fh	; 7287  ...............?
	defb 0ffh,0f9h,0ffh,055h,000h,000h,000h,0c0h,00ch,0f0h,03ch,02fh,087h,0ffh,0ffh,080h	; 7297  ...U......</....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0e9h,097h,097h,03fh,0ffh,0f9h,0ffh,0aah	; 72a7  ...........?....
	defb 0aah,080h,001h,000h,008h,0a8h,05ah,01fh,04fh,0ffh,0ffh,080h,000h,000h,000h,000h	; 72b7  ......Z.O.......
	defb 000h,000h,000h,000h,0c4h,0cfh,047h,03fh,0ffh,0f9h,0ffh,055h,055h,054h,002h,000h	; 72c7  ......G?...UUT..
	defb 004h,074h,0bch,03fh,087h,0ffh,0ffh,0d6h,0d6h,0cah,0ebh,0b6h,0eeh,0d7h,0aah,0adh	; 72d7  .t.?............
	defb 060h,087h,097h,03fh,0ffh,0f9h,0ffh,0aah,0aah,0aah,0ach,000h,006h,068h,05ah,01fh	; 72e7  `..?.........hZ.
	defb 047h,0ffh,0ffh,0a9h,02bh,055h,055h,04ah,095h,0aah,055h,056h,0c8h,0cfh,043h,03fh	; 72f7  G...+UUJ..UV..C?
	defb 0ffh,0f9h,0ffh,055h,055h,055h,054h,000h,002h,0f0h,0bch,02fh,08fh,0ffh,0ffh,0ffh	; 7307  ...UUUT..../....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e5h,0a7h,087h,03fh,0ffh,0f9h,0ffh,0aah	; 7317  ...........?....
	defb 0aah,0aah,0aah,001h,003h,068h,07ch,01fh,0c7h,0ffh,0ffh,080h,000h,000h,000h,000h	; 7327  .....h|.........
	defb 000h,000h,000h,000h,050h,0cfh,017h,03fh,0ffh,0f9h,0ffh,055h,055h,055h,054h,000h	; 7337  ....P..?...UUUT.
	defb 083h,074h,0bah,03fh,08fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7347  .t.?............
	defb 0e1h,0a6h,0a7h,03fh,0ffh,0f9h,0ffh,0aah,0aah,0aah,0aah,000h,041h,0fah,07ch,01fh	; 7357  ...?........A.|.
	defb 047h,0ffh,0ffh,0ffh,0fdh,0f5h,001h,055h,0d5h,052h,0adh,0adh,0d0h,0cfh,013h,03fh	; 7367  G......U.R.....?
	defb 0ffh,0f9h,0ffh,0d5h,055h,055h,054h,000h,001h,0f4h,0bah,03fh,087h,0ffh,0ffh,0ffh	; 7377  ....UUT....?....
	defb 0efh,0dch,084h,00ah,0e8h,000h,000h,0dah,069h,0a6h,0a7h,03fh,0ffh,0f9h,0ffh,0aah	; 7387  ........i..?....
	defb 0aah,0aah,0aah,000h,011h,06bh,07ch,01fh,0cfh,0ffh,0ffh,0ffh,0b5h,0b3h,084h,040h	; 7397  .....k|........@
	defb 0c4h,000h,000h,026h,0d1h,0cbh,017h,03fh,0ffh,0f9h,0ffh,0d5h,055h,055h,054h,000h	; 73a7  ...&...?....UUT.
	defb 081h,0f0h,0bah,02fh,087h,0ffh,0ffh,0ffh,0feh,0eah,080h,085h,0a8h,020h,000h,040h	; 73b7  .../......... .@
	defb 0e1h,0a6h,027h,03fh,0ffh,0f9h,0ffh,0aah,0aah,0aah,0aah,001h,001h,0e9h,07ch,01fh	; 73c7  ..'?..........|.
	defb 04fh,0ffh,0ffh,0ffh,057h,073h,048h,004h,0c0h,0ach,000h,000h,051h,0c3h,017h,03fh	; 73d7  O...WsH.....Q..?
	defb 0ffh,0f9h,0ffh,0d5h,055h,055h,054h,000h,003h,070h,0bah,02fh,08fh,0ffh,0ffh,0ffh	; 73e7  ....UUT..p./....
	defb 0aah,0e3h,068h,080h,080h,044h,000h,040h,0e3h,0a6h,087h,03fh,0ffh,0f9h,0ffh,0aah	; 73f7  ..h..D.@...?....
	defb 0aah,0aah,0aah,000h,003h,0e5h,075h,017h,04fh,0ffh,0ffh,0ffh,0cdh,0d0h,000h,060h	; 7407  ......u.O......`
	defb 040h,080h,020h,000h,0d1h,0cbh,00fh,03fh,0ffh,0f9h,0ffh,0d5h,055h,055h,055h,000h	; 7417  @. ....?....UUU.
	defb 003h,0d8h,0bah,04fh,087h,0ffh,0ffh,0ffh,09ah,061h,005h,000h,081h,000h,000h,000h	; 7427  ...O.....a......
	defb 061h,0a7h,007h,0bfh,0ffh,0f9h,0ffh,0aah,0aah,0aah,0aah,000h,007h,0f5h,07ch,09fh	; 7437  a.............|.
	defb 0cfh,0ffh,0ffh,0ffh,0f7h,077h,030h,080h,080h,000h,000h,000h,0e5h,0cah,007h,03fh	; 7447  .....w0........?
	defb 0ffh,0f9h,0ffh,0d5h,055h,055h,055h,000h,007h,0e8h,07ah,00fh,087h,0ffh,0ffh,0ffh	; 7457  ....UUU...z.....
	defb 0fah,0b9h,020h,024h,004h,004h,0a0h,000h,0d1h,0a6h,013h,03fh,0ffh,0f9h,0ffh,0eah	; 7467  .. $.......?....
	defb 0aah,0aah,0aah,000h,00fh,0c5h,0bch,057h,0cfh,0ffh,0ffh,0ffh,0e1h,04eh,091h,040h	; 7477  .......W.....N.@
	defb 080h,018h,000h,000h,065h,0cbh,027h,0bfh,0ffh,0f9h,0ffh,0d5h,055h,055h,055h,000h	; 7487  ....e.'.....UUU.
	defb 00fh,0eeh,0fah,0bfh,0afh,0ffh,0ffh,0ffh,0d0h,058h,00eh,002h,008h,000h,020h,000h	; 7497  .........X.... .
	defb 0d9h,0a6h,013h,03fh,0ffh,0f9h,0ffh,0eah,0aah,0aah,0aah,000h,01fh,0fdh,077h,057h	; 74a7  ...?..........wW
	defb 0c5h,0ffh,0ffh,0ffh,0a8h,0d5h,040h,024h,083h,000h,00ch,000h,0e5h,0c3h,027h,0bfh	; 74b7  ......@$......'.
	defb 0ffh,0f9h,0ffh,0d5h,055h,055h,055h,000h,01fh,0f7h,0bah,0efh,0e7h,0ffh,0ffh,0ffh	; 74c7  ....UUU.........
	defb 0d4h,059h,005h,040h,08eh,000h,000h,000h,069h,0a6h,087h,000h,000h,000h,002h,06ah	; 74d7  .Y.@....i......j
	defb 0aah,0aah,0aah,000h,03fh,0fdh,077h,07fh,0c3h,0ffh,0ffh,0ffh,0e1h,05ch,090h,041h	; 74e7  ....?.w......\.A
	defb 080h,000h,003h,000h,0d1h,0cbh,003h,0ffh,0ffh,0ffh,0ffh,0d5h,05dh,055h,055h,000h	; 74f7  ............]UU.
	defb 03fh,0efh,0bbh,0dfh,0a7h,0ffh,0ffh,0ffh,0c8h,08fh,020h,004h,0e0h,070h,000h,000h	; 7507  ?......... ..p..
	defb 0e9h,0a7h,087h,000h,000h,000h,001h,0eah,0aah,0aah,0aah,080h,04fh,0eeh,0feh,0ffh	; 7517  ............O...
	defb 0e3h,0ffh,0ffh,0ffh,0a0h,080h,040h,040h,003h,088h,00ch,080h,071h,0cbh,003h,000h	; 7527  ......@@....q...
	defb 000h,000h,001h,0f5h,075h,055h,055h,000h,0bfh,0ffh,07fh,0dfh,0c7h,0ffh,0ffh,0ffh	; 7537  ....uUU.........
	defb 0d4h,0beh,040h,085h,082h,002h,0f3h,000h,0e1h,0a7h,086h,000h,000h,000h,001h,0eah	; 7547  ..@.............
	defb 0eah,0aah,0aah,080h,0afh,0fdh,0fbh,0ffh,0e7h,0ffh,0ffh,0ffh,0e1h,062h,020h,003h	; 7557  .............b .
	defb 084h,000h,000h,000h,0d3h,0c3h,043h,06dh,0b7h,0efh,0f7h,0f5h,075h,055h,055h,000h	; 7567  ......Cm....uUU.
	defb 0d7h,0ffh,0feh,0ffh,0ebh,0ffh,0ffh,0ffh,0dfh,060h,08ah,011h,080h,000h,000h,080h	; 7577  .........`......
	defb 061h,0a7h,086h,000h,000h,000h,001h,06ah,0eah,0aah,0aah,080h,0abh,0fdh,0ffh,0f7h	; 7587  a......j........
	defb 0c7h,0ffh,0ffh,0ffh,0e0h,0d1h,040h,000h,080h,000h,000h,040h,071h,0cbh,003h,0ffh	; 7597  ......@....@q...
	defb 0ffh,0fdh,0ffh,0b5h,0d5h,055h,055h,001h,0d3h,0ffh,0fbh,0ffh,0c7h,0ffh,0ffh,0ffh	; 75a7  .....UU.........
	defb 0d8h,0a0h,000h,018h,0c0h,0b0h,07ch,010h,0e1h,0a7h,083h,035h,075h,056h,0aah,0efh	; 75b7  ......|....5uV..
	defb 0eah,0aah,0aah,081h,0abh,0ffh,0fbh,0f7h,0e7h,0ffh,0ffh,0ffh,0f5h,0c5h,040h,000h	; 75c7  ..............@.
	defb 0a0h,005h,006h,080h,0d3h,0c3h,042h,000h,000h,028h,011h,077h,0d5h,055h,055h,001h	; 75d7  ......B..(.w.UU.
	defb 0d5h,0ffh,0ffh,0ffh,0b3h,0ffh,0ffh,0ffh,0a5h,0a9h,000h,0c0h,000h,000h,000h,000h	; 75e7  ................
	defb 061h,0a7h,083h,000h,000h,000h,000h,0bfh,0aah,0aah,0aah,081h,0a9h,0ffh,0ffh,0ffh	; 75f7  a...............
	defb 0f7h,0ffh,0ffh,0ffh,0d5h,040h,009h,0e0h,000h,000h,000h,000h,0d3h,0c3h,0c3h,020h	; 7607  .....@......... 
	defb 000h,000h,000h,05fh,0d5h,055h,055h,041h,055h,0ffh,0ffh,0ffh,0dfh,0ffh,0ffh,0ffh	; 7617  ..._.UUAU.......
	defb 0ebh,0a1h,091h,0e2h,010h,084h,021h,008h,0e5h,0a5h,081h,000h,000h,000h,000h,09fh	; 7627  ......!.........
	defb 0aah,0aah,0aah,081h,0a9h,0ffh,0ffh,0ffh,0fbh,0ffh,0ffh,0ffh,0dbh,041h,010h,0c2h	; 7637  .............A..
	defb 010h,084h,021h,008h,0d3h,0d3h,0c3h,000h,000h,040h,000h,05fh,0d5h,055h,055h,041h	; 7647  ..!......@._.UUA
	defb 0d4h,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0a9h,08ah,011h,0e7h,039h,0ceh,073h,09ch	; 7657  ............9.s.
	defb 0e5h,0a1h,081h,000h,000h,000h,008h,01fh,0aah,0aah,0aah,081h,0eah,0ffh,0ffh,0ffh	; 7667  ................
	defb 0ffh,0ffh,0ffh,0ffh,0d8h,0e5h,000h,0c2h,010h,084h,021h,008h,051h,0d3h,0c3h,000h	; 7677  ..........!.Q...
	defb 000h,000h,000h,01fh,0d5h,055h,055h,041h,0d4h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7687  .....UUA........
	defb 0e7h,039h,084h,0deh,0f7h,0bdh,0efh,07fh,0e1h,0a5h,081h,000h,000h,000h,000h,01fh	; 7697  .9..............
	defb 0aah,0aah,0aah,081h,0e8h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0edh,083h,040h,0ffh	; 76a7  ..............@.
	defb 0ffh,0ffh,0ffh,0ffh,041h,0d3h,083h,000h,000h,008h,000h,01fh,055h,055h,055h,041h	; 76b7  ....A.......UUUA
	defb 070h,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0dah,0e4h,000h,0c2h,010h,084h,025h,008h	; 76c7  p.............%.
	defb 0e1h,0a5h,0c5h,000h,000h,000h,000h,01fh,0aah,0aah,0aah,081h,0aah,0feh,00bh,01fh	; 76d7  ................
	defb 06fh,0f7h,0ffh,0ffh,0ddh,094h,044h,0c2h,034h,084h,025h,008h,0d1h,0c3h,0e3h,000h	; 76e7  o.....D.4.%.....
	defb 000h,000h,000h,00fh,055h,055h,055h,041h,0d5h,081h,01dh,00fh,0fbh,0ffh,0ffh,0ffh	; 76f7  ....UUUA........
	defb 0cfh,076h,088h,0c2h,014h,084h,029h,008h,0e1h,0a5h,0c5h,080h,000h,000h,010h,00fh	; 7707  .v....).........
	defb 0aah,0aah,0aah,081h,0afh,00ah,0a9h,00fh,0a9h,0beh,0bfh,0ffh,0f3h,084h,008h,0c2h	; 7717  ................
	defb 010h,084h,021h,008h,085h,0c2h,0e0h,080h,040h,000h,020h,00fh,055h,055h,055h,040h	; 7727  ..!.....@. .UUU@
	defb 0ddh,055h,055h,00fh,05eh,0f7h,0ffh,0ffh,0c8h,032h,011h,0feh,0f7h,0bdh,0efh,07bh	; 7737  .UU.^....2.....{
	defb 049h,0a5h,0d0h,088h,000h,000h,000h,00fh,0aah,0aah,0aah,0a0h,0ebh,0aah,0adh,0cfh	; 7747  I...............
	defb 0f7h,0aah,0b7h,0ffh,0e7h,048h,010h,0dfh,0ffh,0ffh,0ffh,0ffh,085h,0e2h,0a1h,08ch	; 7757  .....H..........
	defb 000h,080h,010h,00fh,055h,055h,055h,040h,0d5h,055h,056h,0ffh,0ddh,055h,05fh,0ffh	; 7767  ....UUU@.UV..U_.
	defb 0b4h,0a5h,019h,0e2h,014h,084h,021h,008h,00bh,0f4h,092h,0ffh,0bfh,0f4h,0fdh,00fh	; 7777  ......!.........
	defb 0aah,0aah,0aah,0a0h,0eah,0abh,0aeh,0c7h,0ffh,0ffh,0ffh,0ffh,0e0h,05ch,003h,0f2h	; 7787  .............\..
	defb 016h,084h,02fh,048h,013h,062h,0a7h,055h,05ah,0f2h,0a8h,00fh,055h,055h,055h,040h	; 7797  ../H.b.UZ...UUU@
	defb 0f5h,05fh,0ffh,001h,000h,000h,003h,0ffh,0dfh,0fah,001h,0e2h,012h,084h,03bh,048h	; 77a7  ._............;H
	defb 02bh,074h,0ffh,0aah,0a5h,020h,000h,00fh,0aah,0aah,0aah,0a0h,0fah,0feh,000h,000h	; 77b7  +t... ..........
	defb 0a9h,052h,0adh,0ffh,0a5h,082h,000h,0c2h,010h,084h,025h,008h,09bh,0a8h,0fdh,040h	; 77c7  .R........%....@
	defb 000h,000h,000h,00fh,0d5h,055h,055h,040h,0efh,080h,000h,000h,080h,000h,052h,0ffh	; 77d7  .....UU@......R.
	defb 002h,004h,000h,0feh,0f7h,0bdh,0efh,07bh,073h,051h,0cah,000h,000h,000h,000h,007h	; 77e7  .......{sQ......
	defb 0aah,0aah,0aah,0a0h,0f6h,000h,000h,000h,080h,000h,005h,07fh,000h,004h,000h,0ffh	; 77f7  ................
	defb 0ffh,0ffh,0ffh,0ffh,086h,00fh,0d0h,000h,000h,000h,000h,007h,0d5h,055h,055h,040h	; 7807  .............UU@
	defb 07fh,000h,000h,000h,080h,000h,000h,0ffh,0dbh,0f8h,000h,0c2h,010h,084h,021h,008h	; 7817  ..............!.
	defb 0fbh,0fah,080h,000h,000h,000h,000h,007h,0eah,0aah,0aah,0a0h,07ah,080h,000h,000h	; 7827  ............z...
	defb 080h,000h,000h,07fh,000h,0a8h,000h,0c2h,012h,094h,025h,008h,055h,055h,020h,000h	; 7837  ..........%.UU .
	defb 000h,000h,000h,007h,0d5h,055h,055h,050h,07bh,050h,000h,000h,080h,000h,000h,0bfh	; 7847  .....UUP{P......
	defb 080h,018h,001h,0c2h,010h,0ddh,039h,008h,0aah,0aah,080h,000h,000h,000h,000h,007h	; 7857  ......9.........
	defb 0eah,0aah,0aah,0a0h,07ah,0aah,0a7h,0c1h,000h,000h,000h,07fh,041h,008h,005h,0c2h	; 7867  ....z.......A...
	defb 010h,0c4h,0a1h,008h,055h,055h,040h,000h,000h,000h,000h,007h,0f5h,055h,055h,050h	; 7877  ....UU@......UUP
	defb 07fh,055h,058h,03fh,000h,000h,000h,02fh,084h,008h,029h,0feh,0f7h,0bdh,0efh,07bh	; 7887  .UX?.../..)....{
	defb 0aah,0aah,000h,000h,000h,000h,000h,007h,0eah,0aah,0aah,0a0h,077h,0afh,0f5h,003h	; 7897  ............w...
	defb 0ffh,0fch,000h,07fh,050h,08fh,000h,0ffh,0ffh,0ffh,0ffh,0ffh,055h,054h,080h,000h	; 78a7  ....P.......UT..
	defb 000h,000h,000h,007h,075h,055h,055h,050h,077h,0ffh,0e6h,0c5h,000h,003h,0f8h,007h	; 78b7  ....uUUPw.......
	defb 0ffh,078h,000h,0c2h,010h,084h,021h,038h,0aah,0a9h,000h,000h,000h,000h,000h,007h	; 78c7  .x....!8........
	defb 0fah,0aah,0aah,0a0h,06fh,0ffh,0c1h,04bh,004h,018h,00eh,000h,000h,000h,000h,0d0h	; 78d7  ....o..K........
	defb 002h,058h,0c8h,060h,055h,054h,000h,000h,000h,000h,000h,007h,05fh,055h,055h,050h	; 78e7  .X.`UT......_UUP
	defb 03fh,0e0h,0a0h,016h,004h,066h,003h,000h,000h,000h,001h,0e0h,005h,0b2h,0f4h,088h	; 78f7  ?....f..........
	defb 0aah,0aah,000h,000h,000h,000h,000h,003h,0afh,0eah,0aah,0a0h,000h,000h,050h,02ch	; 7907  ..............P,
	defb 00dh,099h,080h,080h,000h,000h,001h,0e0h,008h,0f1h,0bch,01ah,055h,050h,000h,000h	; 7917  ............UP..
	defb 000h,000h,000h,003h,055h,0fdh,055h,050h,000h,001h,07ah,058h,068h,08ch,060h,040h	; 7927  ....U.UP..zXh.`@
	defb 000h,000h,003h,030h,00ch,0efh,004h,074h,0aah,0a4h,000h,000h,000h,000h,000h,003h	; 7937  ...0...t........
	defb 0aah,0aeh,0eah,0a8h,000h,001h,087h,0b0h,0b9h,060h,070h,040h,000h,000h,003h,010h	; 7947  .........`p@....
	defb 006h,000h,000h,000h,055h,050h,000h,000h,000h,000h,000h,003h,055h,055h,055h,050h	; 7957  ....UP......UUUP
	defb 000h,001h,0f8h,0e0h,0f1h,0b9h,090h,0c0h,000h,000h,002h,020h,000h,000h,000h,000h	; 7967  ........... ....
	defb 0aah,0a0h,000h,000h,000h,000h,000h,003h,0aah,0aah,0aah,0a8h,000h,000h,0ffh,0c0h	; 7977  ................
	defb 060h,0eeh,063h,040h,000h,000h,003h,060h,000h,000h,000h,000h,055h,040h,000h,000h	; 7987  `.c@...`....U@..
	defb 000h,000h,000h,003h,055h,055h,055h,050h,000h,000h,0f6h,000h,000h,03bh,08ch,080h	; 7997  ....UUUP.....;..
	defb 000h,000h,003h,0c0h,000h,000h,000h,000h,0aah,0a0h,000h,000h,000h,000h,000h,003h	; 79a7  ................
	defb 0aah,0aah,0aah,0a8h,000h,000h,07dh,000h,000h,00eh,071h,000h,000h,000h,003h,000h	; 79b7  ......}...q.....
	defb 000h,000h,000h,000h,055h,000h,000h,000h,000h,000h,000h,003h,055h,055h,055h,050h	; 79c7  ....U.......UUUP
	defb 000h,000h,01fh,0e0h,000h,007h,0ceh,000h,000h,000h,007h,000h,000h,000h,000h,000h	; 79d7  ................
	defb 0aah,040h,000h,000h,000h,000h,000h,001h,0aah,0aah,0aah,0a8h,000h,000h,003h,0ffh	; 79e7  .@..............
	defb 0ffh,0fah,0f8h,000h,000h,000h,006h,010h,040h,000h,000h,000h,054h,000h,000h,000h	; 79f7  ........@...T...
	defb 000h,000h,000h,001h,055h,055h,055h,050h,000h,000h,000h,0ffh,0ffh,0ffh,080h,000h	; 7a07  ....UUUP........
	defb 000h,000h,007h,0ffh,082h,010h,000h,000h,0a9h,000h,000h,000h,000h,000h,000h,001h	; 7a17  ................
	defb 0aah,0aah,0aah,0a8h,000h,000h,000h,083h,0ffh,0f0h,000h,000h,000h,000h,00fh,0ffh	; 7a27  ................
	defb 0ffh,0f0h,042h,000h,054h,000h,000h,000h,000h,000h,000h,001h,055h,055h,055h,054h	; 7a37  ..B.T.......UUUT
	defb 000h,000h,000h,080h,07ah,080h,000h,000h,000h,000h,018h,021h,07fh,0ffh,0feh,010h	; 7a47  ....z......!....
	defb 0a8h,000h,000h,000h,000h,000h,000h,001h,0aah,0aah,0aah,0a8h,000h,000h,000h,080h	; 7a57  ................
	defb 074h,080h,000h,000h,000h,000h,018h,041h,004h,03fh,0ffh,0ffh,050h,000h,000h,000h	; 7a67  t......A.?..P...
	defb 000h,000h,000h,001h,055h,055h,055h,054h,000h,000h,000h,080h,039h,000h,000h,000h	; 7a77  ....UUUT....9...
	defb 000h,000h,030h,082h,008h,020h,087h,0ffh,0a8h,000h,000h,000h,000h,000h,000h,001h	; 7a87  ..0.. ..........
	defb 0eah,0aah,0aah,0a8h,000h,000h,000h,080h,01eh,000h,000h,000h,000h,000h,03fh,0feh	; 7a97  ..............?.
	defb 008h,020h,084h,010h,040h,000h,000h,000h,000h,000h,000h,000h,07fh,055h,055h,054h	; 7aa7  . ..@........UUT
	defb 000h,000h,000h,080h,00ch,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0c1h,004h,010h	; 7ab7  ................
	defb 0a0h,000h,000h,000h,000h,000h,000h,000h,06fh,0bah,0aah,0a8h,000h,000h,001h,000h	; 7ac7  ........o.......
	defb 012h,000h,000h,000h,000h,001h,0e1h,007h,0ffh,0ffh,0fch,010h,040h,000h,000h,000h	; 7ad7  ............@...
	defb 000h,000h,000h,000h,022h,0c7h,055h,054h,000h,000h,007h,000h,01ah,000h,000h,000h	; 7ae7  ....".UT........
	defb 000h,003h,0e2h,008h,010h,07fh,0ffh,0ffh,088h,000h,000h,000h,000h,000h,000h,000h	; 7af7  ................
	defb 03fh,080h,0ffh,0a8h,000h,0ffh,0fch,000h,00ch,000h,000h,000h,000h,003h,0c4h,008h	; 7b07  ?...............
	defb 020h,081h,007h,0ffh,050h,000h,000h,000h,000h,000h,000h,000h,03bh,000h,007h,0d4h	; 7b17   ...P.......;...
	defb 03fh,007h,0d8h,000h,012h,000h,000h,000h,000h,00fh,0ffh,0f0h,020h,082h,008h,010h	; 7b27  ?........... ...
	defb 080h,000h,000h,000h,000h,000h,000h,000h,017h,080h,07fh,0ffh,0c0h,003h,048h,000h	; 7b37  ..............H.
	defb 01fh,000h,000h,000h,000h,007h,0ffh,07fh,0ffh,082h,008h,020h,000h,000h,000h,000h	; 7b47  ........... ....
	defb 000h,000h,000h,000h,017h,087h,0ffh,0d9h,000h,001h,0f8h,000h,02dh,000h,000h,000h	; 7b57  ............-...
	defb 000h,006h,008h,035h,0f7h,0ffh,0f8h,020h,040h,000h,000h,000h,000h,000h,000h,000h	; 7b67  ...5... @.......
	defb 033h,07fh,0ffh,0ffh,000h,001h,070h,000h,02dh,000h,000h,000h,000h,00ch,010h,020h	; 7b77  3.....p.-...... 
	defb 041h,0d6h,0aeh,0fbh,080h,000h,000h,000h,000h,000h,000h,000h,0f9h,0ffh,0ffh,0dfh	; 7b87  A...............
	defb 0f8h,00fh,030h,000h,03dh,000h,000h,000h,000h,018h,020h,040h,081h,004h,00dh,075h	; 7b97  ..0.=..... @...u
	defb 000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0dfh,0ffh,0ffh,090h,002h	; 7ba7  ................
	defb 05eh,080h,000h,000h,000h,00ah,0edh,0c0h,082h,004h,010h,020h,000h,000h,000h,000h	; 7bb7  ^.......... ....
	defb 000h,000h,000h,03fh,0ffh,0ffh,0ffh,0cfh,0ffh,0ffh,0e0h,00dh,0beh,0c0h,000h,000h	; 7bc7  ...?............
	defb 000h,035h,056h,0abh,0aah,000h,010h,020h,000h,000h,000h,000h,000h,000h,003h,0ffh	; 7bd7  .5V.... ........
	defb 0ffh,0ffh,0ffh,0e7h,0ffh,0ffh,0c0h,00eh,07fh,020h,000h,000h,000h,060h,080h,095h	; 7be7  ......... ...`..
	defb 057h,056h,0b0h,020h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7bf7  WV. ............
	defb 0ffh,0feh,000h,007h,0f7h,0e0h,000h,040h,000h,0c1h,001h,001h,004h,0adh,055h,069h	; 7c07  .......@......Ui

; ----------------------------------------------------------------------
; DATOS colores_del_salon: -
;   0x7c17..0x7e0f  (504 bytes)
DATA_colores_del_salon:
	defb 018h,018h,018h,018h,018h,04dh,04dh,00fh,00dh,00bh,018h,018h,018h,018h,018h,018h	; 7c17  .....MM.........
	defb 018h,038h,038h,038h,038h,028h,028h,028h,028h,028h,028h,028h,018h,018h,018h,018h	; 7c27  .8888(((((((....
	defb 019h,04dh,04fh,047h,00dh,00bh,018h,018h,018h,018h,018h,018h,018h,038h,038h,038h	; 7c37  .MOG.........888
	defb 038h,028h,068h,038h,068h,038h,038h,068h,018h,018h,018h,019h,019h,04dh,048h,048h	; 7c47  8(h8h88h.....MHH
	defb 00dh,00bh,003h,018h,018h,018h,018h,018h,018h,038h,038h,038h,038h,038h,038h,038h	; 7c57  .........8888888
	defb 038h,038h,038h,038h,018h,018h,018h,019h,008h,04dh,048h,048h,00dh,008h,00bh,018h	; 7c67  8888.....MHH....
	defb 018h,018h,018h,018h,018h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h	; 7c77  .....88888888888
	defb 018h,018h,018h,018h,008h,045h,008h,008h,00dh,008h,018h,018h,018h,018h,018h,018h	; 7c87  .....E..........
	defb 018h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,018h,018h,018h,028h	; 7c97  .88888888888...(
	defb 028h,028h,028h,028h,068h,028h,028h,018h,018h,018h,018h,018h,018h,038h,038h,038h	; 7ca7  ((((h((......888
	defb 038h,038h,038h,038h,070h,038h,038h,038h,018h,018h,018h,028h,008h,028h,008h,010h	; 7cb7  8888p888...(.(..
	defb 010h,010h,010h,010h,018h,018h,018h,018h,018h,038h,038h,030h,030h,030h,030h,030h	; 7cc7  .........8800000
	defb 030h,030h,030h,030h,018h,018h,018h,028h,008h,028h,008h,010h,010h,010h,010h,010h	; 7cd7  0000...(.(......
	defb 010h,018h,018h,018h,018h,038h,038h,070h,070h,070h,070h,070h,070h,070h,070h,070h	; 7ce7  .....88ppppppppp
	defb 018h,018h,018h,028h,008h,028h,008h,010h,010h,010h,010h,010h,010h,050h,018h,018h	; 7cf7  ...(.(.......P..
	defb 018h,038h,038h,038h,038h,038h,078h,078h,078h,078h,078h,078h,018h,018h,018h,028h	; 7d07  .88888xxxxxx...(
	defb 028h,028h,028h,010h,010h,010h,010h,010h,010h,010h,010h,010h,018h,038h,038h,038h	; 7d17  (((..........888
	defb 038h,038h,078h,078h,078h,078h,078h,078h,018h,018h,018h,038h,038h,038h,038h,010h	; 7d27  88xxxxxx...8888.
	defb 010h,010h,010h,010h,020h,048h,048h,008h,018h,038h,038h,038h,038h,038h,078h,078h	; 7d37  .... HH..88888xx
	defb 078h,070h,070h,078h,018h,018h,018h,038h,038h,038h,038h,038h,010h,010h,010h,010h	; 7d47  xppx...88888....
	defb 020h,058h,018h,030h,010h,030h,008h,038h,038h,038h,078h,078h,070h,078h,078h,070h	; 7d57   X.0.0.888xxpxxp
	defb 018h,018h,018h,038h,038h,038h,038h,038h,010h,010h,010h,010h,020h,020h,020h,050h	; 7d67  ...88888....   P
	defb 008h,048h,048h,030h,038h,038h,078h,070h,070h,078h,078h,070h,018h,018h,030h,030h	; 7d77  .HH088xppxxp..00
	defb 030h,030h,030h,030h,010h,010h,010h,010h,050h,050h,050h,050h,030h,030h,030h,030h	; 7d87  0000....PPPP0000
	defb 038h,038h,078h,078h,070h,070h,078h,070h,030h,030h,030h,030h,030h,030h,030h,030h	; 7d97  88xxppxp00000000
	defb 010h,010h,010h,010h,050h,050h,068h,038h,038h,038h,038h,030h,030h,030h,030h,030h	; 7da7  ....PPh888800000
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,010h,010h,010h,010h	; 7db7  000000000000....
	defb 050h,050h,050h,038h,038h,038h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h	; 7dc7  PPP8880000000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h,010h,010h,010h,010h,050h,050h,050h,030h	; 7dd7  00000000....PPP0
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h	; 7de7  0000000000000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h	; 7df7  0000000000000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h	; 7e07  00000000

; ----------------------------------------------------------------------
; DATOS resto_7E0F: Nadie lo lee
;   0x7e0f..0x7e90  (129 bytes)
DATA_resto_7E0F:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e0f  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e1f  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e2f  ................
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e3f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e4f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e5f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e6f  ................
	defb 000h,004h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e7f  ................
	defb 0ffh	; 7e8f
