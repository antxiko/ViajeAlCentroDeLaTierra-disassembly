; ==========================================================================
; VIAJE AL CENTRO DE LA TIERRA - MSX (Topo Soft) - la fase 3: los tres caminos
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
l1607h:	equ 0x01607

; ======================================================================
; CODIGO 0x1060..0x10e9  (137 bytes)
; ======================================================================


empieza:		; -
	jp arranque		;1060   ; pantalla, sonido, la clave y el marcador
sube_la_ventana:		; 112 lineas; con el temblor, algo mas arriba o mas abajo
	ld a,(01918h)		;1063   ; lo que tiembla la ventana
	bit 7,a		;1066   ; bit 7 de lo que tiembla la ventana?
	push af			;1068   ; guarda A y banderas: hace falta para otra cosa
	jr z,sube_la_ventana_1		;1069   ; si: adelante, a 0x106D
	neg		;106b   ; lo que tiembla la ventana, con el signo cambiado
sube_la_ventana_1:
	ld l,a			;106d   ; lo que tiembla la ventana, a L
	ld h,000h		;106e   ; H a cero, para multiplicar solo L
	add hl,hl			;1070   ; HL x 2, y quedan 4
	add hl,hl			;1071   ; HL x 2, y quedan 3
	add hl,hl			;1072   ; HL x 2, y quedan 2
	add hl,hl			;1073   ; HL x 2, y quedan 1
	add hl,hl			;1074   ; HL x 2, y ya esta
	ld c,l			;1075   ; lo que tiembla la ventana, a C
	ld b,h			;1076   ; H a cero, para multiplicar solo L, a B
	pop af			;1077   ; A y banderas otra vez: el bufer de puntos
	ld hl,0a704h		;1078   ; el bufer de puntos
	add hl,bc			;107b   ; el bufer de puntos + BC
	jr z,sube_la_ventana_2		;107c   ; si: adelante, a 0x1083: lo que tiembla la ventana
	and a			;107e   ; quita el acarreo antes de restar
	sbc hl,bc		;107f   ; el bufer de puntos - BC
	sbc hl,bc		;1081   ; el bufer de puntos - BC
sube_la_ventana_2:
	ld a,(01918h)		;1083   ; lo que tiembla la ventana
	bit 7,a		;1086   ; bit 7 de lo que tiembla la ventana?
	jr nz,sube_la_ventana_3		;1088   ; si: adelante, a 0x108C: 28 vueltas
	neg		;108a   ; lo que tiembla la ventana, con el signo cambiado
sube_la_ventana_3:
	ld b,a			;108c   ; lo que tiembla la ventana, a B
	ld a,080h		;108d
	add a,b			;108f   ; A + lo que tiembla la ventana
	ld b,01ch		;1090   ; 28 vueltas
	ld de,00080h		;1092
	push hl			;1095   ; guarda HL mientras llama a sube_por_columnas
	call sube_por_columnas		;1096   ; ocho lineas cada vez
	pop hl			;1099   ; HL otra vez: 28 vueltas
	ld de,00800h		;109a   ; 2048: para sumarlo
	add hl,de			;109d   ; HL + 2048: para sumarlo
	ld b,01ch		;109e   ; 28 vueltas
	ld de,00880h		;10a0
	call sube_por_columnas		;10a3   ; ocho lineas cada vez
	ei			;10a6   ; vuelven las interrupciones, y con ellas la musica
	ret			;10a7   ; fin de sube_la_ventana
sube_por_columnas:		; Ocho lineas cada vez
	push bc			;10a8   ; guarda BC mientras llama a apunta_para_escribir
	push de			;10a9   ; guarda DE, que saldra en HL
	push hl			;10aa   ; guarda HL, que saldra en DE
	ex de,hl			;10ab   ; HL pasa a DE, y al reves
	di			;10ac   ; sin interrupciones mientras: HL, la direccion de la VRAM
	call apunta_para_escribir		;10ad   ; HL, la direccion de la VRAM
	ex de,hl			;10b0   ; HL pasa a DE: HL, la direccion de la VRAM
	ld bc,00020h		;10b1   ; 32: para sumarlo
	ld a,008h		;10b4
sube_por_columnas_1:
	ex af,af'			;10b6   ; guarda A en el otro juego: a la VRAM
	ld a,(hl)			;10b7   ; lee el byte que toca: a la VRAM
	out (098h),a		;10b8   ; a la VRAM
	add hl,bc			;10ba   ; HL + 32: para sumarlo
	ld a,(hl)			;10bb   ; lee el byte que toca: a la VRAM
	out (098h),a		;10bc   ; a la VRAM
	add hl,bc			;10be   ; 32: para sumarlo + 32: para sumarlo
	ld a,(hl)			;10bf   ; lee el byte que toca: a la VRAM
	out (098h),a		;10c0   ; a la VRAM
	add hl,bc			;10c2   ; 32: para sumarlo + 32: para sumarlo
	ld a,(hl)			;10c3   ; lee el byte que toca: a la VRAM
	out (098h),a		;10c4   ; a la VRAM
	add hl,bc			;10c6   ; 32: para sumarlo + 32: para sumarlo
	ld a,(hl)			;10c7   ; lee el byte que toca: a la VRAM
	out (098h),a		;10c8   ; a la VRAM
	add hl,bc			;10ca   ; 32: para sumarlo + 32: para sumarlo
	ld a,(hl)			;10cb   ; lee el byte que toca: a la VRAM
	out (098h),a		;10cc   ; a la VRAM
	add hl,bc			;10ce   ; 32: para sumarlo + 32: para sumarlo
	ld a,(hl)			;10cf   ; lee el byte que toca: a la VRAM
	out (098h),a		;10d0   ; a la VRAM
	add hl,bc			;10d2   ; 32: para sumarlo + 32: para sumarlo
	ld a,(hl)			;10d3   ; lee el byte que toca: a la VRAM
	out (098h),a		;10d4   ; a la VRAM
	add hl,bc			;10d6   ; 32: para sumarlo + 32: para sumarlo
	ex af,af'			;10d7   ; recupera el A guardado
	dec a			;10d8
	jp nz,sube_por_columnas_1		;10d9   ; no: atras, a 0x10B6: a la VRAM
	pop de			;10dc   ; DE, con lo que habia en HL
	pop hl			;10dd   ; HL, con lo que habia en DE
	ld bc,00040h		;10de   ; 64: para sumarlo
	add hl,bc			;10e1   ; HL + 64: para sumarlo
	ex de,hl			;10e2   ; HL pasa a DE, y al reves
	inc hl			;10e3   ; HL al byte siguiente, para la proxima
	pop bc			;10e4   ; BC otra vez, como en 0x10A8
	djnz sube_por_columnas		;10e5   ; repite desde 0x10A8, 28 vueltas
	ei			;10e7   ; vuelven las interrupciones, y con ellas la musica
	ret			;10e8   ; fin de sube_por_columnas

; ----------------------------------------------------------------------
; DATOS pila_guardada: -
;   0x10e9..0x10ec  (3 bytes)
DATA_pila_guardada:
	defb 000h,000h,000h	; 10e9

; ======================================================================
; CODIGO 0x10ec..0x110f  (35 bytes)
; ======================================================================


pon_los_colores:		; La primera vez, amarillo oscuro
	ld a,(0110fh)		;10ec   ; si ya estan puestos los colores
	and a			;10ef   ; es cero? (si ya estan puestos los colores)
	ret nz			;10f0   ; sale de pon_los_colores si no es cero: si ya estan puestos los colores
	ld a,001h		;10f1   ; 1, para si ya estan puestos los colores
	ld (0110fh),a		;10f3   ; guarda si ya estan puestos los colores
	ld a,070h		;10f6
	call color_del_msx		;10f8   ; con la tabla de 0x1500
	ld hl,02080h		;10fb
	ld bc,00700h		;10fe
	push af			;1101   ; guarda A y banderas mientras llama a llena_la_vram
	call llena_la_vram		;1102   ; BC bytes de A, desde HL
	pop af			;1105   ; A y banderas otra vez, como en 0x1101
	ld hl,02880h		;1106
	ld bc,00700h		;1109
	jp llena_la_vram		;110c   ; BC bytes de A, desde HL

; ----------------------------------------------------------------------
; DATOS si_ya_hay_colores: -
;   0x110f..0x1110  (1 bytes)
DATA_si_ya_hay_colores:
	defb 000h	; 110f

; ======================================================================
; CODIGO 0x1110..0x1154  (68 bytes)
; ======================================================================


pon_la_interrupcion:		; Un jp a la nuestra en 0x0038
	ld a,0c3h		;1110
	ld hl,interrupcion		;1112   ; la rutina: guarda los registros, la ventana, el sonido y el registro 1
	ld (00038h),a		;1115
	ld (00039h),hl		;1118
	im 1		;111b
	call calla_las_tres_voces		;111d   ; las tres, a una partitura vacia
	ret			;1120   ; fin de pon_la_interrupcion
interrupcion:		; Guarda los registros, la ventana, el sonido y el registro 1
	di			;1121   ; sin interrupciones mientras: al VDP
	push af			;1122   ; guarda A y banderas mientras llama a sonido_y_musica
	in a,(099h)		;1123   ; al VDP
	and a			;1125   ; es cero? (al VDP)
	jp p,interrupcion_1		;1126   ; no era la del chip de video
	push hl			;1129   ; guarda HL mientras llama a sonido_y_musica
	push de			;112a   ; guarda DE mientras llama a sonido_y_musica
	push bc			;112b   ; guarda BC mientras llama a sonido_y_musica
	exx			;112c   ; cambia al otro juego de registros
	ex af,af'			;112d   ; guarda A en el otro juego
	push af			;112e   ; guarda A y banderas mientras llama a sonido_y_musica
	push hl			;112f   ; guarda HL mientras llama a sonido_y_musica
	push de			;1130   ; guarda DE mientras llama a sonido_y_musica
	push bc			;1131   ; guarda BC mientras llama a sonido_y_musica
	push ix		;1132   ; guarda IX mientras llama a sonido_y_musica
	push iy		;1134   ; guarda IY mientras llama a sonido_y_musica
	call sonido_y_musica		;1136   ; el sonido pedido, y las tres voces
	pop iy		;1139   ; IY otra vez, como en 0x1134
	pop ix		;113b   ; IX otra vez, como en 0x1132
	pop bc			;113d   ; BC otra vez, como en 0x1131
	pop de			;113e   ; DE otra vez, como en 0x1130
	pop hl			;113f   ; HL otra vez, como en 0x112F
	pop af			;1140   ; A y banderas otra vez, como en 0x112E
	ex af,af'			;1141   ; recupera el A guardado
	exx			;1142   ; vuelve a los de antes: al VDP
	pop bc			;1143   ; BC otra vez: al VDP
	pop de			;1144   ; DE otra vez: al VDP
	pop hl			;1145   ; HL otra vez: al VDP
	in a,(099h)		;1146   ; al VDP
	ld a,(01154h)		;1148   ; el registro 1 que se quiere
	out (099h),a		;114b   ; al VDP
	ld a,081h		;114d
	out (099h),a		;114f   ; al VDP
interrupcion_1:
	pop af			;1151   ; A y banderas otra vez, como en 0x1122
	ei			;1152   ; vuelven las interrupciones, y con ellas la musica
	ret			;1153   ; fin de interrupcion

; ----------------------------------------------------------------------
; DATOS registro_1: -
;   0x1154..0x115d  (9 bytes)
DATA_registro_1:
	defb 0e2h,0d3h,099h,03eh,087h,0d3h,099h,0c9h,000h	; 1154  ...>.....

; ----------------------------------------------------------------------
; DATOS sonido_pedido: -
;   0x115d..0x115e  (1 bytes)
DATA_sonido_pedido:
	defb 0ffh	; 115d

; ======================================================================
; CODIGO 0x115e..0x11f8  (154 bytes)
; ======================================================================


monta_el_fondo:		; Siete piezas de ancho y cuatro de alto
	ld ix,02278h		;115e   ; las losetas de la pantalla
	ld de,0a704h		;1162   ; el bufer de puntos
	ld b,007h		;1165
monta_el_fondo_1:
	push bc			;1167   ; guarda BC: hace falta para otra cosa (la pieza grande)
	push de			;1168   ; guarda DE: hace falta para otra cosa (la pieza grande)
	ld b,004h		;1169
monta_el_fondo_2:
	push bc			;116b   ; guarda BC: hace falta para otra cosa (la pieza grande)
	push de			;116c   ; guarda DE: hace falta para otra cosa (la pieza grande)
	ld h,(ix+000h)		;116d   ; la pieza grande
	ld l,000h		;1170
	srl h		;1172   ; entre 2: la pieza grande
	rr l		;1174   ; L: a la derecha, con el acarreo
	ld bc,03696h		;1176
	add hl,bc			;1179   ; HL + sesenta y ocho, de 32 por 32 puntos
	ld a,004h		;117a
	exx			;117c   ; cambia al otro juego de registros
	ld b,a			;117d
	ld c,a			;117e
	exx			;117f   ; vuelve a los de antes
	ld c,0ffh		;1180
	ld b,020h		;1182
	ld a,e			;1184   ; el bufer de puntos, byte bajo, a A
	ex af,af'			;1185   ; guarda A en el otro juego
	ld a,d			;1186   ; el bufer de puntos, byte alto, a A
monta_el_fondo_3:
	ex af,af'			;1187   ; recupera el A guardado
	ldi		;1188   ; copia un byte de sesenta y ocho, de 32 por 32 puntos al bufer de puntos
	ldi		;118a   ; copia un byte de sesenta y ocho, de 32 por 32 puntos al bufer de puntos
	ldi		;118c   ; copia un byte de sesenta y ocho, de 32 por 32 puntos al bufer de puntos
	ldi		;118e   ; copia un byte de sesenta y ocho, de 32 por 32 puntos al bufer de puntos
	add a,b			;1190   ; el bufer de puntos, byte bajo + B
	ld e,a			;1191
	ldi		;1192   ; copia un byte de sesenta y ocho, de 32 por 32 puntos
	ldi		;1194   ; copia un byte de sesenta y ocho, de 32 por 32 puntos
	ldi		;1196   ; copia un byte de sesenta y ocho, de 32 por 32 puntos
	ldi		;1198   ; copia un byte de sesenta y ocho, de 32 por 32 puntos
	add a,b			;119a
	ld e,a			;119b
	ldi		;119c   ; copia un byte de sesenta y ocho, de 32 por 32 puntos
	ldi		;119e   ; copia un byte de sesenta y ocho, de 32 por 32 puntos
	ldi		;11a0   ; copia un byte de sesenta y ocho, de 32 por 32 puntos
	ldi		;11a2   ; copia un byte de sesenta y ocho, de 32 por 32 puntos
	add a,b			;11a4
	ld e,a			;11a5
	ldi		;11a6   ; copia un byte de sesenta y ocho, de 32 por 32 puntos
	ldi		;11a8   ; copia un byte de sesenta y ocho, de 32 por 32 puntos
	ldi		;11aa   ; copia un byte de sesenta y ocho, de 32 por 32 puntos
	ldi		;11ac   ; copia un byte de sesenta y ocho, de 32 por 32 puntos
	add a,b			;11ae
	ld e,a			;11af
	ldi		;11b0   ; copia un byte de sesenta y ocho, de 32 por 32 puntos
	ldi		;11b2   ; copia un byte de sesenta y ocho, de 32 por 32 puntos
	ldi		;11b4   ; copia un byte de sesenta y ocho, de 32 por 32 puntos
	ldi		;11b6   ; copia un byte de sesenta y ocho, de 32 por 32 puntos
	add a,b			;11b8
	ld e,a			;11b9
	ldi		;11ba   ; copia un byte de sesenta y ocho, de 32 por 32 puntos
	ldi		;11bc   ; copia un byte de sesenta y ocho, de 32 por 32 puntos
	ldi		;11be   ; copia un byte de sesenta y ocho, de 32 por 32 puntos
	ldi		;11c0   ; copia un byte de sesenta y ocho, de 32 por 32 puntos
	add a,b			;11c2
	ld e,a			;11c3
	ldi		;11c4   ; copia un byte de sesenta y ocho, de 32 por 32 puntos
	ldi		;11c6   ; copia un byte de sesenta y ocho, de 32 por 32 puntos
	ldi		;11c8   ; copia un byte de sesenta y ocho, de 32 por 32 puntos
	ldi		;11ca   ; copia un byte de sesenta y ocho, de 32 por 32 puntos
	add a,b			;11cc
	ld e,a			;11cd
	ldi		;11ce   ; copia un byte de sesenta y ocho, de 32 por 32 puntos
	ldi		;11d0   ; copia un byte de sesenta y ocho, de 32 por 32 puntos
	ldi		;11d2   ; copia un byte de sesenta y ocho, de 32 por 32 puntos
	ldi		;11d4   ; copia un byte de sesenta y ocho, de 32 por 32 puntos
	add a,b			;11d6
	ld e,a			;11d7
	ex af,af'			;11d8   ; guarda A en el otro juego
	inc a			;11d9   ; el bufer de puntos, byte alto + 1
	ld d,a			;11da   ; el bufer de puntos, byte alto, a D
	exx			;11db   ; cambia al otro juego de registros
	dec b			;11dc
	exx			;11dd   ; vuelve a los de antes
	jp nz,monta_el_fondo_3		;11de   ; no: atras, a 0x1187
	inc ix		;11e1   ; IX al byte siguiente
	pop de			;11e3   ; DE otra vez, como en 0x116C
	ld a,d			;11e4
	add a,004h		;11e5   ; A + 4
	ld d,a			;11e7
	pop bc			;11e8   ; BC otra vez, como en 0x116B
	dec b			;11e9
	jp nz,monta_el_fondo_2		;11ea   ; no: atras, a 0x116B: la pieza grande
	pop de			;11ed   ; DE otra vez, como en 0x1168
	inc de			;11ee   ; DE al byte siguiente, para la proxima
	inc de			;11ef   ; DE al byte siguiente, para la proxima
	inc de			;11f0   ; DE al byte siguiente, para la proxima
	inc de			;11f1   ; DE al byte siguiente, para la proxima
	pop bc			;11f2   ; BC otra vez, como en 0x1167
	dec b			;11f3
	jp nz,monta_el_fondo_1		;11f4   ; no: atras, a 0x1167
	ret			;11f7   ; fin de monta_el_fondo

; ----------------------------------------------------------------------
; DATOS relleno_11F8: Relleno entre rutinas
;   0x11f8..0x11fa  (2 bytes)
DATA_relleno_11F8:
	defb 000h,000h	; 11f8

; ======================================================================
; CODIGO 0x11fa..0x12dc  (226 bytes)
; ======================================================================


pinta_una_pieza:		; La A, con mascara; con el bit 7, girada
	push af			;11fa   ; guarda A y banderas: hace falta para otra cosa (cuatro bytes por dibujo)
	res 7,a		;11fb   ; quita el bit 7 de A
	add a,a			;11fd   ; cuatro bytes por dibujo
	ld c,a			;11fe
	ld b,000h		;11ff   ; 0 vueltas
	ld hl,09d56h		;1201   ; ciento nueve
	add hl,bc			;1204   ; ciento nueve + BC
	add hl,bc			;1205   ; ciento nueve + BC
	ld b,(hl)			;1206   ; B, de ciento nueve
	inc hl			;1207   ; HL al byte siguiente de ciento nueve
	ld c,(hl)			;1208   ; C, de ciento nueve
	inc hl			;1209   ; HL al byte siguiente de ciento nueve
	ld a,(hl)			;120a   ; lee ciento nueve
	inc hl			;120b   ; HL al byte siguiente de ciento nueve
	ld h,(hl)			;120c   ; H, de ciento nueve
	ld l,a			;120d   ; ciento nueve, a L
	ld a,(01918h)		;120e   ; lo que tiembla la ventana
	add a,d			;1211   ; lo que tiembla la ventana + D
	ld d,a			;1212
	pop af			;1213   ; A y banderas otra vez: salta: con la tabla de bytes girados
	and a			;1214   ; mira si A es cero
	jp m,pinta_girada		;1215   ; salta: con la tabla de bytes girados
	jp pinta_del_derecho		;1218   ; -
pinta_del_derecho:		; -
	call recorta_por_arriba		;121b   ; -
	cp 072h		;121e   ; 0x72?
	ret nc			;1220   ; sale de pinta_del_derecho si es mayor o igual (-)
	ld a,b			;1221
	add a,d			;1222
	sub 072h		;1223   ; A - 0x72
	jr c,pinta_del_derecho_1		;1225   ; si: adelante, a 0x122D: lo que falta hasta la linea siguiente
	push bc			;1227   ; guarda BC: hace falta para otra cosa
	ld c,a			;1228
	ld a,b			;1229
	sub c			;122a
	pop bc			;122b   ; BC otra vez: lo que falta hasta la linea siguiente
	ld b,a			;122c
pinta_del_derecho_1:
	ld a,020h		;122d   ; 0x20 menos C
	sub c			;122f   ; 0x20 menos C - C
	ld (01249h),a		;1230   ; guarda lo que falta hasta la linea siguiente, dentro del ld
	push bc			;1233   ; guarda BC mientras llama a linea_del_bufer
	ld b,d			;1234
	ld c,e			;1235
	ex de,hl			;1236   ; HL pasa a DE, y al reves
	call linea_del_bufer		;1237   ; HL, el byte de la linea B y la columna C
	pop bc			;123a   ; BC otra vez, como en 0x1233
	ex de,hl			;123b   ; HL pasa a DE: HL, el byte de la linea B y la columna C
pinta_del_derecho_2:
	push bc			;123c   ; guarda BC: hace falta para otra cosa
pinta_del_derecho_3:
	ld a,(de)			;123d   ; lee el byte que toca
	and (hl)			;123e
	inc hl			;123f   ; HL al byte siguiente, que es el que toca
	or (hl)			;1240
	ld (de),a			;1241   ; lo guarda donde apunta DE
	inc hl			;1242   ; HL al byte siguiente, para la proxima
	inc de			;1243   ; DE al byte siguiente, para la proxima
	dec c			;1244
	jp nz,pinta_del_derecho_3		;1245   ; no: atras, a 0x123D
	ld bc,00000h		;1248   ; 0: para sumarlo
	ex de,hl			;124b   ; HL pasa a DE, y al reves
	add hl,bc			;124c   ; HL + 0: para sumarlo
	ex de,hl			;124d   ; HL pasa a DE, y al reves
	pop bc			;124e   ; BC otra vez, como en 0x123C
	djnz pinta_del_derecho_2		;124f   ; repite desde 0x123C, B vueltas
	ret			;1251   ; fin de pinta_del_derecho
pinta_girada:		; Con la tabla de bytes girados
	call recorta_por_arriba		;1252   ; -
	ld a,d			;1255
	cp 072h		;1256   ; 0x72?
	ret nc			;1258   ; sale de pinta_girada si es mayor o igual
	ld a,b			;1259
	add a,d			;125a
	sub 072h		;125b   ; A - 0x72
	jr c,pinta_girada_1		;125d   ; si: adelante, a 0x1265: lo que falta hasta la linea siguiente
	push bc			;125f   ; guarda BC: hace falta para otra cosa
	ld c,a			;1260
	ld a,b			;1261
	sub c			;1262
	pop bc			;1263   ; BC otra vez: lo que falta hasta la linea siguiente
	ld b,a			;1264
pinta_girada_1:
	ld a,020h		;1265   ; 0x20, para lo que falta hasta la linea siguiente
	add a,c			;1267   ; 0x20 + C
	ld (01295h),a		;1268   ; guarda lo que falta hasta la linea siguiente, dentro del ld
	push bc			;126b   ; guarda BC mientras llama a linea_del_bufer
	ld b,d			;126c
	ld a,c			;126d
	add a,a			;126e   ; el ancho, por dos
	add a,a			;126f   ; por cuatro
	add a,a			;1270   ; ocho puntos por byte
	add a,e			;1271
	ld c,a			;1272
	ex de,hl			;1273   ; HL pasa a DE, y al reves
	call linea_del_bufer		;1274   ; HL, el byte de la linea B y la columna C
	exx			;1277   ; cambia al otro juego de registros: la pila guardada
	pop bc			;1278   ; BC otra vez: la pila guardada
	exx			;1279   ; vuelve a los de antes: la pila guardada
	di			;127a   ; sin interrupciones mientras: la pila guardada
	ld (010e9h),sp		;127b   ; guarda la pila guardada
	ex de,hl			;127f   ; HL pasa a DE: la pila guardada
	ld sp,hl			;1280
	exx			;1281   ; cambia al otro juego de registros
pinta_girada_2:
	ld a,c			;1282
	exx			;1283   ; vuelve a los de antes
	ld h,0b8h		;1284
pinta_girada_3:
	ex af,af'			;1286   ; guarda A en el otro juego
	pop bc			;1287   ; saca BC, que se guardo antes de llegar aqui
	ld l,c			;1288
	ld a,(de)			;1289   ; lee el byte que toca
	and (hl)			;128a
	ld l,b			;128b
	or (hl)			;128c
	ld (de),a			;128d   ; lo guarda donde apunta DE
	dec de			;128e   ; DE, al byte de antes
	ex af,af'			;128f   ; recupera el A guardado
	dec a			;1290
	jp nz,pinta_girada_3		;1291   ; no: atras, a 0x1286
	ld bc,00000h		;1294   ; 0: para sumarlo
	ex de,hl			;1297   ; HL pasa a DE, y al reves
	add hl,bc			;1298   ; HL + 0: para sumarlo
	ex de,hl			;1299   ; HL pasa a DE, y al reves
	exx			;129a   ; cambia al otro juego de registros: la pila guardada
	djnz pinta_girada_2		;129b   ; repite desde 0x1282, B vueltas
	ld sp,(010e9h)		;129d   ; la pila guardada
	ei			;12a1   ; vuelven las interrupciones, y con ellas la musica
	ret			;12a2   ; fin de pinta_girada
recorta_por_arriba:		; -
	ld a,d			;12a3
	cp 0d8h		;12a4   ; 0xD8?
	ret c			;12a6   ; sale de recorta_por_arriba si es menor
	push bc			;12a7   ; guarda BC: el bucle lo gasta
	neg		;12a8   ; A, con el signo cambiado
	ld b,c			;12aa
	sla b		;12ab   ; B: x 2
	ld c,a			;12ad
recorta_por_arriba_1:
	push bc			;12ae   ; guarda BC: hace falta para otra cosa
	ld b,000h		;12af   ; B a cero: solo cuenta C
	add hl,bc			;12b1   ; HL + BC
	pop bc			;12b2   ; BC otra vez, como en 0x12AE
	djnz recorta_por_arriba_1		;12b3   ; repite desde 0x12AE, B vueltas
	ld a,d			;12b5
	pop bc			;12b6   ; BC otra vez, como en 0x12A7
	add a,b			;12b7
	ld b,a			;12b8
	ld d,000h		;12b9
	ret			;12bb   ; fin de recorta_por_arriba
linea_del_bufer:		; HL, el byte de la linea B y la columna C
	ld l,b			;12bc
	ld h,000h		;12bd   ; H a cero, para multiplicar solo L
	add hl,hl			;12bf   ; HL x 2, y quedan 4
	add hl,hl			;12c0   ; HL x 2, y quedan 3
	add hl,hl			;12c1   ; HL x 2, y quedan 2
	add hl,hl			;12c2   ; HL x 2, y quedan 1
	add hl,hl			;12c3   ; HL x 2, y ya esta
	ld a,c			;12c4
	and 0f8h		;12c5   ; A: solo los bits de 0xF8
	rrca			;12c7   ; A: gira a la derecha
	rrca			;12c8   ; A: gira a la derecha
	rrca			;12c9   ; A: gira a la derecha
	add a,l			;12ca
	ld l,a			;12cb
	ld a,0a7h		;12cc
	adc a,h			;12ce   ; A + H a cero, para multiplicar solo L
	ld h,a			;12cf
	ret			;12d0   ; fin de linea_del_bufer
lee_los_numeros:		; Teclas 1, 2 y 3
	ld ix,012dch		;12d1   ; fila y bit del 3, el 2 y el 1
	ld e,000h		;12d5
	ld b,003h		;12d7
	jp una_del_mando		;12d9   ; bit a bit

; ----------------------------------------------------------------------
; DATOS teclas_de_elegir: Fila y bit del 3, el 2 y el 1
;   0x12dc..0x12e2  (6 bytes)
DATA_teclas_de_elegir:
	defb 0f0h,008h,0f0h,002h,0f0h,004h	; 12dc

; ----------------------------------------------------------------------
; DATOS tecla_n: Fila y bit
;   0x12e2..0x12e4  (2 bytes)
DATA_tecla_n:
	defb 0f4h,008h	; 12e2

; ======================================================================
; CODIGO 0x12e4..0x1436  (338 bytes)
; ======================================================================


lee_la_n:		; -
	ld ix,012e2h		;12e4   ; fila y bit
	ld e,000h		;12e8
	ld b,001h		;12ea   ; 1 vueltas
	jp una_del_mando		;12ec   ; bit a bit
lee_el_mando:		; E: derecha, izquierda, abajo, arriba y fuego
	di			;12ef   ; sin interrupciones mientras: si se juega con la palanca
	ld a,(01000h)		;12f0   ; si se juega con la palanca
	and a			;12f3   ; es cero? (si se juega con la palanca)
	jr z,lee_el_teclado		;12f4   ; si: las cinco, y la pausa
	jp lee_la_palanca		;12f6   ; E, igual que el teclado
lee_el_teclado:		; Las cinco, y la pausa
	ld ix,01002h		;12f9   ; las teclas del juego
	ld e,000h		;12fd
	ld b,005h		;12ff   ; 5 vueltas
una_del_mando:		; Bit a bit
	call mira_una_tecla		;1301   ; Z si esta pulsada
	jr nz,una_del_mando_1		;1304   ; no: adelante, a 0x130C
	scf			;1306   ; acarreo: una_del_mando dice que no
	rl e		;1307   ; E: a la izquierda, con el acarreo
	jp una_del_mando_2		;1309   ; adelante, a 0x130F: la tecla de pausa
una_del_mando_1:
	and a			;130c   ; mira si A es cero
	rl e		;130d   ; E: a la izquierda, con el acarreo
una_del_mando_2:
	inc ix		;130f   ; IX al byte siguiente: la tecla de pausa
	inc ix		;1311   ; IX al byte siguiente: la tecla de pausa
	djnz una_del_mando		;1313   ; repite desde 0x1301, 5 vueltas: Z si esta pulsada
una_del_mando_3:
	ld ix,0100ch		;1315   ; la tecla de pausa
	call mira_una_tecla		;1319   ; Z si esta pulsada
	jr nz,una_del_mando_4		;131c   ; no: adelante, a 0x1320
	set 5,e		;131e   ; pone el bit 5 de E
una_del_mando_4:
	ld a,e			;1320
	ei			;1321   ; vuelven las interrupciones, y con ellas la musica
	ret			;1322   ; fin de una_del_mando
mira_una_tecla:		; Z si esta pulsada
	ld a,(ix+000h)		;1323   ; la fila de la tecla
	out (0aah),a		;1326   ; que fila del teclado
	in a,(0a9h)		;1328   ; la fila del teclado
	and (ix+001h)		;132a   ; el bit de la tecla
	ret			;132d   ; fin de mira_una_tecla
lee_la_palanca:		; E, igual que el teclado
	ld a,007h		;132e
	out (0a0h),a		;1330   ; elige el registro del PSG
	in a,(0a2h)		;1332   ; lee del PSG
	or 0c0h		;1334   ; A, con los bits de 0xC0 puestos
	push af			;1336   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	ld a,007h		;1337
	out (0a0h),a		;1339   ; elige el registro del PSG
	pop af			;133b   ; A y banderas otra vez: su valor
	out (0a1h),a		;133c   ; su valor
	ld a,00eh		;133e
	out (0a0h),a		;1340   ; elige el registro del PSG
	in a,(0a2h)		;1342   ; lee del PSG
	ld e,000h		;1344
	rra			;1346   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,lee_la_palanca_1		;1347   ; si: adelante, a 0x134B
	set 3,e		;1349   ; pone el bit 3 de E
lee_la_palanca_1:
	rra			;134b   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,lee_la_palanca_2		;134c   ; si: adelante, a 0x1350
	set 2,e		;134e   ; pone el bit 2 de E
lee_la_palanca_2:
	rra			;1350   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,lee_la_palanca_3		;1351   ; si: adelante, a 0x1355
	set 1,e		;1353   ; pone el bit 1 de E
lee_la_palanca_3:
	rra			;1355   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,lee_la_palanca_4		;1356   ; si: adelante, a 0x135A
	set 0,e		;1358   ; pone el bit 0 de E
lee_la_palanca_4:
	rra			;135a   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,lee_la_palanca_5		;135b   ; si: adelante, a 0x135F
	set 4,e		;135d   ; pone el bit 4 de E
lee_la_palanca_5:
	ld a,e			;135f
	jr una_del_mando_3		;1360   ; atras, a 0x1315: la tecla de pausa
espera_una_tecla:		; Cualquiera
	call hay_tecla		;1362   ; mira las nueve filas
	jr z,espera_una_tecla		;1365   ; si: cualquiera
	ret			;1367   ; fin de espera_una_tecla
espera_a_que_sueltes:		; Todas
	call hay_tecla		;1368   ; mira las nueve filas
	jr nz,espera_a_que_sueltes		;136b   ; no: todas
	ret			;136d   ; fin de espera_a_que_sueltes
lee_una_fila:		; La fila A del teclado
	push bc			;136e   ; guarda BC: hace falta para otra cosa (que fila del teclado)
	ld c,a			;136f
	di			;1370   ; sin interrupciones mientras: que fila del teclado
	in a,(0aah)		;1371   ; que fila del teclado
	and 0f0h		;1373   ; A: solo los bits de 0xF0
	add a,c			;1375
	out (0aah),a		;1376   ; que fila del teclado
	in a,(0a9h)		;1378   ; la fila del teclado
	ei			;137a   ; vuelven las interrupciones, y con ellas la musica
	pop bc			;137b   ; BC otra vez, como en 0x136E
	ret			;137c   ; fin de lee_una_fila
hay_tecla:		; Mira las nueve filas; Z si no hay ninguna
	ld c,000h		;137d
hay_tecla_1:
	in a,(0aah)		;137f   ; que fila del teclado
	and 0f0h		;1381   ; A: solo los bits de 0xF0
	add a,c			;1383
	out (0aah),a		;1384   ; que fila del teclado
	in a,(0a9h)		;1386   ; la fila del teclado
	cp 0ffh		;1388   ; es 0xFF? (la fila del teclado)
	ret nz			;138a   ; sale de hay_tecla si no es igual (la fila del teclado)
	inc c			;138b
	ld a,009h		;138c
	cp c			;138e
	ret z			;138f   ; sale de hay_tecla si es igual
	jr hay_tecla_1		;1390   ; atras, a 0x137F: que fila del teclado
ensenia_un_dibujo:		; E filas de D casillas, a la VRAM
	di			;1392   ; sin interrupciones mientras: de B y C a HL
	push hl			;1393   ; guarda HL, que saldra en DE
	call casilla_a_vram		;1394   ; de B y C a HL
	ld a,d			;1397
	ld c,e			;1398
	add a,a			;1399   ; las filas, por dos
	add a,a			;139a   ; por cuatro
	add a,a			;139b   ; ocho rayas por fila
	ld b,a			;139c
	pop de			;139d   ; DE, con lo que habia en HL
ensenia_un_dibujo_1:
	push bc			;139e   ; guarda BC mientras llama a un_byte_a_la_vram y linea_siguiente_en_la_vram
	push hl			;139f   ; guarda HL mientras llama a un_byte_a_la_vram
	ld b,000h		;13a0
ensenia_un_dibujo_2:
	push bc			;13a2   ; guarda BC mientras llama a un_byte_a_la_vram
	ld a,(de)			;13a3   ; lee el byte que toca: -
	call un_byte_a_la_vram		;13a4   ; -
	ld c,040h		;13a7
	add hl,bc			;13a9   ; HL + BC
	inc de			;13aa   ; DE al byte siguiente, para la proxima
	pop bc			;13ab   ; BC otra vez: al acabar una casilla pasa a la de al lado
	dec c			;13ac
	jp nz,ensenia_un_dibujo_2		;13ad   ; no: atras, a 0x13A2: -
	pop hl			;13b0   ; HL otra vez: al acabar una casilla pasa a la de al lado
	call linea_siguiente_en_la_vram		;13b1   ; al acabar una casilla pasa a la de al lado
	pop bc			;13b4   ; BC otra vez, como en 0x139E
	djnz ensenia_un_dibujo_1		;13b5   ; repite desde 0x139E, B vueltas
	ret			;13b7   ; fin de ensenia_un_dibujo
linea_siguiente_en_la_vram:		; Al acabar una casilla pasa a la de al lado
	inc l			;13b8
	ld a,l			;13b9
	and 03fh		;13ba   ; A: solo los bits de 0x3F
	ret nz			;13bc   ; sale de linea_siguiente_en_la_vram si no es cero
	ld a,l			;13bd
	sub 040h		;13be   ; A - 0x40
	ld l,a			;13c0
	ld a,h			;13c1
	add a,008h		;13c2   ; A + 8
	ld h,a			;13c4
	ret			;13c5   ; fin de linea_siguiente_en_la_vram
casilla_a_vram:		; De B y C a HL
	push af			;13c6   ; guarda A y banderas: hace falta para otra cosa
	ld a,c			;13c7
	and 0f8h		;13c8   ; A: solo los bits de 0xF8
	ld l,a			;13ca
	ld h,000h		;13cb   ; H a cero, para multiplicar solo L
	add hl,hl			;13cd   ; HL x 2, y quedan 2
	add hl,hl			;13ce   ; HL x 2, y quedan 1
	add hl,hl			;13cf   ; HL x 2, y ya esta
	ld a,b			;13d0
	and 03fh		;13d1   ; A: solo los bits de 0x3F
	or l			;13d3
	ld l,a			;13d4
	ld a,b			;13d5
	and 0c0h		;13d6   ; A: solo los bits de 0xC0
	rrca			;13d8   ; A: gira a la derecha
	rrca			;13d9   ; A: gira a la derecha
	rrca			;13da   ; A: gira a la derecha
	or h			;13db   ; A, junto con H a cero, para multiplicar solo L
	ld h,a			;13dc
	pop af			;13dd   ; A y banderas otra vez, como en 0x13C6
	ret			;13de   ; fin de casilla_a_vram
colores_de_un_dibujo:		; Los del Spectrum, pasados a los del MSX
	push hl			;13df   ; guarda HL mientras llama a casilla_a_vram
	push de			;13e0   ; guarda DE, que saldra en BC
	call casilla_a_vram		;13e1   ; de B y C a HL
	ld de,02000h		;13e4   ; 8192: para sumarlo
	add hl,de			;13e7   ; HL + 8192: para sumarlo
	ex de,hl			;13e8   ; HL pasa a DE, y al reves
	pop bc			;13e9   ; BC, con lo que habia en DE
	pop hl			;13ea   ; HL otra vez, como en 0x13DF
colores_de_un_dibujo_1:
	push bc			;13eb   ; guarda BC mientras llama a color_del_msx y llena_la_vram
	push de			;13ec   ; guarda DE mientras llama a color_del_msx y llena_la_vram
colores_de_un_dibujo_2:
	push bc			;13ed   ; guarda BC mientras llama a color_del_msx y llena_la_vram
	ld a,(hl)			;13ee   ; lee el byte que toca: con la tabla
	call color_del_msx		;13ef   ; con la tabla de 0x1500
	ex de,hl			;13f2   ; HL pasa a DE: con la tabla
	ld bc,00008h		;13f3
	call llena_la_vram		;13f6   ; BC bytes de A, desde HL
	ld bc,00040h		;13f9   ; 64: para sumarlo
	add hl,bc			;13fc   ; HL + 64: para sumarlo
	ex de,hl			;13fd   ; HL pasa a DE, y al reves
	inc hl			;13fe   ; HL al byte siguiente, para la proxima
	pop bc			;13ff   ; BC otra vez, como en 0x13ED
	dec c			;1400
	jp nz,colores_de_un_dibujo_2		;1401   ; no: atras, a 0x13ED: con la tabla
	pop de			;1404   ; DE otra vez: al acabar una casilla pasa a la de al lado
	ld bc,00007h		;1405   ; 7: para sumarlo
	ex de,hl			;1408   ; HL pasa a DE, y al reves
	add hl,bc			;1409   ; HL + 7: para sumarlo
	call linea_siguiente_en_la_vram		;140a   ; al acabar una casilla pasa a la de al lado
	ex de,hl			;140d   ; HL pasa a DE: al acabar una casilla pasa a la de al lado
	pop bc			;140e   ; BC otra vez, como en 0x13EB
	djnz colores_de_un_dibujo_1		;140f   ; repite desde 0x13EB, B vueltas: con la tabla
	ret			;1411   ; fin de colores_de_un_dibujo
prepara_la_pantalla:		; Registros, puntos, colores y casillas
	call pon_los_registros		;1412   ; los ocho del VDP
	call borra_los_puntos		;1415   ; A cero
	call casillas_en_orden		;1418   ; por columnas dentro de cada tercio
	ld b,0f1h		;141b
	call llena_los_colores		;141d   ; con el valor B
	jp enciende_la_pantalla		;1420   ; registro 1
pon_los_registros:		; Los ocho del VDP
	ld c,099h		;1423
	ld hl,01436h		;1425   ; del 7 al 0
	ld b,008h		;1428
pon_los_registros_1:
	outi		;142a
	ld a,b			;142c
	or 080h		;142d   ; A, con los bits de 0x80 puestos
	out (c),a		;142f
	and 07fh		;1431   ; A: solo los bits de 0x7F
	jr nz,pon_los_registros_1		;1433   ; no: atras, a 0x142A
	ret			;1435   ; fin de pon_los_registros

; ----------------------------------------------------------------------
; DATOS valores_del_vdp: Del 7 al 0
;   0x1436..0x143e  (8 bytes)
DATA_valores_del_vdp:
	defb 001h,007h,036h,003h,0ffh,006h,080h,002h	; 1436  ..6.....

; ======================================================================
; CODIGO 0x143e..0x1499  (91 bytes)
; ======================================================================


borra_los_puntos:		; A cero
	ld hl,00000h		;143e
	ld de,04000h		;1441
	ld b,000h		;1444   ; 0 vueltas
	jr llena_los_colores_1		;1446   ; adelante, a 0x144E: HL, la direccion de la VRAM
llena_los_colores:		; Con el valor B
	ld hl,02000h		;1448
	ld de,01800h		;144b
llena_los_colores_1:
	call apunta_para_escribir		;144e   ; HL, la direccion de la VRAM
	ld c,098h		;1451
llena_los_colores_2:
	out (c),b		;1453
	dec de			;1455   ; DE, una vuelta menos
	ld a,d			;1456   ; queda algo en DE?
	or e			;1457   ; cero si los dos bytes de DE lo son
	jr nz,llena_los_colores_2		;1458   ; no: atras, a 0x1453
	ret			;145a   ; fin de llena_los_colores
casillas_en_orden:		; Por columnas dentro de cada tercio
	ld hl,01800h		;145b
	call apunta_para_escribir		;145e   ; HL, la direccion de la VRAM
	ld a,098h		;1461
	ld b,003h		;1463   ; 3 vueltas
casillas_en_orden_1:
	xor a			;1465   ; A a cero, y sin acarreo
casillas_en_orden_2:
	out (c),a		;1466
	add a,008h		;1468   ; A + 8
	jr nc,casillas_en_orden_2		;146a   ; no: atras, a 0x1466
	inc a			;146c
	cp 008h		;146d   ; 8?
	jr nz,casillas_en_orden_2		;146f   ; no: atras, a 0x1466
	djnz casillas_en_orden_1		;1471   ; repite desde 0x1465, 3 vueltas
	ret			;1473   ; fin de casillas_en_orden
enciende_la_pantalla:		; Registro 1
	ld c,099h		;1474
	ld b,0e2h		;1476
	out (c),b		;1478
	ld b,081h		;147a
	out (c),b		;147c
	ret			;147e   ; fin de enciende_la_pantalla
llena_la_vram:		; BC bytes de A, desde HL
	di			;147f   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex af,af'			;1480   ; guarda A en el otro juego: HL, la direccion de la VRAM
	call apunta_para_escribir		;1481   ; HL, la direccion de la VRAM
llena_la_vram_1:
	ex af,af'			;1484   ; recupera el A guardado: a la VRAM
	out (098h),a		;1485   ; a la VRAM
	ex af,af'			;1487   ; guarda A en el otro juego
	dec bc			;1488   ; BC, una vuelta menos
	ld a,b			;1489   ; queda algo en BC?
	or c			;148a   ; cero si los dos bytes de BC lo son
	jr nz,llena_la_vram_1		;148b   ; no: atras, a 0x1484: a la VRAM
	ei			;148d   ; vuelven las interrupciones, y con ellas la musica
	ret			;148e   ; fin de llena_la_vram
un_byte_a_la_vram:		; -
	di			;148f   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex af,af'			;1490   ; guarda A en el otro juego: HL, la direccion de la VRAM
	call apunta_para_escribir		;1491   ; HL, la direccion de la VRAM
	ex af,af'			;1494   ; recupera el A guardado: a la VRAM
	out (098h),a		;1495   ; a la VRAM
	ei			;1497   ; vuelven las interrupciones, y con ellas la musica
	ret			;1498   ; fin de un_byte_a_la_vram

; ----------------------------------------------------------------------
; DATOS trozo_1499: Un trozo de programa que nadie ejecuta
;   0x1499..0x14a3  (10 bytes)
DATA_trozo_1499:
	defb 0f3h,008h,0cdh,0d3h,014h,008h,0dbh,098h,0fbh,0c9h	; 1499  ..........

; ======================================================================
; CODIGO 0x14a3..0x14b5  (18 bytes)
; ======================================================================


a_la_vram:		; BC bytes de DE en HL
	di			;14a3   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex de,hl			;14a4   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;14a5   ; HL, la direccion de la VRAM
	ex de,hl			;14a8   ; HL pasa a DE: HL, la direccion de la VRAM
a_la_vram_1:
	ld a,(hl)			;14a9   ; lee el byte que toca: a la VRAM
	out (098h),a		;14aa   ; a la VRAM
	inc hl			;14ac   ; HL al byte siguiente, para la proxima
	dec bc			;14ad   ; BC, una vuelta menos
	ld a,b			;14ae   ; queda algo en BC?
	or c			;14af   ; cero si los dos bytes de BC lo son
	jp nz,a_la_vram_1		;14b0   ; no: atras, a 0x14A9: a la VRAM
	ei			;14b3   ; vuelven las interrupciones, y con ellas la musica
	ret			;14b4   ; fin de a_la_vram

; ----------------------------------------------------------------------
; DATOS trozo_14B5: Un trozo de programa que nadie ejecuta
;   0x14b5..0x14c6  (17 bytes)
DATA_trozo_14B5:
	defb 0f3h,0ebh,0cdh,0c6h,014h,0ebh,07eh,0d3h,098h,023h,00bh,078h,0b1h,0c2h,0bbh,014h	; 14b5  ......~..#.x....
	defb 0c9h	; 14c5

; ======================================================================
; CODIGO 0x14c6..0x14d3  (13 bytes)
; ======================================================================


apunta_para_escribir:		; HL, la direccion de la VRAM
	ld a,l			;14c6
	out (099h),a		;14c7   ; al VDP
	ld a,h			;14c9
	and 03fh		;14ca   ; solo 14 bits de direccion
	or 040h		;14cc   ; bit 6: es para escribir
	out (099h),a		;14ce   ; al VDP
	ex (sp),hl			;14d0   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;14d1   ; tiempo muerto: el VDP no va mas deprisa
	ret			;14d2   ; fin de apunta_para_escribir

; ----------------------------------------------------------------------
; DATOS trozo_14D3: Un trozo de programa que nadie ejecuta
;   0x14d3..0x14eb  (24 bytes)
DATA_trozo_14D3:
	defb 07dh,0d3h,099h,07ch,0e6h,03fh,0d3h,099h,0e3h,0e3h,0c9h,07bh,0d3h,099h,07ah,0e6h	; 14d3  }..|.?.....{..z.
	defb 03fh,0f6h,040h,0d3h,099h,0e3h,0e3h,0c9h	; 14e3  ?.@.....

; ======================================================================
; CODIGO 0x14eb..0x14f4  (9 bytes)
; ======================================================================


color_del_msx:		; Con la tabla de 0x1500
	push hl			;14eb   ; guarda HL: hace falta para otra cosa (el byte de color del MSX para cada uno)
	ld hl,01500h		;14ec   ; el byte de color del MSX para cada uno de los 128
	add a,l			;14ef   ; A + el byte de color del MSX para cada uno
	ld l,a			;14f0
	ld a,(hl)			;14f1   ; lee el byte que toca
	pop hl			;14f2   ; HL otra vez, como en 0x14EB
	ret			;14f3   ; fin de color_del_msx

; ----------------------------------------------------------------------
; DATOS trozo_14F4: Un trozo de programa que nadie ejecuta
;   0x14f4..0x1500  (12 bytes)
DATA_trozo_14F4:
	defb 0c9h,0e5h,021h,000h,015h,085h,06fh,07eh,0e1h,0c9h,0b8h,06fh	; 14f4  ..!...o~...o

; ----------------------------------------------------------------------
; DATOS colores_del_spectrum: El byte de color del MSX para cada uno de los
;   128
;   0x1500..0x1580  (128 bytes)
DATA_colores_del_spectrum:
	defb 011h,041h,061h,0d1h,0c1h,071h,091h,0e1h,014h,044h,064h,0d4h,0c4h,074h,094h,0e4h	; 1500  .Aa..q...Dd..t..
	defb 016h,046h,066h,0d6h,0c6h,076h,096h,0e6h,01dh,04dh,06dh,0ddh,0cdh,07dh,09dh,0edh	; 1510  .Ff..v...Mm..}..
	defb 01ch,04ch,06ch,0dch,0cch,07ch,09ch,0ech,017h,047h,067h,0d7h,0c7h,077h,097h,0e7h	; 1520  .Ll..|...Gg..w..
	defb 019h,049h,069h,0d9h,0c9h,079h,099h,0e9h,01eh,04eh,06eh,0deh,0ceh,07eh,09eh,0eeh	; 1530  .Ii..y...Nn..~..
	defb 011h,041h,061h,0d1h,021h,071h,0a1h,0f1h,014h,044h,064h,0d4h,024h,074h,0a4h,0f4h	; 1540  .Aa.!q...Dd.$t..
	defb 016h,046h,066h,0d6h,026h,076h,0a6h,0f6h,01dh,04dh,06dh,0ddh,02dh,07dh,0adh,0fdh	; 1550  .Ff.&v...Mm.-}..
	defb 012h,042h,062h,0d2h,022h,072h,0a2h,0f2h,017h,047h,067h,0d7h,027h,077h,0a7h,0f7h	; 1560  .Bb."r...Gg.'w..
	defb 01ah,04ah,06ah,0dah,02ah,07ah,0aah,0fah,01fh,04fh,06fh,0dfh,02fh,07fh,0afh,0ffh	; 1570  .Jj.*z...Oo./...

; ======================================================================
; CODIGO 0x1580..0x15e3  (99 bytes)
; ======================================================================


pantalla_de_un_color:		; Borra los puntos y pone el color A
	call color_del_msx		;1580   ; con la tabla de 0x1500
	ld hl,02000h		;1583
	ld bc,01800h		;1586
	call llena_la_vram		;1589   ; BC bytes de A, desde HL
	ld hl,00000h		;158c
	ld a,000h		;158f
	ld bc,01800h		;1591
	call llena_la_vram		;1594   ; BC bytes de A, desde HL
	ld hl,01b00h		;1597
	call quita_los_sprites		;159a   ; -
	ret			;159d   ; fin de pantalla_de_un_color
quita_los_sprites:		; -
	ld a,0d0h		;159e
	call un_byte_a_la_vram		;15a0   ; -
	ret			;15a3   ; fin de quita_los_sprites
cierra_la_ventana:		; Dos rayas que se juntan
	xor a			;15a4   ; A a cero, para si ya estan puestos los colores
	ld (0110fh),a		;15a5   ; guarda si ya estan puestos los colores
	ld a,004h		;15a8   ; 4, para el sonido pedido
	ld (0115dh),a		;15aa   ; guarda el sonido pedido
	ld b,040h		;15ad   ; 64 vueltas
cierra_la_ventana_1:
	push bc			;15af   ; guarda BC mientras llama a una_raya
	ei			;15b0   ; vuelven las interrupciones, y con ellas la musica
	halt			;15b1
	ld a,b			;15b2   ; 64 vueltas, a A
	add a,a			;15b3   ; 64 vueltas + 64 vueltas
	ld b,a			;15b4   ; 64 vueltas + 64 vueltas, a B
	push af			;15b5   ; guarda A y banderas mientras llama a una_raya
	call una_raya		;15b6   ; -
	pop af			;15b9   ; A y banderas otra vez, como en 0x15B5
	neg		;15ba   ; A, con el signo cambiado
	and 07fh		;15bc   ; A: solo los bits de 0x7F
	dec a			;15be
	ld b,a			;15bf
	call una_raya		;15c0   ; -
	pop bc			;15c3   ; BC otra vez: 0 vueltas
	djnz cierra_la_ventana_1		;15c4   ; repite desde 0x15AF, 64 vueltas
	ld b,000h		;15c6   ; 0 vueltas
	call una_raya		;15c8   ; -
	ld b,07fh		;15cb   ; 127 vueltas
una_raya:		; -
	ld c,010h		;15cd
	call casilla_a_vram		;15cf   ; de B y C a HL
	di			;15d2   ; sin interrupciones mientras: 28 vueltas
	ld de,00040h		;15d3
	ld b,01ch		;15d6   ; 28 vueltas
una_raya_1:
	call apunta_para_escribir		;15d8   ; HL, la direccion de la VRAM
	ld a,0ffh		;15db
	out (098h),a		;15dd   ; a la VRAM
	add hl,de			;15df   ; HL + DE
	djnz una_raya_1		;15e0   ; repite desde 0x15D8, 28 vueltas: HL, la direccion de la VRAM
	ret			;15e2   ; fin de una_raya

; ----------------------------------------------------------------------
; DATOS trozo_15E3: Un trozo de programa que nadie ejecuta
;   0x15e3..0x15fc  (25 bytes)
DATA_trozo_15E3:
	defb 006h,017h,0c5h,00eh,01fh,0cdh,0fch,015h,00dh,0cbh,079h,028h,0f8h,0c1h,005h,0cbh	; 15e3  ..........y(....
	defb 078h,028h,0efh,0c9h,008h,006h,011h,0a0h,0ffh	; 15f3  x(.......

; ======================================================================
; CODIGO 0x15fc..0x16af  (179 bytes)
; ======================================================================


una_casilla_roja:		; -
	push bc			;15fc   ; guarda BC mientras llama a casilla_a_vram y llena_la_vram
	sla b		;15fd   ; B: x 2
	sla b		;15ff   ; B: x 2
	sla b		;1601   ; B: x 2
	sla c		;1603   ; C: x 2
	sla c		;1605   ; C: x 2
L_1607:
	sla c		;1607   ; C: x 2
	call casilla_a_vram		;1609   ; de B y C a HL
	ld a,h			;160c
	add a,020h		;160d   ; A + 0x20
	ld h,a			;160f
	ld a,011h		;1610
	ld bc,00008h		;1612
	call llena_la_vram		;1615   ; BC bytes de A, desde HL
	pop bc			;1618   ; BC otra vez, como en 0x15FC
	ret			;1619   ; fin de una_casilla_roja
borra_a_casillas:		; -
	ld b,00fh		;161a
borra_a_casillas_1:
	push bc			;161c   ; guarda BC mientras llama a una_casilla_roja
	ld c,01bh		;161d
borra_a_casillas_2:
	call una_casilla_roja		;161f   ; -
	dec c			;1622
	bit 7,c		;1623   ; bit 7 de C?
	jr z,borra_a_casillas_2		;1625   ; no: atras, a 0x161F: -
	pop bc			;1627   ; BC otra vez, como en 0x161C
	dec b			;1628
	bit 7,b		;1629   ; bit 7 de B?
	jr z,borra_a_casillas_1		;162b   ; no: atras, a 0x161C: -
	ret			;162d   ; fin de borra_a_casillas
una_letra:		; Sus ocho puntos y su color
	push hl			;162e   ; guarda HL, que saldra en DE
	ld de,014a7h		;162f
	cp 041h		;1632   ; 0x41?
	jr nc,una_letra_1		;1634   ; no: adelante, a 0x1640
	ld de,016d7h		;1636
	cp 020h		;1639   ; 0x20?
	jr z,una_letra_1		;163b   ; si: adelante, a 0x1640
	ld de,l1607h		;163d   ; 5639: para sumarlo
una_letra_1:
	ld l,a			;1640
	ld h,000h		;1641   ; H a cero, para multiplicar solo L
	add hl,hl			;1643   ; HL x 2, y quedan 2
	add hl,hl			;1644   ; HL x 2, y quedan 1
	add hl,hl			;1645   ; HL x 2, y ya esta
	add hl,de			;1646   ; HL + 5639: para sumarlo
	pop de			;1647   ; DE, con lo que habia en HL
	push de			;1648   ; guarda DE, que saldra en HL
	ld bc,00008h		;1649
	call a_la_vram		;164c   ; BC bytes de DE en HL
	exx			;164f   ; cambia al otro juego de registros
	push bc			;1650   ; guarda BC: hace falta para otra cosa
	exx			;1651   ; vuelve a los de antes
	pop bc			;1652   ; BC otra vez, como en 0x1650
	pop hl			;1653   ; HL, con lo que habia en DE
	ld a,h			;1654
	add a,020h		;1655   ; A + 0x20
	ld h,a			;1657
	ld a,c			;1658
	call color_del_msx		;1659   ; con la tabla de 0x1500
	ld bc,00008h		;165c
	call llena_la_vram		;165f   ; BC bytes de A, desde HL
	ret			;1662   ; fin de una_letra
escribe_un_texto:		; El color, y letras hasta la que lleva el bit 7
	call casilla_a_vram		;1663   ; de B y C a HL
	ld a,(de)			;1666   ; lee el byte que toca
	exx			;1667   ; cambia al otro juego de registros
	ld c,a			;1668
	exx			;1669   ; vuelve a los de antes
	inc de			;166a   ; DE al byte siguiente, que es el que toca
escribe_un_texto_1:
	ld a,(de)			;166b   ; lee el byte que toca
	res 7,a		;166c   ; quita el bit 7 de A
	push hl			;166e   ; guarda HL mientras llama a una_letra
	push de			;166f   ; guarda DE mientras llama a una_letra
	call una_letra		;1670   ; sus ocho puntos y su color
	pop de			;1673   ; DE otra vez, como en 0x166F
	pop hl			;1674   ; HL otra vez, como en 0x166E
	ld bc,00040h		;1675   ; 64: para sumarlo
	ld a,h			;1678
	or 007h		;1679   ; A, con los bits de 7 puestos
	add hl,bc			;167b   ; HL + 64: para sumarlo
	cp h			;167c   ; A, contra 64: para sumarlo, byte alto
	jr nc,escribe_un_texto_2		;167d   ; no: adelante, a 0x168A
	res 6,l		;167f   ; quita el bit 6 de 64: para sumarlo, byte bajo
	res 7,l		;1681   ; quita el bit 7 de 64: para sumarlo, byte bajo
	and 018h		;1683   ; A: solo los bits de 0x18
	ld h,a			;1685
	ld a,008h		;1686
	add a,l			;1688
	ld l,a			;1689
escribe_un_texto_2:
	ld a,(de)			;168a   ; lee el byte que toca
	inc de			;168b   ; DE al byte siguiente, para la proxima
	bit 7,a		;168c   ; bit 7 de A?
	jr z,escribe_un_texto_1		;168e   ; no: atras, a 0x166B: sus ocho puntos y su color
	ret			;1690   ; fin de escribe_un_texto
escribe_los_textos:		; Columna, linea y texto, hasta un 0xFF
	ld a,(ix+000h)		;1691   ; la columna del texto
	cp 0ffh		;1694   ; es 0xFF? (la columna del texto)
	ret z			;1696   ; sale de escribe_los_textos si es igual (la columna del texto)
	add a,a			;1697   ; x 8: la columna del texto
	add a,a			;1698   ; x 8: la columna del texto
	add a,a			;1699   ; x 8: la columna del texto
	ld c,a			;169a   ; la columna del texto + la + + la columna del, a C
	ld a,(ix+001h)		;169b   ; su linea
	add a,a			;169e   ; x 8: su linea
	add a,a			;169f   ; x 8: su linea
	add a,a			;16a0   ; x 8: su linea
	ld b,a			;16a1   ; su linea + su linea + su + su linea + su linea +, a B
	push ix		;16a2   ; IX pasa a DE
	pop de			;16a4   ; y ya esta en DE
	inc de			;16a5   ; DE al byte siguiente, para la proxima
	inc de			;16a6   ; DE al byte siguiente, para la proxima
	call escribe_un_texto		;16a7   ; el color, y letras hasta la que lleva el bit 7
	push de			;16aa   ; DE pasa a IX
	pop ix		;16ab   ; y ya esta en IX
	jr escribe_los_textos		;16ad   ; columna, linea y texto, hasta un 0xFF

; ----------------------------------------------------------------------
; DATOS letras: De la A a la Z, y las cifras, ocho bytes cada una
;   0x16af..0x17df  (304 bytes)
DATA_letras:
	defb 000h,01eh,03eh,024h,06eh,07eh,0e6h,0ceh,000h,07ch,076h,036h,03ch,066h,06eh,0fch	; 16af  ..>$n~...|v6<fn.
	defb 000h,03ch,076h,0e0h,0e0h,0e0h,0ech,078h,000h,07ch,076h,036h,036h,066h,06eh,0fch	; 16bf  .<v....x.|v66fn.
	defb 000h,07eh,076h,030h,03ch,060h,06eh,0feh,000h,07eh,076h,030h,03ch,060h,060h,0f0h	; 16cf  .~v0<`n..~v0<``.
	defb 000h,03ch,076h,0e0h,0eeh,0e6h,0ech,07ch,000h,076h,076h,024h,07ch,064h,06eh,0eeh	; 16df  .<v....|.vv$|dn.
	defb 000h,03ch,038h,018h,018h,030h,030h,078h,000h,01eh,01ch,00ch,00ch,06ch,078h,038h	; 16ef  .<8..00x.....lx8
	defb 000h,076h,076h,02ch,078h,07ch,06eh,0e6h,000h,078h,070h,030h,030h,060h,066h,0feh	; 16ff  .vv,x|n..xp00`f.
	defb 000h,063h,077h,03eh,03eh,06ah,062h,0e7h,000h,076h,074h,03ch,03ch,06ch,064h,0eeh	; 170f  .cw>>jb..vt<<ld.
	defb 000h,03ch,076h,0e6h,0e6h,0eeh,0ech,078h,000h,07ch,076h,036h,03ch,060h,060h,0e0h	; 171f  .<v....x.|v6<``.
	defb 000h,03ch,076h,0e6h,0c6h,0d6h,0ech,07ah,000h,07ch,076h,036h,03ch,06ch,066h,0e6h	; 172f  .<v....z.|v6<lf.
	defb 000h,03ch,076h,0e0h,07ch,00eh,0ech,078h,000h,07eh,05ah,018h,018h,030h,030h,078h	; 173f  .<v.|..x.~Z..00x
	defb 000h,066h,066h,066h,0ceh,0cch,0fch,070h,000h,066h,066h,0e6h,0eeh,0ech,078h,030h	; 174f  .fff...p.ff...x0
	defb 000h,066h,066h,0e6h,0c6h,0d6h,0feh,06ch,000h,076h,076h,03ch,018h,03ch,06eh,0e6h	; 175f  .ff....l.vv<.<n.
	defb 000h,076h,076h,03ch,018h,038h,030h,078h,000h,07eh,04eh,01ch,018h,038h,072h,07eh	; 176f  .vv<.80x.~N..8r~
	defb 000h,000h,000h,000h,000h,00ch,01ch,018h,000h,03ch,076h,0eeh,0f6h,0eeh,0ech,078h	; 177f  .........<v....x
	defb 000h,018h,038h,078h,018h,030h,030h,078h,000h,03ch,07eh,06eh,01ch,038h,072h,07eh	; 178f  ..8x.00x.<~n.8r~
	defb 000h,03ch,06eh,006h,01ch,006h,06eh,03ch,000h,01ch,03ch,06ch,05eh,07eh,018h,03ch	; 179f  .<n...n<..<l^~.<
	defb 000h,07ch,066h,060h,07ch,00eh,0ech,078h,000h,03ch,076h,0e0h,0fch,0ceh,0ech,078h	; 17af  .|f`|..x.<v....x
	defb 000h,07eh,06eh,00ch,01ch,038h,030h,078h,000h,03ch,076h,066h,0fch,0ceh,0ech,078h	; 17bf  .~n..80x.<vf...x
	defb 000h,03ch,076h,0e6h,07eh,00eh,0ech,078h,000h,000h,000h,000h,000h,000h,000h,000h	; 17cf  .<v.~..x........

; ======================================================================
; CODIGO 0x17df..0x18c5  (230 bytes)
; ======================================================================


pinta_las_energias:		; -
	push hl			;17df   ; guarda HL mientras llama a una_barra
	ld a,(0235fh)		;17e0   ; la energia de Axel
	ld c,060h		;17e3
	call una_barra		;17e5   ; de abajo arriba
	ld a,(02367h)		;17e8   ; la energia de Lidenbrock
	ld c,030h		;17eb
	call una_barra		;17ed   ; de abajo arriba
	ld a,(0236fh)		;17f0   ; la energia de Grauben
	ld c,090h		;17f3
	call una_barra		;17f5   ; de abajo arriba
	pop hl			;17f8   ; HL otra vez, como en 0x17DF
	ret			;17f9   ; fin de pinta_las_energias
una_barra:		; De abajo arriba
	srl a		;17fa   ; A: entre 2
	srl a		;17fc   ; A: entre 2
	ld b,0b7h		;17fe
	and a			;1800   ; mira si A es cero
	jr z,una_barra_2		;1801   ; si: adelante, a 0x181A: de B y C a HL
una_barra_1:
	push af			;1803   ; guarda A y banderas mientras llama a casilla_a_vram y tres_colores
	push bc			;1804   ; guarda BC mientras llama a casilla_a_vram y tres_colores
	call casilla_a_vram		;1805   ; de B y C a HL
	ld a,0c7h		;1808
	call tres_colores		;180a   ; -
	pop bc			;180d   ; BC otra vez, como en 0x1804
	ld a,b			;180e
	sub 004h		;180f   ; A - 4
	ld b,a			;1811
	pop af			;1812   ; A y banderas otra vez, como en 0x1803
	dec a			;1813
	jr nz,una_barra_1		;1814   ; no: atras, a 0x1803: de B y C a HL
	ld a,b			;1816
	cp 097h		;1817   ; 0x97?
	ret z			;1819   ; sale de una_barra si es igual
una_barra_2:
	push bc			;181a   ; guarda BC mientras llama a casilla_a_vram y tres_colores
	call casilla_a_vram		;181b   ; de B y C a HL
	ld a,0ffh		;181e
	call tres_colores		;1820   ; -
	pop bc			;1823   ; BC otra vez, como en 0x181A
	ld a,b			;1824
	sub 004h		;1825   ; A - 4
	ld b,a			;1827
	cp 097h		;1828   ; 0x97?
	jr nz,una_barra_2		;182a   ; no: atras, a 0x181A: de B y C a HL
	ret			;182c   ; fin de una_barra
tres_colores:		; -
	dec l			;182d
	dec l			;182e
	dec l			;182f
	ld bc,00004h		;1830
	call llena_la_vram		;1833   ; BC bytes de A, desde HL
	ret			;1836   ; fin de tres_colores
mapa_de_los_caminos:		; Una marca por explorador, en su raya
	di			;1837   ; sin interrupciones mientras: donde esta la marca de Axel
	ld bc,(018cfh)		;1838   ; donde esta la marca de Axel
	call borra_una_marca		;183c   ; -
	ld bc,(018d1h)		;183f   ; donde esta la marca de Lidenbrock
	call borra_una_marca		;1843   ; -
	ld bc,(018d3h)		;1846   ; donde esta la marca de Grauben
	call borra_una_marca		;184a   ; -
	ei			;184d   ; vuelven las interrupciones, y con ellas la musica
	ld hl,018d5h		;184e   ; la cuenta del parpadeo
	inc (hl)			;1851   ; la cuenta del parpadeo + 1
	ld a,(hl)			;1852   ; lee la cuenta del parpadeo
	and 004h		;1853   ; la cuenta del parpadeo: solo los bits de 4
	jr z,mapa_de_los_caminos_5		;1855   ; si: adelante, a 0x189B
	ld ix,02359h		;1857   ; los tres exploradores
	ld b,003h		;185b   ; 3 vueltas
mapa_de_los_caminos_1:
	push bc			;185d   ; guarda BC mientras llama a pinta_una_marca
	ld a,(ix+001h)		;185e   ; la pantalla en que esta
	sub 001h		;1861   ; la pantalla en que esta - 1
	jr c,mapa_de_los_caminos_4		;1863   ; si: adelante, a 0x1893
	ld c,a			;1865   ; la pantalla en que esta, a C
	sub 022h		;1866   ; la pantalla en que esta - 0x22
	jr c,mapa_de_los_caminos_2		;1868   ; si: adelante, a 0x1870: quien es
	ld c,a			;186a   ; la pantalla en que esta, a C
	sub 01fh		;186b   ; la pantalla en que esta - 0x1F
	jr c,mapa_de_los_caminos_2		;186d   ; si: adelante, a 0x1870: quien es
	ld c,a			;186f   ; la pantalla en que esta, a C
mapa_de_los_caminos_2:
	ld a,c			;1870   ; la pantalla en que esta, a A
	add a,a			;1871   ; la pantalla en que esta + la pantalla en que esta
	add a,0a8h		;1872   ; la pantalla en que esta + la pantalla en que esta + 0xA8
	ld c,a			;1874   ; la pantalla en que esta + la pantalla en que esta, a C
	ld a,(ix+004h)		;1875   ; quien es
	cp 001h		;1878   ; quien es: 1?
	ld hl,018cfh		;187a   ; donde esta la marca de Axel
	ld b,0abh		;187d
	jr c,mapa_de_los_caminos_3		;187f   ; si: adelante, a 0x188D: -
	ld hl,018d1h		;1881   ; donde esta la marca de Lidenbrock
	ld b,0a3h		;1884   ; 0xA3, para B en donde esta la marca de Grauben
	jr z,mapa_de_los_caminos_3		;1886   ; si: adelante, a 0x188D: -
	ld hl,018d3h		;1888   ; donde esta la marca de Grauben
	ld b,0b3h		;188b   ; 0xB3, para B en donde esta la marca de Grauben
mapa_de_los_caminos_3:
	ld (hl),c			;188d   ; guarda la pantalla en que esta + la pantalla en que esta en donde esta la marca de Grauben
	inc hl			;188e   ; HL al byte siguiente de donde esta la marca de Grauben
	ld (hl),b			;188f   ; guarda B en donde esta la marca de Grauben
	call pinta_una_marca		;1890   ; -
mapa_de_los_caminos_4:
	ld bc,00008h		;1893   ; 8: para sumarlo
	add ix,bc		;1896   ; IX, 8 mas: a lo que sigue
	pop bc			;1898   ; BC otra vez, como en 0x185D
	djnz mapa_de_los_caminos_1		;1899   ; repite desde 0x185D, 3 vueltas: la pantalla en que esta
mapa_de_los_caminos_5:
	ei			;189b   ; vuelven las interrupciones, y con ellas la musica
	ret			;189c   ; fin de mapa_de_los_caminos
pinta_una_marca:		; -
	push bc			;189d   ; guarda BC mientras llama a casilla_a_vram
	call casilla_a_vram		;189e   ; de B y C a HL
	pop bc			;18a1   ; BC otra vez, como en 0x189D
	ex de,hl			;18a2   ; HL pasa a DE: de B y C a HL
	ld a,c			;18a3
	and 006h		;18a4   ; A: solo los bits de 6
	ld c,a			;18a6
	ld hl,018c7h		;18a7   ; una por desvio
	add a,l			;18aa   ; HL + A, sin tocar otros registros: una por desvio
	ld l,a			;18ab   ; L, ya sumado
	adc a,h			;18ac   ; el acarreo pasa a H
	sub l			;18ad   ; sin contar L dos veces
	ld h,a			;18ae   ; H, ya sumado: HL listo
	ld bc,00002h		;18af
	jp a_la_vram		;18b2   ; BC bytes de DE en HL
borra_una_marca:		; -
	ld a,b			;18b5
	and a			;18b6   ; mira si A es cero
	ret z			;18b7   ; sale de borra_una_marca si es cero
	call casilla_a_vram		;18b8   ; de B y C a HL
	ld bc,00002h		;18bb
	ld de,018c5h		;18be   ; -
	ex de,hl			;18c1   ; HL pasa a DE: -
	jp a_la_vram		;18c2   ; BC bytes de DE en HL

; ----------------------------------------------------------------------
; DATOS marca_borrada: -
;   0x18c5..0x18c7  (2 bytes)
DATA_marca_borrada:
	defb 0ffh,0ffh	; 18c5

; ----------------------------------------------------------------------
; DATOS marcas: Una por desvio
;   0x18c7..0x18cf  (8 bytes)
DATA_marcas:
	defb 03fh,03fh,0cfh,0cfh,0f3h,0f3h,0fch,0fch	; 18c7  ??......

; ----------------------------------------------------------------------
; DATOS donde_estan_las_marcas: Y la cuenta del parpadeo
;   0x18cf..0x18d6  (7 bytes)
DATA_donde_estan_las_marcas:
	defb 000h,000h,000h,000h,000h,000h,000h	; 18cf

; ======================================================================
; CODIGO 0x18d6..0x18e5  (15 bytes)
; ======================================================================


numero_al_azar:		; Con el registro R
	push hl			;18d6   ; guarda HL: hace falta para otra cosa (de antes)
	ld hl,(018e5h)		;18d7   ; el numero de antes
	ld a,r		;18da   ; un numero al azar: el registro R
	rrca			;18dc   ; un numero al azar: gira a la derecha
	adc a,l			;18dd   ; un numero al azar + el numero de antes, byte bajo
	xor (hl)			;18de   ; un numero al azar + el numero de, comparado, bit a bit, con el numero de antes
	ld l,a			;18df   ; un numero al azar + el numero de antes, byte bajo, a L
	ld (018e5h),hl		;18e0   ; guarda el numero de antes
	pop hl			;18e3   ; HL otra vez, como en 0x18D6
	ret			;18e4   ; fin de numero_al_azar

; ----------------------------------------------------------------------
; DATOS numero_de_antes: -
;   0x18e5..0x18e7  (2 bytes)
DATA_numero_de_antes:
	defb 000h,0a7h	; 18e5

; ======================================================================
; CODIGO 0x18e7..0x1918  (49 bytes)
; ======================================================================


temblor:		; Una lista de cuanto sube y baja la ventana
	ld hl,01919h		;18e7   ; por donde va el temblor
	ld a,(hl)			;18ea   ; lee por donde va el temblor
	and a			;18eb   ; mira si A es cero
	ret z			;18ec   ; sale de temblor si es cero
	inc (hl)			;18ed   ; por donde va el temblor + 1
	push hl			;18ee   ; guarda HL: hace falta para otra cosa (la lista del temblor)
	ld hl,0191ah		;18ef   ; la lista del temblor
	add a,l			;18f2   ; HL + A, sin tocar otros registros: la lista del temblor
	ld l,a			;18f3   ; L, ya sumado
	adc a,h			;18f4   ; el acarreo pasa a H
	sub l			;18f5   ; sin contar L dos veces
	ld h,a			;18f6   ; H, ya sumado: HL listo
	ld a,(hl)			;18f7   ; lee el byte que toca
	pop hl			;18f8   ; HL otra vez, como en 0x18EE
	cp 080h		;18f9   ; 0x80?
	jr nz,temblor_1		;18fb   ; no: adelante, a 0x18FF: lo que tiembla la ventana
	xor a			;18fd   ; A a cero, y sin acarreo
	ld (hl),a			;18fe   ; lo guarda donde apunta HL
temblor_1:
	ld (01918h),a		;18ff   ; guarda lo que tiembla la ventana
	and a			;1902   ; mira si A es cero
	jr z,temblor_2		;1903   ; si: adelante, a 0x190A: la linea de debajo del bufer
	ld a,002h		;1905   ; 2, para el sonido pedido
	ld (0115dh),a		;1907   ; guarda el sonido pedido
temblor_2:
	ld hl,0a680h		;190a   ; la linea de debajo del bufer
	ld e,l			;190d   ; la linea de debajo del bufer, byte bajo, a E
	ld d,h			;190e   ; la linea de debajo del bufer, byte alto, a D
	inc de			;190f   ; DE al byte siguiente, para la proxima
	ld bc,0007fh		;1910   ; 127 bytes
	ld (hl),0ffh		;1913   ; 0xFF, en la linea de debajo del bufer
	ldir		;1915   ; copia la linea de debajo del bufer
	ret			;1917   ; fin de temblor

; ----------------------------------------------------------------------
; DATOS lo_que_tiembla: -
;   0x1918..0x1919  (1 bytes)
DATA_lo_que_tiembla:
	defb 000h	; 1918

; ----------------------------------------------------------------------
; DATOS lista_del_temblor: -
;   0x1919..0x1936  (29 bytes)
DATA_lista_del_temblor:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1919  ................
	defb 000h,000h,000h,000h,008h,002h,0fdh,000h,004h,002h,0ffh,000h,080h	; 1929  .............

; ======================================================================
; CODIGO 0x1936..0x195e  (40 bytes)
; ======================================================================


pide_una_letra:		; Recorre el teclado
	call espera_a_que_sueltes		;1936   ; todas
pide_una_letra_1:
	ld hl,0195eh		;1939   ; bit y letra de cada tecla
	ld bc,00900h		;193c
pide_una_letra_2:
	ld d,008h		;193f
pide_una_letra_3:
	di			;1941   ; sin interrupciones mientras: que fila del teclado
	in a,(0aah)		;1942   ; que fila del teclado
	and 0f0h		;1944   ; A: solo los bits de 0xF0
	add a,c			;1946
	out (0aah),a		;1947   ; que fila del teclado
	in a,(0a9h)		;1949   ; la fila del teclado
	ei			;194b   ; vuelven las interrupciones, y con ellas la musica
	and (hl)			;194c   ; A, solo lo comun con bit y letra de cada tecla
	inc hl			;194d   ; HL al byte siguiente de bit y letra de cada tecla
	jr z,pide_una_letra_4		;194e   ; si: adelante, a 0x1959: la letra pulsada
	inc hl			;1950   ; HL al byte siguiente de bit y letra de cada tecla
	dec d			;1951
	jr nz,pide_una_letra_3		;1952   ; no: atras, a 0x1941: que fila del teclado
	inc c			;1954
	djnz pide_una_letra_2		;1955   ; repite desde 0x193F, B vueltas: que fila del teclado
	jr pide_una_letra_1		;1957   ; atras, a 0x1939: bit y letra de cada tecla
pide_una_letra_4:
	ld a,(hl)			;1959   ; lee bit y letra de cada tecla
	ld (01a18h),a		;195a   ; guarda la letra pulsada
	ret			;195d   ; fin de pide_una_letra

; ----------------------------------------------------------------------
; DATOS teclas_para_escribir: Bit y letra de cada tecla
;   0x195e..0x1a18  (186 bytes)
DATA_teclas_para_escribir:
	defb 001h,030h,002h,031h,004h,032h,008h,033h,010h,034h,020h,035h,040h,036h,080h,037h	; 195e  .0.1.2.3.4 5@6.7
	defb 001h,038h,002h,039h,004h,000h,008h,000h,010h,000h,020h,000h,040h,000h,080h,000h	; 196e  .8.9...... .@...
	defb 001h,000h,002h,000h,004h,000h,008h,000h,010h,000h,020h,000h,040h,041h,080h,042h	; 197e  .......... .@A.B
	defb 001h,043h,002h,044h,004h,045h,008h,046h,010h,047h,020h,048h,040h,049h,080h,04ah	; 198e  .C.D.E.F.G H@I.J
	defb 001h,04bh,002h,04ch,004h,04dh,008h,04eh,010h,04fh,020h,050h,040h,051h,080h,052h	; 199e  .K.L.M.N.O P@Q.R
	defb 001h,053h,002h,054h,004h,055h,008h,056h,010h,057h,020h,058h,040h,059h,080h,05ah	; 19ae  .S.T.U.V.W X@Y.Z
	defb 001h,000h,002h,000h,004h,000h,008h,000h,010h,000h,020h,000h,040h,000h,080h,000h	; 19be  .......... .@...
	defb 001h,000h,002h,000h,004h,000h,008h,000h,010h,000h,020h,000h,040h,000h,080h,00dh	; 19ce  .......... .@...
	defb 001h,020h,002h,000h,004h,000h,008h,000h,010h,000h,020h,000h,040h,000h,080h,000h	; 19de  . ........ .@...
	defb 000h,05ah,058h,043h,056h,041h,053h,044h,046h,047h,051h,057h,045h,052h,054h,031h	; 19ee  .ZXCVASDFGQWERT1
	defb 032h,033h,034h,035h,030h,039h,038h,037h,036h,050h,04fh,049h,055h,059h,00dh,04ch	; 19fe  234509876POIUY.L
	defb 04bh,04ah,048h,020h,000h,04dh,04eh,042h,000h,000h	; 1a0e  KJH .MNB..

; ----------------------------------------------------------------------
; DATOS letra_pulsada: -
;   0x1a18..0x1a19  (1 bytes)
DATA_letra_pulsada:
	defb 000h	; 1a18

; ======================================================================
; CODIGO 0x1a19..0x1b8f  (374 bytes)
; ======================================================================


arranque:		; Pantalla, sonido, la clave y el marcador
	di			;1a19   ; sin interrupciones mientras: registros, puntos, colores y casillas
	ld sp,0105fh		;1a1a
	call prepara_la_pantalla		;1a1d   ; registros, puntos, colores y casillas
	call pon_la_interrupcion		;1a20   ; un jp a la nuestra en 0x0038
	call pide_la_clave		;1a23   ; Y no sigue hasta que vale
	call ensenia_el_marcador		;1a26   ; -
	call tabla_de_bytes_girados		;1a29   ; 256, en 0xB800
pide_que_dispares:		; -
	ld ix,0321fh		;1a2c
	call escribe_los_textos		;1a30   ; columna, linea y texto, hasta un 0xFF
pide_que_dispares_1:
	call lee_el_mando		;1a33   ; E
	ld a,e			;1a36
	and 010h		;1a37   ; A: solo los bits de 0x10
	jr z,pide_que_dispares_1		;1a39   ; si: atras, a 0x1A33: E
	call espera_a_que_sueltes		;1a3b   ; todas
	call empieza_la_fase		;1a3e   ; con los que digan la clave, y las panteras en su sitio
vuelta_de_la_partida:		; Todo lo que se mueve, una vez
	ei			;1a41   ; vuelven las interrupciones, y con ellas la musica
	call elige_explorador		;1a42   ; teclas 1, 2 y 3, si no ha muerto
	call mueve_al_que_mandas		;1a45   ; anda, se agacha, y pasa de pantalla
	ei			;1a48   ; vuelven las interrupciones, y con ellas la musica
	call mira_si_han_llegado		;1a49   ; Y si no queda nadie por llegar, el final
	call pantalla_del_plano		;1a4c   ; las ocho piezas grandes de esta pantalla
	call monta_el_fondo		;1a4f   ; siete piezas de ancho y cuatro de alto
	call temblor		;1a52   ; una lista de cuanto sube y baja la ventana
	call espera_tras_la_muerte		;1a55   ; Y pasa a otro
	call pinta_a_los_exploradores		;1a58   ; A los tres
	call mueve_los_pterodactilos		;1a5b   ; veintiseis
	call mueve_las_panteras		;1a5e   ; veintinueve
	call mueve_los_tiranosaurios		;1a61   ; nueve
	ei			;1a64   ; vuelven las interrupciones, y con ellas la musica
	call pon_los_colores		;1a65   ; la primera vez, amarillo oscuro
	ei			;1a68   ; vuelven las interrupciones, y con ellas la musica
	call sube_la_ventana		;1a69   ; 112 lineas
	ei			;1a6c   ; vuelven las interrupciones, y con ellas la musica
	call cura_grauben		;1a6d   ; con la N
	ei			;1a70   ; vuelven las interrupciones, y con ellas la musica
	call mapa_de_los_caminos		;1a71   ; una marca por explorador, en su raya
	ei			;1a74   ; vuelven las interrupciones, y con ellas la musica
	call pausa		;1a75   ; espacio, a empezar de cero
	jr vuelta_de_la_partida		;1a78   ; todo lo que se mueve, una vez
empieza_la_fase:		; Con los que digan la clave, y las panteras en su sitio
	ld hl,0b700h		;1a7a   ; la linea de encima, y la tabla de colores
	ld de,0b701h		;1a7d
	ld bc,000ffh		;1a80   ; 255 bytes
	ld (hl),0ffh		;1a83   ; 0xFF, en la linea de encima, y la tabla de colores
	ldir		;1a85   ; copia la linea de encima
	xor a			;1a87   ; A a cero, para si se ha acabado
	ld (03196h),a		;1a88   ; guarda si se ha acabado
	ld (0110fh),a		;1a8b   ; guarda si ya estan puestos los colores
	ld de,02359h		;1a8e   ; los tres exploradores
	ld hl,02371h		;1a91   ; para volver a empezar
	ld bc,00018h		;1a94   ; 24 bytes
	ldir		;1a97   ; copia para volver a empezar en: los tres exploradores
	ld ix,02359h		;1a99   ; los tres exploradores
	ld hl,03197h		;1a9d   ; quien viene de la fase 2
	ld a,(hl)			;1aa0   ; lee quien viene de la fase 2
	res 7,a		;1aa1   ; quita el bit 7 de quien viene de la fase 2
	cp (hl)			;1aa3   ; quien viene de la fase 2, contra quien viene de la fase 2
	jr z,empieza_la_fase_1		;1aa4   ; si: adelante, a 0x1AB2: quien es
	ld (ix+005h),080h		;1aa6   ; su estado: 0x80
	ld (ix+006h),000h		;1aaa   ; su energia, a cero
	ld (ix+000h),0f0h		;1aae   ; su sitio en el camino: 0xF0
empieza_la_fase_1:
	ld (ix+004h),a		;1ab2   ; guarda quien es
	inc hl			;1ab5   ; HL al byte siguiente de quien viene de la fase 2
	ld a,(hl)			;1ab6   ; lee quien viene de la fase 2
	res 7,a		;1ab7   ; quita el bit 7 de quien viene de la fase 2
	cp (hl)			;1ab9   ; quien viene de la fase 2, contra quien viene de la fase 2
	jr z,empieza_la_fase_2		;1aba   ; si: adelante, a 0x1AC8
	ld (ix+00dh),080h		;1abc
	ld (ix+00eh),000h		;1ac0
	ld (ix+008h),0f0h		;1ac4
empieza_la_fase_2:
	ld (ix+00ch),a		;1ac8
	inc hl			;1acb   ; HL al byte siguiente de quien viene de la fase 2
	ld a,(hl)			;1acc   ; lee quien viene de la fase 2
	res 7,a		;1acd   ; quita el bit 7 de quien viene de la fase 2
	cp (hl)			;1acf   ; quien viene de la fase 2, contra quien viene de la fase 2
	jr z,empieza_la_fase_3		;1ad0   ; si: adelante, a 0x1ADE: si no queda ninguno, GAME OVER
	ld (ix+015h),080h		;1ad2
	ld (ix+016h),000h		;1ad6
	ld (ix+010h),0f0h		;1ada
empieza_la_fase_3:
	ld (ix+014h),a		;1ade
	inc hl			;1ae1   ; HL al byte siguiente de quien viene de la fase 2
	call busca_uno_vivo		;1ae2   ; si no queda ninguno, GAME OVER
	call pinta_las_energias		;1ae5   ; -
	ld iy,03007h		;1ae8   ; los tiranosaurios
	ld b,009h		;1aec   ; 9 vueltas
empieza_la_fase_4:
	ld a,(iy+003h)		;1aee   ; donde acaba, byte alto
	sub (iy+001h)		;1af1   ; donde empieza, byte alto
	srl a		;1af4   ; entre 2: donde empieza, byte alto
	add a,(iy+001h)		;1af6   ; donde empieza, byte alto
	ld (iy+005h),a		;1af9   ; guarda la pantalla en que esta
	ld (iy+004h),080h		;1afc   ; su sitio en el camino: 0x80
	ld a,(iy+00ch)		;1b00   ; su aguante de fabrica
	ld (iy+008h),a		;1b03   ; guarda su aguante
	xor a			;1b06   ; A a cero, para por donde va su ataque
	ld (iy+009h),a		;1b07   ; guarda por donde va su ataque
	ld de,0000dh		;1b0a   ; 13: para sumarlo
	add iy,de		;1b0d   ; IY, 13 mas: a lo que sigue
	djnz empieza_la_fase_4		;1b0f   ; repite desde 0x1AEE, 9 vueltas: donde acaba, byte alto
	ld iy,02b86h		;1b11   ; las panteras
	ld b,01dh		;1b15   ; 29 vueltas
empieza_la_fase_5:
	ld (iy+006h),058h		;1b17   ; su linea: 0x58
	ld a,(iy+007h)		;1b1b   ; hacia donde va
	and 080h		;1b1e   ; hacia donde va: solo los bits de 0x80
	add a,001h		;1b20   ; hacia donde va + 1
	ld (iy+007h),a		;1b22   ; guarda hacia donde va
	ld (iy+008h),00ah		;1b25   ; su aguante: 0x0A
	ld (iy+009h),000h		;1b29   ; por donde va su ataque, a cero
	ld de,0000ah		;1b2d   ; 10: para sumarlo
	add iy,de		;1b30   ; IY, 10 mas: a lo que sigue
	djnz empieza_la_fase_5		;1b32   ; repite desde 0x1B17, 29 vueltas: su linea:
	ld iy,027e0h		;1b34   ; los pterodactilos
	ld b,01ah		;1b38   ; 26 vueltas
empieza_la_fase_6:
	ld (iy+006h),020h		;1b3a   ; su linea: 0x20
	ld (iy+009h),000h		;1b3e   ; por donde va su ataque, a cero
	ld (iy+008h),01eh		;1b42   ; su aguante: 0x1E
	ld de,0000ah		;1b46   ; 10: para sumarlo
	add iy,de		;1b49   ; IY, 10 mas: a lo que sigue
	djnz empieza_la_fase_6		;1b4b   ; repite desde 0x1B3A, 26 vueltas: su linea:
	ld hl,0319ah		;1b4d   ; quien ha llegado
	set 7,(hl)		;1b50   ; pone el bit 7 de quien ha llegado
	inc hl			;1b52   ; HL al byte siguiente de quien ha llegado
	set 7,(hl)		;1b53   ; pone el bit 7 de quien ha llegado
	inc hl			;1b55   ; HL al byte siguiente de quien ha llegado
	set 7,(hl)		;1b56   ; pone el bit 7 de quien ha llegado
	ret			;1b58   ; fin de empieza_la_fase
pausa:		; Espacio, a empezar de cero; otra, sigue
	call lee_el_mando		;1b59   ; E
	ld a,e			;1b5c
	and 020h		;1b5d   ; A: solo los bits de 0x20
	ret z			;1b5f   ; sale de pausa si es cero
	call espera_otra_tecla		;1b60   ; -
	call cierra_la_ventana		;1b63   ; dos rayas que se juntan
	xor a			;1b66   ; A a cero, para si ya estan puestos los colores
	ld (0110fh),a		;1b67   ; guarda si ya estan puestos los colores
	ld ix,01b8fh		;1b6a   ; -
	call escribe_los_textos		;1b6e   ; columna, linea y texto, hasta un 0xFF
	call espera_otra_tecla		;1b71   ; -
	ei			;1b74   ; vuelven las interrupciones, y con ellas la musica
	ld a,008h		;1b75
	call lee_una_fila		;1b77   ; la fila A del teclado
	and 001h		;1b7a   ; A: solo los bits de 1
	push af			;1b7c   ; guarda A y banderas mientras llama a borra_a_casillas
	call borra_a_casillas		;1b7d   ; -
	pop af			;1b80   ; A y banderas otra vez: si se ha acabado
	ret nz			;1b81   ; sale de pausa si no es cero: -
	ld a,(03196h)		;1b82   ; si se ha acabado
	and a			;1b85   ; es cero? (si se ha acabado)
	jp z,game_over		;1b86   ; si: -
	call enhorabuena		;1b89   ; Y los nombres de los que lo han conseguido
	jp pide_que_dispares		;1b8c   ; -

; ----------------------------------------------------------------------
; DATOS textos_de_la_pausa: -
;   0x1b8f..0x1bd9  (74 bytes)
DATA_textos_de_la_pausa:
	defb 008h,004h,004h,050h,055h,04ch,053h,041h,03ah,020h,0a0h,008h,006h,042h,045h,053h	; 1b8f  ...PULSA: ...BES
	defb 050h,041h,043h,049h,04fh,0a0h,008h,007h,002h,050h,041h,052h,041h,020h,052h,045h	; 1b9f  PACIO....PARA RE
	defb 049h,04eh,049h,043h,049h,041h,04ch,049h,05ah,041h,0d2h,008h,009h,044h,04fh,054h	; 1baf  INICIALIZA...DOT
	defb 052h,041h,020h,054h,045h,043h,04ch,0c1h,008h,00ah,004h,050h,041h,052h,041h,020h	; 1bbf  RA TECL....PARA 
	defb 043h,04fh,04eh,054h,049h,04eh,055h,041h,0d2h,0ffh	; 1bcf  CONTINUA..

; ======================================================================
; CODIGO 0x1bd9..0x1c32  (89 bytes)
; ======================================================================


cae_en_la_pantalla:		; Sin acarreo, y E, su columna
	ld a,(02277h)		;1bd9   ; que pantalla se ve
	ld h,a			;1bdc   ; que pantalla se ve, a H
	ld l,000h		;1bdd
	push hl			;1bdf   ; guarda HL: hace falta para otra cosa
	push de			;1be0   ; guarda DE: hace falta para otra cosa
	ld bc,00020h		;1be1   ; 32: para sumarlo
	add hl,bc			;1be4   ; HL + 32: para sumarlo
	ex de,hl			;1be5   ; HL pasa a DE, y al reves
	add hl,bc			;1be6   ; HL + 32: para sumarlo
	and a			;1be7   ; quita el acarreo antes de restar
	sbc hl,de		;1be8   ; 32: para sumarlo - 32: para sumarlo
	ld a,l			;1bea   ; 32: para sumarlo, byte bajo, a A
	pop de			;1beb   ; DE otra vez, como en 0x1BE0
	pop hl			;1bec   ; HL otra vez, como en 0x1BDF
	ret c			;1bed   ; sale de cae_en_la_pantalla si hay acarreo
	ld bc,00100h		;1bee   ; 256: para sumarlo
	add hl,bc			;1bf1   ; HL + 256: para sumarlo
	and a			;1bf2   ; quita el acarreo antes de restar
	sbc hl,de		;1bf3   ; 256: para sumarlo - DE
	ret c			;1bf5   ; sale de cae_en_la_pantalla si hay acarreo
	ld e,a			;1bf6
	ret			;1bf7   ; fin de cae_en_la_pantalla
pinta_una_figura:		; La A: varias piezas, cada una con su sitio
	rlca			;1bf8   ; A: gira a la izquierda
	add a,a			;1bf9   ; dos bytes por figura
	ld hl,01c32h		;1bfa   ; ciento diez
	add a,l			;1bfd   ; HL + A, sin tocar otros registros: ciento diez
	ld l,a			;1bfe   ; L, ya sumado
	adc a,h			;1bff   ; el acarreo pasa a H
	sub l			;1c00   ; sin contar L dos veces
	ld h,a			;1c01   ; H, ya sumado: HL listo
	ld a,(hl)			;1c02   ; lee el byte que toca
	inc hl			;1c03   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;1c04
	ld l,a			;1c05
	ld c,b			;1c06
	ld b,(hl)			;1c07
	inc hl			;1c08   ; HL al byte siguiente, para la proxima
	push hl			;1c09   ; HL pasa a IX
	pop ix		;1c0a   ; y ya esta en IX
pinta_una_figura_1:
	push bc			;1c0c   ; guarda BC mientras llama a cae_en_la_pantalla y pinta_una_pieza
	push de			;1c0d   ; guarda DE mientras llama a cae_en_la_pantalla y pinta_una_pieza
	ld l,(ix+000h)		;1c0e   ; la columna de la pieza
	ld h,(ix+001h)		;1c11   ; la columna, byte alto
	add hl,de			;1c14   ; HL + DE
	ex de,hl			;1c15   ; HL pasa a DE: la columna, byte alto
	push bc			;1c16   ; guarda BC mientras llama a cae_en_la_pantalla
	call cae_en_la_pantalla		;1c17   ; sin acarreo, y E, su columna
	pop bc			;1c1a   ; BC otra vez: su linea
	ld a,c			;1c1b
	jr c,pinta_una_figura_2		;1c1c   ; si: adelante, a 0x1C28
	add a,(ix+002h)		;1c1e   ; su linea
	ld d,a			;1c21
	ld a,(ix+003h)		;1c22   ; que dibujo es
	call pinta_una_pieza		;1c25   ; la A, con mascara
pinta_una_figura_2:
	ld bc,00004h		;1c28   ; 4: para sumarlo
	add ix,bc		;1c2b   ; IX, 4 mas: a lo que sigue
	pop de			;1c2d   ; DE otra vez, como en 0x1C0D
	pop bc			;1c2e   ; BC otra vez, como en 0x1C0C
	djnz pinta_una_figura_1		;1c2f   ; repite desde 0x1C0C, B vueltas: la columna de la pieza
	ret			;1c31   ; fin de pinta_una_figura

; ----------------------------------------------------------------------
; DATOS figuras: Ciento diez: donde esta cada una
;   0x1c32..0x1d0e  (220 bytes)
DATA_figuras:
	defb 00eh,01dh,013h,01dh,018h,01dh,01dh,01dh,022h,01dh,027h,01dh,02ch,01dh,031h,01dh	; 1c32  ........".'.,.1.
	defb 036h,01dh,03bh,01dh,040h,01dh,045h,01dh,04ah,01dh,04fh,01dh,054h,01dh,059h,01dh	; 1c42  6.;.@.E.J.O.T.Y.
	defb 05eh,01dh,063h,01dh,068h,01dh,075h,01dh,082h,01dh,08fh,01dh,09ch,01dh,0a9h,01dh	; 1c52  ^.c.h.u.........
	defb 0b6h,01dh,0c3h,01dh,0d0h,01dh,0ddh,01dh,0eah,01dh,0f7h,01dh,004h,01eh,011h,01eh	; 1c62  ................
	defb 01eh,01eh,02bh,01eh,038h,01eh,045h,01eh,052h,01eh,05fh,01eh,06ch,01eh,081h,01eh	; 1c72  ..+.8.E.R._.l...
	defb 096h,01eh,0abh,01eh,0c0h,01eh,0d5h,01eh,0eah,01eh,0ffh,01eh,014h,01fh,029h,01fh	; 1c82  ..............).
	defb 03eh,01fh,053h,01fh,068h,01fh,07dh,01fh,092h,01fh,0a7h,01fh,0bch,01fh,0c1h,01fh	; 1c92  >.S.h.}.........
	defb 0c6h,01fh,0cbh,01fh,0d0h,01fh,0d5h,01fh,0dah,01fh,0dfh,01fh,0e4h,01fh,0e9h,01fh	; 1ca2  ................
	defb 0eeh,01fh,0ffh,01fh,004h,020h,019h,020h,01eh,020h,033h,020h,038h,020h,04dh,020h	; 1cb2  ..... . . 3 8 M 
	defb 052h,020h,067h,020h,06ch,020h,07dh,020h,082h,020h,093h,020h,098h,020h,0adh,020h	; 1cc2  R g l } . . . . 
	defb 0c2h,020h,0d7h,020h,0ech,020h,0fdh,020h,002h,021h,013h,021h,018h,021h,02dh,021h	; 1cd2  . . . . .!.!.!-!
	defb 032h,021h,03fh,021h,04ch,021h,059h,021h,066h,021h,073h,021h,080h,021h,08dh,021h	; 1ce2  2!?!L!Y!f!s!.!.!
	defb 09ah,021h,0a7h,021h,0b4h,021h,0c1h,021h,0ceh,021h,0dbh,021h,0e8h,021h,0f5h,021h	; 1cf2  .!.!.!.!.!.!.!.!
	defb 002h,022h,007h,022h,00ch,022h,011h,022h,016h,022h,023h,022h	; 1d02  ."."."."."#"

; ----------------------------------------------------------------------
; DATOS piezas_de_las_figuras: Cuantas, y de cada una: columna, linea y dibujo
;   0x1d0e..0x2230  (1314 bytes)
DATA_piezas_de_las_figuras:
	defb 001h,000h,000h,000h,000h,001h,000h,000h,000h,080h,001h,000h,000h,000h,001h,001h	; 1d0e  ................
	defb 000h,000h,000h,081h,001h,000h,000h,000h,002h,001h,000h,000h,000h,082h,001h,000h	; 1d1e  ................
	defb 000h,000h,003h,001h,000h,000h,000h,083h,001h,000h,000h,000h,004h,001h,000h,000h	; 1d2e  ................
	defb 000h,084h,001h,000h,000h,000h,005h,001h,000h,000h,000h,085h,001h,000h,000h,000h	; 1d3e  ................
	defb 006h,001h,000h,000h,000h,086h,001h,000h,000h,000h,007h,001h,000h,000h,000h,087h	; 1d4e  ................
	defb 001h,000h,000h,000h,008h,001h,000h,000h,000h,088h,003h,000h,000h,000h,04dh,018h	; 1d5e  ..............M.
	defb 000h,000h,051h,028h,000h,000h,055h,003h,020h,000h,000h,0cdh,010h,000h,000h,0d1h	; 1d6e  ..Q(..U. .......
	defb 000h,000h,000h,0d5h,003h,000h,000h,000h,04eh,018h,000h,000h,052h,028h,000h,000h	; 1d7e  ........N...R(..
	defb 056h,003h,020h,000h,000h,0ceh,010h,000h,000h,0d2h,000h,000h,000h,0d6h,003h,000h	; 1d8e  V. .............
	defb 000h,000h,04fh,018h,000h,000h,053h,028h,000h,000h,057h,003h,020h,000h,000h,0cfh	; 1d9e  ..O...S(..W. ...
	defb 010h,000h,000h,0d3h,000h,000h,000h,0d7h,003h,000h,000h,000h,050h,018h,000h,000h	; 1dae  ............P...
	defb 054h,028h,000h,000h,058h,003h,020h,000h,000h,0d0h,010h,000h,000h,0d4h,000h,000h	; 1dbe  T(..X. .........
	defb 000h,0d8h,003h,000h,000h,000h,011h,018h,000h,000h,012h,030h,000h,000h,01ah,003h	; 1dce  ...........0....
	defb 000h,000h,000h,09ah,010h,000h,000h,092h,028h,000h,000h,091h,003h,000h,000h,000h	; 1dde  ........(.......
	defb 013h,018h,000h,000h,014h,030h,000h,000h,01bh,003h,000h,000h,000h,09bh,010h,000h	; 1dee  .....0..........
	defb 000h,094h,028h,000h,000h,093h,003h,000h,000h,000h,015h,018h,000h,000h,016h,030h	; 1dfe  ..(............0
	defb 000h,000h,01ch,003h,000h,000h,000h,09ch,010h,000h,000h,096h,028h,000h,000h,095h	; 1e0e  ............(...
	defb 003h,000h,000h,000h,017h,018h,000h,000h,012h,030h,000h,000h,01ah,003h,000h,000h	; 1e1e  .........0......
	defb 000h,09ah,010h,000h,000h,092h,028h,000h,000h,097h,003h,000h,000h,000h,018h,018h	; 1e2e  ......(.........
	defb 000h,000h,014h,030h,000h,000h,01bh,003h,000h,000h,000h,09bh,010h,000h,000h,094h	; 1e3e  ...0............
	defb 028h,000h,000h,098h,003h,000h,000h,000h,019h,018h,000h,000h,016h,030h,000h,000h	; 1e4e  (............0..
	defb 01ch,003h,000h,000h,000h,09ch,010h,000h,000h,096h,028h,000h,000h,099h,005h,0f8h	; 1e5e  ..........(.....
	defb 0ffh,000h,01dh,010h,000h,000h,01eh,008h,000h,028h,020h,020h,000h,028h,024h,030h	; 1e6e  .........(  .($0
	defb 000h,038h,028h,005h,030h,000h,000h,09dh,020h,000h,000h,09eh,020h,000h,028h,0a0h	; 1e7e  .8(.0... ... .(.
	defb 010h,000h,028h,0a4h,0f8h,0ffh,038h,0a8h,005h,0f8h,0ffh,000h,01dh,010h,000h,000h	; 1e8e  ..(...8.........
	defb 01eh,008h,000h,028h,021h,020h,000h,028h,025h,030h,000h,038h,028h,005h,030h,000h	; 1e9e  ...(! .(%0.8(.0.
	defb 000h,09dh,020h,000h,000h,09eh,020h,000h,028h,0a1h,010h,000h,028h,0a5h,0f8h,0ffh	; 1eae  .. ... .(...(...
	defb 038h,0a8h,005h,0f8h,0ffh,000h,01dh,010h,000h,000h,01eh,008h,000h,028h,022h,020h	; 1ebe  8............(" 
	defb 000h,028h,026h,030h,000h,038h,028h,005h,030h,000h,000h,09dh,020h,000h,000h,09eh	; 1ece  .(&0.8(.0... ...
	defb 020h,000h,028h,0a2h,010h,000h,028h,0a6h,0f8h,0ffh,038h,0a8h,005h,0f8h,0ffh,000h	; 1ede   .(...(...8.....
	defb 01dh,010h,000h,000h,01eh,008h,000h,028h,023h,020h,000h,028h,027h,030h,000h,038h	; 1eee  .......(# .('0.8
	defb 028h,005h,030h,000h,000h,09dh,020h,000h,000h,09eh,020h,000h,028h,0a3h,010h,000h	; 1efe  (.0... ... .(...
	defb 028h,0a7h,0f8h,0ffh,038h,0a8h,005h,0f8h,0ffh,000h,01fh,010h,000h,000h,01eh,008h	; 1f0e  (...8...........
	defb 000h,028h,020h,020h,000h,028h,024h,030h,000h,038h,028h,005h,030h,000h,000h,09fh	; 1f1e  .(  .($0.8(.0...
	defb 020h,000h,000h,09eh,020h,000h,028h,0a0h,010h,000h,028h,0a4h,0f8h,0ffh,038h,0a8h	; 1f2e   ... .(...(...8.
	defb 005h,0f8h,0ffh,000h,01fh,010h,000h,000h,01eh,008h,000h,028h,021h,020h,000h,028h	; 1f3e  ...........(! .(
	defb 025h,030h,000h,038h,028h,005h,030h,000h,000h,09fh,020h,000h,000h,09eh,020h,000h	; 1f4e  %0.8(.0... ... .
	defb 028h,0a1h,010h,000h,028h,0a5h,0f8h,0ffh,038h,0a8h,005h,0f8h,0ffh,000h,01fh,010h	; 1f5e  (...(...8.......
	defb 000h,000h,01eh,008h,000h,028h,022h,020h,000h,028h,026h,030h,000h,038h,028h,005h	; 1f6e  .....(" .(&0.8(.
	defb 030h,000h,000h,09fh,020h,000h,000h,09eh,020h,000h,028h,0a2h,010h,000h,028h,0a6h	; 1f7e  0... ... .(...(.
	defb 0f8h,0ffh,038h,0a8h,005h,0f8h,0ffh,000h,01fh,010h,000h,000h,01eh,008h,000h,028h	; 1f8e  ..8............(
	defb 023h,020h,000h,028h,027h,030h,000h,038h,028h,005h,030h,000h,000h,09fh,020h,000h	; 1f9e  # .('0.8(.0... .
	defb 000h,09eh,020h,000h,028h,0a3h,010h,000h,028h,0a7h,0f8h,0ffh,038h,0a8h,001h,000h	; 1fae  .. .(...(...8...
	defb 000h,000h,029h,001h,000h,000h,000h,0a9h,001h,000h,000h,000h,02ah,001h,000h,000h	; 1fbe  ..).........*...
	defb 000h,0aah,001h,000h,000h,000h,02bh,001h,000h,000h,000h,0abh,001h,000h,000h,000h	; 1fce  ......+.........
	defb 02ch,001h,000h,000h,000h,0ach,001h,000h,000h,000h,02dh,001h,000h,000h,000h,0adh	; 1fde  ,.........-.....
	defb 004h,0f0h,0ffh,008h,02eh,008h,000h,008h,031h,020h,000h,028h,03ch,030h,000h,038h	; 1fee  ........1 .(<0.8
	defb 028h,001h,000h,000h,000h,080h,005h,0e8h,0ffh,018h,038h,0f8h,0ffh,018h,039h,008h	; 1ffe  (.........8...9.
	defb 000h,018h,033h,020h,000h,028h,03dh,030h,000h,038h,028h,001h,000h,000h,000h,080h	; 200e  ..3 .(=0.8(.....
	defb 005h,0e8h,0ffh,018h,03ah,0f8h,0ffh,018h,03bh,008h,000h,018h,033h,020h,000h,028h	; 201e  ....:...;...3 .(
	defb 03dh,030h,000h,038h,028h,001h,000h,000h,000h,080h,005h,0e8h,0ffh,010h,034h,0f8h	; 202e  =0.8(.........4.
	defb 0ffh,010h,035h,008h,000h,010h,032h,020h,000h,028h,03ch,030h,000h,038h,028h,001h	; 203e  ..5...2 .(<0.8(.
	defb 000h,000h,000h,080h,005h,0e8h,0ffh,010h,036h,0f8h,0ffh,010h,037h,008h,000h,010h	; 204e  ........6...7...
	defb 032h,020h,000h,028h,03ch,030h,000h,038h,028h,001h,000h,000h,000h,080h,004h,0f0h	; 205e  2 .(<0.8(.......
	defb 0ffh,008h,02fh,008h,000h,008h,031h,020h,000h,028h,03ch,030h,000h,038h,028h,001h	; 206e  ../...1 .(<0.8(.
	defb 000h,000h,000h,080h,004h,0f0h,0ffh,008h,030h,008h,000h,008h,031h,020h,000h,028h	; 207e  ........0...1 .(
	defb 03ch,030h,000h,038h,028h,001h,000h,000h,000h,080h,005h,0f8h,0ffh,0f8h,03eh,010h	; 208e  <0.8(.........>.
	defb 000h,000h,01eh,008h,000h,028h,020h,020h,000h,028h,024h,030h,000h,038h,028h,005h	; 209e  .....(  .($0.8(.
	defb 030h,000h,0f8h,0beh,020h,000h,000h,09eh,020h,000h,028h,0a0h,010h,000h,028h,0a4h	; 20ae  0... ... .(...(.
	defb 0f8h,0ffh,038h,0a8h,005h,0f8h,0ffh,0f8h,03fh,010h,000h,000h,01eh,008h,000h,028h	; 20be  ..8.....?......(
	defb 020h,020h,000h,028h,024h,030h,000h,038h,028h,005h,030h,000h,0f8h,0bfh,020h,000h	; 20ce    .($0.8(.0... .
	defb 000h,09eh,020h,000h,028h,0a0h,010h,000h,028h,0a4h,0f8h,0ffh,038h,0a8h,004h,0e8h	; 20de  .. .(...(...8...
	defb 0ffh,008h,040h,000h,000h,010h,043h,018h,000h,028h,046h,030h,000h,038h,049h,001h	; 20ee  ..@...C..(F0.8I.
	defb 000h,000h,000h,080h,004h,0d8h,0ffh,010h,041h,0f0h,0ffh,018h,044h,008h,000h,028h	; 20fe  ........A...D..(
	defb 047h,020h,000h,038h,04ah,001h,000h,000h,000h,080h,005h,0c0h,0ffh,030h,042h,0d8h	; 210e  G .8J........0B.
	defb 0ffh,028h,045h,0f0h,0ffh,028h,048h,008h,000h,038h,04bh,020h,000h,038h,04ch,001h	; 211e  .(E..(H..8K .8L.
	defb 000h,000h,000h,080h,003h,000h,000h,000h,050h,018h,000h,000h,009h,028h,000h,000h	; 212e  ........P....(..
	defb 00ah,003h,020h,000h,000h,0d0h,010h,000h,000h,089h,000h,000h,000h,08ah,003h,000h	; 213e  .. .............
	defb 000h,000h,050h,018h,000h,000h,00bh,028h,000h,000h,00ch,003h,020h,000h,000h,0d0h	; 214e  ..P....(.... ...
	defb 010h,000h,000h,08bh,000h,000h,000h,08ch,003h,000h,000h,000h,050h,018h,000h,000h	; 215e  ............P...
	defb 00dh,028h,000h,000h,00eh,003h,020h,000h,000h,0d0h,010h,000h,000h,08dh,000h,000h	; 216e  .(.... .........
	defb 000h,08eh,003h,000h,000h,0f8h,059h,018h,000h,0f8h,05eh,028h,000h,0f8h,063h,003h	; 217e  ......Y...^(..c.
	defb 020h,000h,0f8h,0d9h,010h,000h,0f8h,0deh,000h,000h,0f8h,0e3h,003h,000h,000h,0f8h	; 218e   ...............
	defb 05ah,018h,000h,0f8h,05fh,028h,000h,0f8h,064h,003h,020h,000h,0f8h,0dah,010h,000h	; 219e  Z..._(..d. .....
	defb 0f8h,0dfh,000h,000h,0f8h,0e4h,003h,000h,000h,0f8h,05bh,018h,000h,0f8h,060h,028h	; 21ae  ..........[...`(
	defb 000h,0f8h,065h,003h,020h,000h,0f8h,0dbh,010h,000h,0f8h,0e0h,000h,000h,0f8h,0e5h	; 21be  ..e. ...........
	defb 003h,000h,000h,0f8h,05ch,018h,000h,0f8h,061h,028h,000h,0f8h,066h,003h,020h,000h	; 21ce  ....\...a(..f. .
	defb 0f8h,0dch,010h,000h,0f8h,0e1h,000h,000h,0f8h,0e6h,003h,000h,000h,0f8h,05dh,018h	; 21de  ..............].
	defb 000h,0f8h,062h,028h,000h,0f8h,067h,003h,020h,000h,0f8h,0ddh,010h,000h,0f8h,0e2h	; 21ee  ..b(..g. .......
	defb 000h,000h,0f8h,0e7h,001h,008h,000h,008h,068h,001h,0f0h,0ffh,008h,0e8h,001h,010h	; 21fe  ........h.......
	defb 000h,018h,069h,001h,0e8h,0ffh,018h,0e9h,003h,000h,000h,00ah,06ah,018h,000h,00ah	; 220e  ..i.........j...
	defb 06bh,028h,000h,00ah,06ch,003h,018h,000h,00ah,0eah,008h,000h,00ah,0ebh,0f8h,0ffh	; 221e  k(..l...........
	defb 00ah,0ech	; 222e

; ======================================================================
; CODIGO 0x2230..0x2277  (71 bytes)
; ======================================================================


pantalla_del_plano:		; Las ocho piezas grandes de esta pantalla
	ld a,(02277h)		;2230   ; que pantalla se ve
	ld l,a			;2233   ; que pantalla se ve, a L
	ld h,000h		;2234   ; H a cero, para multiplicar solo L
	add hl,hl			;2236   ; x 8: que pantalla se ve
	add hl,hl			;2237   ; x 8: que pantalla se ve
	add hl,hl			;2238   ; x 8: que pantalla se ve
	ld bc,03376h		;2239
	add hl,bc			;223c   ; HL + cien pantallas de cuatro por dos piezas
	push hl			;223d   ; HL pasa a IX
	pop ix		;223e   ; y ya esta en IX
	ld iy,02278h		;2240   ; las losetas de la pantalla
	call una_fila_de_piezas		;2244   ; cuatro, de dos por dos
	ld iy,0227ah		;2247
una_fila_de_piezas:		; Cuatro, de dos por dos
	ld b,004h		;224b   ; 4 vueltas
una_fila_de_piezas_1:
	push bc			;224d   ; guarda BC: hace falta para otra cosa (la pieza grande)
	ld l,(ix+000h)		;224e   ; la pieza grande
	ld h,000h		;2251   ; H a cero, para multiplicar solo L
	add hl,hl			;2253   ; x 4: la pieza grande
	add hl,hl			;2254   ; x 4: la pieza grande
	ld bc,03282h		;2255
	add hl,bc			;2258   ; HL + sesenta y una
	ld a,(hl)			;2259   ; lee el byte que toca: su sitio en el camino
	ld (iy+000h),a		;225a   ; guarda su sitio en el camino
	inc hl			;225d   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;225e   ; lee el byte que toca: quien es
	ld (iy+004h),a		;225f   ; guarda quien es
	inc hl			;2262   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;2263   ; lee el byte que toca: la pantalla en que esta
	ld (iy+001h),a		;2264   ; guarda la pantalla en que esta
	inc hl			;2267   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;2268   ; lee el byte que toca: su estado
	ld (iy+005h),a		;2269   ; guarda su estado
	ld bc,00008h		;226c   ; 8: para sumarlo
	add iy,bc		;226f   ; IY, 8 mas: a lo que sigue
	inc ix		;2271   ; IX al byte siguiente
	pop bc			;2273   ; BC otra vez, como en 0x224D
	djnz una_fila_de_piezas_1		;2274   ; repite desde 0x224D, 4 vueltas: la pieza grande
	ret			;2276   ; fin de una_fila_de_piezas

; ----------------------------------------------------------------------
; DATOS pantalla_actual: -
;   0x2277..0x2278  (1 bytes)
DATA_pantalla_actual:
	defb 000h	; 2277

; ----------------------------------------------------------------------
; DATOS losetas_de_la_pantalla: Dieciseis columnas a medias
;   0x2278..0x2298  (32 bytes)
DATA_losetas_de_la_pantalla:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2278  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2288  ................

; ======================================================================
; CODIGO 0x2298..0x2354  (188 bytes)
; ======================================================================


mueve_al_que_mandas:		; Anda, se agacha, y pasa de pantalla
	ld e,000h		;2298
	ld a,(02355h)		;229a   ; la espera tras una muerte
	and a			;229d   ; es cero? (la espera tras una muerte)
	call z,lee_el_mando		;229e   ; E
	ld d,a			;22a1
	ld hl,02486h		;22a2   ; cuanto lleva pulsado el disparo
	bit 4,e		;22a5   ; bit 4 de E?
	jr nz,mueve_al_que_mandas_1		;22a7   ; si: adelante, a 0x22AD: el que mandas
	ld (hl),000h		;22a9   ; 0, en cuanto lleva pulsado el disparo
	jr mueve_al_que_mandas_3		;22ab   ; adelante, a 0x22C2: el que mandas
mueve_al_que_mandas_1:
	res 4,e		;22ad   ; quita el bit 4 de E
	ld a,(02354h)		;22af   ; el que mandas
	cp 002h		;22b2   ; el que mandas: 2?
	ld a,(hl)			;22b4   ; lee cuanto lleva pulsado el disparo
	jr nz,mueve_al_que_mandas_2		;22b5   ; no: adelante, a 0x22BB: el que mandas
	srl a		;22b7   ; entre 4: cuanto lleva pulsado el disparo
	srl a		;22b9   ; entre 4: cuanto lleva pulsado el disparo
mueve_al_que_mandas_2:
	cp 004h		;22bb   ; cuanto lleva pulsado el disparo: 4?
	jr nc,mueve_al_que_mandas_3		;22bd   ; no: adelante, a 0x22C2: el que mandas
	set 4,e		;22bf   ; pone el bit 4 de E
	inc (hl)			;22c1   ; cuanto lleva pulsado el disparo + 1
mueve_al_que_mandas_3:
	ld a,(02354h)		;22c2   ; el que mandas
	add a,a			;22c5   ; x 8: el que mandas
	add a,a			;22c6   ; x 8: el que mandas
	add a,a			;22c7   ; x 8: el que mandas
	ld hl,02359h		;22c8   ; los tres exploradores
	add a,l			;22cb   ; HL + A, sin tocar otros registros: los tres exploradores
	ld l,a			;22cc   ; L, ya sumado
	adc a,h			;22cd   ; el acarreo pasa a H
	sub l			;22ce   ; sin contar L dos veces
	ld h,a			;22cf   ; H, ya sumado: HL listo
	push hl			;22d0   ; HL pasa a IX
	pop ix		;22d1   ; y ya esta en IX
	ld a,(ix+005h)		;22d3   ; su estado
	and a			;22d6   ; es cero? (su estado)
	jr z,mueve_al_que_mandas_4		;22d7   ; si: adelante, a 0x22E1: quien es
	and 07eh		;22d9   ; A: solo los bits de 0x7E
	jr z,mueve_al_que_mandas_4		;22db   ; si: adelante, a 0x22E1: quien es
	dec (ix+005h)		;22dd   ; su estado, uno menos
	ret			;22e0   ; fin de mueve_al_que_mandas
mueve_al_que_mandas_4:
	ld bc,00004h		;22e1
	ld a,(ix+004h)		;22e4   ; quien es
	cp 002h		;22e7   ; quien es: 2?
	jr nz,mueve_al_que_mandas_5		;22e9   ; no: adelante, a 0x22F7: las teclas que le valen
	ld a,e			;22eb
	and 01ch		;22ec   ; A: solo los bits de 0x1C
	cp 010h		;22ee   ; 0x10?
	res 4,e		;22f0   ; quita el bit 4 de E
	jr nz,mueve_al_que_mandas_5		;22f2   ; no: adelante, a 0x22F7: las teclas que le valen
	ld bc,00006h		;22f4
mueve_al_que_mandas_5:
	ld a,e			;22f7
	and (ix+007h)		;22f8   ; las teclas que le valen
	ld (ix+007h),01fh		;22fb   ; las teclas que le valen: 0x1F
	ld e,a			;22ff
	ld (02485h),a		;2300   ; guarda el mando que vale
	and 014h		;2303   ; A: solo los bits de 0x14
	jr z,mueve_al_que_mandas_6		;2305   ; si: adelante, a 0x2309: su sitio en el camino
	ld c,000h		;2307
mueve_al_que_mandas_6:
	ld l,(ix+000h)		;2309   ; su sitio en el camino
	ld h,(ix+001h)		;230c   ; la pantalla en que esta
	call mira_si_cae_al_pozo		;230f   ; -
	call le_da_el_coletazo		;2312   ; quita energia y frena
	ld a,e			;2315
	and 015h		;2316   ; A: solo los bits de 0x15
	cp 001h		;2318   ; 1?
	jr nz,mueve_al_que_mandas_7		;231a   ; no: adelante, a 0x2321: hacia donde mira:
	ld (ix+002h),000h		;231c   ; hacia donde mira, a cero
	add hl,bc			;2320   ; HL + BC
mueve_al_que_mandas_7:
	ld a,e			;2321
	and 016h		;2322   ; A: solo los bits de 0x16
	cp 002h		;2324   ; 2?
	jr nz,mueve_al_que_mandas_8		;2326   ; no: adelante, a 0x232E: -
	ld (ix+002h),080h		;2328   ; hacia donde mira: 0x80
	sbc hl,bc		;232c   ; HL - BC
mueve_al_que_mandas_8:
	ld a,l			;232e
	and 0f8h		;232f   ; A: solo los bits de 0xF8
	cp 0f8h		;2331   ; 0xF8?
	call z,pasa_a_la_derecha		;2333   ; -
	ld a,l			;2336
	and 0fch		;2337   ; A: solo los bits de 0xFC
	cp 010h		;2339   ; 0x10?
	call z,acaba_el_camino		;233b   ; los tres finales
	ld a,h			;233e
	ld (02277h),a		;233f   ; guarda que pantalla se ve
	and a			;2342   ; mira si A es cero
	call z,tope_de_abajo		;2343   ; -
	ld (ix+000h),l		;2346   ; guarda su sitio en el camino
	ld (ix+001h),h		;2349   ; guarda la pantalla en que esta
	call mueve_al_estegosaurio		;234c   ; da un coletazo cuando pasas
	xor a			;234f   ; A a cero, para si algo no deja pasar
	ld (023afh),a		;2350   ; guarda si algo no deja pasar
	ret			;2353   ; fin de mueve_al_que_mandas

; ----------------------------------------------------------------------
; DATOS quien_manda: Y la espera tras una muerte
;   0x2354..0x2359  (5 bytes)
DATA_quien_manda:
	defb 000h,000h,000h,000h,000h	; 2354

; ----------------------------------------------------------------------
; DATOS los_tres_exploradores: Ocho bytes cada uno
;   0x2359..0x2371  (24 bytes)
DATA_los_tres_exploradores:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2359  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 2369  ........

; ----------------------------------------------------------------------
; DATOS los_tres_exploradores_copia: Para volver a empezar
;   0x2371..0x2389  (24 bytes)
DATA_los_tres_exploradores_copia:
	defb 080h,000h,000h,050h,000h,000h,020h,000h,0a0h,000h,000h,050h,001h,000h,020h,000h	; 2371  ...P.. ....P.. .
	defb 060h,000h,000h,050h,002h,000h,020h,000h	; 2381  `..P.. .

; ======================================================================
; CODIGO 0x2389..0x23af  (38 bytes)
; ======================================================================


acaba_el_camino:		; Los tres finales
	ld a,h			;2389
	cp 001h		;238a   ; 1?
	jr nz,acaba_el_camino_1		;238c   ; no: adelante, a 0x2392
	ld hl,00040h		;238e
	ret			;2391   ; fin de acaba_el_camino
acaba_el_camino_1:
	cp 023h		;2392   ; 0x23?
	jr nz,acaba_el_camino_2		;2394   ; no: adelante, a 0x239A
	ld hl,00080h		;2396
	ret			;2399   ; fin de acaba_el_camino
acaba_el_camino_2:
	cp 044h		;239a   ; 0x44?
	jr nz,acaba_el_camino_3		;239c   ; no: adelante, a 0x23A2
	ld hl,000c0h		;239e
	ret			;23a1   ; fin de acaba_el_camino
acaba_el_camino_3:
	ld l,0f0h		;23a2
	dec h			;23a4
	ret			;23a5   ; fin de acaba_el_camino
pasa_a_la_derecha:		; -
	ld a,(023afh)		;23a6   ; si algo no deja pasar
	and a			;23a9   ; es cero? (si algo no deja pasar)
	ret nz			;23aa   ; sale de pasa_a_la_derecha si no es cero: si algo no deja pasar
	ld l,018h		;23ab
	inc h			;23ad
	ret			;23ae   ; fin de pasa_a_la_derecha

; ----------------------------------------------------------------------
; DATOS si_no_deja_pasar: -
;   0x23af..0x23b0  (1 bytes)
DATA_si_no_deja_pasar:
	defb 000h	; 23af

; ======================================================================
; CODIGO 0x23b0..0x2485  (213 bytes)
; ======================================================================


tope_de_abajo:		; -
	ld a,l			;23b0
	add a,0d8h		;23b1   ; A + 0xD8
	cp 0b8h		;23b3   ; 0xB8?
	jr c,tope_de_abajo_1		;23b5   ; si: adelante, a 0x23BD
	ld l,(ix+000h)		;23b7   ; su sitio en el camino
	ld h,(ix+001h)		;23ba   ; la pantalla en que esta
tope_de_abajo_1:
	ld a,e			;23bd
	cp 008h		;23be   ; 8?
	ret nz			;23c0   ; sale de tope_de_abajo si no es igual
	ld a,l			;23c1   ; su sitio en el camino, a A
	and 0e0h		;23c2   ; su sitio en el camino: solo los bits de 0xE0
	cp 040h		;23c4   ; su sitio en el camino: 0x40?
	jr nz,tope_de_abajo_2		;23c6   ; no: adelante, a 0x23CB
	ld hl,00128h		;23c8
tope_de_abajo_2:
	cp 080h		;23cb   ; su sitio en el camino: 0x80?
	jr nz,tope_de_abajo_3		;23cd   ; no: adelante, a 0x23D2
	ld hl,02328h		;23cf
tope_de_abajo_3:
	cp 0c0h		;23d2   ; su sitio en el camino: 0xC0?
	jr nz,tope_de_abajo_4		;23d4   ; no: adelante, a 0x23D9: los tres exploradores
	ld hl,04428h		;23d6
tope_de_abajo_4:
	ret			;23d9   ; fin de tope_de_abajo
pinta_a_los_exploradores:		; A los tres
	ld ix,02359h		;23da   ; los tres exploradores
	ld b,003h		;23de
pinta_a_los_exploradores_1:
	push bc			;23e0   ; guarda BC mientras llama a pinta_una_figura
	ld a,(ix+005h)		;23e1   ; su estado
	bit 7,a		;23e4   ; bit 7 de su estado?
	jr nz,pinta_a_los_exploradores_2		;23e6   ; si: adelante, a 0x23FB: lo que se corrige al andar
	and 07fh		;23e8   ; su estado: solo los bits de 0x7F
	jr nz,pinta_a_los_exploradores_2		;23ea   ; no: adelante, a 0x23FB: lo que se corrige al andar
	ld a,(02355h)		;23ec   ; la espera tras una muerte
	bit 0,a		;23ef   ; bit 0 de la espera tras una muerte?
	jr z,pinta_a_los_exploradores_2		;23f1   ; no: adelante, a 0x23FB: lo que se corrige al andar
	ld a,(02354h)		;23f3   ; el que mandas
	cp (ix+004h)		;23f6   ; quien es
	jr z,pinta_a_los_exploradores_10		;23f9   ; si: adelante, a 0x247A
pinta_a_los_exploradores_2:
	ld a,(02487h)		;23fb   ; lo que se corrige al andar
	add a,(ix+000h)		;23fe   ; su sitio en el camino
	ld b,a			;2401   ; lo que se corrige al andar, a B
	ld a,(ix+002h)		;2402   ; hacia donde mira
	and a			;2405   ; es cero? (hacia donde mira)
	ld a,b			;2406   ; lo que se corrige al andar, a A
	jr z,pinta_a_los_exploradores_3		;2407   ; si: adelante, a 0x240A: quien es
	cpl			;2409
pinta_a_los_exploradores_3:
	and 00ch		;240a   ; lo que se corrige al andar: solo los bits de 0x0C
	rrca			;240c   ; lo que se corrige al andar: gira a la derecha
	rrca			;240d   ; lo que se corrige al andar: gira a la derecha
	ld d,a			;240e   ; lo que se corrige al andar, a D
	ld a,(ix+004h)		;240f   ; quien es
	add a,a			;2412   ; x 4: quien es
	add a,a			;2413   ; x 4: quien es
	add a,d			;2414   ; quien es + quien es + quien es + quien + lo que se corrige al andar
	ld c,a			;2415   ; quien es + quien es + quien + lo que se corrige, a C
	ld e,(ix+000h)		;2416   ; su sitio en el camino
	ld d,(ix+001h)		;2419   ; la pantalla en que esta
	ld b,(ix+003h)		;241c   ; su linea
	ld a,(ix+005h)		;241f   ; su estado
	cp 080h		;2422   ; su estado: 0x80?
	jr z,pinta_a_los_exploradores_4		;2424   ; si: adelante, a 0x2432
	and 07fh		;2426   ; su estado: solo los bits de 0x7F
	jr z,pinta_a_los_exploradores_6		;2428   ; si: adelante, a 0x243F: de pie, agachado y girando
	cp 006h		;242a   ; su estado: 6?
	ld a,034h		;242c
	jr z,pinta_a_los_exploradores_5		;242e   ; si: adelante, a 0x2436: el sonido pedido
	jr nc,pinta_a_los_exploradores_9		;2430   ; no: adelante, a 0x2470: hacia donde mira
pinta_a_los_exploradores_4:
	ld a,035h		;2432
	jr pinta_a_los_exploradores_9		;2434   ; adelante, a 0x2470: hacia donde mira
pinta_a_los_exploradores_5:
	ld a,002h		;2436   ; 2, para el sonido pedido
	ld (0115dh),a		;2438   ; guarda el sonido pedido
	ld a,035h		;243b
	jr pinta_a_los_exploradores_9		;243d   ; adelante, a 0x2470: hacia donde mira
pinta_a_los_exploradores_6:
	ld hl,02488h		;243f   ; de pie, agachado y girando
	ld a,(02354h)		;2442   ; el que mandas
	cp (ix+004h)		;2445   ; quien es
	jr nz,pinta_a_los_exploradores_8		;2448   ; no: adelante, a 0x2469
	ld a,(02485h)		;244a   ; el mando que vale
	and 014h		;244d   ; el mando que vale: solo los bits de 0x14
	jr z,pinta_a_los_exploradores_8		;244f   ; si: adelante, a 0x2469
	ld hl,02494h		;2451
	cp 004h		;2454   ; el mando que vale: 4?
	jr z,pinta_a_los_exploradores_7		;2456   ; si: adelante, a 0x245B: su sitio en el camino
	ld hl,024a0h		;2458
pinta_a_los_exploradores_7:
	ld a,(ix+000h)		;245b   ; su sitio en el camino
	bit 2,a		;245e   ; bit 2 de su sitio en el camino?
	jr nz,pinta_a_los_exploradores_8		;2460   ; si: adelante, a 0x2469
	and 0fch		;2462   ; su sitio en el camino: solo los bits de 0xFC
	neg		;2464   ; su sitio en el camino, con el signo cambiado
	ld (02487h),a		;2466   ; guarda lo que se corrige al andar
pinta_a_los_exploradores_8:
	ld a,c			;2469   ; quien es + quien es + quien + lo que se corrige, a A
	add a,l			;246a   ; HL + A, sin tocar otros registros
	ld l,a			;246b   ; L, ya sumado
	adc a,h			;246c   ; el acarreo pasa a H
	sub l			;246d   ; sin contar L dos veces
	ld h,a			;246e   ; H, ya sumado: HL listo
	ld a,(hl)			;246f   ; lee el byte que toca: hacia donde mira
pinta_a_los_exploradores_9:
	add a,(ix+002h)		;2470   ; hacia donde mira
	push ix		;2473   ; guarda IX mientras llama a pinta_una_figura
	call pinta_una_figura		;2475   ; la A
	pop ix		;2478   ; IX otra vez, como en 0x2473
pinta_a_los_exploradores_10:
	ld bc,00008h		;247a   ; 8: para sumarlo
	add ix,bc		;247d   ; IX, 8 mas: a lo que sigue
	pop bc			;247f   ; BC otra vez, como en 0x23E0
	dec b			;2480
	jp nz,pinta_a_los_exploradores_1		;2481   ; no: atras, a 0x23E0: su estado
	ret			;2484   ; fin de pinta_a_los_exploradores

; ----------------------------------------------------------------------
; DATOS mando_leido: -
;   0x2485..0x2488  (3 bytes)
DATA_mando_leido:
	defb 000h,000h,000h	; 2485

; ----------------------------------------------------------------------
; DATOS dibujos_de_andar: De pie, agachado y girando
;   0x2488..0x24ac  (36 bytes)
DATA_dibujos_de_andar:
	defb 000h,001h,002h,001h,003h,004h,005h,004h,006h,007h,008h,007h,01dh,01dh,01dh,01dh	; 2488  ................
	defb 01eh,01eh,01eh,01eh,01fh,01fh,01fh,01fh,01bh,01bh,01bh,01bh,01ch,01ch,01ch,01ch	; 2498  ................
	defb 006h,007h,008h,007h	; 24a8

; ======================================================================
; CODIGO 0x24ac..0x24de  (50 bytes)
; ======================================================================


mira_si_cae_al_pozo:		; -
	push hl			;24ac   ; guarda HL mientras llama a pieza_de_debajo
	push bc			;24ad   ; guarda BC mientras llama a pieza_de_debajo
	call pieza_de_debajo		;24ae   ; la del suelo en ese sitio
	pop bc			;24b1   ; BC otra vez, como en 0x24AD
	ld a,(hl)			;24b2   ; lee el byte que toca
	cp 02fh		;24b3   ; 0x2F?
	jr z,mira_si_cae_al_pozo_1		;24b5   ; si: adelante, a 0x24BF: la cuenta de la caida
	pop hl			;24b7   ; HL otra vez: su linea:
	res 0,l		;24b8   ; quita el bit 0 de L
	ld (ix+003h),050h		;24ba   ; su linea: 0x50
	ret			;24be   ; fin de mira_si_cae_al_pozo
mira_si_cae_al_pozo_1:
	ld bc,00003h		;24bf
	ld hl,024deh		;24c2   ; la cuenta de la caida
	inc (hl)			;24c5   ; la cuenta de la caida + 1
	bit 0,(hl)		;24c6   ; bit 0 de la cuenta de la caida?
	jr z,mira_si_cae_al_pozo_2		;24c8   ; no: adelante, a 0x24CD: su linea
	inc (ix+003h)		;24ca   ; su linea, uno mas
mira_si_cae_al_pozo_2:
	ld a,(ix+003h)		;24cd   ; su linea
	cp 060h		;24d0   ; su linea: 0x60?
	jr c,mira_si_cae_al_pozo_3		;24d2   ; si: adelante, a 0x24DC
	cp 070h		;24d4   ; su linea: 0x70?
	call z,muere		;24d6   ; -
	ld bc,00000h		;24d9
mira_si_cae_al_pozo_3:
	pop hl			;24dc   ; saca HL, que se guardo antes de llegar aqui
	ret			;24dd   ; fin de mira_si_cae_al_pozo

; ----------------------------------------------------------------------
; DATOS cuenta_de_la_caida: -
;   0x24de..0x24df  (1 bytes)
DATA_cuenta_de_la_caida:
	defb 000h	; 24de

; ======================================================================
; CODIGO 0x24df..0x25be  (223 bytes)
; ======================================================================


pieza_de_debajo:		; La del suelo en ese sitio
	ld a,l			;24df
	add a,0ech		;24e0   ; A + 0xEC
	and 0e0h		;24e2   ; A: solo los bits de 0xE0
	rrca			;24e4   ; A: gira a la derecha
	rrca			;24e5   ; A: gira a la derecha
	rrca			;24e6   ; A: gira a la derecha
	add a,003h		;24e7   ; A + 3
	ld hl,02278h		;24e9   ; las losetas de la pantalla
	add a,l			;24ec   ; HL + A, sin tocar otros registros: las losetas de la pantalla
	ld l,a			;24ed   ; L, ya sumado
	adc a,h			;24ee   ; el acarreo pasa a H
	sub l			;24ef   ; sin contar L dos veces
	ld h,a			;24f0   ; H, ya sumado: HL listo
	ld a,(hl)			;24f1   ; lee el byte que toca
	ret			;24f2   ; fin de pieza_de_debajo
sitio_en_el_plano:		; -
	ld a,l			;24f3
	add a,0ech		;24f4   ; A + 0xEC
	and 0c0h		;24f6   ; A: solo los bits de 0xC0
	rlca			;24f8   ; A: gira a la izquierda
	rlca			;24f9   ; A: gira a la izquierda
	add a,004h		;24fa   ; A + 4
	ld hl,(02277h)		;24fc   ; que pantalla se ve
	ld h,000h		;24ff   ; H a cero, para multiplicar solo L
	add hl,hl			;2501   ; x 8: que pantalla se ve
	add hl,hl			;2502   ; x 8: que pantalla se ve
	add hl,hl			;2503   ; x 8: que pantalla se ve
	ld bc,03376h		;2504
	add hl,bc			;2507   ; HL + cien pantallas de cuatro por dos piezas
	add a,l			;2508   ; HL + A, sin tocar otros registros
	ld l,a			;2509   ; L, ya sumado
	adc a,h			;250a   ; el acarreo pasa a H
	sub l			;250b   ; sin contar L dos veces
	ld h,a			;250c   ; H, ya sumado: HL listo
	ret			;250d   ; fin de sitio_en_el_plano
muere:		; -
	ld a,(ix+004h)		;250e   ; quien es
	ld (02354h),a		;2511   ; guarda el que mandas
	ld (ix+006h),000h		;2514   ; su energia, a cero
	ld a,014h		;2518   ; 0x14, para la espera tras una muerte
	ld (02355h),a		;251a   ; guarda la espera tras una muerte
	ld (02357h),ix		;251d   ; guarda la ficha del que ha muerto
	jp pinta_las_energias		;2521   ; -
espera_tras_la_muerte:		; Y pasa a otro
	ld hl,02355h		;2524   ; la espera tras una muerte
	ld a,(hl)			;2527   ; lee la espera tras una muerte
	and a			;2528   ; mira si A es cero
	ret z			;2529   ; sale de espera_tras_la_muerte si es cero
	dec (hl)			;252a   ; la espera tras una muerte - 1
	ret nz			;252b   ; sale de espera_tras_la_muerte si no es cero
	ld ix,(02357h)		;252c   ; la ficha del que ha muerto
	set 7,(ix+005h)		;2530   ; pone el bit 7: su estado
busca_uno_vivo:		; Si no queda ninguno, GAME OVER
	ld d,000h		;2534
	ld a,(0235eh)		;2536   ; el estado de Axel
	and a			;2539   ; es cero? (el estado de Axel)
	jp z,game_over_1		;253a   ; si: adelante, a 0x2560: el que mandas
	inc d			;253d
	ld a,(02366h)		;253e   ; el estado de Lidenbrock
	and a			;2541   ; es cero? (el estado de Lidenbrock)
	jr z,game_over_1		;2542   ; si: adelante, a 0x2560: el que mandas
	inc d			;2544
	ld a,(0236eh)		;2545   ; el estado de Grauben
	and a			;2548   ; es cero? (el estado de Grauben)
	jr z,game_over_1		;2549   ; si: adelante, a 0x2560: el que mandas
game_over:		; -
	call cierra_la_ventana		;254b   ; dos rayas que se juntan
	ld a,006h		;254e   ; 6, para el sonido pedido
	ld (0115dh),a		;2550   ; guarda el sonido pedido
	ld ix,03210h		;2553
	call escribe_los_textos		;2557   ; columna, linea y texto, hasta un 0xFF
	call espera_otra_tecla		;255a   ; -
	jp pide_que_dispares		;255d   ; -
game_over_1:
	ld a,d			;2560
	ld (02354h),a		;2561   ; guarda el que mandas
	ret			;2564   ; fin de game_over
espera_otra_tecla:		; -
	call espera_a_que_sueltes		;2565   ; todas
	jp espera_una_tecla		;2568   ; cualquiera
mueve_al_estegosaurio:		; Da un coletazo cuando pasas; al empezar, al azar
	ld hl,(025c0h)		;256b   ; por donde va el coletazo
	ld a,h			;256e   ; por donde va el coletazo, byte alto, a A
	and a			;256f   ; mira si A es cero
	jp nz,mueve_al_estegosaurio_6		;2570   ; no: adelante, a 0x25C2
	ld l,(ix+000h)		;2573   ; su sitio en el camino
	ld h,(ix+001h)		;2576   ; la pantalla en que esta
	call sitio_en_el_plano		;2579   ; -
	ld a,(hl)			;257c   ; lee el byte que toca
	cp 00dh		;257d   ; 0x0D?
	jr z,mueve_al_estegosaurio_4		;257f   ; si: adelante, a 0x25AC
	inc hl			;2581   ; HL al byte siguiente, para la proxima
	ld a,(ix+000h)		;2582   ; su sitio en el camino
	and 020h		;2585   ; su sitio en el camino: solo los bits de 0x20
	jr z,mueve_al_estegosaurio_4		;2587   ; si: adelante, a 0x25AC
	ld a,(hl)			;2589   ; lee el byte que toca
	cp 00bh		;258a   ; 0x0B?
	jr z,mueve_al_estegosaurio_1		;258c   ; si: adelante, a 0x2592: con el registro R
	cp 00dh		;258e   ; 0x0D?
	jr nz,mueve_al_estegosaurio_2		;2590   ; no: adelante, a 0x25A2
mueve_al_estegosaurio_1:
	call numero_al_azar		;2592   ; con el registro R
	ld c,a			;2595
	and 0f0h		;2596   ; A: solo los bits de 0xF0
	jr nz,mueve_al_estegosaurio_2		;2598   ; no: adelante, a 0x25A2
	bit 0,c		;259a   ; bit 0 de C?
	ld (hl),00bh		;259c
	jr z,mueve_al_estegosaurio_2		;259e   ; si: adelante, a 0x25A2
	ld (hl),00dh		;25a0
mueve_al_estegosaurio_2:
	dec hl			;25a2   ; HL, al byte de antes
	dec hl			;25a3   ; HL, al byte de antes
	ld a,(hl)			;25a4   ; lee el byte que toca
	cp 00dh		;25a5   ; 0x0D?
	jr nz,mueve_al_estegosaurio_3		;25a7   ; no: adelante, a 0x25AB
	ld (hl),00bh		;25a9
mueve_al_estegosaurio_3:
	ret			;25ab   ; fin de mueve_al_estegosaurio
mueve_al_estegosaurio_4:
	ld a,(hl)			;25ac   ; lee el byte que toca
	cp 00bh		;25ad   ; 0x0B?
	jr z,mueve_al_estegosaurio_5		;25af   ; si: adelante, a 0x25B4: el estegosaurio que se mueve
	cp 00dh		;25b1   ; 0x0D?
	ret nz			;25b3   ; sale de mueve_al_estegosaurio si no es igual
mueve_al_estegosaurio_5:
	ld (025beh),hl		;25b4   ; guarda el estegosaurio que se mueve
	ld hl,025dah		;25b7   ; parejas de piezas grandes, hasta FF
	ld (025c0h),hl		;25ba   ; guarda por donde va el coletazo
	ret			;25bd   ; fin de mueve_al_estegosaurio

; ----------------------------------------------------------------------
; DATOS estegosaurio_que_se_mueve: -
;   0x25be..0x25c2  (4 bytes)
DATA_estegosaurio_que_se_mueve:
	defb 000h,000h,000h,000h	; 25be

; ======================================================================
; CODIGO 0x25c2..0x25da  (24 bytes)
; ======================================================================


mueve_al_estegosaurio_6:
	ld a,(hl)			;25c2   ; lee el byte que toca
	ld e,a			;25c3   ; por donde va el coletazo, a E
	cp 0ffh		;25c4   ; es 0xFF?
	jr nz,mueve_al_estegosaurio_7		;25c6   ; no: adelante, a 0x25CD: por donde va el coletazo
	xor a			;25c8   ; A a cero, para si hay un coletazo en marcha
	ld (025c1h),a		;25c9   ; guarda si hay un coletazo en marcha
	ret			;25cc   ; fin de mueve_al_estegosaurio
mueve_al_estegosaurio_7:
	inc hl			;25cd   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;25ce   ; D, de por donde va el coletazo
	inc hl			;25cf   ; HL al byte siguiente, que es el que toca
	ld (025c0h),hl		;25d0   ; guarda por donde va el coletazo
	ld hl,(025beh)		;25d3   ; el estegosaurio que se mueve
	ld (hl),e			;25d6   ; guarda por donde va el coletazo en el estegosaurio que se mueve
	inc hl			;25d7   ; HL al byte siguiente de el estegosaurio que se mueve
	ld (hl),d			;25d8   ; guarda por donde va el coletazo en el estegosaurio que se mueve
	ret			;25d9   ; fin de mueve_al_estegosaurio

; ----------------------------------------------------------------------
; DATOS pasos_del_coletazo: Parejas de piezas grandes, hasta FF
;   0x25da..0x2637  (93 bytes)
DATA_pasos_del_coletazo:
	defb 00dh,00ch,00dh,00ch,00dh,00ch,00dh,00ch,00dh,00ch,00dh,00ch,00eh,00fh,00eh,00fh	; 25da  ................
	defb 00eh,00fh,00eh,00fh,010h,011h,010h,011h,010h,011h,010h,011h,00eh,00fh,00eh,00fh	; 25ea  ................
	defb 00eh,00fh,00eh,00fh,00dh,00ch,00dh,00ch,00dh,00ch,00dh,00ch,00dh,00ch,00dh,00ch	; 25fa  ................
	defb 00dh,00ch,00dh,00ch,00eh,00fh,00eh,00fh,00eh,00fh,00eh,00fh,00dh,00ch,00dh,00ch	; 260a  ................
	defb 00dh,00ch,00dh,00ch,00dh,00ch,00dh,00ch,00dh,00ch,00dh,00ch,00dh,00ch,00dh,00ch	; 261a  ................
	defb 00dh,00ch,00dh,00ch,00dh,00ch,00dh,00ch,00dh,00ch,00dh,00ch,0ffh	; 262a  .............

; ======================================================================
; CODIGO 0x2637..0x27c9  (402 bytes)
; ======================================================================


le_da_el_coletazo:		; Quita energia y frena
	push hl			;2637   ; guarda HL mientras llama a pieza_de_debajo
	push bc			;2638   ; guarda BC mientras llama a pieza_de_debajo
	call pieza_de_debajo		;2639   ; la del suelo en ese sitio
	pop bc			;263c   ; BC otra vez, como en 0x2638
	pop hl			;263d   ; HL otra vez, como en 0x2637
	cp 021h		;263e   ; 0x21?
	jr z,le_da_el_coletazo_1		;2640   ; si: adelante, a 0x264D: A puntos
	cp 024h		;2642   ; 0x24?
	ret nz			;2644   ; sale de le_da_el_coletazo si no es igual
	ld a,(ix+000h)		;2645   ; su sitio en el camino
	add a,0f8h		;2648   ; su sitio en el camino + 0xF8
	and 020h		;264a   ; su sitio en el camino: solo los bits de 0x20
	ret z			;264c   ; sale de le_da_el_coletazo si es cero
le_da_el_coletazo_1:
	ld a,001h		;264d
	call le_quita_energia		;264f   ; A puntos
	ld bc,00002h		;2652
	ret			;2655   ; fin de le_da_el_coletazo
mueve_los_pterodactilos:		; Veintiseis
	ld a,(02354h)		;2656   ; el que mandas
	call ficha_de_uno		;2659   ; IX, la del A
	ld e,(hl)			;265c   ; E, byte bajo: los pterodactilos
	inc hl			;265d   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;265e   ; D, byte alto: los pterodactilos
	ld iy,027e0h		;265f   ; los pterodactilos
	ld b,01ah		;2663
mueve_los_pterodactilos_1:
	push bc			;2665   ; guarda BC mientras llama a quien_esta_cerca y un_pterodactilo
	push ix		;2666   ; guarda IX mientras llama a quien_esta_cerca y un_pterodactilo
	push de			;2668   ; guarda DE mientras llama a quien_esta_cerca y un_pterodactilo
	ld hl,02359h		;2669   ; los tres exploradores
	call quien_esta_cerca		;266c   ; de los tres, el que pise su terreno
	jr c,mueve_los_pterodactilos_2		;266f   ; si: adelante, a 0x267F: su sitio en el camino
	ld hl,02361h		;2671   ; la ficha de Lidenbrock
	call quien_esta_cerca		;2674   ; de los tres, el que pise su terreno
	jr c,mueve_los_pterodactilos_2		;2677   ; si: adelante, a 0x267F: su sitio en el camino
	ld hl,02369h		;2679   ; la ficha de Grauben
	call quien_esta_cerca		;267c   ; de los tres, el que pise su terreno
mueve_los_pterodactilos_2:
	ld l,(iy+004h)		;267f   ; su sitio en el camino
	ld h,(iy+005h)		;2682   ; la pantalla en que esta
	bit 7,(iy+007h)		;2685   ; mira el bit 7: hacia donde va
	ld bc,00008h		;2689   ; 8: para sumarlo
	jr z,mueve_los_pterodactilos_3		;268c   ; si: adelante, a 0x2691: donde empieza su terreno
	ld bc,0fff8h		;268e   ; 8 menos, al sumarlo
mueve_los_pterodactilos_3:
	add hl,bc			;2691   ; HL + 8 menos, al sumarlo
	ld c,(iy+000h)		;2692   ; donde empieza su terreno
	ld b,(iy+001h)		;2695   ; donde empieza, byte alto
	ld a,(iy+007h)		;2698   ; hacia donde va
	push hl			;269b   ; guarda HL: hace falta para otra cosa (donde acaba su terreno)
	sbc hl,bc		;269c   ; 8 menos, al sumarlo - BC
	pop hl			;269e   ; HL otra vez: donde acaba su terreno
	jr nc,mueve_los_pterodactilos_4		;269f   ; no: adelante, a 0x26A3: donde acaba su terreno
	ld a,000h		;26a1
mueve_los_pterodactilos_4:
	ld c,(iy+002h)		;26a3   ; donde acaba su terreno
	ld b,(iy+003h)		;26a6   ; donde acaba, byte alto
	push hl			;26a9   ; guarda HL: hace falta para otra cosa (hacia donde va)
	sbc hl,bc		;26aa   ; HL - BC
	pop hl			;26ac   ; HL otra vez: hacia donde va
	jr c,mueve_los_pterodactilos_5		;26ad   ; si: adelante, a 0x26B1: hacia donde va
	ld a,080h		;26af   ; 0x80, para hacia donde va
mueve_los_pterodactilos_5:
	ld (iy+007h),a		;26b1   ; guarda hacia donde va
	ld (iy+004h),l		;26b4   ; guarda su sitio en el camino
	ld (iy+005h),h		;26b7   ; guarda la pantalla en que esta
	push af			;26ba   ; guarda A y banderas mientras llama a un_pterodactilo
	push hl			;26bb   ; guarda HL, que saldra en DE
	call un_pterodactilo		;26bc   ; baja cuando pasas
	pop de			;26bf   ; DE, con lo que habia en HL
	ld a,e			;26c0
	and 060h		;26c1   ; A: solo los bits de 0x60
	rrca			;26c3   ; A: gira a la derecha
	rrca			;26c4   ; A: gira a la derecha
	rrca			;26c5   ; A: gira a la derecha
	rrca			;26c6   ; A: gira a la derecha
	rrca			;26c7   ; A: gira a la derecha
	add a,l			;26c8   ; HL + A, sin tocar otros registros
	ld l,a			;26c9   ; L, ya sumado
	adc a,h			;26ca   ; el acarreo pasa a H
	sub l			;26cb   ; sin contar L dos veces
	ld h,a			;26cc   ; H, ya sumado: HL listo
	pop af			;26cd   ; A y banderas otra vez: su linea
	xor 080h		;26ce   ; A, con los bits de 0x80 del reves
	add a,(hl)			;26d0
	ld b,(iy+006h)		;26d1   ; su linea
	push ix		;26d4   ; guarda IX mientras llama a pinta_una_figura
	call pinta_una_figura		;26d6   ; la A
	pop ix		;26d9   ; IX otra vez, como en 0x26D4
	ld bc,0000ah		;26db   ; 10: para sumarlo
	add iy,bc		;26de   ; IY, 10 mas: a lo que sigue
	pop de			;26e0   ; DE otra vez, como en 0x2668
	pop ix		;26e1   ; IX otra vez, como en 0x2666
	pop bc			;26e3   ; BC otra vez, como en 0x2665
	dec b			;26e4
	jp nz,mueve_los_pterodactilos_1		;26e5   ; no: atras, a 0x2665: los tres exploradores
	ret			;26e8   ; fin de mueve_los_pterodactilos
quien_esta_cerca:		; De los tres, el que pise su terreno
	push hl			;26e9   ; guarda HL: hace falta para otra cosa
	inc hl			;26ea   ; HL al byte siguiente, para la proxima
	inc hl			;26eb   ; HL al byte siguiente, para la proxima
	inc hl			;26ec   ; HL al byte siguiente, para la proxima
	inc hl			;26ed   ; HL al byte siguiente, para la proxima
	inc hl			;26ee   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;26ef   ; lee el byte que toca
	and a			;26f0   ; mira si A es cero
	pop hl			;26f1   ; HL otra vez, como en 0x26E9
	ret nz			;26f2   ; sale de quien_esta_cerca si no es cero
	inc hl			;26f3   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;26f4   ; lee el byte que toca
	dec hl			;26f5   ; HL, al byte de antes
	cp (iy+001h)		;26f6   ; donde empieza, byte alto
	jr c,quien_esta_cerca_1		;26f9   ; si: adelante, a 0x2707
	cp (iy+003h)		;26fb   ; donde acaba, byte alto
	ret nc			;26fe   ; sale de quien_esta_cerca si es mayor o igual (donde acaba, byte alto)
	push hl			;26ff   ; HL pasa a IX
	pop ix		;2700   ; y ya esta en IX
	ld e,(hl)			;2702   ; E, byte bajo de la direccion leida
	inc hl			;2703   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;2704   ; D, byte alto de la direccion leida
	scf			;2705   ; acarreo: quien_esta_cerca dice que no
	ret			;2706   ; sale con acarreo de quien_esta_cerca
quien_esta_cerca_1:
	and a			;2707   ; sale sin acarreo, y con Z si A es cero
	ret			;2708   ; sale con Z si A es cero, y sin acarreo de quien_esta_cerca
un_pterodactilo:		; Baja cuando pasas
	ld a,(iy+008h)		;2709   ; su aguante
	and a			;270c   ; es cero? (su aguante)
	jr z,un_pterodactilo_2		;270d   ; si: adelante, a 0x2738: mira el bit 7: hacia donde va
	push hl			;270f   ; guarda HL: hace falta para otra cosa (donde empieza su terreno)
	ld l,(iy+000h)		;2710   ; donde empieza su terreno
	ld h,(iy+001h)		;2713   ; donde empieza, byte alto
	sbc hl,de		;2716   ; HL - DE
	pop hl			;2718   ; HL otra vez: donde acaba su terreno
	jr nc,un_pterodactilo_2		;2719   ; no: adelante, a 0x2738: mira el bit 7: hacia donde va
	push hl			;271b   ; guarda HL: hace falta para otra cosa (donde acaba su terreno)
	ld l,(iy+002h)		;271c   ; donde acaba su terreno
	ld h,(iy+003h)		;271f   ; donde acaba, byte alto
	sbc hl,de		;2722   ; HL - DE
	pop hl			;2724   ; HL otra vez: su aguante, uno menos
	jr c,un_pterodactilo_2		;2725   ; si: adelante, a 0x2738: mira el bit 7: hacia donde va
	dec (iy+008h)		;2727   ; su aguante, uno menos
	jr nz,un_pterodactilo_2		;272a   ; no: adelante, a 0x2738: mira el bit 7: hacia donde va
	push hl			;272c   ; guarda HL: hace falta para otra cosa
	sbc hl,de		;272d   ; HL - DE
	pop hl			;272f   ; HL otra vez: hacia donde va
	ld a,080h		;2730   ; 0x80, para hacia donde va
	jr nc,un_pterodactilo_1		;2732   ; no: adelante, a 0x2735: hacia donde va
	xor a			;2734   ; A a cero, para hacia donde va
un_pterodactilo_1:
	ld (iy+007h),a		;2735   ; guarda hacia donde va
un_pterodactilo_2:
	ld a,0ffh		;2738
	and a			;273a   ; mira si A es cero
	ex af,af'			;273b   ; guarda A en el otro juego: mira el bit 7: hacia donde va
	bit 7,(iy+007h)		;273c   ; mira el bit 7: hacia donde va
	jr nz,un_pterodactilo_3		;2740   ; no: adelante, a 0x2746: su sitio en el camino
	ld bc,00020h		;2742   ; 32: para sumarlo
	add hl,bc			;2745   ; HL + 32: para sumarlo
un_pterodactilo_3:
	ld a,(iy+004h)		;2746   ; su sitio en el camino
	and 0c0h		;2749   ; su sitio en el camino: solo los bits de 0xC0
	jr z,un_pterodactilo_5		;274b   ; si: adelante, a 0x2779: -
	cp 0c0h		;274d   ; su sitio en el camino: 0xC0?
	jr z,un_pterodactilo_5		;274f   ; si: adelante, a 0x2779: -
	ld bc,00028h		;2751   ; 40: para sumarlo
	push hl			;2754   ; guarda HL: hace falta para otra cosa
	add hl,bc			;2755   ; 32: para sumarlo + 40: para sumarlo
	sbc hl,de		;2756   ; 32: para sumarlo - DE
	pop hl			;2758   ; HL otra vez, como en 0x2754
	jr c,un_pterodactilo_5		;2759   ; si: adelante, a 0x2779: -
	push hl			;275b   ; guarda HL: hace falta para otra cosa
	sbc hl,bc		;275c   ; HL - 40: para sumarlo
	sbc hl,de		;275e   ; HL - DE
	pop hl			;2760   ; HL otra vez, como en 0x275B
	jr nc,un_pterodactilo_5		;2761   ; no: adelante, a 0x2779: -
	ld a,e			;2763
	and 0f0h		;2764   ; A: solo los bits de 0xF0
	ld e,a			;2766
	sbc hl,de		;2767   ; HL - DE
	ex af,af'			;2769   ; recupera el A guardado: por donde va su ataque
	ld a,(iy+009h)		;276a   ; por donde va su ataque
	and a			;276d   ; es cero? (por donde va su ataque)
	jr nz,un_pterodactilo_4		;276e   ; no: adelante, a 0x2774: -
	ld (iy+009h),001h		;2770   ; por donde va su ataque: 1
un_pterodactilo_4:
	ld hl,027cdh		;2774   ; -
	jr un_pterodactilo_6		;2777   ; adelante, a 0x277C: por donde va su ataque
un_pterodactilo_5:
	ld hl,027c9h		;2779   ; -
un_pterodactilo_6:
	ld a,(iy+009h)		;277c   ; por donde va su ataque
	and a			;277f   ; es cero? (por donde va su ataque)
	jr nz,un_pterodactilo_7		;2780   ; no: adelante, a 0x2787: cuanto baja y sube
	ld (iy+006h),020h		;2782   ; su linea: 0x20
	ret			;2786   ; fin de un_pterodactilo
un_pterodactilo_7:
	push hl			;2787   ; guarda HL mientras llama a muere
	ld hl,027d1h		;2788   ; cuanto baja y sube
	add a,l			;278b   ; HL + A, sin tocar otros registros: cuanto baja y sube
	ld l,a			;278c   ; L, ya sumado
	adc a,h			;278d   ; el acarreo pasa a H
	sub l			;278e   ; sin contar L dos veces
	ld h,a			;278f   ; H, ya sumado: HL listo
	inc (iy+009h)		;2790   ; por donde va su ataque, uno mas
	ld a,(hl)			;2793   ; lee el byte que toca
	cp 0ffh		;2794   ; es 0xFF?
	jr nz,un_pterodactilo_8		;2796   ; no: adelante, a 0x279C: su linea
	ld (iy+009h),000h		;2798   ; por donde va su ataque, a cero
un_pterodactilo_8:
	add a,(iy+006h)		;279c   ; su linea
	ld (iy+006h),a		;279f   ; guarda su linea
	cp 030h		;27a2   ; 0x30?
	jr c,un_pterodactilo_9		;27a4   ; si: adelante, a 0x27C7
	ex af,af'			;27a6   ; guarda A en el otro juego: el mando que vale
	jr nz,un_pterodactilo_9		;27a7   ; no: adelante, a 0x27C7
	ld a,(02485h)		;27a9   ; el mando que vale
	and 004h		;27ac   ; el mando que vale: solo los bits de 4
	jr nz,un_pterodactilo_9		;27ae   ; no: adelante, a 0x27C7
	ld a,(ix+005h)		;27b0   ; su estado
	and a			;27b3   ; es cero? (su estado)
	jr nz,un_pterodactilo_9		;27b4   ; no: adelante, a 0x27C7
	ld (ix+005h),00ah		;27b6   ; su estado: 0x0A
	call muere		;27ba   ; -
	ld a,030h		;27bd   ; 0x30, para la espera tras una muerte
	ld (02355h),a		;27bf   ; guarda la espera tras una muerte
	ld a,002h		;27c2   ; 2, para el sonido pedido
	ld (0115dh),a		;27c4   ; guarda el sonido pedido
un_pterodactilo_9:
	pop hl			;27c7   ; HL otra vez, como en 0x2787
	ret			;27c8   ; fin de un_pterodactilo

; ----------------------------------------------------------------------
; DATOS dibujos_del_pterodactilo: -
;   0x27c9..0x27cd  (4 bytes)
DATA_dibujos_del_pterodactilo:
	defb 00dh,00eh,00fh,00eh	; 27c9

; ----------------------------------------------------------------------
; DATOS dibujos_del_pterodactilo_alerta: -
;   0x27cd..0x27d1  (4 bytes)
DATA_dibujos_del_pterodactilo_alerta:
	defb 010h,011h,012h,011h	; 27cd

; ----------------------------------------------------------------------
; DATOS picado_del_pterodactilo: Cuanto baja y sube
;   0x27d1..0x27e0  (15 bytes)
DATA_picado_del_pterodactilo:
	defb 000h,004h,006h,008h,000h,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0ffh	; 27d1  ...............

; ----------------------------------------------------------------------
; DATOS pterodactilos: Veintiseis, diez bytes cada una
;   0x27e0..0x28e4  (260 bytes)
DATA_pterodactilos:
	defb 000h,011h,000h,013h,000h,012h,020h,000h,000h,000h,000h,00bh,000h,00fh,000h,00ch	; 27e0  ...... .........
	defb 020h,000h,000h,000h,040h,001h,000h,004h,000h,003h,020h,080h,000h,000h,080h,023h	; 27f0   ...@..... ....#
	defb 000h,026h,000h,024h,020h,000h,000h,000h,000h,025h,000h,028h,080h,025h,020h,000h	; 2800  .&.$ ....%.(.% .
	defb 000h,000h,080h,027h,000h,029h,000h,028h,020h,000h,000h,000h,080h,028h,080h,029h	; 2810  ...'.).( ....(.)
	defb 000h,029h,020h,000h,000h,000h,080h,027h,080h,029h,080h,028h,020h,000h,000h,000h	; 2820  .) ....'.).( ...
	defb 000h,02ah,080h,02bh,000h,02bh,020h,000h,000h,000h,080h,029h,000h,02bh,000h,02ah	; 2830  .*.+.+ ....).+.*
	defb 020h,000h,000h,000h,000h,02ch,000h,02dh,080h,02ch,020h,000h,000h,000h,000h,02dh	; 2840   ....,.-., ....-
	defb 000h,02fh,000h,02eh,020h,000h,000h,000h,000h,031h,000h,033h,000h,032h,020h,000h	; 2850  ./.. ....1.3.2 .
	defb 000h,000h,080h,034h,000h,037h,000h,035h,020h,000h,000h,000h,080h,035h,000h,038h	; 2860  ...4.7.5 ....5.8
	defb 000h,037h,020h,000h,000h,000h,000h,03ah,000h,03ch,000h,03bh,020h,000h,000h,000h	; 2870  .7 ....:.<.; ...
	defb 000h,03bh,080h,03dh,000h,03ch,020h,000h,000h,000h,000h,04ch,000h,04fh,000h,04dh	; 2880  .;.=.< ....L.O.M
	defb 020h,000h,000h,000h,080h,04dh,080h,04fh,000h,04eh,020h,000h,000h,000h,000h,04fh	; 2890   ....M.O.N ....O
	defb 000h,052h,000h,050h,020h,000h,000h,000h,000h,055h,000h,057h,000h,056h,020h,000h	; 28a0  .R.P ....U.W.V .
	defb 000h,000h,080h,056h,080h,059h,000h,058h,020h,000h,000h,000h,000h,05ah,000h,05bh	; 28b0  ...V.Y.X ....Z.[
	defb 080h,05ah,020h,000h,000h,000h,080h,05bh,080h,05dh,080h,05ch,020h,000h,000h,000h	; 28c0  .Z ....[.].\ ...
	defb 040h,05fh,000h,061h,000h,060h,020h,000h,000h,000h,010h,043h,0f0h,044h,000h,044h	; 28d0  @_.a.` ....C.D.D
	defb 020h,080h,000h,000h	; 28e0

; ======================================================================
; CODIGO 0x28e4..0x2b1c  (568 bytes)
; ======================================================================


elige_explorador:		; Teclas 1, 2 y 3, si no ha muerto
	ld a,(02355h)		;28e4   ; la espera tras una muerte
	and a			;28e7   ; es cero? (la espera tras una muerte)
	ret nz			;28e8   ; sale de elige_explorador si no es cero: la espera tras una muerte
	call lee_los_numeros		;28e9   ; teclas 1, 2 y 3
	xor a			;28ec   ; A a cero, y sin acarreo
	bit 0,e		;28ed   ; bit 0 de E?
	jr nz,elige_explorador_1		;28ef   ; si: adelante, a 0x28FC: IX, la del A
	inc a			;28f1
	bit 1,e		;28f2   ; bit 1 de E?
	jr nz,elige_explorador_1		;28f4   ; si: adelante, a 0x28FC: IX, la del A
	inc a			;28f6
	bit 2,e		;28f7   ; bit 2 de E?
	jr nz,elige_explorador_1		;28f9   ; si: adelante, a 0x28FC: IX, la del A
	ret			;28fb   ; fin de elige_explorador
elige_explorador_1:
	ld d,a			;28fc
	call ficha_de_uno		;28fd   ; IX, la del A
	bit 7,(ix+005h)		;2900   ; mira el bit 7: su estado
	ret nz			;2904   ; sale de elige_explorador si no es cero: IX, la del A
	ld a,d			;2905
	ld (02354h),a		;2906   ; guarda el que mandas
	ret			;2909   ; fin de elige_explorador
ficha_de_uno:		; IX, la del A
	ld hl,02359h		;290a   ; los tres exploradores
	and a			;290d   ; mira si A es cero
	jr z,ficha_de_uno_1		;290e   ; si: adelante, a 0x2919
	ld hl,02361h		;2910   ; la ficha de Lidenbrock
	dec a			;2913
	jr z,ficha_de_uno_1		;2914   ; si: adelante, a 0x2919
	ld hl,02369h		;2916   ; la ficha de Grauben
ficha_de_uno_1:
	push hl			;2919   ; HL pasa a IX
	pop ix		;291a   ; y ya esta en IX
	ret			;291c   ; fin de ficha_de_uno
mueve_las_panteras:		; Veintinueve
	ld a,(02354h)		;291d   ; el que mandas
	call ficha_de_uno		;2920   ; IX, la del A
	ld e,(hl)			;2923   ; E, byte bajo: las panteras
	inc hl			;2924   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;2925   ; D, byte alto: las panteras
	ld iy,02b86h		;2926   ; las panteras
	ld b,01dh		;292a
mueve_las_panteras_1:
	push bc			;292c   ; guarda BC mientras llama a quien_esta_cerca y una_pantera
	push ix		;292d   ; guarda IX mientras llama a quien_esta_cerca y una_pantera
	push de			;292f   ; guarda DE mientras llama a quien_esta_cerca y una_pantera
	ld hl,02359h		;2930   ; los tres exploradores
	call quien_esta_cerca		;2933   ; de los tres, el que pise su terreno
	jr c,mueve_las_panteras_2		;2936   ; si: adelante, a 0x2946: su sitio en el camino
	ld hl,02361h		;2938   ; la ficha de Lidenbrock
	call quien_esta_cerca		;293b   ; de los tres, el que pise su terreno
	jr c,mueve_las_panteras_2		;293e   ; si: adelante, a 0x2946: su sitio en el camino
	ld hl,02369h		;2940   ; la ficha de Grauben
	call quien_esta_cerca		;2943   ; de los tres, el que pise su terreno
mueve_las_panteras_2:
	ld l,(iy+004h)		;2946   ; su sitio en el camino
	ld h,(iy+005h)		;2949   ; la pantalla en que esta
	ld bc,00004h		;294c
	call una_pantera		;294f   ; persigue, y salta encima
	ld l,(iy+004h)		;2952   ; su sitio en el camino
	ld h,(iy+005h)		;2955   ; la pantalla en que esta
	push af			;2958   ; guarda A y banderas: hace falta para otra cosa (mira el bit 7: hacia donde va)
	bit 7,(iy+007h)		;2959   ; mira el bit 7: hacia donde va
	add hl,bc			;295d   ; HL + BC
	jr z,mueve_las_panteras_3		;295e   ; si: adelante, a 0x2964: donde empieza su terreno
	sbc hl,bc		;2960   ; HL - BC
	sbc hl,bc		;2962   ; HL - BC
mueve_las_panteras_3:
	ld c,(iy+000h)		;2964   ; donde empieza su terreno
	ld b,(iy+001h)		;2967   ; donde empieza, byte alto
	ld a,(iy+007h)		;296a   ; hacia donde va
	and 080h		;296d   ; hacia donde va: solo los bits de 0x80
	push hl			;296f   ; guarda HL: hace falta para otra cosa (donde acaba su terreno)
	sbc hl,bc		;2970   ; HL - BC
	pop hl			;2972   ; HL otra vez: donde acaba su terreno
	jr nc,mueve_las_panteras_4		;2973   ; no: adelante, a 0x2977: donde acaba su terreno
	ld a,000h		;2975
mueve_las_panteras_4:
	ld c,(iy+002h)		;2977   ; donde acaba su terreno
	ld b,(iy+003h)		;297a   ; donde acaba, byte alto
	push hl			;297d   ; guarda HL: hace falta para otra cosa
	sbc hl,bc		;297e   ; HL - BC
	pop hl			;2980   ; HL otra vez: por donde va su ataque
	jr c,mueve_las_panteras_5		;2981   ; si: adelante, a 0x2985: por donde va su ataque
	ld a,080h		;2983
mueve_las_panteras_5:
	ld b,a			;2985
	ld a,(iy+009h)		;2986   ; por donde va su ataque
	and a			;2989   ; es cero? (por donde va su ataque)
	jr nz,mueve_las_panteras_6		;298a   ; no: adelante, a 0x2995: su sitio en el camino
	ld a,(iy+007h)		;298c   ; hacia donde va
	and 03fh		;298f   ; hacia donde va: solo los bits de 0x3F
	or b			;2991   ; hacia donde va, junto con B
	ld (iy+007h),a		;2992   ; guarda hacia donde va
mueve_las_panteras_6:
	ld (iy+004h),l		;2995   ; guarda su sitio en el camino
	ld (iy+005h),h		;2998   ; guarda la pantalla en que esta
	ld e,l			;299b
	ld d,h			;299c
	pop af			;299d   ; A y banderas otra vez: mira el bit 7: hacia donde va
	jr c,mueve_las_panteras_8		;299e   ; si: adelante, a 0x29B5: su sitio en el camino
	ld a,e			;29a0
	bit 7,(iy+007h)		;29a1   ; mira el bit 7: hacia donde va
	jr z,mueve_las_panteras_7		;29a5   ; si: adelante, a 0x29A8: -
	cpl			;29a7
mueve_las_panteras_7:
	and 00ch		;29a8   ; A: solo los bits de 0x0C
	rrca			;29aa   ; A: gira a la derecha
	rrca			;29ab   ; A: gira a la derecha
	ld hl,02b1ch		;29ac   ; -
	add a,l			;29af   ; HL + A, sin tocar otros registros: -
	ld l,a			;29b0   ; L, ya sumado
	adc a,h			;29b1   ; el acarreo pasa a H
	sub l			;29b2   ; sin contar L dos veces
	ld h,a			;29b3   ; H, ya sumado: HL listo
	ld a,(hl)			;29b4   ; lee el byte que toca: su sitio en el camino
mueve_las_panteras_8:
	ld e,(iy+004h)		;29b5   ; su sitio en el camino
	ld d,(iy+005h)		;29b8   ; la pantalla en que esta
	ld b,a			;29bb
	ld a,(iy+007h)		;29bc   ; hacia donde va
	and 080h		;29bf   ; hacia donde va: solo los bits de 0x80
	add a,b			;29c1   ; hacia donde va + B
	ld b,(iy+006h)		;29c2   ; su linea
	push ix		;29c5   ; guarda IX mientras llama a pinta_una_figura
	call pinta_una_figura		;29c7   ; la A
	pop ix		;29ca   ; IX otra vez, como en 0x29C5
	ld bc,0000ah		;29cc   ; 10: para sumarlo
	add iy,bc		;29cf   ; IY, 10 mas: a lo que sigue
	pop de			;29d1   ; DE otra vez, como en 0x292F
	pop ix		;29d2   ; IX otra vez, como en 0x292D
	pop bc			;29d4   ; BC otra vez, como en 0x292C
	dec b			;29d5
	jp nz,mueve_las_panteras_1		;29d6   ; no: atras, a 0x292C: los tres exploradores
	ret			;29d9   ; fin de mueve_las_panteras
una_pantera:		; Persigue, y salta encima
	call sigue_quieto		;29da   ; -
	ret c			;29dd   ; sale de una_pantera si sigue_quieto vuelve con C
	ld a,(iy+008h)		;29de   ; su aguante
	and a			;29e1   ; es cero? (su aguante)
	jr z,una_pantera_1		;29e2   ; si: adelante, a 0x2A0F: su aguante: 5
	push hl			;29e4   ; guarda HL: hace falta para otra cosa (donde empieza su terreno)
	ld l,(iy+000h)		;29e5   ; donde empieza su terreno
	ld h,(iy+001h)		;29e8   ; donde empieza, byte alto
	sbc hl,de		;29eb   ; HL - DE
	pop hl			;29ed   ; HL otra vez: donde acaba su terreno
	jr nc,una_pantera_2		;29ee   ; no: adelante, a 0x2A19: mira el bit 7: hacia donde va
	push hl			;29f0   ; guarda HL: hace falta para otra cosa (donde acaba su terreno)
	ld l,(iy+002h)		;29f1   ; donde acaba su terreno
	ld h,(iy+003h)		;29f4   ; donde acaba, byte alto
	sbc hl,de		;29f7   ; HL - DE
	pop hl			;29f9   ; HL otra vez: su aguante, uno menos
	jr c,una_pantera_2		;29fa   ; si: adelante, a 0x2A19: mira el bit 7: hacia donde va
	dec (iy+008h)		;29fc   ; su aguante, uno menos
	jr nz,una_pantera_2		;29ff   ; no: adelante, a 0x2A19: mira el bit 7: hacia donde va
	push hl			;2a01   ; guarda HL: hace falta para otra cosa (pone el bit 7: hacia donde va)
	sbc hl,de		;2a02   ; HL - DE
	pop hl			;2a04   ; HL otra vez: pone el bit 7: hacia donde va
	set 7,(iy+007h)		;2a05   ; pone el bit 7: hacia donde va
	jr nc,una_pantera_1		;2a09   ; no: adelante, a 0x2A0F: su aguante: 5
	res 7,(iy+007h)		;2a0b   ; quita el bit 7: hacia donde va
una_pantera_1:
	ld a,r		;2a0f   ; un numero al azar: el registro R
	and 03fh		;2a11   ; un numero al azar: solo los bits de 0x3F
	jr nz,una_pantera_2		;2a13   ; no: adelante, a 0x2A19: mira el bit 7: hacia donde va
	ld (iy+008h),005h		;2a15   ; su aguante: 5
una_pantera_2:
	push bc			;2a19   ; guarda BC: hace falta para otra cosa (mira el bit 7: hacia donde va)
	ld a,0ffh		;2a1a
	and a			;2a1c   ; mira si A es cero
	ex af,af'			;2a1d   ; guarda A en el otro juego: mira el bit 7: hacia donde va
	bit 7,(iy+007h)		;2a1e   ; mira el bit 7: hacia donde va
	jr nz,una_pantera_3		;2a22   ; no: adelante, a 0x2A28
	ld bc,00020h		;2a24   ; 32: para sumarlo
	add hl,bc			;2a27   ; HL + 32: para sumarlo
una_pantera_3:
	ld bc,00006h		;2a28   ; 6: para sumarlo
	push hl			;2a2b   ; guarda HL: hace falta para otra cosa
	add hl,bc			;2a2c   ; 32: para sumarlo + 6: para sumarlo
	sbc hl,de		;2a2d   ; 32: para sumarlo - DE
	pop hl			;2a2f   ; HL otra vez, como en 0x2A2B
	jr c,una_pantera_7		;2a30   ; si: adelante, a 0x2A6F: por donde va su ataque
	push hl			;2a32   ; guarda HL: hace falta para otra cosa
	ld a,l			;2a33
	and 0f8h		;2a34   ; A: solo los bits de 0xF8
	ld l,a			;2a36
	ld bc,0fffah		;2a37   ; 6 menos, al sumarlo
	add hl,bc			;2a3a   ; HL + 6 menos, al sumarlo
	sbc hl,de		;2a3b   ; 6 menos, al sumarlo - DE
	pop hl			;2a3d   ; HL otra vez: por donde va su ataque
	jr nc,una_pantera_7		;2a3e   ; no: adelante, a 0x2A6F: por donde va su ataque
	ld a,(iy+009h)		;2a40   ; por donde va su ataque
	and a			;2a43   ; es cero? (por donde va su ataque)
	jr nz,una_pantera_6		;2a44   ; no: adelante, a 0x2A66
	ld a,(02485h)		;2a46   ; el mando que vale
	and 001h		;2a49   ; el mando que vale: solo los bits de 1
	jr nz,una_pantera_4		;2a4b   ; no: adelante, a 0x2A55: por donde va su ataque
	ld a,r		;2a4d   ; un numero al azar: el registro R
	and 003h		;2a4f   ; un numero al azar: solo los bits de 3
	ld a,001h		;2a51   ; 1, para por donde va su ataque
	jr nz,una_pantera_5		;2a53   ; no: adelante, a 0x2A57: por donde va su ataque
una_pantera_4:
	ld a,081h		;2a55   ; 0x81, para por donde va su ataque
una_pantera_5:
	ld (iy+009h),a		;2a57   ; guarda por donde va su ataque
	ld a,(iy+004h)		;2a5a   ; su sitio en el camino
	and 0f8h		;2a5d   ; su sitio en el camino: solo los bits de 0xF8
	ld (iy+004h),a		;2a5f   ; guarda su sitio en el camino
	ld (iy+008h),019h		;2a62   ; su aguante: 0x19
una_pantera_6:
	and a			;2a66   ; quita el acarreo antes de restar
	sbc hl,de		;2a67   ; HL - DE
	ld a,l			;2a69
	add a,010h		;2a6a   ; A + 0x10
	cp 022h		;2a6c   ; 0x22?
	ex af,af'			;2a6e   ; recupera el A guardado: por donde va su ataque
una_pantera_7:
	pop bc			;2a6f   ; BC otra vez: por donde va su ataque
	ld a,(iy+009h)		;2a70   ; por donde va su ataque
	and a			;2a73   ; es cero? (por donde va su ataque)
	jr nz,una_pantera_9		;2a74   ; no: adelante, a 0x2A7E
una_pantera_8:
	ld (iy+006h),058h		;2a76   ; su linea: 0x58
	call sigue_quieto		;2a7a   ; -
	ret			;2a7d   ; fin de una_pantera
una_pantera_9:
	push af			;2a7e   ; guarda A y banderas mientras llama a te_coge_la_pantera
	ld c,a			;2a7f
	res 7,a		;2a80   ; quita el bit 7 de A
	cp 003h		;2a82   ; 3?
	jr c,una_pantera_10		;2a84   ; si: adelante, a 0x2A8B
	cp 008h		;2a86   ; 8?
	call c,te_coge_la_pantera		;2a88   ; -
una_pantera_10:
	pop af			;2a8b   ; A y banderas otra vez, como en 0x2A7E
	ld hl,02b5eh		;2a8c
	bit 6,a		;2a8f   ; bit 6 de A?
	jr nz,una_pantera_11		;2a91   ; si: adelante, a 0x2A9D: tres bytes por paso
	bit 7,a		;2a93   ; bit 7 de A?
	ld hl,02b20h		;2a95   ; alto, avance y dibujo
	jr nz,una_pantera_11		;2a98   ; no: adelante, a 0x2A9D: tres bytes por paso
	ld hl,02b36h		;2a9a
una_pantera_11:
	and 03fh		;2a9d   ; A: solo los bits de 0x3F
	ld b,a			;2a9f
	add a,a			;2aa0   ; tres bytes por paso
	add a,b			;2aa1
	add a,l			;2aa2   ; HL + A, sin tocar otros registros
	ld l,a			;2aa3   ; L, ya sumado
	adc a,h			;2aa4   ; el acarreo pasa a H
	sub l			;2aa5   ; sin contar L dos veces
	ld h,a			;2aa6   ; H, ya sumado: HL listo
	inc (iy+009h)		;2aa7   ; por donde va su ataque, uno mas
	ld a,(hl)			;2aaa   ; lee el byte que toca
	cp 080h		;2aab   ; 0x80?
	jr nz,una_pantera_12		;2aad   ; no: adelante, a 0x2AB8: su linea
	ld bc,00000h		;2aaf
	ld (iy+009h),000h		;2ab2   ; por donde va su ataque, a cero
	jr una_pantera_8		;2ab6   ; atras, a 0x2A76: su linea:
una_pantera_12:
	add a,(iy+006h)		;2ab8   ; su linea
	ld (iy+006h),a		;2abb   ; guarda su linea
	inc hl			;2abe   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;2abf
	ld b,000h		;2ac0
	inc hl			;2ac2   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;2ac3   ; lee el byte que toca
	scf			;2ac4   ; acarreo: una_pantera dice que no
	ret			;2ac5   ; sale con acarreo de una_pantera
te_coge_la_pantera:		; -
	push af			;2ac6   ; guarda A y banderas mientras llama a le_quita_energia
	ex af,af'			;2ac7   ; guarda A en el otro juego
	jr nc,te_coge_la_pantera_2		;2ac8   ; no: adelante, a 0x2B05
	bit 7,c		;2aca   ; bit 7 de C?
	jr nz,te_coge_la_pantera_1		;2acc   ; si: adelante, a 0x2AFF: A puntos
	ld a,(02485h)		;2ace   ; el mando que vale
	and 0fch		;2ad1   ; el mando que vale: solo los bits de 0xFC
	cp 004h		;2ad3   ; el mando que vale: 4?
	jr z,te_coge_la_pantera_2		;2ad5   ; si: adelante, a 0x2B05
	and 010h		;2ad7   ; el mando que vale: solo los bits de 0x10
	jr z,te_coge_la_pantera_1		;2ad9   ; si: adelante, a 0x2AFF: A puntos
	ld a,(ix+004h)		;2adb   ; quien es
	cp 002h		;2ade   ; quien es: 2?
	jr z,te_coge_la_pantera_1		;2ae0   ; si: adelante, a 0x2AFF: A puntos
	ld (0115dh),a		;2ae2   ; guarda el sonido pedido
	ld a,(iy+007h)		;2ae5   ; las teclas que le valen
	ld b,a			;2ae8   ; las teclas que le valen, a B
	and 080h		;2ae9   ; las teclas que le valen: solo los bits de 0x80
	ld c,a			;2aeb   ; las teclas que le valen, a C
	ld a,b			;2aec   ; las teclas que le valen, a A
	and 07fh		;2aed   ; las teclas que le valen: solo los bits de 0x7F
	jr z,te_coge_la_pantera_2		;2aef   ; si: adelante, a 0x2B05
	dec a			;2af1   ; las teclas que le valen - 1
	or c			;2af2   ; las teclas que le valen, junto con las teclas que le valen
	ld (iy+007h),a		;2af3   ; guarda las teclas que le valen
	xor c			;2af6   ; las teclas que le valen, comparado, bit a bit, con las teclas que le valen
	jr nz,te_coge_la_pantera_2		;2af7   ; no: adelante, a 0x2B05
	set 6,(iy+009h)		;2af9
	jr te_coge_la_pantera_2		;2afd   ; adelante, a 0x2B05
te_coge_la_pantera_1:
	ld a,001h		;2aff
	call le_quita_energia		;2b01   ; A puntos
	and a			;2b04   ; es cero? (A puntos)
te_coge_la_pantera_2:
	ex af,af'			;2b05   ; recupera el A guardado
	pop af			;2b06   ; A y banderas otra vez, como en 0x2AC6
	ret			;2b07   ; fin de te_coge_la_pantera
sigue_quieto:		; -
	ld a,(iy+009h)		;2b08   ; por donde va su ataque
	and a			;2b0b   ; es cero? (por donde va su ataque)
	jr nz,sigue_quieto_1		;2b0c   ; no: adelante, a 0x2B1B: la espera tras una muerte
	ld a,(iy+007h)		;2b0e   ; hacia donde va
	and 03fh		;2b11   ; hacia donde va: solo los bits de 0x3F
	jr nz,sigue_quieto_1		;2b13   ; no: adelante, a 0x2B1B: la espera tras una muerte
	ld bc,00000h		;2b15
	ld a,036h		;2b18
	scf			;2b1a   ; acarreo: sigue_quieto dice que no
sigue_quieto_1:
	ret			;2b1b   ; sale con acarreo de sigue_quieto

; ----------------------------------------------------------------------
; DATOS dibujos_de_la_pantera: -
;   0x2b1c..0x2b20  (4 bytes)
DATA_dibujos_de_la_pantera:
	defb 00ah,00bh,00ch,009h	; 2b1c

; ----------------------------------------------------------------------
; DATOS saltos_de_la_pantera: Alto, avance y dibujo
;   0x2b20..0x2b86  (102 bytes)
DATA_saltos_de_la_pantera:
	defb 000h,000h,02ch,000h,000h,02dh,000h,000h,02eh,000h,000h,02dh,000h,000h,02ch,000h	; 2b20  ..,..-.....-..,.
	defb 000h,00ch,000h,000h,00ch,080h,000h,000h,000h,000h,000h,02fh,0f8h,008h,02fh,0fbh	; 2b30  .........../../.
	defb 008h,030h,0feh,008h,030h,000h,008h,031h,000h,008h,031h,002h,008h,032h,005h,008h	; 2b40  .0..0..1..1..2..
	defb 032h,008h,008h,033h,002h,004h,033h,0feh,004h,033h,000h,000h,009h,080h,000h,000h	; 2b50  2..3..3..3......
	defb 000h,000h,000h,02fh,0f8h,008h,02fh,0fbh,008h,030h,0feh,008h,030h,000h,008h,031h	; 2b60  .../../..0..0..1
	defb 000h,008h,031h,002h,008h,032h,005h,008h,033h,008h,008h,036h,001h,008h,036h,0ffh	; 2b70  ..1..2..3..6..6.
	defb 000h,036h,000h,000h,036h,080h	; 2b80

; ----------------------------------------------------------------------
; DATOS panteras: Veintinueve, diez bytes cada uno
;   0x2b86..0x2ca8  (290 bytes)
DATA_panteras:
	defb 000h,004h,000h,006h,000h,005h,058h,000h,00ah,000h,020h,006h,000h,00bh,000h,009h	; 2b86  ......X... .....
	defb 020h,000h,000h,000h,080h,008h,080h,00bh,000h,009h,020h,080h,000h,000h,080h,00eh	; 2b96   ......... .....
	defb 000h,010h,000h,00fh,020h,000h,000h,000h,000h,00eh,000h,012h,000h,010h,020h,080h	; 2ba6  .... ......... .
	defb 000h,000h,000h,014h,000h,017h,000h,015h,020h,000h,000h,000h,000h,014h,000h,017h	; 2bb6  ........ .......
	defb 000h,016h,020h,080h,000h,000h,080h,013h,080h,017h,000h,015h,020h,080h,000h,000h	; 2bc6  .. ......... ...
	defb 000h,01ah,000h,01ch,000h,01bh,020h,000h,000h,000h,000h,018h,000h,01bh,000h,019h	; 2bd6  ...... .........
	defb 020h,080h,000h,000h,000h,018h,000h,01ah,000h,019h,020h,000h,000h,000h,080h,018h	; 2be6   ......... .....
	defb 080h,01ah,000h,019h,020h,080h,000h,000h,000h,01bh,000h,01eh,000h,01ch,020h,000h	; 2bf6  .... ......... .
	defb 000h,000h,080h,022h,080h,024h,000h,023h,020h,000h,000h,000h,000h,02bh,000h,02dh	; 2c06  ...".$.# ....+.-
	defb 000h,02ch,020h,000h,000h,000h,080h,02eh,080h,02fh,000h,02fh,020h,000h,000h,000h	; 2c16  ., .....././ ...
	defb 000h,02eh,080h,030h,000h,02fh,020h,000h,000h,000h,080h,032h,000h,035h,000h,034h	; 2c26  ...0./ ....2.5.4
	defb 020h,000h,000h,000h,000h,033h,080h,034h,000h,034h,020h,000h,000h,000h,000h,03eh	; 2c36   ....3.4.4 ....>
	defb 000h,040h,000h,03fh,020h,000h,000h,000h,080h,048h,080h,04ah,000h,049h,020h,000h	; 2c46  .@.? ....H.J.I .
	defb 000h,000h,000h,049h,000h,04ch,000h,04ah,020h,000h,000h,000h,000h,048h,000h,04dh	; 2c56  ...I.L.J ....H.M
	defb 000h,049h,020h,000h,000h,000h,080h,051h,080h,053h,000h,053h,020h,000h,000h,000h	; 2c66  .I ....Q.S.S ...
	defb 080h,052h,080h,054h,000h,053h,020h,000h,000h,000h,000h,059h,000h,05ch,000h,05ah	; 2c76  .R.T.S ....Y.\.Z
	defb 020h,000h,000h,000h,080h,05ch,000h,05eh,000h,05dh,020h,000h,000h,000h,080h,05dh	; 2c86   ....\.^.] ....]
	defb 000h,05fh,000h,05eh,020h,000h,000h,000h,080h,043h,0f0h,044h,000h,044h,020h,000h	; 2c96  ._.^ ....C.D.D .
	defb 000h,000h	; 2ca6

; ======================================================================
; CODIGO 0x2ca8..0x2e6b  (451 bytes)
; ======================================================================


le_quita_energia:		; A puntos; con el truco, un RET
	ld b,a			;2ca8
	ld a,(02355h)		;2ca9   ; la espera tras una muerte
	and a			;2cac   ; es cero? (la espera tras una muerte)
	ret nz			;2cad   ; sale de le_quita_energia si no es cero: la espera tras una muerte
	ld a,000h		;2cae   ; 0, para el sonido pedido
	ld (0115dh),a		;2cb0   ; guarda el sonido pedido
	ld a,(ix+006h)		;2cb3   ; su energia
	sub b			;2cb6   ; su energia - B
	ld (ix+006h),a		;2cb7   ; guarda su energia
	jp c,muere		;2cba   ; si: -
	call pinta_las_energias		;2cbd   ; -
	ret			;2cc0   ; fin de le_quita_energia
mueve_los_tiranosaurios:		; Nueve
	ld a,(02354h)		;2cc1   ; el que mandas
	call ficha_de_uno		;2cc4   ; IX, la del A
	ld e,(hl)			;2cc7   ; E, byte bajo: los tiranosaurios
	inc hl			;2cc8   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;2cc9   ; D, byte alto: los tiranosaurios
	ld iy,03007h		;2cca   ; los tiranosaurios
	ld b,009h		;2cce
mueve_los_tiranosaurios_1:
	push bc			;2cd0   ; guarda BC mientras llama a quien_esta_cerca y un_tiranosaurio
	push ix		;2cd1   ; guarda IX mientras llama a quien_esta_cerca y un_tiranosaurio
	push de			;2cd3   ; guarda DE mientras llama a quien_esta_cerca y un_tiranosaurio
	ld hl,02359h		;2cd4   ; los tres exploradores
	call quien_esta_cerca		;2cd7   ; de los tres, el que pise su terreno
	jr c,mueve_los_tiranosaurios_2		;2cda   ; si: adelante, a 0x2CEA: su sitio en el camino
	ld hl,02361h		;2cdc   ; la ficha de Lidenbrock
	call quien_esta_cerca		;2cdf   ; de los tres, el que pise su terreno
	jr c,mueve_los_tiranosaurios_2		;2ce2   ; si: adelante, a 0x2CEA: su sitio en el camino
	ld hl,02369h		;2ce4   ; la ficha de Grauben
	call quien_esta_cerca		;2ce7   ; de los tres, el que pise su terreno
mueve_los_tiranosaurios_2:
	ld l,(iy+004h)		;2cea   ; su sitio en el camino
	ld h,(iy+005h)		;2ced   ; la pantalla en que esta
	ld bc,00004h		;2cf0
	ld a,(iy+00bh)		;2cf3   ; lo que espera
	and a			;2cf6   ; es cero? (lo que espera)
	jr z,mueve_los_tiranosaurios_3		;2cf7   ; si: adelante, a 0x2CFE: vigila, cierra el paso y ataca
	dec (iy+00bh)		;2cf9   ; lo que espera, uno menos
	jr mueve_los_tiranosaurios_4		;2cfc   ; adelante, a 0x2D01: su sitio en el camino
mueve_los_tiranosaurios_3:
	call un_tiranosaurio		;2cfe   ; vigila, cierra el paso y ataca
mueve_los_tiranosaurios_4:
	ld l,(iy+004h)		;2d01   ; su sitio en el camino
	ld h,(iy+005h)		;2d04   ; la pantalla en que esta
	push af			;2d07   ; guarda A y banderas: hace falta para otra cosa (hacia donde va)
	ld a,b			;2d08   ; BC es cero? (la pantalla en que esta)
	or c			;2d09   ; cero si los dos bytes de BC lo son
	ld a,(iy+007h)		;2d0a   ; hacia donde va
	jr z,mueve_los_tiranosaurios_7		;2d0d   ; si: adelante, a 0x2D3C: hacia donde va
	bit 7,a		;2d0f   ; bit 7 de hacia donde va?
	add hl,bc			;2d11   ; HL + BC
	jr z,mueve_los_tiranosaurios_5		;2d12   ; si: adelante, a 0x2D18: donde empieza su terreno
	sbc hl,bc		;2d14   ; HL - BC
	sbc hl,bc		;2d16   ; HL - BC
mueve_los_tiranosaurios_5:
	ld c,(iy+000h)		;2d18   ; donde empieza su terreno
	ld b,(iy+001h)		;2d1b   ; donde empieza, byte alto
	push hl			;2d1e   ; guarda HL: hace falta para otra cosa (lo que espera:)
	sbc hl,bc		;2d1f   ; HL - BC
	pop hl			;2d21   ; HL otra vez: lo que espera:
	jr nc,mueve_los_tiranosaurios_6		;2d22   ; no: adelante, a 0x2D2A: donde acaba su terreno
	ld (iy+00bh),01eh		;2d24   ; lo que espera: 0x1E
	ld a,000h		;2d28
mueve_los_tiranosaurios_6:
	ld c,(iy+002h)		;2d2a   ; donde acaba su terreno
	ld b,(iy+003h)		;2d2d   ; donde acaba, byte alto
	push hl			;2d30   ; guarda HL: hace falta para otra cosa (que ataque hace:)
	sbc hl,bc		;2d31   ; HL - BC
	pop hl			;2d33   ; HL otra vez: que ataque hace:
	jr c,mueve_los_tiranosaurios_7		;2d34   ; si: adelante, a 0x2D3C: hacia donde va
	ld (iy+00ah),014h		;2d36   ; que ataque hace: 0x14
	ld a,080h		;2d3a   ; 0x80, para hacia donde va
mueve_los_tiranosaurios_7:
	ld (iy+007h),a		;2d3c   ; guarda hacia donde va
	ld (iy+004h),l		;2d3f   ; guarda su sitio en el camino
	ld (iy+005h),h		;2d42   ; guarda la pantalla en que esta
	xor 080h		;2d45   ; 0x80, para hacia donde va, con los bits de 0x80 del reves
	ld b,a			;2d47   ; 0x80, para hacia donde va, a B
	ld e,l			;2d48
	ld d,h			;2d49
	pop af			;2d4a   ; A y banderas otra vez: su aguante
	jr c,mueve_los_tiranosaurios_11		;2d4b   ; si: adelante, a 0x2D8A: su linea
	ld a,(iy+008h)		;2d4d   ; su aguante
	and a			;2d50   ; es cero? (su aguante)
	ld a,02bh		;2d51   ; 0x2B, para lo que mira el tiranosaurio
	jr z,mueve_los_tiranosaurios_11		;2d53   ; si: adelante, a 0x2D8A: su linea
	ld a,(02f44h)		;2d55   ; lo que mira el tiranosaurio
	and a			;2d58   ; es cero? (lo que mira el tiranosaurio)
	jr z,mueve_los_tiranosaurios_8		;2d59   ; si: adelante, a 0x2D64
	dec a			;2d5b
	ld (02f44h),a		;2d5c   ; guarda lo que mira el tiranosaurio
	ld hl,02f49h		;2d5f
	jr mueve_los_tiranosaurios_9		;2d62   ; adelante, a 0x2D72: lo que se corrige en su sitio
mueve_los_tiranosaurios_8:
	ld hl,02f45h		;2d64
	ld a,r		;2d67   ; un numero al azar: el registro R
	and 00fh		;2d69   ; un numero al azar: solo los bits de 0x0F
	jr nz,mueve_los_tiranosaurios_9		;2d6b   ; no: adelante, a 0x2D72: lo que se corrige en su sitio
	ld a,008h		;2d6d   ; 8, para lo que mira el tiranosaurio
	ld (02f44h),a		;2d6f   ; guarda lo que mira el tiranosaurio
mueve_los_tiranosaurios_9:
	ld a,(02e6ch)		;2d72   ; lo que se corrige en su sitio
	add a,e			;2d75   ; lo que se corrige en su sitio + E
	ld c,a			;2d76
	ld a,(iy+007h)		;2d77   ; hacia donde va
	and a			;2d7a   ; es cero? (hacia donde va)
	ld a,c			;2d7b
	jr nz,mueve_los_tiranosaurios_10		;2d7c   ; no: adelante, a 0x2D7F
	cpl			;2d7e
mueve_los_tiranosaurios_10:
	and 018h		;2d7f   ; A: solo los bits de 0x18
	rrca			;2d81   ; A: gira a la derecha
	rrca			;2d82   ; A: gira a la derecha
	rrca			;2d83   ; A: gira a la derecha
	add a,l			;2d84   ; HL + A, sin tocar otros registros
	ld l,a			;2d85   ; L, ya sumado
	adc a,h			;2d86   ; el acarreo pasa a H
	sub l			;2d87   ; sin contar L dos veces
	ld h,a			;2d88   ; H, ya sumado: HL listo
	ld a,(hl)			;2d89   ; lee el byte que toca
mueve_los_tiranosaurios_11:
	add a,b			;2d8a   ; A + 0x80, para hacia donde va
	ld b,(iy+006h)		;2d8b   ; su linea
	push ix		;2d8e   ; guarda IX mientras llama a pinta_una_figura
	call pinta_una_figura		;2d90   ; la A
	pop ix		;2d93   ; IX otra vez, como en 0x2D8E
	ld bc,0000dh		;2d95   ; 13: para sumarlo
	add iy,bc		;2d98   ; IY, 13 mas: a lo que sigue
	pop de			;2d9a   ; DE otra vez, como en 0x2CD3
	pop ix		;2d9b   ; IX otra vez, como en 0x2CD1
	pop bc			;2d9d   ; BC otra vez, como en 0x2CD0
	dec b			;2d9e
	jp nz,mueve_los_tiranosaurios_1		;2d9f   ; no: atras, a 0x2CD0: los tres exploradores
	ret			;2da2   ; fin de mueve_los_tiranosaurios
un_tiranosaurio:		; Vigila, cierra el paso y ataca
	ld a,(iy+00ah)		;2da3   ; que ataque hace
	and a			;2da6   ; es cero? (que ataque hace)
	jr nz,un_tiranosaurio_1		;2da7   ; no: adelante, a 0x2DB5: su aguante
	ld a,(iy+009h)		;2da9   ; por donde va su ataque
	cp 003h		;2dac   ; por donde va su ataque: 3?
	jr c,un_tiranosaurio_1		;2dae   ; si: adelante, a 0x2DB5: su aguante
	cp 005h		;2db0   ; por donde va su ataque: 5?
	call c,salta_encima_de_el		;2db2   ; -
un_tiranosaurio_1:
	ld a,(iy+008h)		;2db5   ; su aguante
	and a			;2db8   ; es cero? (su aguante)
	jr nz,un_tiranosaurio_2		;2db9   ; no: adelante, a 0x2DC7: donde empieza su terreno
	ld a,(iy+009h)		;2dbb   ; por donde va su ataque
	and a			;2dbe   ; es cero? (por donde va su ataque)
	jr nz,un_tiranosaurio_2		;2dbf   ; no: adelante, a 0x2DC7: donde empieza su terreno
	ld c,000h		;2dc1
	ld a,02bh		;2dc3
	scf			;2dc5   ; acarreo: un_tiranosaurio dice que no
	ret			;2dc6   ; sale con acarreo de un_tiranosaurio
un_tiranosaurio_2:
	push hl			;2dc7   ; guarda HL: hace falta para otra cosa (donde empieza su terreno)
	ld l,(iy+000h)		;2dc8   ; donde empieza su terreno
	ld h,(iy+001h)		;2dcb   ; donde empieza, byte alto
	sbc hl,de		;2dce   ; HL - DE
	pop hl			;2dd0   ; HL otra vez: donde acaba su terreno
	jr nc,un_tiranosaurio_3		;2dd1   ; no: adelante, a 0x2DF6: por donde va su ataque
	push hl			;2dd3   ; guarda HL: hace falta para otra cosa (donde acaba su terreno)
	ld l,(iy+002h)		;2dd4   ; donde acaba su terreno
	ld h,(iy+003h)		;2dd7   ; donde acaba, byte alto
	sbc hl,de		;2dda   ; HL - DE
	pop hl			;2ddc   ; HL otra vez: O te da
	jr c,un_tiranosaurio_3		;2ddd   ; si: adelante, a 0x2DF6: por donde va su ataque
	call la_empujas		;2ddf   ; O te da
	ld (iy+007h),080h		;2de2   ; hacia donde va: 0x80
	ld a,(iy+007h)		;2de6   ; hacia donde va
	and a			;2de9   ; quita el acarreo antes de restar
	sbc hl,de		;2dea   ; HL - DE
	push hl			;2dec   ; guarda HL: hace falta para otra cosa
	and a			;2ded   ; es cero? (hacia donde va)
	ld bc,00024h		;2dee   ; 36: para restarlo
	sbc hl,bc		;2df1   ; HL - 36: para restarlo
	pop hl			;2df3   ; HL otra vez: por donde va su ataque
	jr c,un_tiranosaurio_4		;2df4   ; si: adelante, a 0x2E01: si algo no deja pasar
un_tiranosaurio_3:
	ld a,(iy+009h)		;2df6   ; por donde va su ataque
	and a			;2df9   ; es cero? (por donde va su ataque)
	jr nz,un_tiranosaurio_6		;2dfa   ; no: adelante, a 0x2E20: que ataque hace
	ld bc,00004h		;2dfc
	and a			;2dff   ; sale sin acarreo, y con Z si A es cero
	ret			;2e00   ; sale con Z si A es cero, y sin acarreo de un_tiranosaurio
un_tiranosaurio_4:
	ld a,001h		;2e01   ; 1, para si algo no deja pasar
	ld (023afh),a		;2e03   ; guarda si algo no deja pasar
	ld a,(iy+009h)		;2e06   ; por donde va su ataque
	and a			;2e09   ; es cero? (por donde va su ataque)
	jr nz,un_tiranosaurio_6		;2e0a   ; no: adelante, a 0x2E20: que ataque hace
	ld bc,00018h		;2e0c   ; 24: para restarlo
	and a			;2e0f   ; quita el acarreo antes de restar
	sbc hl,bc		;2e10   ; HL - 24: para restarlo
	ld a,001h		;2e12
	jr c,un_tiranosaurio_5		;2e14   ; si: adelante, a 0x2E18: -
	ld a,000h		;2e16
un_tiranosaurio_5:
	call empieza_un_ataque		;2e18   ; -
	ld bc,00000h		;2e1b
	and a			;2e1e   ; sale sin acarreo, y con Z si A es cero
	ret			;2e1f   ; sale con Z si A es cero, y sin acarreo de un_tiranosaurio
un_tiranosaurio_6:
	push af			;2e20   ; guarda A y banderas: hace falta para otra cosa (que ataque hace)
	ld a,(iy+00ah)		;2e21   ; que ataque hace
	rlca			;2e24   ; los bits altos, abajo: que ataque hace
	ld hl,02f4dh		;2e25   ; cuatro
	add a,l			;2e28   ; HL + A, sin tocar otros registros: cuatro
	ld l,a			;2e29   ; L, ya sumado
	adc a,h			;2e2a   ; el acarreo pasa a H
	sub l			;2e2b   ; sin contar L dos veces
	ld h,a			;2e2c   ; H, ya sumado: HL listo
	ld a,(hl)			;2e2d   ; lee el byte que toca
	inc hl			;2e2e   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;2e2f
	ld l,a			;2e30
	pop af			;2e31   ; A y banderas otra vez, como en 0x2E20
	ld b,a			;2e32
	add a,a			;2e33   ; x 2: A y banderas otra vez, como
	add a,b			;2e34
	add a,l			;2e35   ; HL + A, sin tocar otros registros
	ld l,a			;2e36   ; L, ya sumado
	adc a,h			;2e37   ; el acarreo pasa a H
	sub l			;2e38   ; sin contar L dos veces
	ld h,a			;2e39   ; H, ya sumado: HL listo
	ld a,(02e6bh)		;2e3a   ; la cuenta del ataque
	inc a			;2e3d   ; la cuenta del ataque + 1
	ld (02e6bh),a		;2e3e   ; guarda la cuenta del ataque
	bit 0,a		;2e41   ; bit 0 de la cuenta del ataque?
	jr nz,un_tiranosaurio_7		;2e43   ; si: adelante, a 0x2E48
	inc (iy+009h)		;2e45   ; por donde va su ataque, uno mas
un_tiranosaurio_7:
	ld a,(hl)			;2e48   ; lee el byte que toca
	cp 080h		;2e49   ; 0x80?
	jr nz,un_tiranosaurio_8		;2e4b   ; no: adelante, a 0x2E57: su linea
	push af			;2e4d   ; guarda A y banderas: hace falta para otra cosa (por donde va su ataque)
	ld bc,00000h		;2e4e
	ld (iy+009h),b		;2e51   ; guarda por donde va su ataque
	pop af			;2e54   ; A y banderas otra vez, como en 0x2E4D
	and a			;2e55   ; sale sin acarreo, y con Z si A es cero
	ret			;2e56   ; sale con Z si A es cero, y sin acarreo de un_tiranosaurio
un_tiranosaurio_8:
	add a,(iy+006h)		;2e57   ; su linea
	ld (iy+006h),a		;2e5a   ; guarda su linea
	inc hl			;2e5d   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;2e5e
	bit 7,c		;2e5f   ; bit 7 de C?
	ld b,000h		;2e61
	jr z,un_tiranosaurio_9		;2e63   ; si: adelante, a 0x2E67
	ld b,0ffh		;2e65
un_tiranosaurio_9:
	inc hl			;2e67   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;2e68   ; lee el byte que toca
	scf			;2e69   ; acarreo: un_tiranosaurio dice que no
	ret			;2e6a   ; sale con acarreo de un_tiranosaurio

; ----------------------------------------------------------------------
; DATOS cuenta_del_tiranosaurio: -
;   0x2e6b..0x2e6d  (2 bytes)
DATA_cuenta_del_tiranosaurio:
	defb 000h,000h	; 2e6b

; ======================================================================
; CODIGO 0x2e6d..0x2f44  (215 bytes)
; ======================================================================


la_empujas:		; O te da
	ld a,(iy+008h)		;2e6d   ; su aguante
	and a			;2e70   ; es cero? (su aguante)
	ret z			;2e71   ; sale de la_empujas si es cero: su aguante
	push hl			;2e72   ; guarda HL mientras llama a le_quita_energia y empieza_un_ataque
	push bc			;2e73   ; guarda BC mientras llama a le_quita_energia y empieza_un_ataque
	ld bc,0000ch		;2e74   ; 12: para restarlo
	and a			;2e77   ; quita el acarreo antes de restar
	sbc hl,de		;2e78   ; HL - DE
	push hl			;2e7a   ; guarda HL: hace falta para otra cosa
	sbc hl,bc		;2e7b   ; HL - 12: para restarlo
	pop hl			;2e7d   ; HL otra vez, como en 0x2E7A
	jr nc,la_empujas_4		;2e7e   ; no: adelante, a 0x2EE9
	ld bc,00008h		;2e80   ; 8: para restarlo
	and a			;2e83   ; quita el acarreo antes de restar
	sbc hl,bc		;2e84   ; HL - 8: para restarlo
	jr nc,la_empujas_1		;2e86   ; no: adelante, a 0x2EA4: las teclas que le valen:
	ld l,(iy+004h)		;2e88   ; su sitio en el camino
	ld h,(iy+005h)		;2e8b   ; la pantalla en que esta
	ld bc,00018h		;2e8e   ; 24: para restarlo
	and a			;2e91   ; quita el acarreo antes de restar
	sbc hl,bc		;2e92   ; HL - 24: para restarlo
	ld (ix+000h),l		;2e94   ; guarda su sitio en el camino
	ld (ix+001h),h		;2e97   ; guarda la pantalla en que esta
	ld a,002h		;2e9a
	call le_quita_energia		;2e9c   ; A puntos
	ld a,000h		;2e9f   ; 0, para el sonido pedido
	ld (0115dh),a		;2ea1   ; guarda el sonido pedido
la_empujas_1:
	ld (ix+007h),01eh		;2ea4   ; las teclas que le valen: 0x1E
	ld a,(ix+002h)		;2ea8   ; hacia donde mira
	and a			;2eab   ; es cero? (hacia donde mira)
	jr nz,la_empujas_4		;2eac   ; no: adelante, a 0x2EE9
	ld a,(ix+004h)		;2eae   ; quien es
	cp 002h		;2eb1   ; quien es: 2?
	jr z,la_empujas_4		;2eb3   ; si: adelante, a 0x2EE9
	ld a,(02485h)		;2eb5   ; el mando que vale
	and 012h		;2eb8   ; el mando que vale: solo los bits de 0x12
	cp 010h		;2eba   ; el mando que vale: 0x10?
	jr nz,la_empujas_4		;2ebc   ; no: adelante, a 0x2EE9
	ld a,r		;2ebe   ; un numero al azar: el registro R
	and 003h		;2ec0   ; un numero al azar: solo los bits de 3
	jr nz,la_empujas_2		;2ec2   ; no: adelante, a 0x2ED0: el sonido pedido
	ld a,002h		;2ec4
	call empieza_un_ataque		;2ec6   ; -
	ld a,001h		;2ec9   ; 1, para el sonido pedido
	ld (0115dh),a		;2ecb   ; guarda el sonido pedido
	jr la_empujas_3		;2ece   ; adelante, a 0x2EE4
la_empujas_2:
	ld a,000h		;2ed0   ; 0, para el sonido pedido
	ld (0115dh),a		;2ed2   ; guarda el sonido pedido
	dec (iy+008h)		;2ed5   ; su aguante, uno menos
	jr nz,la_empujas_4		;2ed8   ; no: adelante, a 0x2EE9
	ld a,003h		;2eda
	call empieza_un_ataque		;2edc   ; -
	ld a,001h		;2edf   ; 1, para por donde va el temblor
	ld (01919h),a		;2ee1   ; guarda por donde va el temblor
la_empujas_3:
	pop bc			;2ee4   ; BC otra vez, como en 0x2E73
	ld c,000h		;2ee5
	pop hl			;2ee7   ; HL otra vez, como en 0x2E72
	ret			;2ee8   ; fin de la_empujas
la_empujas_4:
	pop bc			;2ee9   ; saca BC, que se guardo antes de llegar aqui
	pop hl			;2eea   ; saca HL, que se guardo antes de llegar aqui
	ret			;2eeb   ; fin de la_empujas
empieza_un_ataque:		; -
	ld (iy+00ah),a		;2eec   ; guarda que ataque hace
	ld (iy+009h),001h		;2eef   ; por donde va su ataque: 1
	ld a,(iy+004h)		;2ef3   ; su sitio en el camino
	and 0f8h		;2ef6   ; su sitio en el camino: solo los bits de 0xF8
	ld (iy+004h),a		;2ef8   ; guarda su sitio en el camino
	add a,008h		;2efb   ; su sitio en el camino + 8
	and 018h		;2efd   ; su sitio en el camino: solo los bits de 0x18
	ld (02e6ch),a		;2eff   ; guarda lo que se corrige en su sitio
	xor a			;2f02   ; A a cero, para la cuenta del ataque
	ld (02e6bh),a		;2f03   ; guarda la cuenta del ataque
	ret			;2f06   ; fin de empieza_un_ataque
salta_encima_de_el:		; -
	push hl			;2f07   ; guarda HL: hace falta para otra cosa
	ld bc,0ffdch		;2f08   ; 36 menos, al sumarlo
	add hl,bc			;2f0b   ; HL + 36 menos, al sumarlo
	and a			;2f0c   ; quita el acarreo antes de restar
	sbc hl,de		;2f0d   ; 36 menos, al sumarlo - DE
	pop hl			;2f0f   ; HL otra vez, como en 0x2F07
	ret nc			;2f10   ; sale de salta_encima_de_el si no hay acarreo
	ld c,b			;2f11   ; 36 menos, al sumarlo, byte alto, a C
	push hl			;2f12   ; guarda HL: hace falta para otra cosa
	ld bc,0ffe8h		;2f13   ; 24 menos, al sumarlo
	add hl,bc			;2f16   ; HL + 24 menos, al sumarlo
	and a			;2f17   ; quita el acarreo antes de restar
	sbc hl,de		;2f18   ; 24 menos, al sumarlo - DE
	pop hl			;2f1a   ; HL otra vez: el mando que vale
	ld c,b			;2f1b   ; 24 menos, al sumarlo, byte alto, a C
	ret c			;2f1c   ; sale de salta_encima_de_el si hay acarreo
	ld a,(02485h)		;2f1d   ; el mando que vale
	and 01ch		;2f20   ; el mando que vale: solo los bits de 0x1C
	cp 004h		;2f22   ; el mando que vale: 4?
	ret z			;2f24   ; sale de salta_encima_de_el si es igual
	ld a,002h		;2f25   ; 2, para el sonido pedido
	ld (0115dh),a		;2f27   ; guarda el sonido pedido
	ld a,004h		;2f2a
	cp (iy+00ah)		;2f2c   ; que ataque hace
	call nz,empieza_un_ataque		;2f2f   ; -
	ld a,(ix+005h)		;2f32   ; su estado
	and a			;2f35   ; es cero? (su estado)
	ret nz			;2f36   ; sale de salta_encima_de_el si no es cero: su estado
	ld (ix+005h),00ah		;2f37   ; su estado: 0x0A
	call muere		;2f3b   ; -
	ld a,030h		;2f3e   ; 0x30, para la espera tras una muerte
	ld (02355h),a		;2f40   ; guarda la espera tras una muerte
	ret			;2f43   ; fin de salta_encima_de_el

; ----------------------------------------------------------------------
; DATOS dibujos_del_tiranosaurio: -
;   0x2f44..0x2f4d  (9 bytes)
DATA_dibujos_del_tiranosaurio:
	defb 000h,01ah,015h,018h,013h,016h,019h,014h,017h	; 2f44  .........

; ----------------------------------------------------------------------
; DATOS ataques_del_tiranosaurio: Cuatro: alto, avance y dibujo
;   0x2f4d..0x3007  (186 bytes)
DATA_ataques_del_tiranosaurio:
	defb 057h,02fh,0c2h,02fh,0d2h,02fh,0e2h,02fh,076h,02fh,000h,000h,020h,000h,000h,020h	; 2f4d  W/./././v/.. .. 
	defb 000h,000h,021h,000h,000h,021h,000h,000h,022h,000h,000h,022h,000h,000h,022h,000h	; 2f5d  ..!..!..".."..".
	defb 000h,023h,000h,000h,023h,000h,000h,026h,080h,000h,000h,023h,000h,000h,023h,000h	; 2f6d  .#..#..&...#..#.
	defb 000h,024h,000h,000h,024h,000h,000h,023h,000h,000h,023h,000h,000h,024h,000h,000h	; 2f7d  .$..$..#..#..$..
	defb 024h,000h,000h,023h,000h,000h,023h,000h,000h,024h,000h,000h,024h,000h,000h,023h	; 2f8d  $..#..#..$..$..#
	defb 000h,000h,023h,000h,000h,026h,000h,000h,026h,000h,000h,026h,000h,000h,025h,000h	; 2f9d  ..#..&..&..&..%.
	defb 000h,025h,000h,000h,026h,000h,000h,026h,000h,000h,026h,000h,000h,013h,000h,000h	; 2fad  .%..&..&..&.....
	defb 013h,000h,000h,013h,080h,000h,000h,013h,000h,004h,013h,000h,004h,018h,000h,004h	; 2fbd  ................
	defb 015h,000h,004h,01ah,080h,000h,000h,028h,000h,000h,027h,000h,000h,027h,000h,000h	; 2fcd  .......(..'..'..
	defb 028h,000h,000h,013h,080h,000h,000h,028h,000h,000h,028h,000h,000h,027h,000h,000h	; 2fdd  (......(..(..'..
	defb 027h,000h,000h,027h,000h,000h,029h,000h,000h,029h,000h,000h,029h,000h,000h,02ah	; 2fed  '..'..)..)..)..*
	defb 000h,000h,02ah,000h,000h,02bh,000h,000h,02bh,080h	; 2ffd  ..*..+..+.

; ----------------------------------------------------------------------
; DATOS tiranosaurios: Nueve, trece bytes cada una
;   0x3007..0x307c  (117 bytes)
DATA_tiranosaurios:
	defb 040h,01eh,080h,020h,000h,000h,02ah,000h,000h,000h,000h,000h,01eh,000h,038h,000h	; 3007  @.. ..*.......8.
	defb 03ch,000h,039h,02ah,000h,000h,000h,000h,000h,00fh,000h,03fh,080h,041h,000h,000h	; 3017  <.9*.......?.A..
	defb 02ah,000h,000h,000h,000h,000h,01eh,000h,045h,000h,048h,000h,046h,02ah,000h,000h	; 3027  *.......E.H.F*..
	defb 000h,000h,000h,00ah,000h,051h,000h,055h,000h,052h,02ah,000h,000h,000h,000h,000h	; 3037  .....Q.U.R*.....
	defb 00fh,000h,060h,080h,062h,000h,061h,02ah,000h,000h,000h,000h,000h,01eh,000h,047h	; 3047  ..`.b.a*.......G
	defb 080h,048h,000h,048h,02ah,000h,000h,000h,000h,000h,00ah,080h,00ch,000h,00eh,000h	; 3057  .H.H*...........
	defb 00dh,02ah,000h,000h,000h,000h,000h,006h,020h,012h,000h,014h,000h,013h,02ah,000h	; 3067  .*...... .....*.
	defb 000h,000h,000h,000h,008h	; 3077

; ======================================================================
; CODIGO 0x307c..0x30c7  (75 bytes)
; ======================================================================


cura_grauben:		; Con la N: sube la energia de los que esten con ella
	ld a,(02354h)		;307c   ; el que mandas
	cp 002h		;307f   ; el que mandas: 2?
	ret nz			;3081   ; sale de cura_grauben si no es igual (el que mandas)
	call lee_la_n		;3082   ; -
	bit 0,e		;3085   ; bit 0 de E?
	ret z			;3087   ; sale de cura_grauben si es cero: -
	ld ix,02359h		;3088   ; los tres exploradores
	call cura_a_uno		;308c   ; hasta 32
	ld ix,02361h		;308f   ; la ficha de Lidenbrock
	call cura_a_uno		;3093   ; hasta 32
	ld ix,02369h		;3096   ; la ficha de Grauben
	call cura_a_uno		;309a   ; hasta 32
	jp pinta_las_energias		;309d   ; -
cura_a_uno:		; Hasta 32
	ld a,(0236ah)		;30a0   ; la pantalla de Grauben
	cp (ix+001h)		;30a3   ; la pantalla en que esta
	jr nz,cura_a_uno_1		;30a6   ; no: adelante, a 0x30C6: los tres exploradores
	ld a,(02369h)		;30a8   ; la ficha de Grauben
	and 0f0h		;30ab   ; la ficha de Grauben: solo los bits de 0xF0
	ld d,a			;30ad   ; la ficha de Grauben, a D
	ld a,(ix+000h)		;30ae   ; su sitio en el camino
	and 0f0h		;30b1   ; su sitio en el camino: solo los bits de 0xF0
	cp d			;30b3   ; su sitio en el camino, contra la ficha de Grauben
	jr nz,cura_a_uno_1		;30b4   ; no: adelante, a 0x30C6: los tres exploradores
	ld a,(ix+005h)		;30b6   ; su estado
	and a			;30b9   ; es cero? (su estado)
	jr nz,cura_a_uno_1		;30ba   ; no: adelante, a 0x30C6: los tres exploradores
	ld a,(ix+006h)		;30bc   ; su energia
	cp 020h		;30bf   ; su energia: 0x20?
	jr nc,cura_a_uno_1		;30c1   ; no: adelante, a 0x30C6: los tres exploradores
	inc (ix+006h)		;30c3   ; su energia, uno mas
cura_a_uno_1:
	ret			;30c6   ; fin de cura_a_uno

; ----------------------------------------------------------------------
; DATOS relleno_30C7: Relleno entre rutinas
;   0x30c7..0x30c8  (1 bytes)
DATA_relleno_30C7:
	defb 000h	; 30c7

; ======================================================================
; CODIGO 0x30c8..0x3123  (91 bytes)
; ======================================================================


mira_si_han_llegado:		; Y si no queda nadie por llegar, el final
	ld d,000h		;30c8
	ld e,000h		;30ca
	ld ix,02359h		;30cc   ; los tres exploradores
	call mira_si_llega_uno		;30d0   ; A cualquiera de las tres playas
	ld ix,02361h		;30d3   ; la ficha de Lidenbrock
	call mira_si_llega_uno		;30d7   ; A cualquiera de las tres playas
	ld ix,02369h		;30da   ; la ficha de Grauben
	call mira_si_llega_uno		;30de   ; A cualquiera de las tres playas
	ld a,e			;30e1
	cp 003h		;30e2   ; 3?
	ret z			;30e4   ; sale de mira_si_han_llegado si es igual
	ld a,d			;30e5
	cp 003h		;30e6   ; 3?
	ret nz			;30e8   ; sale de mira_si_han_llegado si no es igual
	ld a,001h		;30e9   ; 1, para si se ha acabado
	ld (03196h),a		;30eb   ; guarda si se ha acabado
enhorabuena:		; Y los nombres de los que lo han conseguido
	call cierra_la_ventana		;30ee   ; dos rayas que se juntan
	ld ix,031b9h		;30f1
	call escribe_los_textos		;30f5   ; columna, linea y texto, hasta un 0xFF
	ld a,(0319ah)		;30f8   ; quien ha llegado
	bit 7,a		;30fb   ; bit 7 de quien ha llegado?
	ld ix,031deh		;30fd
	call z,escribe_los_textos		;3101   ; columna, linea y texto, hasta un 0xFF
	ld a,(0319bh)		;3104   ; quien ha llegado, el segundo
	bit 7,a		;3107   ; bit 7 de quien ha llegado, el segundo?
	ld ix,031eeh		;3109
	call z,escribe_los_textos		;310d   ; columna, linea y texto, hasta un 0xFF
	ld a,(0319ch)		;3110   ; quien ha llegado, el tercero
	bit 7,a		;3113   ; bit 7 de quien ha llegado, el tercero?
	ld ix,03200h		;3115
	call z,escribe_los_textos		;3119   ; columna, linea y texto, hasta un 0xFF
	call espera_otra_tecla		;311c   ; -
	pop hl			;311f   ; saca HL, que se guardo antes de llegar aqui
	jp pide_que_dispares		;3120   ; -

; ----------------------------------------------------------------------
; DATOS suelto_3123: Un byte que nadie usa
;   0x3123..0x3124  (1 bytes)
DATA_suelto_3123:
	defb 0c9h	; 3123

; ======================================================================
; CODIGO 0x3124..0x3196  (114 bytes)
; ======================================================================


mira_si_llega_uno:		; A cualquiera de las tres playas
	bit 7,(ix+005h)		;3124   ; mira el bit 7: su estado
	jr z,mira_si_llega_uno_1		;3128   ; si: adelante, a 0x312C: su sitio en el camino
	inc e			;312a
	inc d			;312b
mira_si_llega_uno_1:
	ld l,(ix+000h)		;312c   ; su sitio en el camino
	ld a,l			;312f   ; su sitio en el camino, a A
	and 0f0h		;3130   ; su sitio en el camino: solo los bits de 0xF0
	ld l,a			;3132   ; su sitio en el camino, a L
	ld h,(ix+001h)		;3133   ; la pantalla en que esta
	push hl			;3136   ; guarda HL: hace falta para otra cosa
	ld bc,02120h		;3137   ; 8480: para restarlo
	and a			;313a   ; quita el acarreo antes de restar
	sbc hl,bc		;313b   ; HL - 8480: para restarlo
	pop hl			;313d   ; HL otra vez: las teclas que le valen, a cero
	jr nz,mira_si_llega_uno_2		;313e   ; no: adelante, a 0x314B
	inc d			;3140
	ld (ix+007h),000h		;3141   ; las teclas que le valen, a cero
	bit 7,(ix+004h)		;3145   ; mira el bit 7: quien es
	jr z,mira_si_llega_uno_5		;3149   ; si: adelante, a 0x3176: pone el bit 7: quien es
mira_si_llega_uno_2:
	push hl			;314b   ; guarda HL: hace falta para otra cosa
	ld bc,042a0h		;314c   ; 17056: para restarlo
	and a			;314f   ; quita el acarreo antes de restar
	sbc hl,bc		;3150   ; HL - 17056: para restarlo
	pop hl			;3152   ; HL otra vez: las teclas que le valen, a cero
	jr nz,mira_si_llega_uno_3		;3153   ; no: adelante, a 0x3160
	inc d			;3155
	ld (ix+007h),000h		;3156   ; las teclas que le valen, a cero
	bit 7,(ix+004h)		;315a   ; mira el bit 7: quien es
	jr z,mira_si_llega_uno_5		;315e   ; si: adelante, a 0x3176: pone el bit 7: quien es
mira_si_llega_uno_3:
	push hl			;3160   ; guarda HL: hace falta para otra cosa
	ld bc,06360h		;3161   ; 25440: para restarlo
	and a			;3164   ; quita el acarreo antes de restar
	sbc hl,bc		;3165   ; HL - 25440: para restarlo
	pop hl			;3167   ; HL otra vez: las teclas que le valen, a cero
	jr nz,mira_si_llega_uno_4		;3168   ; no: adelante, a 0x3175: pone el bit 7: quien es
	inc d			;316a
	ld (ix+007h),000h		;316b   ; las teclas que le valen, a cero
	bit 7,(ix+004h)		;316f   ; mira el bit 7: quien es
	jr z,mira_si_llega_uno_5		;3173   ; si: adelante, a 0x3176: pone el bit 7: quien es
mira_si_llega_uno_4:
	ret			;3175   ; fin de mira_si_llega_uno
mira_si_llega_uno_5:
	set 7,(ix+004h)		;3176   ; pone el bit 7: quien es
	ld ix,0319dh		;317a   ; HAS LLEGADO A LA PLAYA, ENHORABUENA y GAME OVER
	call cierra_la_ventana		;317e   ; dos rayas que se juntan
	call escribe_los_textos		;3181   ; columna, linea y texto, hasta un 0xFF
	call espera_otra_tecla		;3184   ; -
	ld hl,0319ah		;3187   ; quien ha llegado
	ld a,(02354h)		;318a   ; el que mandas
	push af			;318d   ; guarda A y banderas: hace falta para otra cosa
	add a,l			;318e   ; HL + A, sin tocar otros registros: quien ha llegado
	ld l,a			;318f   ; L, ya sumado
	adc a,h			;3190   ; el acarreo pasa a H
	sub l			;3191   ; sin contar L dos veces
	ld h,a			;3192   ; H, ya sumado: HL listo
	pop af			;3193   ; A y banderas otra vez, como en 0x318D
	ld (hl),a			;3194   ; lo guarda donde apunta HL
	ret			;3195   ; fin de mira_si_llega_uno

; ----------------------------------------------------------------------
; DATOS si_se_ha_acabado: -
;   0x3196..0x3197  (1 bytes)
DATA_si_se_ha_acabado:
	defb 000h	; 3196

; ----------------------------------------------------------------------
; DATOS quien_viene_de_la_fase_2: Con el bit 7, no viene; y quien ha llegado
;   0x3197..0x319d  (6 bytes)
DATA_quien_viene_de_la_fase_2:
	defb 000h,001h,002h,000h,001h,002h	; 3197

; ----------------------------------------------------------------------
; DATOS textos_del_final: HAS LLEGADO A LA PLAYA, ENHORABUENA y GAME OVER
;   0x319d..0x3282  (229 bytes)
DATA_textos_del_final:
	defb 004h,008h,007h,020h,048h,041h,053h,020h,04ch,04ch,045h,047h,041h,044h,04fh,020h	; 319d  ... HAS LLEGADO 
	defb 041h,020h,04ch,041h,020h,050h,04ch,041h,059h,041h,0a0h,0ffh,008h,006h,042h,020h	; 31ad  A LA PLAYA....B 
	defb 020h,020h,045h,04eh,048h,04fh,052h,041h,042h,055h,045h,04eh,0c1h,008h,008h,007h	; 31bd    ENHORABUEN....
	defb 04ch,04fh,020h,048h,041h,020h,043h,04fh,04eh,053h,045h,047h,055h,049h,044h,0cfh	; 31cd  LO HA CONSEGUID.
	defb 0ffh,008h,00ah,047h,020h,020h,020h,020h,020h,020h,041h,058h,045h,04ch,020h,0a0h	; 31dd  ...G      AXEL .
	defb 0ffh,008h,00ch,047h,020h,020h,020h,020h,04ch,049h,044h,045h,04eh,042h,052h,04fh	; 31ed  ...G    LIDENBRO
	defb 043h,0cbh,0ffh,008h,00eh,047h,020h,020h,020h,020h,020h,047h,052h,041h,055h,042h	; 31fd  C....G     GRAUB
	defb 045h,0ceh,0ffh,00eh,009h,042h,047h,041h,04dh,0c5h,00eh,00ah,002h,04fh,056h,045h	; 320d  E....BGAM....OVE
	defb 0d2h,0ffh,008h,006h,042h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 321d  ....B           
	defb 020h,020h,020h,0a0h,008h,008h,045h,020h,020h,044h,049h,053h,050h,041h,052h,041h	; 322d     ...E  DISPARA
	defb 04ah,055h,047h,041h,052h,020h,020h,020h,020h,0a0h,00eh,009h,042h,020h,020h,020h	; 323d  JUGAR    ...B   
	defb 020h,0a0h,00bh,00ah,002h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 324d   ....           
	defb 0a0h,008h,00ch,047h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 325d  ...G            
	defb 020h,020h,020h,0a0h,008h,00eh,047h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 326d     ...G         
	defb 020h,020h,020h,0a0h,0ffh	; 327d

; ----------------------------------------------------------------------
; DATOS piezas_grandes: Sesenta y una: dos por dos piezas
;   0x3282..0x3376  (244 bytes)
DATA_piezas_grandes:
	defb 000h,000h,000h,000h,001h,002h,006h,007h,002h,002h,008h,009h,002h,005h,00ah,00bh	; 3282  ................
	defb 00ch,00dh,016h,016h,00eh,00fh,016h,016h,010h,004h,016h,016h,00ch,00ch,016h,016h	; 3292  ................
	defb 003h,00ch,012h,013h,003h,004h,014h,015h,011h,011h,011h,011h,01dh,019h,023h,01fh	; 32a2  ..............#.
	defb 01ah,004h,020h,016h,018h,019h,01eh,01fh,018h,01bh,01eh,021h,01ch,004h,022h,016h	; 32b2  .. ........!..".
	defb 018h,025h,024h,026h,00ch,004h,027h,016h,036h,037h,039h,03ah,038h,02dh,03bh,027h	; 32c2  .%$&..'.679:8-;'
	defb 029h,02ah,027h,016h,02ch,02ch,016h,027h,028h,029h,027h,016h,02ah,02bh,016h,016h	; 32d2  )*'.,,.'()'.*+..
	defb 00ch,004h,02eh,02fh,00ch,00ch,02fh,030h,031h,033h,032h,000h,027h,034h,000h,035h	; 32e2  .../../0132.'4.5
	defb 00ch,011h,016h,017h,00ch,011h,016h,041h,011h,011h,042h,043h,000h,040h,03ch,03dh	; 32f2  .......A..BC.@<=
	defb 000h,040h,03eh,03dh,000h,000h,03fh,000h,003h,004h,016h,016h,001h,002h,006h,009h	; 3302  .@>=..?.........
	defb 00ch,00fh,016h,027h,00eh,003h,016h,016h,002h,005h,008h,00bh,002h,002h,00ah,009h	; 3312  ...'............
	defb 010h,00fh,027h,027h,038h,003h,03bh,027h,00ch,00ch,013h,013h,02dh,02ah,016h,027h	; 3322  ..''8.;'....-*.'
	defb 028h,02ah,016h,016h,010h,00dh,027h,027h,002h,002h,00ah,007h,016h,016h,0ffh,0ffh	; 3332  (*....''........
	defb 02ch,02bh,012h,013h,029h,02ah,016h,016h,005h,011h,00bh,011h,00dh,00eh,02eh,02fh	; 3342  ,+..)*........./
	defb 002h,002h,007h,008h,011h,001h,011h,006h,002h,002h,009h,00ah,00fh,010h,016h,016h	; 3352  ................
	defb 00dh,00eh,016h,016h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3362  ................
	defb 000h,000h,000h,000h	; 3372

; ----------------------------------------------------------------------
; DATOS plano: Cien pantallas de cuatro por dos piezas grandes
;   0x3376..0x3696  (800 bytes)
DATA_plano:
	defb 000h,000h,000h,000h,01fh,020h,020h,021h,001h,002h,003h,00ah,004h,005h,006h,007h	; 3376  .....  !........
	defb 00ah,00ah,00ah,00ah,018h,018h,019h,007h,00ah,00ah,00ah,00ah,022h,018h,019h,022h	; 3386  ............".."
	defb 00ah,023h,027h,003h,011h,024h,028h,006h,00ah,00ah,00ah,00ah,008h,009h,00bh,00ch	; 3396  .#'..$(.........
	defb 00ah,00ah,00ah,001h,011h,01ch,007h,004h,026h,001h,002h,027h,025h,004h,005h,028h	; 33a6  ........&..'%..(
	defb 027h,003h,00ah,00ah,028h,006h,012h,029h,00ah,001h,026h,00ah,011h,004h,025h,007h	; 33b6  '...(..)..&...%.
	defb 00ah,00ah,00ah,00ah,011h,012h,013h,014h,00ah,00ah,00ah,00ah,016h,017h,018h,019h	; 33c6  ................
	defb 001h,026h,00ah,00ah,004h,025h,008h,02ah,00ah,00ah,00ah,00ah,009h,00bh,00ch,02bh	; 33d6  .&...%.*.......+
	defb 00ah,00ah,00ah,00ah,015h,016h,014h,016h,00ah,00ah,00ah,00ah,014h,015h,016h,014h	; 33e6  ................
	defb 00ah,00ah,00ah,00ah,015h,016h,017h,018h,00ah,00ah,00ah,00ah,019h,02bh,02ch,02ch	; 33f6  .............+,,
	defb 00ah,00ah,00ah,00ah,02ch,02ch,016h,014h,00ah,00ah,00ah,00ah,016h,017h,018h,019h	; 3406  ....,,..........
	defb 00ah,00ah,00ah,023h,012h,029h,022h,024h,002h,02eh,002h,003h,005h,02dh,005h,006h	; 3416  ...#.)"$.....-..
	defb 00ah,00ah,00ah,00ah,012h,029h,01ch,011h,00ah,00ah,00ah,00ah,008h,009h,00bh,00ch	; 3426  .....)..........
	defb 00ah,00ah,00ah,00ah,008h,02ah,009h,02bh,00ah,00ah,00ah,00ah,02ch,02ch,015h,016h	; 3436  .....*.+....,,..
	defb 00ah,00ah,00ah,00ah,014h,016h,017h,011h,00ah,00ah,00ah,00ah,012h,029h,00bh,00ch	; 3446  .............)..
	defb 00ah,00ah,00ah,00ah,018h,018h,019h,019h,00ah,00ah,00ah,00ah,018h,019h,012h,029h	; 3456  ...............)
	defb 00ah,001h,003h,023h,022h,004h,006h,024h,003h,00ah,00ah,00ah,006h,012h,013h,014h	; 3466  ...#"..$........
	defb 00ah,00ah,00ah,00ah,015h,016h,017h,007h,00ah,00ah,00ah,00ah,01dh,01eh,01eh,01eh	; 3476  ................
	defb 00ah,00ah,00ah,00ah,012h,013h,014h,015h,00ah,00ah,00ah,00ah,015h,016h,031h,030h	; 3486  ..............10
	defb 00ah,00ah,00ah,00ah,009h,00bh,00ch,02bh,00ah,00ah,00ah,00ah,016h,031h,02ch,015h	; 3496  .......+.....1,.
	defb 00ah,00ah,00ah,00ah,02ch,030h,02ah,009h,00ah,00ah,00ah,023h,018h,018h,019h,024h	; 34a6  ....,0*....#...$
	defb 027h,02eh,002h,02eh,028h,02dh,005h,02dh,002h,027h,02eh,026h,005h,028h,02dh,025h	; 34b6  '...(-.-.'.&.(-%
	defb 00ah,00ah,00ah,00ah,008h,009h,00bh,00ch,00ah,00ah,00ah,00ah,012h,029h,01ch,022h	; 34c6  .............)."
	defb 00ah,00ah,00ah,001h,022h,018h,019h,004h,026h,00ah,00ah,001h,025h,012h,029h,004h	; 34d6  ...."...&...%.).
	defb 002h,003h,001h,002h,005h,006h,004h,005h,027h,027h,003h,00ah,028h,028h,006h,012h	; 34e6  ........''..((..
	defb 00ah,00ah,00ah,00ah,013h,014h,015h,016h,00ah,00ah,00ah,00ah,031h,030h,009h,007h	; 34f6  ............10..
	defb 00ah,00ah,00ah,00ah,008h,009h,00bh,00ch,00ah,00ah,00ah,001h,007h,00bh,00ch,004h	; 3506  ................
	defb 002h,003h,023h,003h,005h,006h,024h,006h,00ah,00ah,00ah,00ah,01ch,022h,01ch,022h	; 3516  ..#...$......"."
	defb 00ah,00ah,00ah,00ah,018h,019h,008h,02ah,00ah,00ah,00ah,00ah,009h,00bh,00ch,011h	; 3526  .......*........
	defb 00ah,00ah,00ah,023h,011h,012h,029h,024h,027h,027h,003h,00ah,028h,028h,006h,007h	; 3536  ...#..)$''..((..
	defb 00ah,00ah,001h,002h,007h,01ch,004h,005h,003h,001h,026h,001h,006h,004h,025h,004h	; 3546  ..........&...%.
	defb 026h,001h,026h,00ah,025h,004h,025h,018h,00ah,00ah,00ah,00ah,018h,019h,018h,012h	; 3556  &.&.%.%.........
	defb 00ah,00ah,00ah,00ah,013h,014h,015h,016h,00ah,00ah,00ah,00ah,014h,016h,017h,007h	; 3566  ................
	defb 00ah,00ah,00ah,00ah,02bh,02ch,030h,02ah,00ah,00ah,00ah,00ah,009h,00bh,00ch,011h	; 3576  ....+,0*........
	defb 023h,003h,00ah,00ah,024h,006h,01dh,01eh,001h,002h,027h,003h,004h,005h,028h,006h	; 3586  #...$.....'...(.
	defb 001h,003h,035h,034h,004h,006h,007h,033h,032h,00ah,00ah,00ah,019h,018h,019h,007h	; 3596  ..54...32.......
	defb 035h,036h,032h,00ah,022h,037h,012h,029h,035h,036h,036h,034h,022h,037h,037h,033h	; 35a6  562."7.)5664"773
	defb 034h,032h,00ah,00ah,033h,019h,008h,02ah,00ah,00ah,00ah,00ah,02ah,009h,00bh,00ch	; 35b6  42..3..*....*...
	defb 00ah,00ah,00ah,035h,007h,022h,01ch,01ch,034h,034h,032h,023h,033h,033h,022h,024h	; 35c6  ...5."..442#33"$
	defb 003h,00ah,00ah,00ah,006h,008h,02ah,02ah,00ah,00ah,00ah,035h,009h,00bh,00ch,011h	; 35d6  ......**...5....
	defb 036h,036h,032h,035h,037h,037h,018h,019h,036h,036h,032h,00ah,037h,037h,02bh,02ch	; 35e6  662577..662.77+,
	defb 00ah,00ah,00ah,00ah,02ch,015h,016h,017h,00ah,00ah,00ah,035h,012h,029h,018h,019h	; 35f6  ....,......5.)..
	defb 036h,034h,036h,034h,037h,038h,037h,038h,034h,036h,034h,034h,038h,037h,038h,038h	; 3606  6464787846448788
	defb 032h,001h,027h,003h,022h,004h,028h,006h,00ah,00ah,00ah,00ah,008h,009h,007h,008h	; 3616  2.'.".(.........
	defb 00ah,00ah,00ah,00ah,02ah,009h,00bh,00ch,00ah,00ah,00ah,00ah,011h,01ch,012h,029h	; 3626  ....*..........)
	defb 001h,02eh,002h,027h,004h,02dh,005h,028h,02eh,02eh,026h,00ah,02dh,02dh,025h,022h	; 3636  ...'.-.(..&.--%"
	defb 00ah,00ah,035h,034h,022h,01ch,011h,033h,032h,00ah,00ah,00ah,019h,018h,019h,02bh	; 3646  ..54"..32......+
	defb 00ah,00ah,00ah,00ah,02ch,016h,014h,015h,00ah,00ah,00ah,00ah,016h,031h,030h,02ah	; 3656  ....,........10*
	defb 00ah,00ah,00ah,00ah,009h,00bh,00ch,007h,00ah,00ah,00ah,00ah,008h,009h,012h,029h	; 3666  ...............)
	defb 00ah,00ah,023h,027h,018h,019h,024h,028h,027h,02eh,026h,00ah,028h,02dh,025h,012h	; 3676  ..#'..$('.&.(-%.
	defb 00ah,00ah,00ah,00ah,013h,014h,02ch,016h,00ah,00ah,00ah,00ah,017h,01dh,01eh,01eh	; 3686  ......,.........

; ----------------------------------------------------------------------
; DATOS piezas: Sesenta y ocho, de 32 por 32 puntos
;   0x3696..0x5896  (8704 bytes)
DATA_piezas:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3696  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 36a6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 36b6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 36c6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 36d6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 36e6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 36f6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3706  ................
	defb 0ffh,0ffh,0fbh,0ffh,0ffh,0ffh,0f7h,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0dfh,0ffh	; 3716  ................
	defb 0ffh,0ffh,0dfh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0feh,00fh,0ffh,0ffh,0fdh,0bfh,0ffh	; 3726  ................
	defb 0ffh,0fbh,0ffh,0ffh,0ffh,0f7h,0ffh,0ffh,0ffh,0eeh,0feh,0ffh,0ffh,0edh,0ffh,0ffh	; 3736  ................
	defb 0ffh,0eeh,0ffh,0ffh,0ffh,0f3h,0ffh,0ffh,0ffh,0fdh,0dfh,0ffh,0ffh,0feh,0adh,0ffh	; 3746  ................
	defb 0ffh,0ffh,05eh,05fh,0ffh,0ffh,0bfh,0bfh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,07ch,0ffh	; 3756  ..^_..........|.
	defb 0ffh,0ffh,079h,0efh,0ffh,0fch,023h,0f7h,0ffh,0fbh,01fh,0efh,0ffh,0f7h,0bfh,0ffh	; 3766  ..y...#.........
	defb 0ffh,0f7h,0fbh,0ffh,0ffh,0f9h,07fh,0fbh,0ffh,0fah,0ffh,0ffh,0ffh,0fbh,0ffh,0bfh	; 3776  ................
	defb 0ffh,0fdh,0ffh,0dfh,0ffh,0fdh,0bbh,0ffh,0ffh,0fdh,05fh,0ffh,0ffh,0feh,0efh,0efh	; 3786  .........._.....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3796  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 37a6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 37b6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 37c6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 37d6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0fbh,07fh,0ffh	; 37e6  ................
	defb 0ffh,0fch,0ffh,07fh,0f7h,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 37f6  ................
	defb 0ffh,0ffh,0ffh,0f7h,0ffh,0ffh,0ffh,0efh,0ffh,0fbh,0bfh,0ffh,0ffh,0f7h,0ffh,0ffh	; 3806  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f1h,0e1h,0ffh,0ffh	; 3816  ................
	defb 0e4h,080h,07fh,0ffh,0feh,00eh,03fh,0ffh,0f8h,03fh,09fh,0ffh,0e0h,003h,0dfh,0ffh	; 3826  ......?..?......
	defb 0c0h,001h,0ffh,0ffh,09eh,008h,07fh,0ffh,0b8h,03ch,07fh,0ffh,0f0h,00fh,03fh,0ffh	; 3836  .........<....?.
	defb 0e3h,023h,03fh,0ffh,0c7h,011h,0bfh,0ffh,08fh,01dh,0ffh,0fch,09fh,08fh,0ffh,0fdh	; 3846  .#?.............
	defb 0dbh,0c7h,0f3h,0f9h,0fdh,0e7h,0f8h,0f9h,0fdh,0e7h,0fch,079h,0feh,0e3h,07eh,073h	; 3856  ...........y..~s
	defb 0feh,0f3h,0beh,073h,0feh,0e1h,04eh,063h,0fdh,0a1h,067h,026h,0f7h,0d9h,031h,02dh	; 3866  ...s..Nc..g&..1-
	defb 0fbh,0e8h,018h,089h,0fbh,068h,09ch,042h,0f2h,070h,090h,086h,0f0h,0f0h,0b8h,01ch	; 3876  .....h.B.p......
	defb 0b5h,0f9h,035h,009h,09ah,0eah,030h,041h,0c4h,055h,042h,028h,072h,022h,0a4h,054h	; 3886  ..5...0A.UB(r".T
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,087h,08fh	; 3896  ................
	defb 0ffh,0feh,001h,027h,0ffh,0fch,070h,07fh,0ffh,0f9h,0fch,01fh,0ffh,0fbh,0c0h,007h	; 38a6  ...'..p.........
	defb 0ffh,0ffh,080h,003h,0ffh,0feh,010h,079h,0ffh,0feh,03ch,01dh,0ffh,0fch,0f0h,00fh	; 38b6  .......y..<.....
	defb 0ffh,0fch,0c4h,0c7h,0ffh,0fdh,088h,0e3h,03fh,0ffh,0b8h,0f1h,0bfh,0ffh,0f1h,0f9h	; 38c6  ........?.......
	defb 09fh,0cfh,0e3h,0dbh,09fh,01fh,0e7h,0bfh,09eh,03fh,0e7h,0bfh,0ceh,07eh,0c7h,07fh	; 38d6  .........?...~..
	defb 0ceh,07dh,0cfh,07fh,0c6h,072h,087h,07fh,064h,0e6h,085h,0bfh,0b4h,08ch,09bh,0efh	; 38e6  .}...r..d.......
	defb 091h,018h,017h,0dfh,042h,039h,016h,0dfh,061h,009h,00eh,04fh,038h,01dh,00fh,00fh	; 38f6  ....B9..a..O8...
	defb 090h,0ach,09fh,0adh,082h,00ch,057h,059h,014h,042h,0aah,023h,02ah,025h,044h,04eh	; 3906  ......WY.B.#*%DN
	defb 0ffh,0dfh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0f7h,0ffh,0ffh,0ffh,0fbh,0ffh,0ffh	; 3916  ................
	defb 0ffh,0fbh,0ffh,0ffh,0ffh,0f7h,0ffh,0ffh,0ffh,0f2h,07fh,0ffh,0ffh,0fdh,0bfh,0ffh	; 3926  ................
	defb 0ffh,0ffh,0dfh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,07fh,077h,0ffh,0ffh,0ffh,0b7h,0ffh	; 3936  ..........w.....
	defb 0ffh,0ffh,077h,0ffh,0ffh,0ffh,0cfh,0ffh,0ffh,0fbh,0bfh,0ffh,0ffh,0b5h,07fh,0ffh	; 3946  ..w.............
	defb 0fah,07ah,0ffh,0ffh,0fdh,0fdh,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,03eh,0ffh,0ffh	; 3956  .z...........>..
	defb 0f7h,09eh,0ffh,0ffh,0efh,0c4h,03fh,0ffh,0f7h,0f8h,0dfh,0ffh,0ffh,0fdh,0efh,0ffh	; 3966  ......?.........
	defb 0ffh,0dfh,0efh,0ffh,0dfh,0feh,09fh,0ffh,0ffh,0ffh,05fh,0ffh,0fdh,0ffh,0dfh,0ffh	; 3976  .........._.....
	defb 0fbh,0ffh,0bfh,0ffh,0ffh,0ddh,0bfh,0ffh,0ffh,0fah,0bfh,0ffh,0f7h,0f7h,07fh,0ffh	; 3986  ................
	defb 0ffh,0ffh,07fh,07fh,0ffh,0ffh,09ah,0ffh,0ffh,0ffh,0ddh,07fh,0ffh,0ffh,0eeh,0ffh	; 3996  ................
	defb 0ffh,0ffh,0e9h,0feh,0ffh,0ffh,0ebh,0fbh,0ffh,0ffh,0f5h,05ah,0ffh,0ffh,0f5h,0bfh	; 39a6  ...........Z....
	defb 0ffh,0ffh,0fah,0a7h,0ffh,0ffh,0fah,09bh,0ffh,0ffh,0fah,0a2h,0ffh,0ffh,0fdh,055h	; 39b6  ...............U
	defb 0ffh,0ffh,0fdh,056h,0ffh,0ffh,0fdh,057h,0ffh,0ffh,0fdh,02fh,0ffh,0ffh,0feh,0afh	; 39c6  ...V...W.../....
	defb 0ffh,0ffh,0ffh,06fh,0ffh,0ffh,0ffh,05fh,0ffh,0ffh,0ffh,06fh,0ffh,0ffh,0ffh,0afh	; 39d6  ...o..._...o....
	defb 0ffh,0ffh,0ffh,0afh,0ffh,0ffh,0ffh,0b7h,0ffh,0ffh,0ffh,057h,0ffh,0ffh,0ffh,057h	; 39e6  ...........W...W
	defb 0ffh,0ffh,0ffh,0abh,0ffh,0ffh,0ffh,0a4h,0ffh,0ffh,0ffh,05bh,0ffh,0ffh,0ffh,0ach	; 39f6  ...........[....
	defb 0ffh,0ffh,0ffh,05fh,0ffh,0ffh,0ffh,0afh,0ffh,0ffh,0ffh,0afh,0ffh,0ffh,0ffh,0dfh	; 3a06  ..._............
	defb 0ffh,07bh,0ffh,0ffh,0eeh,0ffh,0fdh,0ffh,0d7h,0ffh,05fh,0fdh,0ffh,0eeh,0bfh,09fh	; 3a16  .{........_.....
	defb 07eh,0deh,037h,04fh,03dh,03bh,06bh,097h,0deh,0bbh,0c6h,0abh,0bfh,0e9h,0cdh,067h	; 3a26  ~.7O=;k........g
	defb 0ffh,05dh,0d9h,037h,0edh,0aah,0fah,0deh,0e7h,0f2h,0f2h,0eeh,07fh,0f4h,07ah,0ddh	; 3a36  .].7..........z.
	defb 09dh,0cah,0beh,0bdh,06ah,0cch,0dfh,03ah,0dbh,046h,0efh,0f6h,0ddh,069h,067h,0ebh	; 3a46  ....j..:.F...ig.
	defb 0adh,079h,0f3h,0eah,0a6h,0b6h,0e3h,0f2h,0a6h,0b7h,071h,0f5h,057h,077h,074h,0f5h	; 3a56  .y........q.Wwt.
	defb 0abh,06eh,0f4h,0fah,0d3h,0deh,0eah,0fdh,0d5h,0eeh,0fbh,07dh,0aeh,0edh,0f7h,07eh	; 3a66  .n.........}...~
	defb 0a9h,075h,0cfh,07fh,0a6h,0bbh,0dfh,07fh,079h,0bbh,0beh,0ffh,0c7h,0bbh,0beh,0ffh	; 3a76  .u......y.......
	defb 02fh,0dfh,0beh,0ffh,0afh,0efh,0bdh,0ffh,0d7h,0efh,07bh,0ffh,0d7h,0deh,0f7h,0ffh	; 3a86  /.........{.....
	defb 0feh,0ffh,0dfh,0ffh,0ffh,0ffh,03fh,0ffh,0ffh,0ffh,0fdh,0bfh,0efh,0efh,0efh,0f7h	; 3a96  ......?.........
	defb 0bfh,0ffh,0ffh,0ffh,07eh,0fdh,0f7h,076h,0fch,0ffh,0bdh,07bh,0fdh,0cfh,05fh,0bfh	; 3aa6  ....~..v...{.._.
	defb 06dh,0a7h,079h,0f7h,0efh,033h,0cch,0d3h,0c6h,0d7h,025h,074h,06eh,0dch,0a6h,0efh	; 3ab6  m.y..3....%tn...
	defb 067h,05ch,0ebh,0dfh,0b7h,06eh,057h,0bfh,0bfh,06eh,06eh,0bfh,09eh,0ddh,07ch,0bfh	; 3ac6  g\...nW..nn...|.
	defb 0ceh,0bah,079h,05fh,05eh,0b9h,0f5h,05fh,03eh,073h,0cdh,05fh,01dh,07fh,03dh,05fh	; 3ad6  ..y_^.._>s._..=_
	defb 0bch,0ffh,07ah,0bfh,07ch,0fch,0bah,0bfh,03fh,0f5h,0b5h,05fh,03fh,0e4h,0dah,05fh	; 3ae6  ..z.|...?.._?.._
	defb 03fh,0cah,057h,05fh,0ffh,089h,0b4h,0efh,0ffh,0d6h,0b5h,067h,0ffh,06ah,0abh,058h	; 3af6  ?.W_.......g.j.X
	defb 0feh,011h,057h,047h,0fch,0aeh,02eh,0b8h,0fdh,0d1h,0deh,0bfh,0fbh,0d5h,03eh,0bfh	; 3b06  ..WG..........>.
	defb 0ffh,0fbh,0ffh,07fh,0ffh,0fch,0ffh,0ffh,0fdh,0bfh,0ffh,0ffh,0efh,0f7h,0f7h,0f7h	; 3b16  ................
	defb 0ffh,0ffh,0ffh,0fdh,06eh,0efh,0bfh,07eh,0deh,0bdh,0ffh,03fh,0fdh,0fah,0f3h,0bfh	; 3b26  ....n..~...?....
	defb 0efh,09eh,0e5h,0b6h,0cbh,033h,0cch,0f7h,02eh,0a4h,0ebh,063h,0f7h,065h,03bh,076h	; 3b36  .....3.....c.e;v
	defb 0fbh,0d7h,03ah,0e6h,0fdh,0eah,076h,0edh,0fdh,076h,076h,0fdh,0fdh,03eh,0bbh,079h	; 3b46  ..:...v..vv..>.y
	defb 0fah,09eh,05dh,073h,0fah,0afh,09dh,07ah,0fah,0b3h,0ceh,07ch,0fah,0bch,0feh,0b8h	; 3b56  ..]s...z...|....
	defb 0fdh,05eh,0ffh,03dh,0fdh,05dh,03fh,03eh,0fah,0adh,0afh,0fch,0fah,05bh,027h,0fch	; 3b66  .^.=.]?>.....['.
	defb 0fah,0eah,053h,0fch,0f7h,02dh,091h,0ffh,0e6h,0adh,06bh,0ffh,01ah,0d5h,056h,0ffh	; 3b76  ..S..-....k...V.
	defb 0e2h,0eah,088h,07fh,01dh,074h,075h,03fh,0fdh,07bh,08bh,0bfh,0fdh,07ch,0abh,0dfh	; 3b86  .....tu?.{...|..
	defb 0ffh,0ffh,0deh,0ffh,0ffh,0bfh,0ffh,077h,0bfh,0fah,0ffh,0ebh,0f9h,0fdh,077h,0ffh	; 3b96  .......w......w.
	defb 0f2h,0ech,07bh,07eh,0e9h,0d6h,0dch,0bch,0d5h,063h,0ddh,07bh,0e6h,0b3h,097h,0fdh	; 3ba6  ..{~.....c.{....
	defb 0ech,09bh,0bah,0ffh,07bh,05fh,055h,0b7h,077h,04fh,04fh,0e7h,0bbh,05eh,02fh,0feh	; 3bb6  ....{_U.wOO..^/.
	defb 0bdh,07dh,053h,0b9h,05ch,0fbh,033h,056h,06fh,0f7h,062h,0dbh,0d7h,0e6h,096h,0bbh	; 3bc6  .}S.\.3Vo.b.....
	defb 057h,0cfh,09eh,0b5h,04fh,0c7h,06dh,065h,0afh,08eh,0edh,065h,0afh,02eh,0eeh,0eah	; 3bd6  W...O.me...e....
	defb 05fh,02fh,076h,0d5h,0bfh,057h,07bh,0cbh,0beh,0dfh,077h,0abh,07eh,0efh,0b7h,075h	; 3be6  _/v..W{...w.~..u
	defb 0feh,0f3h,0aeh,095h,0feh,0fbh,0ddh,065h,0ffh,07dh,0ddh,09eh,0ffh,07dh,0ddh,0e3h	; 3bf6  .......e.}...}..
	defb 0ffh,07dh,0fbh,0f4h,0ffh,0bdh,0f7h,0f5h,0ffh,0deh,0f7h,0ebh,0ffh,0efh,07bh,0ebh	; 3c06  .}............{.
	defb 0feh,0feh,0ffh,0ffh,0ffh,059h,0ffh,0ffh,0feh,0bbh,0ffh,0ffh,0ffh,077h,0ffh,0ffh	; 3c16  .....Y.......w..
	defb 07fh,097h,0ffh,0ffh,0dfh,0d7h,0ffh,0ffh,05ah,02fh,0ffh,0ffh,0fdh,0afh,0ffh,0ffh	; 3c26  ........Z/......
	defb 0e5h,05fh,0ffh,0ffh,0dbh,05fh,0ffh,0ffh,045h,05fh,0ffh,0ffh,0aah,0bfh,0ffh,0ffh	; 3c36  ._..._..E_......
	defb 06ah,0bfh,0ffh,0ffh,0eah,0bfh,0ffh,0ffh,0f4h,0bfh,0ffh,0ffh,0f5h,07fh,0ffh,0ffh	; 3c46  j...............
	defb 0f6h,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0f6h,0ffh,0ffh,0ffh,0f5h,0ffh,0ffh,0ffh	; 3c56  ................
	defb 0f5h,0ffh,0ffh,0ffh,0edh,0ffh,0ffh,0ffh,0eah,0ffh,0ffh,0ffh,0eah,0ffh,0ffh,0ffh	; 3c66  ................
	defb 0d5h,0ffh,0ffh,0ffh,025h,0ffh,0ffh,0ffh,0dah,0ffh,0ffh,0ffh,035h,0ffh,0ffh,0ffh	; 3c76  ....%.......5...
	defb 0fah,0ffh,0ffh,0ffh,0f5h,0ffh,0ffh,0ffh,0f5h,0ffh,0ffh,0ffh,0f5h,0ffh,0ffh,0ffh	; 3c86  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3c96  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3ca6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3cb6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3cc6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0dfh,0ffh,0ffh	; 3cd6  ................
	defb 0fdh,0f7h,0ffh,0ffh,0feh,0b7h,0ffh,0ffh,0feh,097h,0ffh,0ffh,0bch,09bh,0efh,0f5h	; 3ce6  ................
	defb 0d8h,057h,0dfh,0f5h,0b9h,056h,0dfh,070h,0c9h,04eh,04fh,071h,0ddh,00fh,00fh,039h	; 3cf6  .W...V.p.NOq...9
	defb 0ach,09fh,0adh,091h,00ch,057h,059h,082h,042h,0aah,023h,014h,025h,044h,04eh,02ah	; 3d06  .....WY.B.#.%DN*
	defb 0d7h,0deh,0f7h,0ffh,0afh,0deh,0f7h,0ffh,0d7h,0eeh,0f7h,0ffh,0d7h,0efh,06fh,0ffh	; 3d16  ..............o.
	defb 0efh,0f7h,06fh,0ffh,0ffh,0f7h,0afh,0ffh,0ffh,0f7h,0b7h,0ffh,0ffh,0efh,0b7h,0ffh	; 3d26  ..o.............
	defb 0ffh,0efh,0a7h,0ffh,0ffh,0efh,0dfh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0f7h,0ffh,0ffh	; 3d36  ................
	defb 0ffh,0fbh,0ffh,0ffh,0ffh,0fbh,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh	; 3d46  ................
	defb 0ffh,0ffh,03fh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0bfh,0ffh	; 3d56  ..?.............
	defb 0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,07fh,0ffh,0fbh,0ffh,07fh,0ffh,0e7h,0feh,0ffh,0ffh	; 3d66  ................
	defb 04fh,0f9h,0ffh,0ffh,09fh,0f7h,0ffh,0ffh,08ch,06fh,0ffh,0ffh,0a9h,0dfh,0ffh,0ffh	; 3d76  O........o......
	defb 043h,0dfh,0ffh,0ffh,097h,03fh,08fh,0ffh,084h,0ffh,01fh,0dfh,02bh,0feh,07fh,08fh	; 3d86  C....?......+...
	defb 0f7h,0aah,0ffh,05fh,0cfh,0adh,07fh,05fh,0dfh,0adh,07fh,05fh,0bfh,0d2h,0ffh,05fh	; 3d96  ..._..._..._..._
	defb 0bfh,0aah,0feh,0bfh,0bfh,0adh,07eh,0bfh,0bfh,0dah,0bfh,05fh,0dfh,0fbh,07eh,0bfh	; 3da6  ......~...._..~.
	defb 0dfh,0f6h,0ffh,05fh,0dfh,0eah,0ffh,05fh,0dfh,0f5h,0ffh,05fh,0dfh,0ebh,0feh,0bfh	; 3db6  ..._..._..._....
	defb 0bfh,0edh,0feh,0bfh,03fh,0f6h,0ffh,07fh,0bfh,0fbh,07fh,0ffh,0dfh,0fah,0ffh,0ffh	; 3dc6  ....?...........
	defb 0dfh,0f5h,0ffh,0ffh,0dfh,0fah,0ffh,0ffh,0dfh,0fah,0ffh,0ffh,0bfh,0fdh,07bh,07fh	; 3dd6  ..............{.
	defb 0bfh,0feh,0efh,0bfh,0dfh,0ffh,0edh,07fh,0efh,0ffh,0e9h,07fh,0e7h,0f7h,0d9h,03dh	; 3de6  ...............=
	defb 0fbh,0fbh,0eah,01bh,0fbh,0fbh,06ah,09dh,0fbh,0f2h,072h,093h,0fbh,0f0h,0f0h,0bbh	; 3df6  ......j...r.....
	defb 0fdh,0b5h,0f9h,035h,0feh,09ah,0eah,030h,0feh,044h,055h,042h,0ffh,08dh,0e2h,0a4h	; 3e06  ...5...0.DUB....
	defb 0fah,0ffh,055h,0efh,0fah,0feh,0b5h,0f3h,0fah,0feh,0b5h,0fbh,0fah,0ffh,04bh,0fdh	; 3e16  ..U...........K.
	defb 0fdh,07fh,055h,0fdh,0fdh,07eh,0b5h,0fdh,0fah,0fdh,05bh,0fdh,0fdh,07eh,0dfh,0fbh	; 3e26  ..U..~....[..~..
	defb 0fah,0ffh,06fh,0fbh,0fah,0ffh,057h,0fbh,0fah,0ffh,0afh,0fbh,0fdh,07fh,0d7h,0fbh	; 3e36  ..o...W.........
	defb 0fdh,07fh,0b7h,0fdh,0feh,0ffh,06fh,0fch,0ffh,0feh,0dfh,0fdh,0ffh,0ffh,05fh,0fbh	; 3e46  ......o......._.
	defb 0ffh,0ffh,0afh,0fbh,0ffh,0ffh,05fh,0fbh,0ffh,0ffh,05fh,0fbh,0feh,0deh,0bfh,0fdh	; 3e56  ......_..._.....
	defb 0fdh,0f7h,07fh,0fdh,0feh,0b7h,0ffh,0fbh,0feh,097h,0ffh,0f7h,0bch,09bh,0efh,0e7h	; 3e66  ................
	defb 0d8h,057h,0dfh,0dfh,0b9h,056h,0dfh,0dfh,0c9h,04eh,04fh,0dfh,0ddh,00fh,00fh,0dfh	; 3e76  .W...V...NO.....
	defb 0ach,09fh,0adh,0bfh,00ch,057h,059h,07fh,042h,0aah,022h,07fh,025h,047h,0b1h,0ffh	; 3e86  .....WY.B.".%G..
	defb 0ffh,0beh,0fbh,0ebh,0ffh,0deh,0fbh,0f5h,0ffh,0deh,0f7h,0ebh,0ffh,0edh,0f7h,0ebh	; 3e96  ................
	defb 0ffh,0edh,0efh,0f7h,0ffh,0ebh,0efh,0ffh,0ffh,0ebh,0efh,0ffh,0ffh,0f3h,0f7h,0ffh	; 3ea6  ................
	defb 0ffh,0f7h,0f7h,0ffh,0ffh,0ffh,0f7h,0ffh,0ffh,0ffh,0f7h,0ffh,0ffh,0ffh,0efh,0ffh	; 3eb6  ................
	defb 0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0efh,0ffh	; 3ec6  ................
	defb 0ffh,0ffh,0dfh,0ffh,0ffh,0ffh,0dfh,0ffh,0ffh,0ffh,0dfh,0ffh,0ffh,0ffh,0dfh,0ffh	; 3ed6  ................
	defb 0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0efh,0dfh,0ffh,0ffh,0efh,0e7h	; 3ee6  ................
	defb 0ffh,0ffh,0efh,0f2h,0ffh,0ffh,0efh,0f9h,0ffh,0ffh,0eeh,031h,0ffh,0ffh,0efh,095h	; 3ef6  ...........1....
	defb 0ffh,0ffh,0efh,0c2h,0ffh,0ffh,0f4h,0e9h,0ffh,0ffh,0f6h,021h,0ffh,0ffh,0fbh,094h	; 3f06  ...........!....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3f16  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3f26  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3f36  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3f46  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3f56  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3f66  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3f76  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3f86  ................
	defb 0ffh,0ffh,0f3h,0efh,0ffh,0bbh,053h,0d5h,035h,0f1h,0e9h,0ebh,04ah,078h,0c8h,023h	; 3f96  ......S.5...Jx.#
	defb 037h,068h,0c4h,065h,0a6h,0ech,060h,041h,049h,0d4h,020h,040h,0ffh,0abh,081h,080h	; 3fa6  7h.e..`AI. @....
	defb 075h,057h,077h,0d0h,0aah,0bah,0bah,0beh,0dbh,0f9h,0bdh,07bh,07dh,07dh,0f7h,07dh	; 3fb6  uWw........{}}.}
	defb 0ebh,0ebh,0bah,0ebh,045h,055h,055h,045h,00ah,02ah,0eah,0eah,041h,057h,059h,035h	; 3fc6  ....EUUE.*..AWY5
	defb 0a0h,00ah,0b6h,07ah,045h,025h,06dh,0a4h,0a8h,08ah,09eh,08ah,0f7h,05dh,0efh,05dh	; 3fd6  ...zE%m......].]
	defb 0bah,0ebh,093h,0ebh,055h,045h,057h,045h,00ah,00ah,00ah,02ah,000h,040h,001h,058h	; 3fe6  ....UEWE...*.@.X
	defb 0a0h,000h,0a0h,080h,045h,024h,045h,024h,0a8h,08ah,0a8h,08ah,0f7h,05dh,0f7h,05dh	; 3ff6  ....E$E$.....].]
	defb 0bah,0fbh,0bah,0fbh,0f5h,0fdh,0f5h,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4006  ................
	defb 0fbh,0ffh,0f3h,0efh,0d9h,0bfh,053h,0d5h,0e3h,0f1h,0e9h,0ebh,0a1h,078h,0c8h,023h	; 4016  ......S......x.#
	defb 0a3h,068h,0c4h,065h,0c3h,06ch,060h,041h,083h,028h,020h,040h,041h,020h,020h,008h	; 4026  .h.e.l`A.( @A  .
	defb 040h,000h,000h,000h,001h,000h,004h,000h,008h,002h,000h,000h,064h,000h,000h,020h	; 4036  @...........d.. 
	defb 0bah,000h,000h,000h,0edh,0c0h,000h,000h,0fah,0bah,0a8h,000h,05ch,06dh,03dh,00eh	; 4046  ............\m=.
	defb 0a0h,002h,0a1h,055h,045h,024h,045h,0aeh,0a8h,08ah,0a8h,08ah,0f7h,05dh,0f7h,05dh	; 4056  ...UE$E......].]
	defb 0bah,0ebh,0bah,0ebh,055h,045h,055h,045h,00ah,08ah,00ah,00ah,004h,050h,005h,040h	; 4066  ....UEUE.....P.@
	defb 0aah,038h,0a2h,000h,045h,024h,045h,025h,0a8h,08ah,0a8h,08ah,0f7h,05dh,0f7h,05dh	; 4076  .8..E$E%.....].]
	defb 0bah,0fbh,0fah,0fbh,0f5h,0fdh,0f5h,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4086  ................
	defb 0ffh,0ffh,0f3h,0f9h,05dh,0bfh,053h,0d5h,063h,0f1h,0e9h,0ebh,021h,078h,0c8h,023h	; 4096  ....].S.c...!x.#
	defb 023h,068h,0c4h,065h,043h,06ch,060h,041h,003h,028h,020h,040h,001h,020h,020h,000h	; 40a6  #h.eCl`A.( @.  .
	defb 020h,000h,000h,000h,000h,000h,008h,000h,000h,040h,000h,003h,000h,000h,080h,00dh	; 40b6   ........@......
	defb 000h,000h,000h,01bh,001h,041h,041h,057h,003h,0a9h,0a2h,0aeh,0cah,0deh,0d7h,057h	; 40c6  .....AAW.......W
	defb 0f4h,05eh,0a8h,0b5h,0e5h,024h,045h,06eh,0a8h,08ah,0a8h,08ah,0f7h,05dh,0f7h,05dh	; 40d6  .^...$En.....].]
	defb 0bah,0ebh,0bah,0ebh,055h,045h,055h,045h,00ah,00ah,00ah,00ah,000h,040h,000h,040h	; 40e6  ....UEUE.....@.@
	defb 0a0h,000h,0a0h,000h,045h,024h,045h,024h,0a8h,08ah,0a8h,08ah,0f7h,05dh,0f7h,05dh	; 40f6  ....E$E$.....].]
	defb 0fah,0fbh,0bah,0fbh,0f5h,0fdh,0f5h,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4106  ................
	defb 0ffh,0ffh,0f3h,0ffh,05dh,0bfh,053h,0ffh,063h,0f1h,0e9h,0ffh,021h,078h,0c8h,0dfh	; 4116  ....].S.c...!x..
	defb 023h,068h,0c5h,0fah,043h,06ch,063h,0d7h,003h,028h,03fh,0afh,001h,021h,0eeh,0ebh	; 4126  #h..Clc..(?..!..
	defb 070h,057h,057h,0d5h,0aeh,0bah,0aah,0beh,0dbh,0f9h,0bdh,07bh,07dh,07dh,0f7h,07dh	; 4136  pWW........{}}.}
	defb 0ebh,0ebh,0bah,0ebh,055h,055h,055h,045h,0a2h,0abh,04ah,00ah,045h,0d7h,080h,040h	; 4146  ....UUUE..J.E..@
	defb 0aeh,079h,0a0h,000h,045h,0b6h,045h,024h,0a8h,0eah,0a8h,08ah,0f7h,0ddh,0f7h,05dh	; 4156  .y..E.E$.......]
	defb 0bah,0ebh,0bah,0ebh,055h,055h,055h,045h,00bh,0aah,00ah,00ah,002h,0c0h,000h,040h	; 4166  ....UUUE.......@
	defb 0a9h,000h,0a0h,000h,045h,024h,045h,024h,0a8h,08ah,0a8h,08ah,0f7h,05dh,0f7h,05dh	; 4176  ....E$E$.....].]
	defb 0bah,0fbh,0bah,0fbh,0f5h,0fdh,0f5h,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4186  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,035h,0ffh,0bfh,0ffh,04ah,0beh,0dfh,0dfh	; 4196  ........5...J...
	defb 037h,07dh,02ah,0fah,0a6h,0abh,0b6h,0d7h,049h,0ffh,0feh,0afh,0ffh,0efh,0ffh,0ebh	; 41a6  7}*.....I.......
	defb 075h,057h,057h,0d5h,0aah,0bah,0aah,0beh,0dbh,0f9h,0bdh,07bh,07dh,07dh,0f7h,07dh	; 41b6  uWW........{}}.}
	defb 0ebh,0ebh,0bah,0ebh,045h,045h,055h,045h,00ah,00ah,00ah,00ah,040h,040h,000h,040h	; 41c6  ....EEUE....@@.@
	defb 0a0h,000h,0a0h,000h,045h,024h,045h,024h,0a8h,08ah,0a8h,08ah,0f7h,05dh,0f7h,05dh	; 41d6  ....E$E$.....].]
	defb 0bah,0ebh,0bah,0ebh,055h,045h,055h,045h,00ah,00ah,00ah,00ah,000h,040h,000h,040h	; 41e6  ....UEUE.....@.@
	defb 0a0h,000h,0a0h,000h,045h,024h,045h,024h,0a8h,08ah,0a8h,08ah,0f7h,05dh,0f7h,05dh	; 41f6  ....E$E$.....].]
	defb 0bah,0fbh,0bah,0fbh,0f5h,0fdh,0f5h,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4206  ................
	defb 0efh,0ffh,0ffh,0fbh,0f7h,0ffh,0ffh,0f7h,0ebh,0ffh,0ffh,0f4h,0cbh,0ffh,0ffh,0e9h	; 4216  ................
	defb 097h,0ffh,0ffh,0ebh,014h,03fh,0feh,034h,093h,0dfh,0e1h,0c6h,0e7h,067h,01bh,0abh	; 4226  .....?.4.....g..
	defb 0fbh,0b8h,0edh,0d5h,0deh,0b7h,042h,057h,0d5h,054h,090h,0aah,0a9h,04ah,01dh,05dh	; 4236  ......BW.T...J.]
	defb 012h,0aah,02ah,0a8h,001h,001h,054h,000h,040h,008h,009h,00ah,008h,041h,008h,041h	; 4246  ..*...T.@....A.A
	defb 002h,008h,020h,080h,055h,055h,055h,055h,0eah,0bah,0aeh,0bah,047h,011h,094h,056h	; 4256  .. .UUUU....G..V
	defb 00fh,08fh,0c6h,00fh,07dh,0feh,0cfh,0fdh,0eah,0f6h,07dh,0f2h,0ddh,01ah,038h,0c4h	; 4266  ....}.....}...8.
	defb 0fah,0efh,097h,0fch,0edh,0f1h,0fbh,076h,076h,00eh,06ch,0b3h,0fdh,0ffh,083h,0deh	; 4276  .......vv.l.....
	defb 0f5h,0ffh,0ffh,0e6h,0ebh,0ffh,0ffh,0f7h,0f7h,0ffh,0ffh,0fbh,0efh,0ffh,0ffh,0fbh	; 4286  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4296  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f3h	; 42a6  ................
	defb 0ffh,0ffh,0ffh,0e5h,0ffh,0ffh,0ffh,0e1h,0ffh,0ffh,0ffh,0e9h,0ffh,0ffh,0ffh,0e2h	; 42b6  ................
	defb 0ffh,0ffh,0feh,0d4h,0ffh,0ffh,0feh,071h,0ffh,0ffh,0ffh,06eh,0ffh,08fh,0feh,0bdh	; 42c6  .......q...n....
	defb 0ffh,077h,0eeh,03ah,0feh,0e8h,0e7h,054h,0f1h,097h,076h,0a8h,0cfh,07ah,0abh,0c5h	; 42d6  .w.:...T..v..z..
	defb 0bah,09ch,0e3h,0aah,05fh,07bh,055h,055h,07bh,097h,0aeh,0aah,055h,0fah,0ddh,055h	; 42e6  ...._{UU{...U..U
	defb 043h,0adh,0bah,00ah,079h,075h,0b5h,014h,022h,02eh,068h,01ah,094h,045h,074h,034h	; 42f6  C...yu..".h..Et4
	defb 0cfh,0d0h,0b8h,03ah,060h,074h,034h,03dh,0ebh,00ch,0b8h,01ah,05eh,0e3h,0f4h,035h	; 4306  ...:`t4=....^..5
	defb 0ffh,0ffh,0ffh,0ffh,08fh,0e3h,0ffh,0ffh,0a7h,0c9h,0ffh,0ffh,083h,0c1h,0ffh,0ffh	; 4316  ................
	defb 08bh,081h,0ffh,0ffh,003h,0a5h,0ffh,0ffh,047h,081h,0ffh,0ffh,007h,083h,0f9h,0ffh	; 4326  ........G.......
	defb 057h,0abh,0c2h,0ffh,087h,083h,0d0h,0ffh,0afh,0d7h,0c2h,0ffh,08fh,0c7h,0a0h,0ffh	; 4336  W...............
	defb 0fbh,0bfh,085h,0ffh,0d5h,057h,0d3h,0ffh,0aah,0abh,0c3h,0ffh,050h,055h,04fh,0e3h	; 4346  .....W......PUO.
	defb 082h,0aah,0bfh,093h,005h,075h,05fh,00bh,08bh,0fah,0afh,043h,044h,0d5h,015h,08eh	; 4356  .....u_....CD...
	defb 08bh,0eah,08ah,0dch,057h,0c1h,041h,071h,0abh,0a3h,092h,0bah,045h,056h,001h,056h	; 4366  ....W.Aq....EV.V
	defb 012h,0ach,00ah,0abh,028h,05ah,020h,015h,090h,030h,000h,0aah,022h,078h,010h,015h	; 4376  ....(Z ..0.."x..
	defb 055h,064h,002h,000h,022h,0d0h,085h,049h,0a1h,0a1h,042h,014h,055h,0e0h,090h,00ah	; 4386  Ud.."..I..B.U...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4396  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 43a6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 43b6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 43c6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0dfh,0ffh,0ffh	; 43d6  ................
	defb 0fdh,0f7h,0ffh,0ffh,03eh,0b7h,0ffh,0ffh,03eh,097h,0ffh,0ffh,09ch,09bh,0efh,0f5h	; 43e6  ....>...>.......
	defb 038h,057h,0dfh,0f5h,0e9h,056h,0dfh,070h,0bdh,04eh,04fh,071h,057h,00fh,00fh,039h	; 43f6  8W...V.p.NOqW..9
	defb 0a8h,09fh,0adh,091h,055h,057h,059h,082h,0b3h,0aah,023h,014h,052h,044h,04eh,02ah	; 4406  ....UWY...#.RDN*
	defb 0ffh,0ffh,0ffh,0ffh,08fh,0e3h,0ffh,0ffh,0a7h,0c9h,0ffh,0ffh,083h,0c1h,0ffh,0ffh	; 4416  ................
	defb 08bh,081h,0ffh,0ffh,003h,0a5h,0ffh,0ffh,047h,081h,0ffh,0ffh,007h,083h,0f9h,0ffh	; 4426  ........G.......
	defb 057h,0abh,0c2h,0ffh,087h,083h,0d0h,0ffh,0afh,0d7h,0c2h,0ffh,08fh,0c7h,0a0h,0ffh	; 4436  W...............
	defb 0fbh,0bfh,085h,0ffh,0d5h,057h,0d3h,0ffh,0aah,0abh,0c3h,0ffh,050h,055h,04fh,0e3h	; 4446  .....W......PUO.
	defb 082h,0aah,0bfh,093h,005h,075h,05fh,00bh,08bh,0fah,0afh,043h,044h,0d5h,015h,08eh	; 4456  .....u_....CD...
	defb 08bh,0eah,08ah,0dch,057h,0c1h,041h,070h,0abh,0a3h,092h,0b7h,045h,056h,001h,058h	; 4466  ....W.Ap....EV.X
	defb 012h,0ach,00ah,0b4h,028h,05ah,020h,01ah,090h,030h,000h,0a9h,022h,078h,010h,01fh	; 4476  ....(Z ..0.."x..
	defb 055h,064h,002h,00eh,022h,0d0h,085h,047h,0a1h,0a1h,042h,00ah,055h,0e0h,090h,017h	; 4486  Ud.."..G..B.U...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4496  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 44a6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 44b6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 44c6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0dfh,0ffh,0ffh	; 44d6  ................
	defb 0fdh,0f7h,0ffh,0ffh,0feh,0b7h,0ffh,0ffh,0feh,097h,0ffh,0ffh,03ch,09bh,0efh,0f5h	; 44e6  ............<...
	defb 018h,057h,0dfh,0f5h,0b9h,056h,0dfh,070h,009h,04eh,04fh,071h,05dh,00fh,00fh,039h	; 44f6  .W...V.p.NOq]..9
	defb 0ach,09fh,0adh,091h,00ch,057h,059h,082h,0c2h,0aah,023h,014h,065h,044h,04eh,02ah	; 4506  .....WY...#.eDN*
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4516  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f3h	; 4526  ................
	defb 0ffh,0ffh,0ffh,0e5h,0ffh,0ffh,0ffh,0e1h,0ffh,0ffh,0ffh,0e9h,0ffh,0ffh,0ffh,0e2h	; 4536  ................
	defb 0ffh,0ffh,0feh,0d4h,0ffh,0ffh,0feh,071h,0ffh,0ffh,0ffh,06eh,0ffh,0ffh,0feh,0bdh	; 4546  .......q...n....
	defb 0ffh,0ffh,0eeh,03ah,0ffh,0ffh,0e7h,054h,0ffh,0ffh,0f6h,0a8h,0ffh,0ffh,0ebh,0c5h	; 4556  ...:...T........
	defb 0fbh,0ffh,0e3h,0aah,0fbh,0ffh,0f5h,055h,0f7h,07fh,0eeh,0aah,0fbh,07fh,0ddh,055h	; 4566  .......U.......U
	defb 0fah,07fh,07ah,00ah,0f8h,0feh,0b5h,014h,0f9h,0f9h,068h,01ah,0e3h,076h,0f4h,034h	; 4576  ..z.......h..v.4
	defb 032h,0abh,078h,03ah,097h,07fh,0b4h,03dh,006h,0d6h,0f8h,01ah,0b2h,0adh,074h,035h	; 4586  2.x:...=......t5
	defb 0ffh,0fch,02ah,03eh,0ffh,0ffh,0b5h,07ah,035h,0ffh,0dah,076h,04ah,0bfh,0dch,078h	; 4596  ..*>...z5..vJ..x
	defb 037h,07dh,0bah,069h,0a6h,0abh,0adh,0fdh,049h,0ffh,0b8h,0ffh,0ffh,0efh,038h,0b7h	; 45a6  7}.i....I.....8.
	defb 075h,056h,072h,067h,0aah,0bah,0b8h,05bh,0dbh,0f8h,096h,0bdh,07dh,07ch,07bh,07eh	; 45b6  uVrg...[....}|{~
	defb 0ebh,0ebh,01fh,0efh,045h,045h,0c7h,09ch,00ah,00ah,0a5h,052h,040h,040h,000h,000h	; 45c6  ....EE.....R@@..
	defb 0a0h,000h,0a0h,000h,045h,024h,045h,024h,0a8h,08ah,0a8h,08ah,0f7h,05dh,0f7h,05dh	; 45d6  ....E$E$.....].]
	defb 0bah,0ebh,0bah,0ebh,055h,045h,055h,045h,00ah,00ah,00ah,00ah,000h,040h,000h,040h	; 45e6  ....UEUE.....@.@
	defb 0a0h,000h,0a0h,000h,045h,024h,045h,024h,0a8h,08ah,0a8h,08ah,0f7h,05dh,0f7h,05dh	; 45f6  ....E$E$.....].]
	defb 0bah,0fbh,0bah,0fbh,0f5h,0fdh,0f5h,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4606  ................
	defb 0abh,050h,000h,0a0h,0f7h,0a8h,089h,043h,00bh,055h,014h,094h,003h,0a8h,088h,0abh	; 4616  .P.....C.U......
	defb 025h,0d2h,015h,056h,077h,0a8h,08ah,0adh,0bfh,0d5h,055h,0fah,0feh,0eah,0afh,0f7h	; 4626  %..Vw.....U.....
	defb 0d5h,074h,07fh,07ah,0ebh,0bah,0fah,0efh,057h,070h,075h,0dfh,0edh,0f4h,0aah,095h	; 4636  .t.z....Wpu.....
	defb 057h,0e9h,074h,0f8h,0abh,0aah,0fah,0bdh,054h,096h,0b5h,047h,000h,07bh,062h,000h	; 4646  W.t.....T..G.{b.
	defb 001h,00fh,0c0h,000h,044h,000h,000h,024h,0a8h,08ah,0a8h,08ah,0f7h,05dh,0f7h,05dh	; 4656  ....D..$.....].]
	defb 0bah,0ebh,0bah,0ebh,055h,045h,055h,045h,00ah,00ah,00ah,00ah,000h,040h,000h,040h	; 4666  ....UEUE.....@.@
	defb 0a0h,000h,0a0h,000h,045h,024h,045h,024h,0a8h,08ah,0a8h,08ah,0f7h,05dh,0f7h,05dh	; 4676  ....E$E$.....].]
	defb 0bah,0fbh,0bah,0fbh,0f5h,0fdh,0f5h,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4686  ................
	defb 0beh,0bfh,0ffh,0ffh,05ch,0ffh,0ffh,0ffh,0afh,007h,0ffh,0ffh,055h,0f3h,0ffh,0ffh	; 4696  ....\.......U...
	defb 0aah,0a8h,07fh,0fah,055h,057h,00eh,0ech,0aah,002h,0e2h,065h,075h,040h,05fh,077h	; 46a6  ....UW.....eu@_w
	defb 0aah,0a2h,02bh,056h,057h,055h,003h,075h,0fah,0bah,0a9h,0abh,0ffh,0ffh,0d5h,056h	; 46b6  ..+VWU.u.......V
	defb 0bfh,0ddh,0feh,0ach,0cah,0aah,0bfh,0f4h,004h,010h,003h,081h,000h,042h,008h,040h	; 46c6  .............B.@
	defb 0a0h,000h,0a0h,000h,045h,024h,045h,024h,0a8h,08ah,0a8h,08ah,0f7h,05dh,0f7h,05dh	; 46d6  ....E$E$.....].]
	defb 0bah,0ebh,0bah,0ebh,055h,045h,055h,045h,00ah,00ah,00ah,00ah,000h,040h,000h,040h	; 46e6  ....UEUE.....@.@
	defb 0a0h,000h,0a0h,000h,045h,024h,045h,024h,0a8h,08ah,0a8h,08ah,0f7h,05dh,0f7h,05dh	; 46f6  ....E$E$.....].]
	defb 0bah,0fbh,0bah,0fbh,0f5h,0fdh,0f5h,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4706  ................
	defb 0abh,050h,000h,0aeh,0f7h,0a8h,089h,046h,00bh,055h,014h,08eh,003h,0a8h,088h,087h	; 4716  .P.....F.U......
	defb 025h,0d2h,015h,042h,077h,0a8h,08ah,0c1h,0bfh,0d5h,055h,0a2h,0feh,0eah,0afh,041h	; 4726  %..Bw.....U....A
	defb 0d5h,074h,07fh,028h,0ebh,0bah,0fbh,0d5h,057h,070h,075h,0e8h,0edh,0f4h,0aah,0d4h	; 4736  .t.(....Wpu.....
	defb 057h,0e9h,074h,07bh,0abh,0aah,0fah,0bdh,054h,096h,0b5h,04eh,000h,07bh,062h,005h	; 4746  W.t{....T..N.{b.
	defb 001h,00fh,0c0h,006h,044h,000h,000h,027h,0a8h,08ah,0a8h,0aeh,0f7h,05dh,0f7h,05fh	; 4756  ....D..'.....]._
	defb 0bah,0ebh,0bah,0deh,055h,045h,055h,06dh,00ah,00ah,00bh,06ah,000h,040h,001h,0b6h	; 4766  ....UEUm...j.@..
	defb 0a0h,000h,0a1h,0a6h,045h,024h,047h,06bh,0a8h,08ah,0aah,00ah,0f7h,05dh,0f7h,015h	; 4776  ....E$Gk.....]..
	defb 0bah,0fbh,0bbh,0f7h,0f5h,0fdh,0f5h,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4786  ................
	defb 05dh,0bfh,0ffh,0ffh,07bh,0dfh,0ffh,0ffh,0f7h,0ffh,0ffh,0ffh,0ffh,0efh,0ffh,0dfh	; 4796  ]...{...........
	defb 0ffh,0ffh,0feh,0fah,053h,0afh,0ffh,0d7h,05fh,0ffh,0feh,0afh,0bfh,08fh,0ffh,0ebh	; 47a6  ....S..._.......
	defb 0bfh,057h,057h,0d5h,07fh,03ah,0aah,0beh,0beh,079h,0bdh,07bh,05fh,07dh,0f7h,07dh	; 47b6  .WW..:...y.{_}.}
	defb 02fh,0ebh,0bah,0ebh,06ah,045h,055h,045h,03ch,00ah,00ah,00ah,058h,040h,000h,040h	; 47c6  /...jEUE<...X@.@
	defb 0a8h,000h,0a0h,000h,01dh,024h,045h,024h,038h,08ah,0a8h,08ah,057h,05dh,0f7h,05dh	; 47d6  .....$E$8...W].]
	defb 03ah,0ebh,0bah,0ebh,0f5h,045h,055h,045h,0aah,00ah,00ah,00ah,060h,040h,000h,040h	; 47e6  :....EUE....`@.@
	defb 0e0h,000h,0a0h,000h,0c5h,024h,045h,024h,0a8h,08ah,0a8h,08ah,0f7h,05dh,0f7h,05dh	; 47f6  .....$E$.....].]
	defb 0bah,0fbh,0bah,0fbh,0f5h,0fdh,0f5h,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4806  ................
	defb 0fbh,0dch,0aah,03eh,0f6h,0b2h,0b5h,07ah,035h,0e9h,05ah,076h,04fh,0b4h,0dch,078h	; 4816  ...>...z5.ZvO..x
	defb 02dh,014h,0fah,069h,0aah,053h,0adh,0fdh,04ch,09fh,038h,0ffh,0e7h,03fh,038h,0b7h	; 4826  -..i.S..L.8..?8.
	defb 073h,0f0h,072h,067h,0a8h,00ah,0b8h,05bh,0d9h,0f8h,096h,0bdh,07dh,07ch,07bh,07eh	; 4836  s.rg...[....}|{~
	defb 0ebh,0ebh,01fh,0efh,045h,045h,0c7h,09ch,00ah,00ah,0a5h,052h,040h,040h,000h,000h	; 4846  ....EE.....R@@..
	defb 0a0h,000h,0a0h,000h,045h,024h,045h,024h,0a8h,08ah,0a8h,08ah,0f7h,05dh,0f7h,05dh	; 4856  ....E$E$.....].]
	defb 0bah,0ebh,0bah,0ebh,055h,045h,055h,045h,00ah,00ah,00ah,00ah,000h,040h,000h,040h	; 4866  ....UEUE.....@.@
	defb 0a0h,000h,0a0h,000h,045h,024h,045h,024h,0a8h,08ah,0a8h,08ah,0f7h,05dh,0f7h,05dh	; 4876  ....E$E$.....].]
	defb 0bah,0fbh,0bah,0fbh,0f5h,0fdh,0f5h,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4886  ................
	defb 0ffh,0fch,02ah,03eh,0ffh,0ffh,0b5h,07bh,037h,0ffh,0dah,077h,04bh,0bfh,0dch,079h	; 4896  ..*>...{7..wK..y
	defb 036h,0f7h,0bah,069h,0a2h,0b7h,0adh,0fdh,04dh,02fh,0b8h,0ffh,0fdh,06fh,038h,0bdh	; 48a6  6..i....M/...o8.
	defb 073h,05fh,072h,0ffh,0b0h,08fh,0ffh,055h,0d8h,002h,0aah,0aah,07ch,055h,055h,055h	; 48b6  s_r....U....|UUU
	defb 0efh,0fah,0a2h,082h,042h,0bfh,0f5h,055h,000h,00dh,0bfh,0eah,040h,040h,00dh,0bfh	; 48c6  ....B..U....@@..
	defb 0a0h,000h,0a0h,01eh,045h,024h,045h,024h,0a8h,08ah,0a8h,08ah,0f7h,05dh,0f7h,05dh	; 48d6  ....E$E$.....].]
	defb 0bah,0ebh,0bah,0ebh,055h,045h,055h,045h,00ah,00ah,00ah,00ah,000h,040h,000h,040h	; 48e6  ....UEUE.....@.@
	defb 0a0h,000h,0a0h,000h,045h,024h,045h,024h,0a8h,08ah,0a8h,08ah,0f7h,05dh,0f7h,05dh	; 48f6  ....E$E$.....].]
	defb 0bah,0fbh,0bah,0fbh,0f5h,0fdh,0f5h,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4906  ................
	defb 0ffh,0ffh,0ffh,0ffh,08fh,0ffh,0ffh,0ffh,0a7h,0c7h,0ffh,0ffh,083h,0c7h,0ffh,0ffh	; 4916  ................
	defb 08bh,097h,0ffh,0ffh,003h,083h,0ffh,0ffh,047h,083h,09fh,0ffh,007h,053h,05fh,0ffh	; 4926  ........G....S_.
	defb 057h,002h,09fh,0ffh,087h,006h,05fh,0ffh,0afh,046h,01fh,0ffh,08fh,004h,037h,0ffh	; 4936  W....._..F....7.
	defb 0fbh,086h,027h,0ffh,0d4h,0c5h,067h,0ffh,0aah,08eh,0d7h,0ffh,055h,04fh,0e7h,0ffh	; 4946  ..'...g.....UO..
	defb 082h,0bbh,08fh,0ffh,005h,057h,09fh,0ffh,08bh,08bh,07fh,0ffh,045h,055h,0beh,0ffh	; 4956  .....W......EU..
	defb 08bh,0abh,06ch,0ffh,057h,051h,0cah,0ffh,0abh,0a2h,0d0h,0fbh,047h,045h,06ah,0fbh	; 4966  ..l.WQ......GEj.
	defb 016h,0a2h,0b1h,0ebh,02dh,045h,053h,06bh,09ah,008h,0bdh,0f5h,035h,014h,05bh,0f6h	; 4976  ....-ESk....5.[.
	defb 07ah,008h,0a7h,0f5h,031h,022h,05dh,0b8h,0eah,084h,0b9h,0f0h,0d1h,011h,059h,0f5h	; 4986  z...1"].......Y.
	defb 0e2h,088h,0afh,0bfh,0d0h,031h,057h,05fh,0a8h,0eah,08eh,0dbh,051h,071h,017h,05fh	; 4996  .....1W_....Qq._
	defb 082h,0e8h,0beh,05fh,057h,0d0h,06dh,05dh,0bfh,0a8h,0aeh,04fh,0fdh,051h,06ch,0efh	; 49a6  ..._W.m]...O.Ql.
	defb 0eah,0a0h,0b9h,02fh,055h,001h,05dh,027h,0a8h,022h,038h,0ceh,050h,055h,075h,04dh	; 49b6  .../U.]'."8.PUuM
	defb 02ah,02ah,0fah,0afh,055h,057h,0cfh,025h,0aah,0bfh,0b6h,0cah,0ffh,0fah,00fh,000h	; 49c6  **..UW.%........
	defb 0fbh,0a0h,000h,000h,044h,000h,000h,024h,0a8h,08ah,0a8h,08ah,0f7h,05dh,0f7h,05dh	; 49d6  ....D..$.....].]
	defb 0bah,0ebh,0bah,0ebh,055h,045h,055h,045h,00ah,00ah,00ah,00ah,000h,040h,000h,040h	; 49e6  ....UEUE.....@.@
	defb 0a0h,000h,0a0h,000h,045h,024h,045h,024h,0a8h,08ah,0a8h,08ah,0f7h,05dh,0f7h,05dh	; 49f6  ....E$E$.....].]
	defb 0bah,0fbh,0bah,0fbh,0f5h,0fdh,0f5h,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4a06  ................
	defb 0feh,0bfh,0ffh,0ffh,0ddh,0dfh,0ffh,0ffh,0fbh,0ffh,0ffh,0ffh,0ffh,0efh,0ffh,0dfh	; 4a16  ................
	defb 0afh,0ffh,0feh,0fah,0efh,0afh,0ffh,0d7h,0f9h,0ffh,0feh,0afh,0ffh,08fh,0ffh,0ebh	; 4a26  ................
	defb 0adh,057h,057h,0d5h,0f5h,03ah,0aah,0beh,0cah,079h,0bdh,07bh,056h,07dh,0f7h,07dh	; 4a36  .WW..:...y.{V}.}
	defb 0ach,0ebh,0bah,0ebh,0f9h,045h,055h,045h,0c1h,00ah,00ah,00ah,00ah,040h,000h,040h	; 4a46  .....EUE.....@.@
	defb 0a0h,000h,0a0h,000h,045h,024h,045h,024h,0a8h,08ah,0a8h,08ah,0f7h,05dh,0f7h,05dh	; 4a56  ....E$E$.....].]
	defb 0bah,0ebh,0bah,0ebh,055h,045h,055h,045h,00ah,00ah,00ah,00ah,000h,040h,000h,040h	; 4a66  ....UEUE.....@.@
	defb 0a0h,000h,0a0h,000h,045h,024h,045h,024h,0a8h,08ah,0a8h,08ah,0f7h,05dh,0f7h,05dh	; 4a76  ....E$E$.....].]
	defb 0bah,0fbh,0bah,0fbh,0f5h,0fdh,0f5h,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4a86  ................
	defb 0ffh,0ffh,0ffh,08fh,0ffh,0ffh,0ffh,043h,0ffh,0ffh,0ffh,020h,0ffh,0ffh,0fah,040h	; 4a96  .......C... ...@
	defb 0ffh,0ffh,094h,0aah,0ffh,0ffh,051h,0d0h,0ffh,0e6h,0e0h,088h,0feh,034h,041h,041h	; 4aa6  ......Q......4AA
	defb 0fch,01eh,0a8h,0a0h,0f0h,001h,07ch,070h,0e3h,000h,0a0h,029h,005h,048h,07bh,042h	; 4ab6  ......|p...).H{B
	defb 011h,080h,004h,010h,068h,0e0h,002h,021h,030h,040h,001h,042h,002h,000h,040h,000h	; 4ac6  ....h..!0@.B..@.
	defb 007h,010h,0a0h,080h,022h,004h,001h,060h,050h,008h,002h,016h,026h,044h,041h,009h	; 4ad6  ...."..`P...&DA.
	defb 001h,000h,0a0h,016h,042h,080h,006h,017h,0a6h,08ch,009h,0afh,0d9h,033h,016h,05fh	; 4ae6  ....B........3._
	defb 0eah,0cch,08fh,0afh,0ffh,017h,077h,0dfh,0fah,0cfh,08fh,0ffh,0dfh,07dh,05eh,05fh	; 4af6  ......w......}^_
	defb 0bdh,0b7h,0a9h,0bdh,0dah,05eh,0deh,07ah,076h,0abh,0b5h,055h,0bdh,055h,04ah,0aah	; 4b06  .....^.zv..U.UJ.
	defb 0ffh,0ffh,0ffh,0f3h,0ffh,0ffh,0ffh,0e1h,0ffh,0ffh,0ffh,0c8h,0ffh,0ffh,0ffh,0e4h	; 4b16  ................
	defb 07fh,0ffh,0ffh,0b0h,01fh,0ffh,0ffh,088h,007h,0ffh,0ffh,093h,083h,0ffh,09fh,045h	; 4b26  ...............E
	defb 0e8h,0ffh,00fh,058h,044h,01eh,0c6h,0b4h,082h,006h,089h,0a6h,010h,0e1h,060h,071h	; 4b36  ...XD.........`q
	defb 04ch,004h,0a6h,03eh,09eh,003h,052h,043h,008h,000h,096h,081h,000h,010h,00fh,004h	; 4b46  L..>..RC........
	defb 040h,06ch,006h,002h,000h,082h,002h,000h,008h,000h,000h,000h,094h,008h,0c0h,020h	; 4b56  @l............. 
	defb 040h,010h,020h,012h,0a0h,002h,000h,000h,0d0h,080h,000h,0c0h,0d3h,060h,067h,026h	; 4b66  @. ..........`g&
	defb 0ach,096h,098h,0a5h,053h,0e9h,063h,09ah,0efh,0f6h,0ffh,0f7h,0ffh,07fh,07fh,0ffh	; 4b76  ....S.c.........
	defb 0f7h,0bbh,0fah,0fdh,0bdh,05fh,0d5h,07ah,0dah,0afh,0bah,0d5h,0b5h,045h,055h,02ah	; 4b86  ....._.z.....EU*
	defb 0ffh,0feh,07fh,0ffh,0feh,03dh,03fh,0ffh,0fch,01ch,03fh,0ffh,0fdh,00bh,01fh,0ffh	; 4b96  .....=?...?.....
	defb 07ah,0a6h,02fh,0ffh,075h,0d1h,08fh,0ffh,022h,030h,04fh,0ffh,08ch,066h,017h,0ffh	; 4ba6  z./.u..."0O..f..
	defb 08ah,02fh,080h,0ffh,0d0h,04ah,064h,073h,057h,095h,0bbh,021h,0a8h,0ach,08ch,0c0h	; 4bb6  ./...JdsW..!....
	defb 078h,078h,053h,080h,0e2h,01eh,020h,000h,0c6h,003h,0c0h,020h,092h,088h,002h,011h	; 4bc6  xxS... .... ....
	defb 000h,060h,000h,002h,030h,005h,048h,000h,010h,008h,080h,040h,043h,000h,040h,060h	; 4bd6  .`..0.H....@C.@`
	defb 004h,0c0h,003h,001h,025h,041h,004h,086h,00bh,0b8h,005h,049h,00bh,0c4h,00bh,057h	; 4be6  ....%A.....I...W
	defb 097h,0fbh,017h,0b7h,06dh,0fch,0d5h,0cdh,09fh,0ffh,02fh,0ffh,0ffh,07fh,0dfh,0f7h	; 4bf6  ....m...../.....
	defb 0aeh,0efh,0ffh,0ffh,09fh,077h,05bh,0e3h,07ah,0abh,0b5h,0d5h,02dh,047h,04ah,0ebh	; 4c06  .....w[.z...-GJ.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4c16  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,03fh,0ffh,0ffh	; 4c26  .............?..
	defb 0fch,01fh,0ffh,0ffh,0f0h,01fh,0ffh,0ffh,0e3h,007h,0ffh,0ffh,005h,049h,0ffh,0ffh	; 4c36  .............I..
	defb 011h,080h,0ffh,0ffh,068h,0e0h,07fh,0ffh,030h,040h,01fh,0ffh,002h,000h,04fh,0ffh	; 4c46  ....h...0@....O.
	defb 007h,010h,0afh,0ffh,022h,004h,007h,0ffh,050h,008h,007h,0ffh,026h,044h,043h,0ffh	; 4c56  ...."...P...&DC.
	defb 001h,000h,0a1h,0ffh,042h,080h,005h,0ffh,0a6h,08ch,008h,0ffh,0ddh,033h,010h,07fh	; 4c66  ....B........3..
	defb 0eeh,0cch,080h,03fh,0dfh,03fh,070h,00fh,0efh,0fdh,0fdh,0b7h,0ffh,07fh,0feh,073h	; 4c76  ...?.?p........s
	defb 0ffh,0b7h,0bfh,0bbh,0ddh,057h,07fh,07dh,0dbh,0abh,0bdh,0dah,0bdh,045h,04eh,0aeh	; 4c86  .....W.}.....EN.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4c96  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,09fh,09fh,0ffh	; 4ca6  ................
	defb 0fch,01eh,080h,0ffh,0f0h,001h,064h,073h,0e3h,000h,0bbh,021h,005h,048h,08ch,0c0h	; 4cb6  ......ds...!.H..
	defb 011h,080h,053h,080h,068h,0e0h,020h,000h,030h,040h,0c0h,020h,002h,000h,002h,011h	; 4cc6  ..S.h. .0@. ....
	defb 007h,010h,000h,002h,022h,004h,048h,000h,050h,008h,080h,040h,026h,044h,040h,060h	; 4cd6  ....".H.P..@&D@`
	defb 001h,000h,003h,001h,042h,080h,004h,086h,0a6h,08ch,005h,049h,059h,033h,00bh,057h	; 4ce6  ....B......IY3.W
	defb 06ah,0cch,015h,0b7h,0dfh,036h,0d6h,0cfh,0edh,0f9h,02fh,0feh,059h,0ffh,0dfh,0ffh	; 4cf6  j....6..../.Y...
	defb 0b7h,0b5h,0bfh,0ffh,09bh,05dh,0fbh,0fbh,05ah,0abh,0b5h,0f7h,0adh,045h,0cah,0eah	; 4d06  .....]..Z....E..
	defb 0ffh,0ffh,0ffh,0f3h,0ffh,0ffh,0ffh,0e1h,0ffh,0ffh,0ffh,0c8h,0ffh,0ffh,0ffh,0e4h	; 4d16  ................
	defb 0ffh,0ffh,0ffh,0b0h,0ffh,0ffh,0ffh,088h,0ffh,0ffh,0ffh,093h,0ffh,0ffh,09fh,045h	; 4d26  ...............E
	defb 0ffh,0ffh,00fh,058h,0ffh,0feh,0c6h,0b4h,0ffh,0feh,089h,0a6h,0ffh,0f9h,060h,071h	; 4d36  ...X..........`q
	defb 0ffh,0f4h,0a6h,03eh,0ffh,0f3h,052h,043h,0ffh,0e0h,096h,081h,0ffh,0f0h,00fh,004h	; 4d46  ...>..RC........
	defb 0ffh,0ech,006h,002h,0ffh,082h,002h,000h,0feh,000h,000h,000h,0fch,008h,0c0h,020h	; 4d56  ............... 
	defb 0fch,010h,020h,012h,0f8h,002h,000h,000h,0f8h,080h,000h,0c0h,0fbh,060h,067h,026h	; 4d66  .. ..........`g&
	defb 0fch,096h,098h,0a5h,0f7h,0e9h,063h,09ah,0e9h,0d3h,0ffh,0f7h,0d7h,0ffh,07fh,0ffh	; 4d76  ......c.........
	defb 0aeh,0bfh,0fah,0fdh,0bfh,05fh,0d5h,07ah,03eh,0abh,0bah,0d4h,065h,045h,055h,02ah	; 4d86  ....._.z>...eEU*
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,035h,0ffh,0bfh,0ffh,04ah,0beh,0dfh,0dfh	; 4d96  ........5...J...
	defb 037h,07dh,02ah,0fah,0a6h,0abh,0b6h,0d7h,049h,0ffh,0feh,0afh,0ffh,0efh,0ffh,0ebh	; 4da6  7}*.....I.......
	defb 075h,057h,057h,0d5h,0aah,0bah,0aah,0beh,0dbh,0f9h,0bdh,070h,07dh,07dh,0f7h,045h	; 4db6  uWW........p}}.E
	defb 0ebh,0ebh,0bah,08bh,045h,045h,0d5h,045h,00ah,00bh,09ah,00ah,040h,044h,060h,040h	; 4dc6  ....EE.E....@D`@
	defb 0a0h,002h,0a0h,000h,045h,024h,045h,024h,0a8h,08ah,0a8h,08ah,0f7h,05dh,0f7h,015h	; 4dd6  ....E$E$.....]..
	defb 0bah,0ebh,0bah,060h,055h,045h,055h,044h,00ah,00ah,00ah,00ah,000h,044h,000h,040h	; 4de6  ...`UEUD.....D.@
	defb 0a0h,002h,0a0h,000h,045h,024h,0c5h,024h,0a8h,08ah,0b8h,08ah,0f7h,05dh,0ffh,05dh	; 4df6  ....E$.$.....].]
	defb 0bah,0fbh,0bah,0fbh,0f5h,0fdh,0f5h,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4e06  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,035h,0ffh,0bfh,0ffh,04ah,0beh,0dfh,0dfh	; 4e16  ........5...J...
	defb 037h,07dh,02ah,0fah,0a6h,0abh,0b6h,0d7h,049h,0ffh,0feh,0afh,0ffh,0efh,0ffh,0ebh	; 4e26  7}*.....I.......
	defb 075h,057h,057h,0d5h,0a2h,000h,02ah,0beh,00bh,020h,03dh,07bh,014h,00ch,080h,01dh	; 4e36  uWW...*.. ={....
	defb 000h,000h,082h,0c8h,040h,001h,011h,041h,002h,008h,00ah,008h,000h,040h,000h,040h	; 4e46  ....@..A.....@.@
	defb 0a0h,000h,080h,000h,005h,024h,040h,000h,0a8h,08ah,080h,080h,000h,018h,010h,040h	; 4e56  .....$@........@
	defb 0a2h,083h,0b2h,00ah,041h,045h,051h,040h,008h,00ah,008h,002h,000h,040h,000h,000h	; 4e66  ....AEQ@.....@..
	defb 0a0h,000h,0a0h,000h,045h,024h,045h,024h,0a8h,08ah,0a8h,08ah,0f7h,05dh,0f7h,05dh	; 4e76  ....E$E$.....].]
	defb 0bah,0fbh,0bah,0fbh,0f5h,0fdh,0f5h,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4e86  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,035h,0ffh,0bfh,0ffh,04ah,0beh,0dfh,0dfh	; 4e96  ........5...J...
	defb 037h,07dh,02ah,0fah,0a6h,0abh,0b6h,0d7h,049h,0ffh,0feh,0afh,0ffh,0efh,0ffh,0ebh	; 4ea6  7}*.....I.......
	defb 075h,057h,057h,0d5h,0aah,0bah,0aah,0beh,0dbh,0f9h,0bdh,07bh,07dh,07dh,0f7h,07dh	; 4eb6  uWW........{}}.}
	defb 00bh,0ebh,0bah,0ebh,045h,045h,055h,045h,00ah,00ah,0cah,0aah,040h,041h,035h,040h	; 4ec6  ....EEUE....@A5@
	defb 000h,000h,0ech,090h,005h,000h,045h,024h,028h,082h,0a8h,08ah,007h,001h,0f7h,05dh	; 4ed6  ......E$(......]
	defb 032h,0abh,0bah,0ebh,055h,005h,055h,045h,00ah,00ah,0aah,00ah,000h,040h,049h,040h	; 4ee6  2...U.UE.....@I@
	defb 0a0h,009h,0e4h,000h,045h,074h,045h,024h,0a8h,0eah,0a8h,08ah,0f7h,05dh,0f7h,05dh	; 4ef6  ....EtE$.....].]
	defb 0bah,0fbh,0bah,0fbh,0f5h,0fdh,0f5h,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4f06  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4f16  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4f26  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4f36  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4f46  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4f56  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4f66  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4f76  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4f86  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4f96  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4fa6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4fb6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4fc6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4fd6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4fe6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4ff6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5006  ................
	defb 07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f6h,0ffh,0bfh,0ffh,0aah,0beh,0dfh,0dfh	; 5016  ................
	defb 0dfh,07dh,02ah,0fah,07eh,0abh,0b6h,0d7h,0dfh,0ffh,0feh,0afh,024h,0efh,0ffh,0ebh	; 5026  .}*.~.......$...
	defb 0fah,057h,057h,0d5h,075h,0bah,0aah,0beh,0bah,0f9h,0bdh,07bh,0e7h,07dh,0f7h,07dh	; 5036  .WW.u......{.}.}
	defb 0d6h,0ebh,0bah,0ebh,0bah,045h,055h,045h,0f9h,00ah,00ah,00ah,0f4h,040h,000h,040h	; 5046  .....EUE.....@.@
	defb 0e8h,000h,0a0h,000h,092h,024h,045h,024h,048h,08ah,0a8h,08ah,0e0h,05dh,0f7h,05dh	; 5056  .....$E$H....].]
	defb 079h,0ebh,0bah,0ebh,09ch,045h,055h,045h,06bh,00ah,00ah,00ah,0b4h,040h,000h,040h	; 5066  y....EUEk....@.@
	defb 050h,080h,0a0h,000h,0a3h,002h,045h,024h,0d0h,06ch,0a8h,08ah,066h,0f8h,0f7h,05dh	; 5076  P.....E$.l..f..]
	defb 054h,0b4h,0bah,0fbh,0bbh,02bh,0f5h,0fdh,0a4h,0ddh,0ffh,0ffh,0dah,0bfh,0ffh,0ffh	; 5086  T....+..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5096  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 50a6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 50b6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 50c6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 50d6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 50e6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 50f6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5106  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5116  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5126  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5136  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5146  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5156  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5166  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5176  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5186  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5196  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 51a6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 51b6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 51c6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 51d6  ................
	defb 0ffh,0ffh,0ffh,0fbh,0ffh,0ffh,0ffh,0d5h,0ffh,0ffh,0ffh,03ah,0ffh,0ffh,0feh,091h	; 51e6  ...........:....
	defb 0ffh,0ffh,0fdh,020h,0ffh,0ffh,0f9h,08eh,0ffh,0ffh,0f4h,07fh,0ffh,0ffh,0ebh,0fbh	; 51f6  ... ............
	defb 0ffh,0ffh,0f7h,0fbh,0ffh,0ffh,0a7h,0f6h,0ffh,0ffh,0d2h,036h,0ffh,0fbh,04ch,0f5h	; 5206  ...........6..L.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5216  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5226  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5236  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5246  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0dah,0ffh,0ffh,0ffh,0adh,057h,0ffh,0ffh	; 5256  .............W..
	defb 0d2h,0bah,0bfh,0ffh,000h,055h,057h,0ffh,064h,083h,0abh,0ffh,012h,011h,057h,0ffh	; 5266  .....UW.d.....W.
	defb 060h,044h,038h,07fh,002h,0a0h,0c2h,0ffh,010h,041h,015h,0dfh,066h,088h,003h,025h	; 5276  `D8......A..f..%
	defb 09bh,020h,096h,0deh,0f9h,0d6h,005h,039h,0b1h,0aah,04ah,076h,0b3h,0d2h,030h,0e5h	; 5286  . .....9..Jv..0.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5296  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 52a6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 52b6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 52c6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 52d6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh	; 52e6  ................
	defb 0ffh,0ffh,07fh,0ffh,0ffh,0ffh,07fh,0ffh,0e5h,0feh,07fh,0efh,0beh,0feh,0ffh,0cfh	; 52f6  ................
	defb 06fh,0fdh,07fh,09fh,0d5h,0f8h,0ffh,03fh,0aah,0f1h,0fch,07fh,045h,0eah,0f2h,0ffh	; 5306  o......?....E...
	defb 075h,0e3h,089h,0edh,0efh,0b7h,017h,0edh,0ffh,022h,093h,0ebh,0fch,0e7h,008h,0ebh	; 5316  u........"......
	defb 0fbh,06fh,0a6h,0edh,0e4h,0adh,042h,075h,0cbh,0fah,0a9h,077h,0ffh,0ffh,0f5h,07fh	; 5326  .o....Bu...w....
	defb 0eah,0afh,0efh,0bah,055h,075h,07fh,0fdh,0b7h,0f3h,07ah,037h,0fah,0fbh,0e0h,07ah	; 5336  ....Uu....z7...z
	defb 0d7h,0d6h,000h,0d7h,08ah,08ah,0eah,0fah,014h,014h,01ch,094h,080h,080h,003h,080h	; 5346  ................
	defb 040h,001h,040h,001h,08ah,048h,08ah,048h,051h,015h,051h,015h,0eeh,0bbh,0eeh,0bbh	; 5356  @.@..H.HQ.Q.....
	defb 075h,0d7h,075h,0d7h,0aah,08ah,0aah,08ah,014h,014h,014h,014h,000h,080h,000h,080h	; 5366  u.u.............
	defb 040h,001h,040h,001h,08ah,048h,08ah,048h,051h,015h,051h,015h,0eeh,0bbh,0eeh,0bbh	; 5376  @.@..H.HQ.Q.....
	defb 075h,0f7h,075h,0f7h,0ebh,0fbh,0ebh,0fbh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5386  u.u.............
	defb 0b3h,035h,06dh,0dah,067h,024h,049h,0f5h,067h,067h,047h,0a2h,066h,06dh,0e7h,0d0h	; 5396  .5m.g$I.ggG.fm..
	defb 066h,04ch,0f9h,06ah,07eh,04ch,0e3h,051h,0ffh,0c9h,081h,064h,0ffh,0e9h,01eh,0b9h	; 53a6  fL.j~L.Q...d....
	defb 0feh,0ffh,0ffh,0fbh,055h,07fh,075h,07fh,0b7h,0f9h,07ah,0f7h,0fah,0d2h,0eeh,0fah	; 53b6  ....U.u...z.....
	defb 0d7h,037h,075h,0d7h,088h,002h,0aah,08ah,017h,094h,0d4h,014h,080h,0e7h,080h,080h	; 53c6  .7u.............
	defb 040h,01dh,040h,001h,08ah,048h,08ah,048h,051h,015h,051h,015h,0eeh,0bbh,0eeh,0bbh	; 53d6  @.@..H.HQ.Q.....
	defb 075h,0d7h,075h,0d7h,0aah,08ah,0aah,08ah,014h,014h,014h,014h,000h,080h,000h,080h	; 53e6  u.u.............
	defb 040h,001h,040h,001h,08ah,048h,08ah,048h,051h,015h,051h,015h,0eeh,0bbh,0eeh,0bbh	; 53f6  @.@..H.HQ.Q.....
	defb 075h,0f7h,075h,0f7h,0ebh,0fbh,0ebh,0fbh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5406  u.u.............
	defb 013h,005h,085h,0ebh,004h,02bh,0efh,0f7h,041h,045h,057h,0feh,010h,09bh,0bfh,07fh	; 5416  .....+..AEW.....
	defb 002h,0bdh,0a7h,0dfh,048h,099h,003h,0eeh,071h,0c2h,035h,0b5h,0ffh,0f7h,07bh,0ffh	; 5426  ....H...q.5...{.
	defb 0ffh,0ffh,0ffh,0aah,055h,07fh,0fdh,07dh,0b7h,0f3h,07ah,0f7h,0fah,0fbh,0eeh,0fah	; 5436  ....U..}..z.....
	defb 0d7h,0d7h,075h,0d7h,08ah,08ah,0aah,08ah,014h,014h,014h,014h,080h,080h,000h,080h	; 5446  ..u.............
	defb 040h,001h,040h,001h,08ah,048h,08ah,048h,051h,015h,051h,015h,0eeh,0bbh,0eeh,0bbh	; 5456  @.@..H.HQ.Q.....
	defb 075h,0d7h,075h,0d7h,0aah,08ah,0aah,08ah,014h,014h,014h,014h,000h,080h,000h,080h	; 5466  u.u.............
	defb 040h,001h,040h,001h,08ah,048h,08ah,048h,051h,015h,051h,015h,0eeh,0bbh,0eeh,0bbh	; 5476  @.@..H.HQ.Q.....
	defb 075h,0f7h,075h,0f7h,0ebh,0fbh,0ebh,0fbh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5486  u.u.............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5496  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 54a6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh	; 54b6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,094h,0ffh,0ffh,0feh,080h	; 54c6  ................
	defb 0ffh,0ffh,0f8h,001h,0ffh,0ffh,0fah,048h,0ffh,0ffh,0f1h,015h,0ffh,0ffh,0eeh,0bbh	; 54d6  .......H........
	defb 0ffh,0ffh,075h,0d7h,0ffh,0feh,0aah,08ah,0ffh,0f4h,014h,014h,0ffh,080h,000h,080h	; 54e6  ..u.............
	defb 0f8h,001h,040h,001h,0fah,048h,08ah,048h,051h,015h,051h,015h,0eeh,0bbh,0eeh,0bbh	; 54f6  ..@..H.HQ.Q.....
	defb 075h,0f7h,075h,0f7h,0ebh,0fbh,0ebh,0fbh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5506  u.u.............
	defb 0dfh,0ffh,0ffh,0f7h,0bdh,0efh,0b2h,0d3h,095h,05ah,055h,07bh,0afh,0e4h,0abh,03bh	; 5516  .........ZU{...;
	defb 07dh,0afh,0f7h,0d5h,02bh,034h,092h,049h,07eh,0fbh,0efh,0beh,055h,055h,057h,056h	; 5526  }...+4.I~...UUWV
	defb 0eah,0aeh,0afh,0aah,055h,075h,055h,07ch,0b7h,0f3h,07ah,0f6h,0fah,0fbh,0eeh,0fah	; 5536  ....UuU|..z.....
	defb 0d7h,0d7h,075h,0d7h,08ah,08ah,0aah,08ah,014h,014h,014h,014h,080h,080h,000h,080h	; 5546  ..u.............
	defb 040h,001h,040h,001h,08ah,048h,08ah,048h,051h,015h,051h,015h,0eeh,0bbh,0eeh,0bbh	; 5556  @.@..H.HQ.Q.....
	defb 075h,0d7h,075h,0d7h,0aah,08ah,0aah,08ah,014h,014h,014h,014h,000h,080h,000h,080h	; 5566  u.u.............
	defb 040h,001h,040h,001h,08ah,048h,08ah,048h,051h,015h,051h,015h,0eeh,0bbh,0eeh,0bbh	; 5576  @.@..H.HQ.Q.....
	defb 075h,0f7h,075h,0f7h,0ebh,0fbh,0ebh,0fbh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5586  u.u.............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5596  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh	; 55a6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,03fh,0ffh,0ffh,0feh,0afh,0ffh,0ffh,0fch	; 55b6  ........?.......
	defb 057h,0ffh,0ffh,0cbh,0d1h,0ffh,0fdh,032h,044h,0ffh,0fah,094h,090h,03fh,0e6h,080h	; 55c6  W......2D....?..
	defb 04ah,0afh,028h,001h,082h,054h,0eah,048h,055h,07ah,0d1h,015h,0eeh,016h,0aeh,0bbh	; 55d6  J.(..T.HUz......
	defb 075h,0cdh,075h,0d7h,0aah,0a2h,0aah,08ah,014h,000h,014h,014h,000h,080h,000h,080h	; 55e6  u.u.............
	defb 040h,001h,040h,001h,08ah,048h,08ah,048h,051h,015h,051h,015h,0eeh,0bbh,0eeh,0bbh	; 55f6  @.@..H.HQ.Q.....
	defb 075h,0f7h,075h,0f7h,0ebh,0fbh,0ebh,0fbh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5606  u.u.............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5616  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh	; 5626  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,03fh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh	; 5636  ........?.......
	defb 05fh,0ffh,0ffh,0ffh,0dfh,0ffh,0ffh,0ffh,047h,0ffh,0ffh,0ffh,090h,0ffh,0ffh,0ffh	; 5646  _.......G.......
	defb 04ah,0ffh,0ffh,0ffh,082h,07fh,0ffh,0ffh,055h,07fh,0ffh,0ffh,0eeh,01fh,0ffh,0ffh	; 5656  J.......U.......
	defb 075h,0cfh,0ffh,0ffh,0aah,0a2h,0ffh,0ffh,014h,000h,07fh,0ffh,000h,080h,01fh,0ffh	; 5666  u...............
	defb 040h,001h,04fh,0ffh,08ah,048h,08fh,0ffh,051h,015h,051h,0ffh,0eeh,0bbh,0eeh,0ffh	; 5676  @.O..H..Q.Q.....
	defb 075h,0f7h,075h,0ffh,0ebh,0fbh,0ebh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5686  u.u.............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fah,033h,0ffh,0ffh,0f0h,001h,0ffh	; 5696  ..........3.....
	defb 0ffh,0e0h,001h,0ffh,0ffh,0c0h,000h,07fh,0ffh,0c0h,000h,03fh,0ffh,000h,000h,01fh	; 56a6  ...........?....
	defb 0ffh,000h,000h,01fh,0feh,000h,000h,00fh,0fch,000h,000h,00fh,0fch,000h,000h,00fh	; 56b6  ................
	defb 0f8h,000h,000h,00fh,0f8h,000h,000h,007h,0f8h,000h,000h,007h,0f8h,000h,000h,007h	; 56c6  ................
	defb 0fch,000h,000h,003h,0fch,000h,000h,003h,0fch,000h,000h,003h,0fch,000h,000h,003h	; 56d6  ................
	defb 0fch,000h,000h,007h,0f8h,000h,000h,00fh,0f0h,000h,000h,00fh,0f0h,000h,000h,00fh	; 56e6  ................
	defb 0f8h,000h,000h,007h,0f8h,002h,040h,007h,0fch,000h,080h,007h,0fch,052h,08ah,027h	; 56f6  ......@......R.'
	defb 0fch,051h,092h,04fh,0f8h,089h,011h,04fh,0f1h,0ddh,029h,08fh,0c6h,0b7h,0dbh,06fh	; 5706  .Q.O...O..)....o
	defb 0ffh,0dfh,0ffh,0ffh,0fbh,0bfh,0ffh,0ffh,0efh,07fh,0ffh,0ffh,0bdh,07fh,0ffh,0ffh	; 5716  ................
	defb 0fah,0ffh,0ffh,0ffh,0f6h,07fh,0ffh,0ffh,0bbh,087h,0ffh,0ffh,077h,078h,000h,000h	; 5726  ............wx..
	defb 09ah,0afh,0ffh,0afh,06dh,0f7h,0f7h,07fh,0feh,079h,0ffh,0fdh,0adh,0eeh,0efh,0ffh	; 5736  ....m....y......
	defb 0d7h,0f3h,07eh,0efh,056h,0a9h,0bfh,0f7h,06bh,054h,06fh,0ffh,093h,0e7h,093h,0ffh	; 5746  ..~.V...kTo.....
	defb 021h,051h,0f8h,03fh,085h,0bah,037h,0e3h,02ah,0d3h,09fh,05fh,051h,08ch,026h,086h	; 5756  !Q.?..7.*.._Q.&.
	defb 0adh,093h,01ch,0eeh,05eh,0c8h,086h,05dh,005h,061h,073h,037h,000h,03ch,0a8h,0c3h	; 5766  ....^..].as7.<..
	defb 004h,00fh,00fh,0feh,081h,003h,0c5h,09ch,014h,050h,073h,048h,09ah,0ach,038h,00ch	; 5776  .........PsH..8.
	defb 0f7h,056h,087h,0c7h,05eh,0ebh,0e9h,061h,0ffh,0ffh,0f4h,0bch,0ffh,0ffh,0ffh,0ffh	; 5786  .V..^..a........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5796  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 57a6  ................
	defb 0ffh,07ch,0ffh,0bfh,0f7h,0fbh,0f7h,0feh,0ffh,0ffh,08fh,0f9h,0deh,07fh,0ffh,0ffh	; 57b6  .|..............
	defb 0bdh,0ffh,0feh,07fh,0ffh,0f3h,0ffh,0f8h,0ffh,0ffh,0bfh,0ffh,0f3h,0ffh,0ffh,0dfh	; 57c6  ................
	defb 0ffh,0efh,0fbh,0ffh,0ffh,0ffh,0fch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0dfh,0fbh	; 57d6  ................
	defb 047h,0cfh,0ffh,0ffh,0f9h,0f3h,0efh,0ffh,011h,0cdh,05ch,0f0h,08fh,00ah,001h,058h	; 57e6  G.........\....X
	defb 0d7h,0b0h,0f3h,0f1h,043h,003h,0ach,0c3h,0b0h,0c5h,04ah,020h,058h,00eh,0b6h,007h	; 57f6  ....C.....J X...
	defb 016h,05fh,0f8h,01ch,0adh,02fh,0c0h,02bh,072h,002h,010h,03ch,02bh,098h,046h,0ffh	; 5806  ._.../.+r..<+.F.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5816  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 5826  ................
	defb 0feh,0f3h,0f7h,0d7h,0cfh,0feh,0feh,0ffh,0ffh,0f7h,0ffh,0ffh,0feh,07fh,0bbh,0f3h	; 5836  ................
	defb 0f7h,0fbh,0ffh,0ffh,0ffh,0ffh,0cfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0bfh,0ffh,077h	; 5846  ...............w
	defb 0ffh,0fbh,0dfh,0ffh,0efh,0ffh,0ffh,0fdh,0ffh,0ffh,0f3h,0dfh,0ffh,0ffh,0ffh,0ffh	; 5856  ................
	defb 0ffh,0b9h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,00fh,00fh,0edh,0c0h,0f2h,05fh,0ffh,03ch	; 5866  ............._.<
	defb 0a8h,000h,040h,056h,0f0h,0f2h,001h,0fch,0c1h,058h,03ch,070h,08bh,0f0h,0cbh,000h	; 5876  ..@V.....X<p....
	defb 0e1h,0c1h,0b6h,081h,053h,00bh,0d9h,088h,0b0h,007h,0ffh,010h,0c0h,042h,078h,002h	; 5886  ....S........Bx.

; ----------------------------------------------------------------------
; DATOS dibujos: Con su mascara
;   0x5896..0x9d56  (17600 bytes)
DATA_dibujos:
	defb 0ffh,000h,0ffh,0feh,0ffh,000h,0ffh,001h,0ffh,0ffh,0ffh,000h,0ffh,001h,0c3h,0c3h	; 5896  ................
	defb 0ffh,080h,0ffh,001h,0adh,0adh,0ffh,080h,0ffh,001h,09bh,09bh,0ffh,080h,0ffh,001h	; 58a6  ................
	defb 0a3h,0a3h,0ffh,000h,0ffh,001h,0e3h,0e3h,0ffh,03ch,0ffh,003h,0dfh,0dfh,0ffh,07ch	; 58b6  .........<.....|
	defb 0ffh,003h,0a7h,0a7h,0e7h,0e4h,0ffh,003h,013h,013h,0c7h,0c4h,0ffh,003h,013h,013h	; 58c6  ................
	defb 08fh,08ch,0ffh,003h,063h,063h,0dfh,0dch,0ffh,003h,093h,093h,07fh,078h,0ffh,003h	; 58d6  ....cc.......x..
	defb 0ceh,0ceh,0ffh,0f0h,0ffh,003h,0e5h,0e5h,0ffh,080h,0ffh,003h,071h,071h,0ffh,080h	; 58e6  ............qq..
	defb 0ffh,003h,019h,019h,0ffh,080h,0ffh,003h,0afh,0afh,0ffh,080h,0ffh,003h,057h,057h	; 58f6  ..............WW
	defb 0ffh,080h,0ffh,003h,0abh,0abh,0ffh,000h,0ffh,003h,053h,053h,0ffh,000h,0feh,006h	; 5906  ..........SS....
	defb 09fh,09fh,0ffh,000h,0fdh,00dh,0f7h,0f7h,0ffh,000h,0ffh,00fh,023h,023h,0ffh,000h	; 5916  ............##..
	defb 0feh,00eh,073h,073h,0ffh,000h,0fch,01ch,073h,073h,0ffh,080h,0fah,03ah,0f3h,0f3h	; 5926  ..ss....ss...:..
	defb 0ffh,080h,0f1h,031h,0fdh,0fdh,0ffh,080h,0f3h,033h,0f9h,099h,0ffh,080h,0f3h,033h	; 5936  ...1.....3.....3
	defb 0f9h,099h,0ffh,0c0h,0f1h,031h,0f8h,098h,0ffh,0e0h,0ffh,03fh,0fah,09ah,07fh,060h	; 5946  .....1.....?...`
	defb 0ffh,000h,0ffh,01fh,0ffh,0e0h,0ffh,000h,0f8h,038h,07fh,070h,0ffh,000h,0f5h,035h	; 5956  .........8.p...5
	defb 0bfh,0b0h,0ffh,000h,0f3h,033h,07fh,070h,0ffh,000h,0f4h,034h,07fh,060h,0ffh,000h	; 5966  .....3.p...4.`..
	defb 0fch,03ch,07fh,06fh,0ffh,000h,0fbh,01bh,0ffh,0ffh,0ffh,000h,0fah,03ah,079h,079h	; 5976  .<.o.........:yy
	defb 0ffh,000h,0f1h,071h,031h,031h,0ffh,000h,0e3h,063h,023h,023h,0ffh,000h,0eeh,06eh	; 5986  ...q11...c##...n
	defb 037h,037h,0ffh,000h,0f2h,072h,05fh,05eh,0ffh,000h,0f2h,032h,0bfh,0bch,0ffh,000h	; 5996  77...r_^...2....
	defb 0f9h,039h,07fh,078h,0ffh,000h,0fch,03ch,0ffh,0f0h,0ffh,000h,0fch,01ch,0bfh,0b0h	; 59a6  .9.x...<........
	defb 0ffh,000h,0fbh,03bh,0bfh,0b0h,0ffh,000h,0f7h,077h,07fh,070h,0ffh,000h,0e8h,0e8h	; 59b6  ...;.....w.p....
	defb 0bfh,0b0h,0ffh,001h,0dah,0dah,03fh,038h,0ffh,003h,0bdh,0bdh,07fh,078h,0ffh,003h	; 59c6  ......?8.....x..
	defb 07dh,07dh,0dfh,0d8h,0ffh,003h,0feh,0eeh,0dfh,0d8h,0ffh,003h,0fch,0cch,09fh,098h	; 59d6  }}..............
	defb 0ffh,000h,0fch,03ch,0bfh,0b8h,0ffh,000h,0fdh,07dh,07fh,070h,0ffh,000h,0ebh,06bh	; 59e6  ...<.....}.p...k
	defb 0ffh,0e0h,0ffh,000h,0e9h,069h,0ffh,0c0h,0ffh,000h,0f3h,073h,0ffh,080h,0ffh,000h	; 59f6  .....i.....s....
	defb 0f3h,073h,0ffh,080h,0ffh,000h,0f9h,019h,0ffh,0c0h,0ffh,000h,0fch,01ch,0ffh,0c0h	; 5a06  .s..............
	defb 0ffh,000h,0ffh,0fch,0ffh,000h,0ffh,003h,0ffh,0feh,0ffh,000h,0ffh,003h,087h,087h	; 5a16  ................
	defb 0ffh,000h,0ffh,003h,05bh,05bh,0ffh,000h,0ffh,003h,037h,037h,0ffh,000h,0ffh,003h	; 5a26  ....[[....77....
	defb 047h,046h,0ffh,000h,0ffh,003h,0c7h,0c6h,0ffh,000h,0ffh,003h,0bfh,0bfh,0ffh,0c0h	; 5a36  GF..............
	defb 0ffh,007h,04fh,04fh,0ffh,0c0h,0ffh,007h,024h,024h,0ffh,0c0h,0feh,00eh,028h,028h	; 5a46  ..OO....$$....((
	defb 0ffh,0c0h,0ffh,00fh,0b1h,0b1h,0ffh,0c0h,0fch,00ch,05bh,05bh,0ffh,080h,0fch,00ch	; 5a56  ..........[[....
	defb 0efh,0efh,0ffh,000h,0fch,00ch,0d7h,0d7h,0ffh,080h,0fch,00ch,0a5h,0a5h,0ffh,0c0h	; 5a66  ................
	defb 0fch,00eh,0cch,0cch,0ffh,0c0h,0feh,00eh,04fh,04fh,0ffh,0c0h,0fdh,01fh,0b7h,0b7h	; 5a76  ........OO......
	defb 0ffh,080h,0fbh,03bh,08bh,08bh,0ffh,000h,0f7h,077h,0e3h,0e3h,0ffh,000h,0efh,0efh	; 5a86  ...;.....w......
	defb 0d5h,0d5h,0ffh,080h,0dfh,0ddh,0e3h,0e3h,0ffh,080h,0bfh,0b9h,09fh,099h,0ffh,080h	; 5a96  ................
	defb 0ffh,0f3h,0d9h,0d9h,0ffh,080h,0ffh,0e3h,039h,039h,0ffh,0c0h,0ffh,003h,03ch,03ch	; 5aa6  ........99....<<
	defb 0ffh,0c0h,0ffh,007h,07ch,07ch,0ffh,0c0h,0feh,006h,0fch,0fch,0ffh,0f0h,0feh,006h	; 5ab6  ....||..........
	defb 07eh,07eh,07fh,078h,0feh,006h,07eh,07eh,01fh,018h,0feh,006h,01eh,01eh,0bfh,0b0h	; 5ac6  ~~.x..~~........
	defb 0ffh,000h,0ffh,0fch,0ffh,000h,0ffh,001h,0ffh,0feh,0ffh,000h,0ffh,001h,0d7h,0d7h	; 5ad6  ................
	defb 0ffh,000h,0ffh,001h,08fh,08fh,0ffh,000h,0ffh,001h,0d3h,0d3h,0ffh,000h,0ffh,003h	; 5ae6  ................
	defb 0b7h,0b7h,0ffh,000h,0ffh,007h,0cbh,0cbh,0ffh,03ch,0feh,00eh,07fh,07eh,0ffh,07ch	; 5af6  .........<...~.|
	defb 0fdh,01dh,0d7h,0d6h,0e7h,0e4h,0fah,01ah,097h,097h,0c7h,0c4h,0fch,01ch,093h,093h	; 5b06  ................
	defb 08fh,08ch,0fch,00ch,0e3h,0e3h,0dfh,0dch,0feh,01eh,095h,095h,07fh,078h,0f9h,039h	; 5b16  .............x.9
	defb 0ceh,0ceh,0ffh,0f0h,0f3h,033h,0e5h,0e5h,0ffh,0e0h,0f5h,035h,051h,051h,0ffh,0c0h	; 5b26  .....3.....5QQ..
	defb 0f9h,039h,019h,019h,0ffh,080h,0ffh,03fh,0afh,0afh,0ffh,080h,0ffh,01fh,057h,057h	; 5b36  .9.....?......WW
	defb 0ffh,080h,0ffh,003h,0abh,0abh,0ffh,000h,0ffh,007h,053h,053h,0ffh,000h,0feh,00eh	; 5b46  ..........SS....
	defb 09fh,09fh,0ffh,000h,0fdh,00dh,0f7h,0f7h,0ffh,000h,0ffh,00fh,023h,023h,0ffh,000h	; 5b56  ............##..
	defb 0feh,00eh,073h,073h,0ffh,000h,0fch,01ch,073h,073h,0ffh,000h,0fah,03ah,0f3h,0f3h	; 5b66  ..ss....ss...:..
	defb 0ffh,080h,0f1h,031h,0fdh,0fdh,0ffh,080h,0f3h,033h,0f9h,099h,0ffh,080h,0f3h,033h	; 5b76  ...1.....3.....3
	defb 0f9h,099h,0ffh,0c0h,0f1h,031h,0f8h,098h,0ffh,0e0h,0ffh,03fh,0fah,09ah,07fh,060h	; 5b86  .....1.....?...`
	defb 0ffh,000h,0ffh,00fh,0ffh,0e0h,0ffh,000h,0fdh,01dh,07fh,070h,0ffh,000h,0f8h,018h	; 5b96  ...........p....
	defb 0ffh,0f0h,0ffh,000h,0fdh,01dh,03fh,030h,0ffh,000h,0fbh,01bh,07fh,070h,0ffh,000h	; 5ba6  ......?0.....p..
	defb 0fch,03ch,0bfh,0bfh,0ffh,000h,0ffh,07fh,0ffh,0ffh,0ffh,000h,0e5h,0e5h,079h,079h	; 5bb6  .<............yy
	defb 0ffh,001h,0d9h,0d9h,031h,031h,0ffh,001h,0abh,0abh,023h,023h,0ffh,001h,0cdh,0cdh	; 5bc6  ....11....##....
	defb 077h,077h,0ffh,001h,0c9h,0c9h,05fh,05eh,0ffh,000h,0eah,0eah,0bfh,0bch,0ffh,000h	; 5bd6  ww...._^........
	defb 0f9h,0f9h,05fh,058h,0ffh,001h,0cch,0cch,0bfh,0b8h,0ffh,001h,09ch,09ch,0bfh,0b0h	; 5be6  .._X............
	defb 0ffh,001h,0abh,0abh,0ffh,0f0h,0ffh,001h,0d7h,0d7h,07fh,070h,0ffh,000h,0e8h,0e8h	; 5bf6  ...........p....
	defb 0bfh,0b0h,0ffh,001h,0dah,0dah,03fh,038h,0ffh,003h,0bdh,0bdh,07fh,07ch,0ffh,003h	; 5c06  ......?8.....|..
	defb 07dh,07dh,0dfh,0dch,0ffh,003h,0feh,0eeh,0dfh,0dch,0ffh,003h,0fch,0cch,09fh,09ch	; 5c16  }}..............
	defb 0ffh,000h,0fch,01ch,0bfh,0b8h,0ffh,000h,0fdh,01dh,07fh,070h,0ffh,000h,0fbh,03bh	; 5c26  ...........p...;
	defb 0ffh,0e0h,0ffh,000h,0f9h,039h,0ffh,0c0h,0ffh,000h,0f3h,033h,0ffh,080h,0ffh,000h	; 5c36  .....9.....3....
	defb 0f3h,033h,0ffh,0c0h,0ffh,000h,0f9h,039h,0ffh,0c0h,0ffh,000h,0fch,01ch,0ffh,0c0h	; 5c46  .3.....9........
	defb 0ffh,000h,0ffh,0fch,0ffh,000h,0ffh,001h,0ffh,0feh,0ffh,000h,0ffh,001h,0d7h,0d7h	; 5c56  ................
	defb 0ffh,000h,0ffh,001h,08fh,08fh,0ffh,000h,0ffh,001h,0d3h,0d3h,0ffh,000h,0ffh,003h	; 5c66  ................
	defb 0b7h,0b7h,0ffh,000h,0ffh,007h,0cbh,0cbh,0ffh,000h,0ffh,00fh,0ffh,0ffh,0ffh,080h	; 5c76  ................
	defb 0feh,01eh,057h,057h,0ffh,0c0h,0fdh,01dh,0a4h,0a4h,0ffh,0c0h,0fbh,01bh,028h,028h	; 5c86  ..WW..........((
	defb 0ffh,0c0h,0fdh,01dh,0b1h,0b1h,0ffh,0c0h,0feh,01eh,05bh,05bh,0ffh,080h,0feh,00eh	; 5c96  ..........[[....
	defb 0edh,0edh,0ffh,080h,0feh,01eh,0d1h,0d1h,0ffh,080h,0feh,01eh,0abh,0abh,0ffh,0c0h	; 5ca6  ................
	defb 0fah,01ah,0c4h,0c4h,0ffh,0c0h,0fah,01ah,04fh,04fh,0ffh,0c0h,0fdh,03dh,0b7h,0b7h	; 5cb6  ........OO...=..
	defb 0ffh,080h,0fbh,07bh,08bh,08bh,0ffh,000h,0f7h,0f7h,0e3h,0e3h,0ffh,080h,0efh,0efh	; 5cc6  ...{............
	defb 0d5h,0d5h,0ffh,080h,0dfh,0ddh,0e3h,0e3h,0ffh,080h,0bfh,0b9h,09bh,09bh,0ffh,080h	; 5cd6  ................
	defb 0ffh,0f3h,0d9h,0d9h,0ffh,080h,0ffh,0e3h,039h,039h,0ffh,0c0h,0ffh,003h,03ch,03ch	; 5ce6  ........99....<<
	defb 0ffh,0c0h,0ffh,007h,07ch,07ch,0ffh,0e0h,0feh,006h,0fch,0fch,0ffh,0f8h,0feh,006h	; 5cf6  ....||..........
	defb 07eh,07eh,07fh,078h,0feh,006h,07eh,07eh,01fh,018h,0feh,006h,01eh,01eh,0bfh,0b8h	; 5d06  ~~.x..~~........
	defb 0ffh,001h,0ffh,0f0h,0ffh,000h,0ffh,003h,0ffh,0f8h,0ffh,000h,0ffh,007h,01fh,01ch	; 5d16  ................
	defb 0ffh,000h,0feh,00eh,0afh,0ach,0ffh,000h,0fch,00ch,05fh,05ch,0ffh,000h,0feh,00eh	; 5d26  .........._\....
	defb 08fh,088h,0ffh,000h,0fdh,01dh,09fh,098h,0ffh,000h,0f8h,018h,0ffh,0f8h,0ffh,000h	; 5d36  ................
	defb 0fdh,01dh,05fh,058h,0ffh,000h,0feh,00eh,05fh,05ch,0ffh,000h,0feh,006h,06fh,06eh	; 5d46  .._X...._\....on
	defb 0ffh,000h,0ffh,007h,097h,096h,0ffh,000h,0feh,006h,057h,056h,0ffh,000h,0ffh,007h	; 5d56  ..........WV....
	defb 03fh,03eh,0ffh,000h,0ffh,00fh,09fh,09eh,0ffh,000h,0fdh,00dh,047h,046h,0ffh,000h	; 5d66  ?>..........GF..
	defb 0fch,00ch,067h,066h,0ffh,000h,0feh,00eh,05fh,05eh,0ffh,000h,0fdh,00dh,01fh,01eh	; 5d76  ..gf...._^......
	defb 0ffh,000h,0feh,00eh,02fh,02ch,0ffh,000h,0feh,006h,04fh,04ch,0ffh,000h,0feh,006h	; 5d86  ..../,....OL....
	defb 07fh,07ch,0ffh,000h,0ffh,00fh,0dfh,0dch,0ffh,000h,0fch,01ch,08fh,08ch,0ffh,000h	; 5d96  .|..............
	defb 0f9h,039h,0cfh,0cch,0ffh,000h,0f1h,071h,0cfh,0ceh,0ffh,000h,0ebh,0ebh,0cfh,0ceh	; 5da6  .9.....q........
	defb 0ffh,000h,0c7h,0c7h,0f7h,0f6h,0ffh,000h,0cfh,0ceh,0e7h,066h,0ffh,000h,0cfh,0ceh	; 5db6  ...........f....
	defb 0e7h,067h,0ffh,000h,0c7h,0c6h,0e3h,063h,0ffh,080h,0ffh,0feh,0e9h,069h,0ffh,080h	; 5dc6  .g.....c.....i..
	defb 0ffh,000h,0ffh,03fh,0ffh,080h,0ffh,000h,0f1h,071h,0ffh,0c0h,0ffh,000h,0eah,0eah	; 5dd6  ...?.....q......
	defb 0ffh,0c0h,0ffh,000h,0c5h,0c5h,0ffh,0c0h,0ffh,000h,0e8h,0e8h,0ffh,080h,0ffh,001h	; 5de6  ................
	defb 0d9h,0d9h,0ffh,080h,0ffh,001h,08fh,08fh,0ffh,080h,0ffh,001h,0d5h,0d5h,0ffh,0c0h	; 5df6  ................
	defb 0ffh,000h,0e5h,0e5h,0ffh,0e0h,0ffh,000h,0efh,06fh,07fh,070h,0ffh,000h,0e4h,064h	; 5e06  .........o.p...d
	defb 0bfh,0b0h,0ffh,000h,0e4h,064h,0bfh,0b0h,0ffh,000h,0ebh,06bh,0ffh,0f0h,0ffh,000h	; 5e16  .....d.....k....
	defb 0e5h,065h,0ffh,0c0h,0ffh,000h,0f3h,073h,0ffh,080h,0ffh,000h,0f3h,073h,0ffh,080h	; 5e26  .e.....s.....s..
	defb 0ffh,000h,0efh,06fh,0ffh,0c0h,0ffh,000h,0edh,06dh,0ffh,0c0h,0ffh,000h,0e2h,062h	; 5e36  ...o.....m.....b
	defb 0ffh,0c0h,0ffh,000h,0e8h,068h,0ffh,0e0h,0ffh,000h,0f5h,075h,0ffh,0e0h,0ffh,000h	; 5e46  .....h.....u....
	defb 0f7h,037h,07fh,060h,0ffh,000h,0fbh,03bh,07fh,060h,0ffh,000h,0f2h,032h,07fh,060h	; 5e56  .7.`...;.`...2.`
	defb 0ffh,001h,0f2h,0f2h,0ffh,0e0h,0ffh,001h,0f5h,0f5h,0ffh,0c0h,0ffh,001h,0afh,0afh	; 5e66  ................
	defb 0ffh,080h,0ffh,001h,0a7h,0a7h,0ffh,000h,0ffh,001h,0cfh,0ceh,0ffh,000h,0ffh,001h	; 5e76  ................
	defb 0cfh,0ceh,0ffh,000h,0ffh,000h,0e7h,067h,0ffh,000h,0ffh,000h,0f3h,073h,0ffh,000h	; 5e86  .......g.....s..
	defb 0ffh,001h,0ffh,0f0h,0ffh,000h,0ffh,003h,0ffh,0f8h,0ffh,000h,0ffh,007h,01fh,01ch	; 5e96  ................
	defb 0ffh,000h,0feh,00eh,0afh,0ach,0ffh,000h,0fch,00ch,05fh,05ch,0ffh,000h,0feh,00eh	; 5ea6  .........._\....
	defb 08fh,088h,0ffh,000h,0fdh,01dh,09fh,098h,0ffh,000h,0f8h,018h,0ffh,0f8h,0ffh,000h	; 5eb6  ................
	defb 0fdh,01dh,05fh,058h,0ffh,000h,0feh,00eh,09fh,09ch,0ffh,000h,0fch,00ch,0efh,0eeh	; 5ec6  .._X............
	defb 0ffh,000h,0feh,01eh,097h,096h,0ffh,000h,0f9h,019h,057h,056h,0ffh,000h,0fbh,01bh	; 5ed6  ..........WV....
	defb 0bfh,0beh,0ffh,000h,0fbh,01bh,05fh,05fh,0ffh,000h,0fah,01ah,097h,097h,0ffh,000h	; 5ee6  ......__........
	defb 0fbh,01bh,033h,033h,0ffh,000h,0f9h,019h,03fh,03fh,0ffh,000h,0feh,01eh,0dfh,0deh	; 5ef6  ..33....??......
	defb 0ffh,000h,0feh,00eh,02fh,02ch,0ffh,000h,0ffh,007h,08fh,08ch,0ffh,000h,0ffh,003h	; 5f06  ..../,..........
	defb 057h,056h,0ffh,000h,0ffh,007h,08fh,08eh,0ffh,000h,0feh,006h,067h,066h,0ffh,000h	; 5f16  WV..........gf..
	defb 0ffh,00fh,067h,066h,0ffh,000h,0fch,00ch,0e7h,0e7h,0ffh,000h,0fch,00ch,0f3h,0f3h	; 5f26  ..gf............
	defb 0ffh,000h,0fdh,01dh,0f3h,0f3h,0ffh,000h,0fbh,01bh,0f3h,0f3h,0ffh,0c0h,0f9h,019h	; 5f36  ................
	defb 0f9h,0f9h,0ffh,0e0h,0f9h,019h,0f8h,0f8h,07fh,060h,0f8h,018h,07ah,07ah,0ffh,0c0h	; 5f46  .........`..zz..
	defb 0ffh,000h,0ffh,001h,0ffh,0ffh,0ffh,0f9h,002h,002h,007h,007h,000h,000h,001h,001h	; 5f56  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,088h,088h	; 5f66  ................
	defb 000h,000h,040h,040h,000h,000h,04bh,04bh,020h,020h,017h,016h,060h,060h,02fh,02ch	; 5f76  ..@@..KK  ..``/,
	defb 0b0h,0b0h,03fh,038h,050h,050h,07fh,070h,0b8h,0b8h,0ffh,0e0h,0f9h,079h,03fh,020h	; 5f86  ..?8PP.p.....y? 
	defb 0fch,01ch,07fh,060h,0feh,01eh,0dfh,0d8h,0e6h,026h,0bfh,0b0h,0efh,02fh,09fh,098h	; 5f96  ...`.....&.../..
	defb 0e1h,021h,0bfh,0b0h,0fah,01ah,0ffh,0e0h,0ffh,007h,0ffh,080h,0ffh,000h,0ffh,000h	; 5fa6  .!..............
	defb 0ffh,0a0h,0ffh,000h,05fh,05ch,0ffh,000h,023h,022h,0ffh,000h,0a9h,0a9h,0ffh,000h	; 5fb6  ...._\..#"......
	defb 08dh,08dh,0ffh,000h,000h,000h,0ffh,080h,001h,001h,07fh,040h,086h,086h,0ffh,0c0h	; 5fc6  ...........@....
	defb 08dh,08dh,07fh,040h,0cdh,0cdh,07fh,040h,0f6h,036h,0ffh,080h,0f9h,009h,0ffh,000h	; 5fd6  ...@...@.6......
	defb 0ffh,007h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5fe6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5ff6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6006  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,0ffh,081h,000h,000h,07fh,079h,000h,000h,007h,007h	; 6016  ...........y....
	defb 000h,000h,001h,001h,000h,000h,000h,000h,000h,000h,040h,040h,000h,000h,000h,000h	; 6026  ..........@@....
	defb 000h,000h,020h,020h,000h,000h,010h,010h,008h,008h,011h,011h,018h,018h,01bh,01bh	; 6036  ..  ............
	defb 0a8h,0a8h,00bh,00ah,05ch,05ch,00fh,00ch,0ech,0ech,00fh,008h,0fch,03ch,03fh,038h	; 6046  ....\\.......<?8
	defb 0feh,00eh,047h,046h,0fah,00ah,001h,001h,0f3h,013h,0c2h,0c2h,0f7h,017h,0ffh,03fh	; 6056  ..GF...........?
	defb 0f0h,010h,0ffh,081h,0fah,01ah,0ffh,080h,0ffh,007h,0ffh,0c0h,0ffh,000h,0ffh,000h	; 6066  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0a0h,0ffh,000h,05fh,05ch,0ffh,000h,023h,022h,0ffh,000h	; 6076  ........_\..#"..
	defb 0a9h,0a9h,0ffh,000h,08ch,08ch,0ffh,080h,001h,001h,07fh,040h,006h,006h,0ffh,0c0h	; 6086  ...........@....
	defb 00dh,00dh,07fh,040h,09dh,09dh,07fh,040h,0cbh,0cah,0ffh,080h,0efh,06eh,0ffh,000h	; 6096  ...@...@.....n..
	defb 0f3h,013h,0ffh,000h,0ffh,00eh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,010h,0ffh,000h	; 60a6  ................
	defb 0ffh,0e0h,0ffh,000h,03fh,038h,0ffh,000h,05fh,050h,0ffh,000h,03fh,020h,0ffh,000h	; 60b6  ....?8.._P..? ..
	defb 0ffh,0f0h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 60c6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,0ffh,006h,000h,000h,0fdh,0f5h,001h,001h,00ch,00ch	; 60d6  ................
	defb 000h,000h,002h,002h,000h,000h,002h,002h,000h,000h,000h,000h,000h,000h,000h,000h	; 60e6  ................
	defb 000h,000h,021h,021h,000h,000h,010h,010h,010h,010h,000h,000h,010h,010h,006h,006h	; 60f6  ..!!............
	defb 0a8h,0a8h,003h,003h,05eh,05eh,001h,001h,0ebh,0ebh,001h,001h,0fdh,03dh,0c0h,0c0h	; 6106  ....^^.......=..
	defb 0ffh,00fh,0e0h,0e0h,0fbh,00bh,0f9h,099h,0f1h,011h,0ffh,006h,0f7h,017h,0ffh,000h	; 6116  ................
	defb 0f0h,010h,0ffh,080h,0fah,01ah,0ffh,080h,0ffh,007h,0ffh,0c0h,0ffh,000h,0ffh,000h	; 6126  ................
	defb 0ffh,000h,0ffh,000h,0ffh,080h,0ffh,000h,07fh,070h,0ffh,000h,08fh,08eh,0ffh,000h	; 6136  .........p......
	defb 0a3h,0a2h,0ffh,000h,035h,035h,0ffh,000h,00fh,00fh,0ffh,000h,015h,015h,0ffh,000h	; 6146  ....55..........
	defb 035h,035h,0ffh,000h,02fh,02eh,0ffh,000h,0bfh,0b8h,0ffh,000h,09fh,09ch,0ffh,0d0h	; 6156  55../...........
	defb 0c7h,0c7h,0bfh,0b8h,0ffh,0ffh,017h,014h,001h,001h,02fh,028h,000h,000h,05fh,05ch	; 6166  ........../(.._\
	defb 00fh,00fh,0ffh,0f0h,0ffh,0f0h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6176  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6186  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6196  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 61a6  ................
	defb 0ffh,000h,0c6h,039h,0ffh,000h,0ffh,000h,0c0h,02fh,0ffh,000h,0ffh,000h,0c0h,035h	; 61b6  ...9...../.....5
	defb 0ffh,000h,0ffh,000h,0e0h,011h,0ffh,000h,0ffh,000h,0e0h,019h,0ffh,000h,0ffh,000h	; 61c6  ................
	defb 0f0h,00dh,0ffh,000h,0ffh,000h,0f8h,004h,0ffh,000h,0feh,001h,008h,0f4h,0ffh,000h	; 61d6  ................
	defb 0fch,003h,008h,015h,0ffh,000h,0f0h,00eh,008h,0b5h,0ffh,000h,0e0h,019h,018h,065h	; 61e6  ...............e
	defb 0ffh,000h,000h,0f6h,030h,0cdh,0feh,001h,000h,088h,060h,09ah,0fch,003h,000h,063h	; 61f6  ....0.....`....c
	defb 040h,0b5h,0fch,002h,001h,0beh,080h,07ah,0f8h,006h,000h,063h,000h,0c0h,0f0h,00ch	; 6206  @......z...c....
	defb 000h,000h,000h,001h,0c0h,038h,000h,0b2h,000h,029h,0c0h,022h,000h,01fh,000h,0c0h	; 6216  .....8...)."....
	defb 0c0h,024h,00fh,070h,080h,074h,0c0h,02bh,03fh,0c0h,0e0h,01fh,0c1h,02eh,0ffh,000h	; 6226  .$.p.t.+?.......
	defb 0ffh,000h,0c7h,038h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6236  ...8............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6246  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f0h,00fh,003h,0fch,0feh,001h,000h,0fah	; 6256  ................
	defb 000h,00bh,0c0h,03fh,000h,00bh,000h,0fch,080h,064h,000h,0fch,000h,003h,000h,0cbh	; 6266  ...?.....d......
	defb 000h,000h,000h,03ch,000h,05eh,000h,00eh,000h,000h,000h,001h,000h,040h,000h,003h	; 6276  ...<.^.......@..
	defb 000h,0ceh,000h,000h,000h,0c0h,000h,008h,000h,040h,000h,001h,000h,091h,000h,080h	; 6286  .........@......
	defb 000h,03fh,000h,088h,000h,002h,01fh,060h,000h,0c4h,000h,000h,03fh,0c0h,000h,0b0h	; 6296  .?.....`....?...
	defb 000h,013h,07fh,080h,000h,012h,001h,022h,0ffh,000h,000h,022h,001h,046h,0ffh,000h	; 62a6  ......."...".F..
	defb 000h,040h,003h,004h,0ffh,000h,000h,088h,003h,00ch,0ffh,000h,000h,018h,007h,088h	; 62b6  .@..............
	defb 0ffh,000h,000h,068h,007h,018h,0ffh,000h,000h,080h,00fh,010h,0ffh,000h,000h,002h	; 62c6  ...h............
	defb 007h,018h,0ffh,000h,000h,001h,003h,04ch,0ffh,000h,000h,000h,001h,006h,0fch,003h	; 62d6  .......L........
	defb 000h,020h,000h,033h,008h,0f6h,000h,08ch,000h,000h,000h,01dh,000h,0f8h,000h,0e7h	; 62e6  . .3............
	defb 000h,0f7h,0f0h,00fh,040h,0a0h,000h,089h,0ffh,000h,0c0h,03fh,000h,0cfh,0ffh,000h	; 62f6  ....@......?....
	defb 0ffh,000h,083h,064h,0ffh,000h,0ffh,000h,0c3h,03ch,0ffh,000h,0ffh,000h,0ffh,000h	; 6306  ...d.....<......
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6316  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6326  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6336  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6346  ................
	defb 0ffh,000h,0ffh,000h,0fch,003h,01fh,0e0h,0ffh,000h,0f8h,006h,01fh,020h,0ffh,000h	; 6356  ............. ..
	defb 0e0h,01dh,01fh,060h,0ffh,000h,0c0h,032h,03fh,0c0h,0feh,001h,000h,0edh,07fh,080h	; 6366  ...`...2?.......
	defb 0fch,003h,000h,011h,0ffh,000h,0f8h,006h,000h,0c7h,0fch,003h,0f8h,005h,003h,07ch	; 6376  ...............|
	defb 080h,07ch,0f0h,00ch,000h,0c7h,000h,0c8h,0e0h,018h,000h,000h,000h,001h,080h,071h	; 6386  .|.............q
	defb 000h,062h,000h,029h,080h,044h,000h,03fh,000h,0c0h,080h,048h,01fh,0e0h,080h,074h	; 6396  .b.).D.?...H...t
	defb 080h,057h,07fh,080h,0e0h,01fh,083h,05ch,0ffh,000h,0ffh,000h,08fh,070h,0ffh,000h	; 63a6  .W.....\.....p..
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 63b6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 63c6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 63d6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 63e6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 63f6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6406  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6416  ................
	defb 0f8h,007h,003h,0fch,0ffh,000h,0f0h,008h,000h,04bh,0ffh,000h,0f0h,009h,000h,0fdh	; 6426  .........K......
	defb 0feh,001h,000h,0f0h,000h,017h,000h,0feh,000h,001h,000h,0d0h,000h,000h,000h,0b0h	; 6436  ................
	defb 000h,0a5h,000h,03bh,000h,01fh,000h,000h,000h,0c9h,000h,040h,000h,011h,000h,024h	; 6446  ...;.......@...$
	defb 000h,000h,000h,080h,000h,00bh,000h,083h,000h,023h,000h,020h,000h,070h,000h,00eh	; 6456  .........#. .p..
	defb 000h,08ch,000h,018h,000h,079h,000h,0f8h,000h,0e7h,000h,0c7h,0f0h,00fh,040h,0a0h	; 6466  .....y........@.
	defb 000h,089h,0ffh,000h,0c0h,03fh,000h,0cfh,0ffh,000h,0ffh,000h,083h,064h,0ffh,000h	; 6476  .....?.......d..
	defb 0ffh,000h,0c3h,03ch,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6486  ...<............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6496  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 64a6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0feh,001h,00fh,0f0h,0ffh,000h,0fch,003h,00fh,010h	; 64b6  ................
	defb 0ffh,000h,0f0h,00eh,00fh,0b0h,0ffh,000h,0e0h,019h,01fh,060h,0ffh,000h,000h,0f6h	; 64c6  ...........`....
	defb 03fh,0c0h,0feh,001h,000h,088h,078h,087h,0fch,003h,000h,063h,070h,089h,0fch,002h	; 64d6  ?.....x....cp...
	defb 001h,0beh,080h,078h,0f8h,006h,000h,063h,000h,0c9h,0f0h,00ch,000h,000h,000h,009h	; 64e6  ...x...c........
	defb 0c0h,038h,000h,0b2h,000h,02ch,0c0h,022h,000h,01fh,000h,0c2h,0c0h,024h,00fh,070h	; 64f6  .8...,.".....$.p
	defb 080h,075h,0c0h,02bh,03fh,0c0h,0e0h,01fh,0c1h,02eh,0ffh,000h,0fch,002h,0c7h,038h	; 6506  .u.+?..........8
	defb 0ffh,000h,0f8h,004h,0ffh,000h,0ffh,000h,0f0h,009h,0ffh,000h,0ffh,000h,0f0h,008h	; 6516  ................
	defb 0ffh,000h,0ffh,000h,0f0h,008h,0ffh,000h,0ffh,000h,0f8h,004h,0ffh,000h,0ffh,000h	; 6526  ................
	defb 0fch,002h,0ffh,000h,0ffh,000h,0fch,002h,0ffh,000h,0ffh,000h,0feh,001h,0ffh,000h	; 6536  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6546  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6556  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6566  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6576  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6586  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,080h,0ffh,000h,0ffh,000h,01fh,0e0h	; 6596  ................
	defb 0ffh,000h,0ffh,000h,007h,038h,0ffh,000h,0ffh,000h,001h,006h,0ffh,000h,0ffh,000h	; 65a6  .....8..........
	defb 000h,091h,0ffh,000h,0ffh,000h,000h,040h,07fh,080h,0fch,003h,000h,024h,000h,07fh	; 65b6  .......@.....$..
	defb 008h,0f6h,000h,002h,000h,080h,000h,01dh,000h,058h,000h,067h,000h,0f7h,000h,080h	; 65c6  .........X.g....
	defb 000h,090h,000h,089h,000h,00ch,000h,02fh,000h,0cfh,000h,0f1h,000h,000h,003h,064h	; 65d6  ......./.......d
	defb 000h,010h,000h,0c0h,002h,0bdh,000h,03eh,000h,006h,000h,007h,000h,001h,000h,000h	; 65e6  .......>........
	defb 000h,03ah,000h,03eh,000h,003h,000h,0c7h,000h,0e5h,000h,0fch,007h,0b8h,0e0h,01eh	; 65f6  .:.>............
	defb 000h,00bh,03fh,0c0h,0feh,001h,003h,0fch,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6606  ..?.............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6616  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6626  ................
	defb 0ffh,000h,0c6h,039h,0ffh,000h,0ffh,000h,0c0h,02fh,0ffh,000h,0ffh,000h,0c0h,035h	; 6636  ...9...../.....5
	defb 0ffh,000h,0ffh,000h,0e0h,011h,0ffh,000h,0ffh,000h,0e0h,019h,0ffh,000h,0ffh,000h	; 6646  ................
	defb 0f0h,00dh,0ffh,000h,0ffh,000h,0f8h,004h,0ffh,000h,0ffh,000h,0f8h,004h,0ffh,000h	; 6656  ................
	defb 0feh,001h,008h,0f5h,0ffh,000h,0fch,003h,008h,015h,0ffh,000h,0f8h,006h,008h,0b5h	; 6666  ................
	defb 0ffh,000h,0f0h,00dh,010h,06dh,0ffh,000h,0f0h,00ah,020h,05ah,0ffh,000h,0e0h,01ah	; 6676  .....m.... Z....
	defb 000h,0f5h,0ffh,000h,0e0h,014h,000h,0fah,0ffh,000h,0c0h,039h,000h,0c0h,0ffh,000h	; 6686  ...........9....
	defb 080h,063h,000h,001h,0ffh,000h,000h,0c4h,000h,029h,0ffh,000h,000h,098h,000h,040h	; 6696  .c.......).....@
	defb 0ffh,000h,000h,0a8h,000h,0f4h,0ffh,000h,000h,0d3h,060h,09fh,0feh,001h,000h,089h	; 66a6  ..........`.....
	defb 0ffh,000h,0feh,001h,000h,031h,0ffh,000h,0fch,003h,000h,073h,0ffh,000h,0f8h,006h	; 66b6  .....1.....s....
	defb 021h,05ah,0ffh,000h,0f8h,004h,021h,0dah,0ffh,000h,0f8h,004h,061h,096h,0ffh,000h	; 66c6  !Z....!.....a...
	defb 0f8h,005h,063h,094h,0ffh,000h,0f8h,007h,0e3h,01ch,0ffh,000h,0ffh,000h,0ffh,000h	; 66d6  ..c.............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 66e6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 66f6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6706  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6716  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6726  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6736  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6746  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0fch,003h,01fh,0e0h,0ffh,000h,0f8h,006h,01fh,020h	; 6756  ............... 
	defb 0ffh,000h,0f0h,00dh,01fh,060h,0ffh,000h,0e0h,01ah,03ch,0c3h,0ffh,000h,0e0h,014h	; 6766  .....`....<.....
	defb 070h,08eh,0ffh,000h,0c0h,035h,040h,0b8h,0ffh,000h,0c0h,029h,000h,0e1h,0ffh,000h	; 6776  p....5@....)....
	defb 080h,073h,000h,009h,0ffh,000h,000h,0c4h,000h,000h,0feh,001h,000h,088h,000h,0f4h	; 6786  .s..............
	defb 0feh,001h,000h,031h,060h,09fh,0feh,001h,000h,057h,0ffh,000h,0feh,001h,001h,0a2h	; 6796  ...1`....W......
	defb 0ffh,000h,0fch,003h,001h,002h,0ffh,000h,0fch,002h,001h,026h,0ffh,000h,0f8h,006h	; 67a6  ...........&....
	defb 003h,0dch,0ffh,000h,0f0h,00ch,00fh,0b0h,0ffh,000h,0f0h,009h,01fh,060h,0ffh,000h	; 67b6  .............`..
	defb 0f0h,009h,03fh,040h,0ffh,000h,0f0h,00bh,03fh,0c0h,0ffh,000h,0f1h,00eh,0ffh,000h	; 67c6  ..?@....?.......
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 67d6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 67e6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 67f6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,001h,00fh,0f0h,0ffh,000h	; 6806  ................
	defb 0fch,003h,00fh,010h,0ffh,000h,0f8h,006h,00fh,030h,0ffh,000h,0f0h,00dh,01fh,060h	; 6816  .........0.....`
	defb 0ffh,000h,0f0h,00ah,03fh,040h,0ffh,000h,0e0h,01ah,03fh,040h,0ffh,000h,0e0h,014h	; 6826  ....?@....?@....
	defb 03fh,0c0h,0ffh,000h,0c0h,039h,078h,087h,0ffh,000h,080h,063h,070h,089h,0ffh,000h	; 6836  ?....9x....cp...
	defb 000h,0c4h,000h,0f8h,0ffh,000h,000h,098h,000h,049h,0ffh,000h,000h,0abh,000h,009h	; 6846  .........I......
	defb 0ffh,000h,000h,0d1h,000h,02ch,0feh,001h,000h,081h,000h,0c2h,0feh,001h,000h,013h	; 6856  .....,..........
	defb 080h,075h,0fch,003h,001h,06eh,0e0h,01fh,0f8h,006h,007h,058h,0fch,002h,0f8h,004h	; 6866  .u...n.....X....
	defb 00fh,0b0h,0f8h,004h,0f8h,004h,01fh,0a0h,0f0h,009h,0f8h,005h,01fh,0e0h,0f0h,008h	; 6876  ................
	defb 0f8h,007h,0ffh,000h,0f0h,008h,0ffh,000h,0ffh,000h,0f8h,004h,0ffh,000h,0ffh,000h	; 6886  ................
	defb 0fch,002h,0ffh,000h,0ffh,000h,0fch,002h,0ffh,000h,0ffh,000h,0feh,001h,0ffh,000h	; 6896  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 68a6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 68b6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 68c6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 68d6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,03fh,0c0h,0ffh,000h,00fh,070h,0ffh,000h	; 68e6  ........?....p..
	defb 000h,09fh,0ffh,000h,000h,0f5h,01fh,0e0h,000h,01eh,01fh,020h,000h,003h,01fh,0a0h	; 68f6  ........... ....
	defb 001h,07eh,01fh,0e0h,03fh,0c0h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6906  .~..?...........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6916  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6926  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,00fh,0f0h,0ffh,000h	; 6936  ................
	defb 000h,00fh,0ffh,000h,000h,0f1h,01fh,0e0h,060h,09eh,00fh,030h,0fch,003h,00fh,010h	; 6946  ........`..0....
	defb 0feh,001h,00fh,0b0h,0ffh,000h,01fh,0e0h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6956  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6966  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6976  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6986  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,080h,0ffh,000h,00fh,070h,0ffh,000h	; 6996  .............p..
	defb 003h,0ach,0ffh,000h,001h,072h,0ffh,000h,000h,00dh,0ffh,000h,000h,0c2h,07fh,080h	; 69a6  .....r..........
	defb 000h,009h,007h,078h,000h,014h,003h,084h,000h,0f0h,003h,074h,000h,00fh,003h,0fch	; 69b6  ...x.......t....
	defb 000h,0f0h,003h,004h,0f0h,00fh,001h,0c2h,0ffh,000h,081h,062h,0ffh,000h,0c1h,036h	; 69c6  ...........b...6
	defb 0ffh,000h,0e3h,01ch,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 69d6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 69e6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 69f6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6a06  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6a16  ................
	defb 0ffh,000h,0ffh,000h,007h,0f8h,0ffh,000h,000h,00fh,0ffh,000h,000h,0f1h,01fh,0e0h	; 6a26  ................
	defb 060h,09eh,00fh,030h,0fch,003h,00fh,010h,0c6h,039h,00fh,0b0h,087h,068h,01fh,0e0h	; 6a36  `..0.....9...h..
	defb 007h,088h,0ffh,000h,007h,038h,0ffh,000h,03fh,0c0h,0ffh,000h,0ffh,000h,0ffh,000h	; 6a46  .....8..?.......
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6a56  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,003h	; 6a66  ................
	defb 0ffh,0f0h,0ffh,000h,0feh,006h,0bfh,0bch,0ffh,000h,0feh,03eh,0dfh,0dch,0ffh,007h	; 6a76  ...........>....
	defb 0ebh,0ebh,0efh,0eeh,0fdh,00dh,057h,057h,057h,056h,0ffh,00fh,0beh,0beh,0afh,0afh	; 6a86  ......WWWV......
	defb 0fdh,00dh,04dh,04dh,05fh,05fh,0f8h,008h,000h,000h,02fh,02fh,0ffh,00fh,0d3h,0d3h	; 6a96  ..MM__....//....
	defb 097h,097h,0f9h,009h,03eh,03eh,03fh,03fh,0fch,004h,000h,000h,075h,075h,0feh,006h	; 6aa6  ....>>??....uu..
	defb 083h,083h,00bh,00bh,0ffh,001h,0fch,0fch,017h,017h,0ffh,000h,0feh,006h,00ah,00ah	; 6ab6  ................
	defb 0ffh,000h,0feh,002h,045h,045h,0ffh,000h,0ffh,003h,08ah,08ah,0ffh,000h,0ffh,001h	; 6ac6  ....EE..........
	defb 095h,095h,0ffh,000h,0ffh,001h,002h,002h,0ffh,000h,0ffh,001h,051h,051h,0ffh,000h	; 6ad6  ............QQ..
	defb 0ffh,001h,062h,062h,0ffh,000h,0ffh,001h,025h,025h,0ffh,000h,0ffh,001h,042h,042h	; 6ae6  ..bb....%%....BB
	defb 0ffh,000h,0ffh,039h,041h,041h,0ffh,000h,0e7h,067h,042h,042h,0ffh,000h,0d1h,051h	; 6af6  ...9AA...gBB...Q
	defb 025h,025h,0ffh,000h,0ddh,05dh,023h,023h,0ffh,000h,0e7h,067h,0f3h,0f3h,0ffh,000h	; 6b06  %%...]##...g....
	defb 0efh,02fh,012h,012h,0ffh,000h,0f4h,014h,002h,002h,0ffh,000h,0e1h,021h,0e4h,0e4h	; 6b16  ./...........!..
	defb 0ffh,000h,0efh,06eh,0fdh,0fdh,0ffh,000h,0dfh,05ch,080h,080h,0ffh,000h,0ffh,068h	; 6b26  ...n.....\.....h
	defb 0c1h,0c1h,0ffh,000h,0ffh,020h,088h,088h,0ffh,000h,0ffh,000h,0cdh,0cdh,0ffh,000h	; 6b36  ..... ..........
	defb 0ffh,000h,0e0h,060h,0ffh,000h,0ffh,000h,0c0h,040h,0ffh,000h,0ffh,000h,0e4h,064h	; 6b46  ...`.....@.....d
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6b56  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6b66  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,080h,0ffh,000h,0ffh,080h,0ffh,000h	; 6b76  ................
	defb 0ffh,0c0h,0ffh,000h,0ffh,0e0h,0ffh,000h,0ffh,0f0h,0ffh,000h,0ffh,0f0h,0ffh,000h	; 6b86  ................
	defb 07fh,078h,0ffh,000h,0ffh,0f8h,0ffh,000h,05fh,058h,0ffh,000h,0bfh,0bch,0ffh,000h	; 6b96  .x......_X......
	defb 05fh,05ch,0ffh,000h,0bfh,0beh,0ffh,000h,057h,056h,0ffh,000h,0afh,0afh,0ffh,000h	; 6ba6  _\......WV......
	defb 0d7h,0d7h,0ffh,000h,0afh,0afh,0ffh,080h,055h,055h,0ffh,080h,0abh,0abh,0ffh,0c0h	; 6bb6  ........UU......
	defb 05dh,05dh,0ffh,0c0h,0aeh,0aeh,0ffh,0e0h,055h,055h,0bfh,0b0h,0eah,0eah,0ffh,0f8h	; 6bc6  ]]......UU......
	defb 057h,057h,07fh,078h,0a2h,0a2h,0ffh,0fch,055h,055h,0ffh,0feh,00ah,00ah,0bfh,0beh	; 6bd6  WW.x....UU......
	defb 005h,005h,05fh,05fh,0a8h,0a8h,0bfh,0bfh,015h,015h,05fh,05fh,002h,002h,0b7h,0b7h	; 6be6  ..__......__....
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6bf6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,007h,0ffh,0e0h,0ffh,000h,0fdh,00dh,07fh,078h,0ffh,000h	; 6c06  .............x..
	defb 0fdh,07dh,0bfh,0b8h,0ffh,00fh,0d7h,0d7h,0dfh,0dch,0fah,01ah,0aeh,0aeh,0afh,0ach	; 6c16  .}..............
	defb 0ffh,01fh,07dh,07dh,05fh,05eh,0fah,01ah,09ah,09ah,0bfh,0beh,0f0h,010h,000h,000h	; 6c26  ..}}_^..........
	defb 05fh,05fh,0ffh,01fh,0a7h,0a7h,02fh,02fh,0f2h,012h,07ch,07ch,07fh,07fh,0f8h,008h	; 6c36  __....//..||....
	defb 000h,000h,0ebh,0ebh,0fdh,00dh,006h,006h,017h,017h,0ffh,003h,0f8h,0f8h,02fh,02fh	; 6c46  ..............//
	defb 0ffh,000h,0fch,004h,045h,045h,0ffh,000h,0fdh,005h,00ah,00ah,0ffh,000h,0ffh,003h	; 6c56  ....EE..........
	defb 005h,005h,0ffh,000h,0feh,002h,042h,042h,0ffh,000h,0ffh,001h,071h,071h,0ffh,000h	; 6c66  ......BB....qq..
	defb 0ffh,001h,022h,022h,0ffh,000h,0ffh,001h,005h,005h,0ffh,000h,0ffh,001h,043h,043h	; 6c76  ..""..........CC
	defb 0ffh,000h,0ffh,00dh,041h,041h,0ffh,000h,0f3h,013h,003h,003h,0ffh,000h,0e9h,029h	; 6c86  ....AA.........)
	defb 043h,043h,0ffh,000h,0efh,02fh,043h,043h,0ffh,000h,0ffh,03fh,0e7h,0e7h,0ffh,000h	; 6c96  CC.../CC...?....
	defb 0ech,02ch,016h,016h,0ffh,000h,0c0h,040h,006h,006h,0ffh,000h,0cbh,0cbh,0cch,0cch	; 6ca6  .,.....@........
	defb 0ffh,000h,0bfh,0beh,0fdh,0fdh,0ffh,000h,0ffh,0f0h,080h,080h,0ffh,000h,0ffh,040h	; 6cb6  ...............@
	defb 0c1h,0c1h,0ffh,000h,0ffh,000h,088h,088h,0ffh,000h,0ffh,000h,0c9h,049h,0ffh,000h	; 6cc6  .............I..
	defb 0ffh,000h,0c5h,045h,0ffh,000h,0ffh,000h,0e0h,060h,0ffh,000h,0ffh,000h,0c4h,044h	; 6cd6  ...E.....`.....D
	defb 0d1h,051h,001h,001h,05fh,05fh,0e2h,022h,008h,008h,0afh,0afh,0f2h,032h,022h,022h	; 6ce6  .Q..__.".....2""
	defb 0d7h,0d7h,0ech,02ch,044h,044h,0bfh,0bfh,0fch,01ch,00bh,00bh,05fh,05fh,0f8h,018h	; 6cf6  ...,DD......__..
	defb 087h,087h,0bfh,0bfh,0f9h,009h,04bh,04bh,05fh,05fh,0f8h,008h,096h,096h,0ffh,0ffh	; 6d06  ......KK__......
	defb 0f1h,011h,02dh,02dh,07fh,07fh,0f0h,010h,01ah,01ah,0ffh,0ffh,0f0h,010h,035h,035h	; 6d16  ..--..........55
	defb 0ffh,0ffh,0f1h,011h,04bh,04bh,0d7h,0d7h,0e4h,024h,017h,017h,0aeh,0aeh,0f4h,034h	; 6d26  ....KK...$.....4
	defb 0bdh,0bdh,015h,015h,0e1h,021h,0deh,0deh,0aah,0aah,0e8h,028h,0f8h,0f8h,015h,015h	; 6d36  .....!.....(....
	defb 0f9h,019h,074h,074h,04bh,04bh,0f0h,010h,0bah,0bah,015h,015h,0f1h,011h,07ch,06ch	; 6d46  ..ttKK........|l
	defb 002h,002h,0f4h,014h,0feh,0e6h,085h,085h,0f0h,010h,07fh,073h,002h,002h,0f8h,008h	; 6d56  ...........s....
	defb 0bfh,0b0h,0c0h,0c0h,0fch,00ch,07fh,070h,0e4h,064h,0f8h,008h,0bfh,0b0h,0f9h,039h	; 6d66  .......p.d.....9
	defb 0f9h,009h,07fh,070h,0feh,03eh,0f8h,008h,0ffh,0e0h,0ffh,03fh,0fdh,005h,07fh,060h	; 6d76  ...p.>.....?...`
	defb 0fbh,01bh,0feh,006h,0ffh,0c0h,0ffh,01fh,0ffh,007h,07fh,040h,0f5h,035h,0fch,01ch	; 6d86  ...........@.5..
	defb 07fh,040h,0fbh,0fbh,0eeh,06eh,03fh,021h,0aeh,0aeh,0d1h,0d1h,0ffh,0e3h,047h,047h	; 6d96  .@...n?!......GG
	defb 0e0h,060h,085h,085h,057h,057h,0e1h,021h,000h,000h,0afh,0afh,0e1h,021h,009h,009h	; 6da6  .`..WW.!.....!..
	defb 057h,057h,0f2h,032h,000h,000h,0efh,0efh,0f2h,012h,025h,025h,0d7h,0d7h,0fah,03ah	; 6db6  WW.2......%%...:
	defb 052h,052h,0afh,0afh,0fch,03ch,025h,025h,0dfh,0dfh,0ech,02ch,04bh,04bh,0bfh,0bfh	; 6dc6  RR...<%%...,KK..
	defb 0d4h,054h,007h,007h,05fh,05fh,0e8h,068h,02ah,02ah,0bfh,0bfh,0c8h,048h,015h,015h	; 6dd6  .T..__.h**...H..
	defb 07bh,07bh,0c9h,049h,02ah,02ah,0f7h,0f7h,0e8h,028h,035h,035h,0aah,0aah,0edh,02dh	; 6de6  {{.I**...(55...-
	defb 01fh,01fh,0d5h,0d5h,0f5h,015h,017h,017h,08eh,08eh,0fah,00ah,00bh,00bh,055h,055h	; 6df6  ..............UU
	defb 0ffh,007h,025h,025h,08ah,08ah,0ffh,003h,08bh,08bh,015h,015h,0ffh,001h,085h,085h	; 6e06  ..%%............
	defb 082h,082h,0ffh,000h,0c3h,0c3h,0c0h,040h,0ffh,000h,0c5h,045h,0e8h,028h,0ffh,000h	; 6e16  .......@...E.(..
	defb 0ebh,06bh,0f4h,014h,0ffh,000h,0e1h,0e1h,0f8h,088h,0ffh,001h,0d2h,0d2h,0feh,086h	; 6e26  .k..............
	defb 0feh,006h,091h,091h,0ffh,0c1h,0fdh,00dh,018h,018h,0ffh,0c0h,0fbh,00bh,07dh,07dh	; 6e36  ..............}}
	defb 07fh,060h,0ffh,00ch,0f8h,0f8h,03fh,020h,0ffh,000h,0e9h,069h,03fh,020h,0ffh,000h	; 6e46  .`....? ...i? ..
	defb 0b4h,0b4h,0ffh,0c0h,0ffh,001h,0c9h,0c9h,0ffh,080h,0ffh,001h,09bh,09ah,0ffh,000h	; 6e56  ................
	defb 0e0h,020h,041h,041h,05bh,05bh,0f0h,030h,044h,044h,0abh,0abh,0e2h,022h,081h,081h	; 6e66  . AA[[.0DD..."..
	defb 077h,077h,0e1h,021h,092h,092h,0afh,0afh,0f2h,012h,085h,085h,057h,057h,0f9h,019h	; 6e76  ww.!........WW..
	defb 022h,022h,0efh,0efh,0f5h,035h,045h,045h,05fh,05fh,0f9h,039h,02bh,02bh,0bfh,0bfh	; 6e86  ""...5EE__.9++..
	defb 0ddh,05dh,047h,047h,05fh,05fh,0cfh,04fh,00eh,00eh,0bdh,0bdh,0d6h,056h,015h,015h	; 6e96  .]GG__.O.....V..
	defb 06bh,06bh,08eh,08eh,0aah,0aah,0f5h,0f5h,096h,096h,09dh,09dh,0eah,0eah,0aeh,0aeh	; 6ea6  kk..............
	defb 04fh,04fh,0b7h,0b7h,0a6h,0a6h,055h,055h,0eah,0eah,0cbh,04bh,002h,002h,0c1h,0c1h	; 6eb6  OO....UU...K....
	defb 0c5h,045h,081h,081h,06ah,06ah,0cbh,04bh,0d2h,0d2h,0b5h,0b5h,0e5h,025h,0e0h,0e0h	; 6ec6  .E..jj.K.....%..
	defb 078h,078h,0f2h,032h,0f0h,0d0h,0beh,0beh,0e1h,021h,07ah,04ah,05ch,05ch,0fah,01ah	; 6ed6  xx.2.....!zJ\\..
	defb 0fch,0c4h,036h,036h,0f1h,011h,07eh,042h,05eh,05ah,0f2h,012h,0ffh,081h,02fh,029h	; 6ee6  ..66..~B^Z..../)
	defb 0f0h,010h,0ffh,080h,097h,094h,0fah,00ah,0ffh,080h,0cbh,04ah,0fdh,00dh,0ffh,080h	; 6ef6  ...........J....
	defb 0c7h,047h,0fah,00ah,0ffh,080h,0ebh,06bh,0fdh,01dh,0ffh,081h,085h,085h,0e6h,066h	; 6f06  .G.....k.......f
	defb 0ffh,083h,061h,061h,0d1h,0d1h,0feh,086h,0dfh,0deh,0a5h,0a5h,0ffh,007h,0ffh,0f0h	; 6f16  ..aa............
	defb 0e0h,020h,085h,085h,05fh,05fh,0f1h,031h,000h,000h,0afh,0afh,0eah,02ah,051h,051h	; 6f26  . ..__.1.....*QQ
	defb 057h,057h,0f4h,014h,0a0h,0a0h,0afh,0afh,0f9h,019h,005h,005h,0dfh,0dfh,0f8h,008h	; 6f36  WW..............
	defb 02bh,02bh,0afh,0afh,0f2h,012h,05fh,05fh,05fh,05fh,0e0h,020h,0bah,0bah,0bfh,0bfh	; 6f46  ++....____. ....
	defb 0e8h,028h,055h,055h,0fbh,0fbh,0e8h,028h,0efh,0efh,0d5h,0d5h,0f1h,011h,07fh,07fh	; 6f56  .(UU...(........
	defb 06bh,06bh,0f0h,010h,0beh,0beh,095h,095h,0f1h,011h,05fh,05fh,04eh,04eh,0f8h,008h	; 6f66  kk........__NN..
	defb 03ah,03ah,095h,095h,0fah,00ah,05dh,05dh,04ah,04ah,0fch,004h,03ah,03ah,005h,005h	; 6f76  ::....]]JJ..::..
	defb 0fch,004h,07dh,07dh,04ah,04ah,0fch,004h,0beh,0beh,081h,081h,0feh,002h,077h,077h	; 6f86  ..}}JJ........ww
	defb 0d0h,0d0h,0feh,002h,0bfh,0bfh,0e8h,0e8h,0feh,002h,05dh,05dh,0f2h,092h,0ffh,001h	; 6f96  ..........]]....
	defb 03bh,03bh,0f8h,088h,0feh,002h,01fh,01fh,0fdh,005h,0fdh,005h,0abh,0abh,0feh,002h	; 6fa6  ;;..............
	defb 0fbh,00bh,01dh,01dh,0ffh,001h,0feh,01eh,07bh,07bh,0ffh,000h,0ffh,01bh,0f5h,095h	; 6fb6  ........{{......
	defb 0ffh,080h,0ffh,000h,0fah,00ah,0ffh,080h,0ffh,000h,0f9h,019h,07fh,040h,0ffh,000h	; 6fc6  .............@..
	defb 0f4h,074h,0ffh,0c0h,0ffh,000h,0e3h,0e3h,0ffh,080h,0ffh,001h,0a7h,0a6h,0ffh,000h	; 6fd6  .t..............
	defb 0ffh,080h,0ffh,000h,0ffh,080h,0ffh,000h,0ffh,080h,0ffh,000h,0ffh,080h,0ffh,000h	; 6fe6  ................
	defb 0ffh,0c0h,0ffh,000h,0ffh,0c0h,0ffh,000h,0ffh,0c0h,0ffh,000h,0ffh,0e0h,0ffh,000h	; 6ff6  ................
	defb 0ffh,0e0h,0ffh,000h,0ffh,0f0h,0ffh,000h,0ffh,0f0h,0ffh,000h,0ffh,0f8h,0ffh,000h	; 7006  ................
	defb 0ffh,0f8h,0ffh,000h,0ffh,0fch,0ffh,000h,0bfh,0beh,0ffh,000h,0dfh,0dfh,0ffh,000h	; 7016  ................
	defb 0bfh,0bfh,0ffh,080h,057h,057h,0ffh,0c0h,0efh,0efh,0ffh,0e0h,055h,055h,0ffh,0f0h	; 7026  ....WW......UU..
	defb 0abh,0abh,0ffh,0fch,057h,057h,0bfh,0beh,02ah,02ah,0ffh,0ffh,015h,015h,05fh,05fh	; 7036  ....WW..**....__
	defb 002h,002h,0bbh,0bbh,085h,085h,057h,057h,0e0h,060h,0adh,0adh,0f8h,038h,012h,012h	; 7046  ......WW.`...8..
	defb 0ffh,007h,081h,081h,0ffh,000h,0f8h,0f8h,0ffh,080h,0ffh,007h,0ffh,080h,0ffh,000h	; 7056  ................
	defb 0ffh,080h,0ffh,000h,0ffh,080h,0ffh,000h,0ffh,080h,0ffh,000h,0ffh,0c0h,0ffh,000h	; 7066  ................
	defb 0ffh,0c0h,0ffh,000h,0ffh,0e0h,0ffh,000h,0ffh,0e0h,0ffh,000h,0ffh,0f0h,0ffh,000h	; 7076  ................
	defb 0ffh,0f0h,0ffh,000h,0ffh,0f8h,0ffh,000h,0ffh,0f8h,0ffh,000h,0ffh,0fch,0ffh,000h	; 7086  ................
	defb 0ffh,0fch,0ffh,000h,0ffh,0feh,0ffh,000h,0bfh,0bfh,0ffh,000h,0ffh,0ffh,0ffh,000h	; 7096  ................
	defb 0bfh,0bfh,0ffh,080h,05fh,05fh,0ffh,0c0h,0ebh,0ebh,0ffh,0e0h,057h,057h,0ffh,0f0h	; 70a6  ....__......WW..
	defb 0afh,0afh,0ffh,0fch,055h,055h,0bfh,0beh,00ah,00ah,0ffh,0ffh,097h,097h,05fh,05fh	; 70b6  ....UU........__
	defb 08ah,08ah,0bbh,0bbh,0e1h,061h,057h,057h,0f8h,018h,0adh,0adh,0fch,004h,012h,012h	; 70c6  .....aWW........
	defb 0ffh,003h,081h,081h,0ffh,000h,0f8h,0f8h,0ffh,000h,0ffh,007h,0ffh,000h,0ffh,000h	; 70d6  ................
	defb 0ffh,080h,0ffh,000h,0ffh,080h,0ffh,000h,0ffh,080h,0ffh,000h,0ffh,0c0h,0ffh,000h	; 70e6  ................
	defb 0ffh,0c0h,0ffh,000h,0ffh,0c0h,0ffh,000h,0ffh,0e0h,0ffh,000h,0ffh,0e0h,0ffh,000h	; 70f6  ................
	defb 0ffh,0e0h,0ffh,000h,0ffh,0f0h,0ffh,000h,0ffh,0f0h,0ffh,000h,07fh,078h,0ffh,000h	; 7106  .............x..
	defb 0ffh,0f8h,0ffh,000h,07fh,07ch,0ffh,000h,0ffh,0feh,0ffh,000h,05fh,05fh,0ffh,000h	; 7116  .....|......__..
	defb 0bfh,0bfh,0ffh,080h,05fh,05fh,0ffh,0c0h,0abh,0abh,0ffh,0e0h,057h,057h,0ffh,0f0h	; 7126  ....__......WW..
	defb 0abh,0abh,0ffh,0fch,015h,015h,0bfh,0beh,08bh,08bh,0ffh,0ffh,055h,055h,05fh,05fh	; 7136  ............UU__
	defb 082h,082h,0bbh,0bbh,0c8h,048h,057h,057h,0f4h,034h,0adh,0adh,0fch,00ch,012h,012h	; 7146  .....HWW.4......
	defb 0ffh,003h,081h,081h,0ffh,000h,0f8h,0f8h,0ffh,000h,0ffh,007h,0ffh,000h,0ffh,000h	; 7156  ................
	defb 0ffh,080h,0ffh,000h,0ffh,080h,0ffh,000h,0ffh,0c0h,0ffh,000h,0ffh,0c0h,0ffh,000h	; 7166  ................
	defb 0ffh,0c0h,0ffh,000h,0ffh,0e0h,0ffh,000h,0ffh,0e0h,0ffh,000h,0ffh,0f0h,0ffh,000h	; 7176  ................
	defb 0ffh,0f0h,0ffh,000h,0ffh,0f0h,0ffh,000h,0ffh,0f8h,0ffh,000h,0ffh,0f8h,0ffh,000h	; 7186  ................
	defb 0bfh,0bch,0ffh,000h,07fh,07ch,0ffh,000h,0bfh,0beh,0ffh,000h,07fh,07fh,0ffh,000h	; 7196  .....|..........
	defb 0afh,0afh,0ffh,080h,05fh,05fh,0ffh,0c0h,0abh,0abh,0ffh,0e0h,017h,017h,0ffh,0f0h	; 71a6  ....__..........
	defb 04bh,04bh,0ffh,0fch,015h,015h,0bfh,0beh,00ah,00ah,0ffh,0ffh,025h,025h,05fh,05fh	; 71b6  KK..........%%__
	defb 090h,090h,0bbh,0bbh,0c1h,0c1h,057h,057h,0f0h,030h,0adh,0adh,0fch,00ch,012h,012h	; 71c6  ......WW.0......
	defb 0ffh,003h,081h,081h,0ffh,000h,0f8h,0f8h,0ffh,000h,0ffh,007h,0ffh,000h,0ffh,000h	; 71d6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 71e6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 71f6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,080h,0ffh,000h,0ffh,000h,0ffh,0e0h,0ffh,000h,0ffh,000h	; 7206  ................
	defb 0ffh,0f8h,0ffh,000h,0ffh,000h,0ffh,0ffh,0ffh,000h,0ffh,000h,0dfh,0dfh,0ffh,0e0h	; 7216  ................
	defb 0ffh,000h,0bfh,0bfh,0ffh,0fch,0ffh,000h,055h,055h,0ffh,0ffh,0ffh,080h,00ah,00ah	; 7226  ........UU......
	defb 0afh,0afh,0ffh,0f8h,0e0h,0e0h,055h,055h,0bfh,0bfh,0ffh,01fh,0ffh,0ffh,0ffh,0feh	; 7236  ......UU........
	defb 0ffh,000h,0ffh,000h,0ffh,007h,0ffh,000h,0ffh,0c0h,0fdh,00dh,0ffh,003h,0ffh,0f0h	; 7246  ................
	defb 0fdh,01dh,0ffh,007h,0bfh,0b8h,0f9h,019h,0feh,006h,05fh,058h,0f3h,033h,0fdh,00dh	; 7256  .........._X.3..
	defb 07fh,078h,0f3h,072h,0fch,00ch,0dfh,0d8h,0e7h,066h,0fdh,00dh,01fh,018h,0ffh,0fch	; 7266  .x.r.....f......
	defb 0ffh,007h,03fh,03bh,0dfh,0d8h,0feh,00eh,05fh,05fh,03fh,030h,0fch,00ch,00fh,00fh	; 7276  ..?;....__?0....
	defb 03fh,030h,0f8h,018h,094h,094h,07fh,060h,0f8h,018h,05eh,05eh,0ffh,0e0h,0fch,01ch	; 7286  ?0.....`..^^....
	defb 0f3h,0f3h,0ffh,080h,0fch,00ch,043h,043h,0ffh,000h,0feh,00eh,00fh,00fh,0ffh,000h	; 7296  ......CC........
	defb 0fdh,00dh,03fh,03eh,0ffh,000h,0fch,00ch,0f7h,0f6h,0ffh,000h,0ffh,00fh,0afh,0ach	; 72a6  ..?>............
	defb 0ffh,000h,0fdh,00dh,06fh,06eh,0ffh,000h,0feh,00eh,0d7h,0d6h,0ffh,000h,0ffh,007h	; 72b6  ....on..........
	defb 0a7h,0a7h,0ffh,000h,0feh,006h,0a3h,0a3h,0ffh,080h,0ffh,007h,0e1h,0e1h,0ffh,080h	; 72c6  ................
	defb 0ffh,007h,039h,039h,0ffh,080h,0feh,00eh,033h,033h,0ffh,000h,0feh,01eh,077h,077h	; 72d6  ..99....33....ww
	defb 0ffh,000h,0f9h,039h,0fbh,0fbh,0ffh,000h,0f1h,031h,0e7h,0e6h,0ffh,000h,0e3h,063h	; 72e6  ...9.....1.....c
	defb 0e7h,0e7h,0ffh,000h,0f9h,079h,0c3h,0c3h,0ffh,080h,0ffh,03fh,0f1h,0f1h,0ffh,080h	; 72f6  .....y.....?....
	defb 0ffh,000h,0ffh,000h,0ffh,00fh,0ffh,003h,0ffh,0c0h,0fdh,01dh,0ffh,007h,0ffh,0f0h	; 7306  ................
	defb 0f9h,019h,0feh,006h,0bfh,0b8h,0f3h,033h,0fch,00ch,07fh,078h,0f3h,033h,0feh,00eh	; 7316  .......3...x.3..
	defb 09fh,098h,0e7h,066h,0fdh,00dh,0bfh,0b8h,0ffh,0fch,0feh,00eh,0dfh,0d8h,0dfh,0d8h	; 7326  ...f............
	defb 0fdh,03dh,0bfh,0b9h,0dfh,0d8h,0f2h,072h,05fh,05fh,03fh,030h,0e4h,064h,00fh,00fh	; 7336  .=.....r__?0.d..
	defb 03fh,030h,0e8h,068h,0a4h,0a4h,07fh,060h,0ech,06ch,05eh,05eh,0ffh,0c0h,0e4h,064h	; 7346  ?0.h...`.l^^...d
	defb 071h,071h,0ffh,0c0h,0eah,06ah,043h,043h,0ffh,080h,0f7h,037h,01fh,01fh,0ffh,000h	; 7356  qq...jCC...7....
	defb 0f5h,035h,0fbh,0fbh,0ffh,000h,0fch,01ch,097h,096h,0ffh,000h,0fch,01ch,02fh,02eh	; 7366  .5............/.
	defb 0ffh,000h,0feh,00eh,06fh,06eh,0ffh,000h,0feh,006h,0d7h,0d6h,0ffh,000h,0ffh,007h	; 7376  ....on..........
	defb 0a7h,0a7h,0ffh,000h,0feh,006h,0a3h,0a3h,0ffh,000h,0ffh,007h,0ebh,0ebh,0ffh,080h	; 7386  ................
	defb 0feh,00eh,031h,031h,0ffh,080h,0feh,00eh,071h,071h,0ffh,080h,0fch,01ch,073h,073h	; 7396  ..11....qq....ss
	defb 0ffh,080h,0fbh,03bh,0ffh,0ffh,0ffh,000h,0f1h,031h,0f3h,0b3h,0ffh,000h,0e3h,063h	; 73a6  ...;.....1.....c
	defb 0f3h,073h,0ffh,000h,0e7h,067h,0e1h,061h,0ffh,080h,0f1h,031h,0f8h,0b8h,0ffh,0c0h	; 73b6  .s...g.a...1....
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 73c6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 73d6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0f8h,0ffh,000h,0ffh,001h,0ffh,0fch,0ffh,000h	; 73e6  ................
	defb 0ffh,001h,087h,086h,0ffh,000h,0ffh,003h,05bh,05ah,0ffh,000h,0ffh,003h,037h,036h	; 73f6  ........[Z....76
	defb 0ffh,000h,0ffh,003h,067h,066h,0ffh,000h,0ffh,003h,047h,046h,0ffh,000h,0ffh,007h	; 7406  ....gf....GF....
	defb 08fh,08eh,0ffh,00eh,0feh,006h,007h,007h,0ffh,03fh,0fch,00ch,013h,013h,0f9h,0f9h	; 7416  .........?......
	defb 0fch,00ch,081h,081h,0e3h,0e3h,0f8h,018h,08bh,08bh,0a7h,0a6h,0f9h,019h,00fh,00fh	; 7426  ................
	defb 01fh,01ch,0fbh,01bh,099h,099h,0bfh,0b0h,0f9h,019h,0e7h,0e7h,07fh,060h,0fch,01ch	; 7436  .............`..
	defb 05fh,05fh,0ffh,0c0h,0fch,03ch,071h,071h,0ffh,0c0h,0f3h,073h,0a0h,0a0h,0ffh,0c0h	; 7446  __...<qq...s....
	defb 0eeh,0eeh,0d4h,0d4h,0ffh,0c0h,0bfh,0bfh,0b9h,0b9h,0ffh,080h,0ffh,0ffh,059h,059h	; 7456  ..............YY
	defb 0ffh,080h,0ffh,07fh,0a9h,0a9h,0ffh,080h,0f3h,03bh,08fh,08fh,0ffh,080h,0e2h,064h	; 7466  .........;.....d
	defb 049h,049h,0ffh,080h,0d4h,0c8h,010h,010h,0ffh,0c0h,0ffh,0ffh,0fch,0fch,07fh,060h	; 7476  II.............`
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7486  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7496  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0f8h,0ffh,000h,0ffh,001h,0ffh,0fch,0ffh,000h	; 74a6  ................
	defb 0ffh,003h,0afh,0ach,0ffh,000h,0ffh,003h,01fh,01eh,0ffh,000h,0ffh,003h,0a7h,0a6h	; 74b6  ................
	defb 0ffh,000h,0ffh,007h,06fh,06eh,0ffh,000h,0feh,006h,097h,096h,0ffh,000h,0ffh,007h	; 74c6  ....on..........
	defb 04fh,04eh,0ffh,007h,0feh,00eh,097h,097h,0ffh,01fh,0fch,01ch,003h,003h,0f9h,0f9h	; 74d6  ON..............
	defb 0f8h,018h,011h,011h,0e3h,0e3h,0f9h,039h,0abh,0abh,067h,067h,0f1h,031h,01eh,01eh	; 74e6  .......9..gg.1..
	defb 03fh,03eh,0f3h,033h,0b9h,0b9h,07fh,078h,0f9h,019h,0e7h,0e7h,0ffh,0e0h,0fch,00ch	; 74f6  ?>.3...x........
	defb 05fh,05fh,0ffh,080h,0fch,07ch,073h,073h,0ffh,0c0h,0f3h,0f3h,098h,098h,0ffh,0e0h	; 7506  __...|ss........
	defb 0eeh,0eeh,0d4h,0d4h,07fh,060h,0bfh,0bfh,0aeh,0aeh,07fh,060h,0ffh,0ffh,054h,054h	; 7516  .....`.....`..TT
	defb 07fh,060h,0ffh,0dfh,0e6h,0e6h,07fh,060h,0f7h,037h,08eh,08eh,0ffh,0e0h,0c2h,042h	; 7526  .`.....`.7.....B
	defb 04eh,04eh,07fh,078h,092h,092h,01eh,01eh,01fh,01ch,0ffh,0ffh,0feh,0fah,08fh,08ch	; 7536  NN.x............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7546  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,001h,0ffh,0e0h,0ffh,000h	; 7556  ................
	defb 0ffh,007h,0ffh,0f0h,0ffh,000h,0feh,00eh,03fh,038h,0ffh,000h,0fdh,01dh,05fh,058h	; 7566  ........?8...._X
	defb 0ffh,000h,0f8h,038h,0bfh,0b8h,0ffh,000h,0f5h,075h,01fh,018h,0ffh,000h,0e3h,063h	; 7576  ...8.....u.....c
	defb 03fh,038h,0ffh,000h,0f5h,075h,0ffh,0f0h,0ffh,000h,0ebh,0ebh,07fh,070h,0ffh,001h	; 7586  ?8...u.......p..
	defb 0c4h,0c4h,0bfh,0b0h,0ffh,001h,08ah,08ah,07fh,070h,0ffh,003h,095h,095h,07fh,078h	; 7596  .........p.....x
	defb 0ffh,003h,01eh,01eh,0dfh,0d8h,0ffh,003h,037h,037h,0bfh,0bch,0ffh,003h,02bh,02bh	; 75a6  ........77....++
	defb 09fh,09eh,0ffh,003h,036h,036h,0c7h,0c6h,0ffh,003h,0bbh,0bbh,0e7h,0e6h,0ffh,001h	; 75b6  ....66..........
	defb 090h,090h,0ffh,0feh,0ffh,001h,0c8h,0c8h,07fh,07ch,0ffh,001h,0c9h,0c9h,03fh,030h	; 75c6  .........|....?0
	defb 0ffh,000h,0feh,0feh,03fh,030h,0ffh,000h,0f6h,0f6h,07fh,060h,0ffh,001h,0cah,0cah	; 75d6  ....?0.....`....
	defb 07fh,060h,0ffh,00fh,047h,047h,0ffh,0e0h,0fch,00ch,03fh,03fh,07fh,060h,0fch,00ch	; 75e6  .`..GG....??.`..
	defb 0feh,0feh,07fh,070h,0feh,00eh,03ch,03ch,03fh,038h,0ffh,007h,0ffh,0ffh,01fh,018h	; 75f6  ...p..<<?8......
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,00eh	; 7606  ................
	defb 0ffh,000h,0ffh,000h,0ffh,03fh,0ffh,080h,0ffh,000h,0d7h,057h,0ffh,0c0h,0ffh,000h	; 7616  .....?.....W....
	defb 0fah,0fah,0ffh,0e0h,0ffh,000h,0d5h,0d5h,0ffh,0e0h,0ffh,000h,0dah,0dah,0bfh,0b0h	; 7626  ................
	defb 0ffh,001h,077h,077h,07fh,078h,0feh,002h,0e8h,0e8h,0bfh,0bch,0ffh,003h,045h,045h	; 7636  ..ww.x........EE
	defb 07fh,07eh,0feh,006h,0e4h,0e4h,06fh,06fh,0fdh,005h,08dh,08dh,01fh,01fh,0fah,00ah	; 7646  .~....oo........
	defb 098h,098h,0abh,0abh,0fdh,01dh,03ch,03ch,085h,085h,0f6h,016h,059h,059h,012h,012h	; 7656  ......<<....YY..
	defb 0fch,01ch,075h,075h,095h,095h,0fah,00ah,0b9h,0b9h,000h,000h,0fch,004h,0f3h,0f3h	; 7666  ..uu............
	defb 061h,061h,0ffh,003h,0e3h,023h,0cah,0cah,0ffh,000h,0f7h,036h,0d1h,051h,0ffh,000h	; 7676  aa...#.....6.Q..
	defb 0efh,02ch,0d0h,050h,0ffh,000h,0ffh,018h,0e1h,021h,0ffh,000h,0ffh,000h,0e2h,022h	; 7686  .,.P.....!....."
	defb 0ffh,000h,0ffh,000h,0e1h,021h,0ffh,000h,0ffh,000h,0f2h,032h,0ffh,000h,0ffh,000h	; 7696  .....!.....2....
	defb 0f1h,031h,0ffh,000h,0ffh,000h,0dbh,0dbh,0ffh,000h,0ffh,007h,011h,011h,0ffh,000h	; 76a6  .1..............
	defb 0f8h,018h,061h,061h,0ffh,000h,0e5h,025h,0c6h,0c6h,0ffh,000h,0efh,02fh,09ch,09ch	; 76b6  ..aa...%...../..
	defb 0ffh,000h,0eeh,02eh,03ch,024h,0ffh,000h,0fch,014h,0feh,0c6h,0ffh,000h,0fdh,005h	; 76c6  ....<$..........
	defb 0ffh,083h,0ffh,000h,0feh,002h,0feh,082h,0ffh,000h,0ffh,001h,0ffh,081h,0ffh,000h	; 76d6  ................
	defb 0ffh,000h,0ffh,001h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 76e6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 76f6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,01fh,0ffh,080h,0ffh,000h,0f5h,035h,0ffh,0e0h,0ffh,001h	; 7706  ...........5....
	defb 0f6h,0f6h,0ffh,0e0h,0ffh,03fh,05dh,05dh,07fh,070h,0eah,06ah,0bah,0bah,0bfh,0b8h	; 7716  .....?]].p.j....
	defb 0fdh,07dh,0f5h,0f5h,07fh,078h,0eah,06ah,0a8h,0a8h,0ffh,0fch,0c0h,040h,002h,002h	; 7726  .}...x.j.....@..
	defb 05fh,05eh,0ffh,07fh,09eh,09eh,0bfh,0bfh,0c1h,041h,079h,079h,05fh,05fh,0e0h,020h	; 7736  _^.......Ayy__. 
	defb 000h,000h,00bh,00bh,0f4h,034h,001h,001h,005h,005h,0ffh,00fh,044h,044h,022h,022h	; 7746  .....4......DD""
	defb 0ffh,000h,0f8h,0f8h,025h,025h,0ffh,000h,0f0h,010h,000h,000h,0ffh,000h,0f8h,008h	; 7756  ....%%..........
	defb 0a1h,0a1h,0ffh,000h,0fdh,00dh,022h,022h,0ffh,000h,0ffh,007h,041h,041h,0ffh,000h	; 7766  ......""....AA..
	defb 0ffh,001h,0c0h,0c0h,0ffh,000h,0ffh,000h,0c1h,041h,0ffh,000h,0ffh,000h,0c2h,042h	; 7776  .........A.....B
	defb 0ffh,000h,0ffh,000h,0e1h,021h,0ffh,000h,0ffh,000h,0e2h,022h,0ffh,000h,0ffh,000h	; 7786  .....!....."....
	defb 0f1h,031h,0ffh,000h,0ffh,000h,0f3h,073h,0ffh,000h,0ffh,001h,099h,099h,0ffh,000h	; 7796  .1.....s........
	defb 0feh,01eh,031h,031h,0ffh,000h,0f0h,030h,0e3h,0e3h,0ffh,000h,0ebh,02bh,08ch,08ch	; 77a6  ..11...0.....+..
	defb 0ffh,000h,0feh,01eh,01ch,01ch,0ffh,000h,0fdh,005h,07eh,066h,0ffh,000h,0feh,006h	; 77b6  ..........~f....
	defb 07fh,043h,0ffh,000h,0feh,002h,0feh,0c2h,0ffh,000h,0ffh,001h,0ffh,081h,0ffh,000h	; 77c6  .C..............
	defb 0ffh,000h,0ffh,001h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 77d6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 77e6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,01fh,0ffh,080h,0ffh,000h,0f5h,035h,0ffh,0e0h,0ffh,001h	; 77f6  ...........5....
	defb 0f6h,0f6h,0ffh,0e0h,0ffh,03fh,05dh,05dh,07fh,070h,0eah,06ah,0bah,0bah,0bfh,0b8h	; 7806  .....?]].p.j....
	defb 0fdh,07dh,0f5h,0f5h,07fh,078h,0eah,06ah,0a8h,0a8h,0ffh,0fch,0c0h,040h,000h,000h	; 7816  .}...x.j.....@..
	defb 05fh,05eh,0ffh,07fh,01ch,01ch,0bfh,0bfh,0c1h,041h,0f1h,0f1h,05fh,05fh,0e0h,020h	; 7826  _^.......A..__. 
	defb 000h,000h,00bh,00bh,0f4h,034h,000h,000h,085h,085h,0ffh,00fh,0d3h,0d3h,012h,012h	; 7836  .....4..........
	defb 0ffh,000h,0fch,07ch,045h,045h,0ffh,000h,0feh,002h,000h,000h,0ffh,000h,0feh,002h	; 7846  ...|EE..........
	defb 021h,021h,0ffh,000h,0ffh,001h,0a2h,0a2h,0ffh,000h,0ffh,000h,0c1h,0c1h,0ffh,000h	; 7856  !!..............
	defb 0ffh,000h,0c0h,0c0h,0ffh,000h,0ffh,000h,0c1h,041h,0ffh,000h,0ffh,000h,0c2h,042h	; 7866  .........A.....B
	defb 0ffh,000h,0ffh,000h,0e1h,021h,0ffh,000h,0ffh,000h,0e2h,022h,0ffh,000h,0ffh,000h	; 7876  .....!....."....
	defb 0f1h,031h,0ffh,000h,0ffh,000h,0f3h,073h,0ffh,000h,0ffh,001h,099h,099h,0ffh,000h	; 7886  .1.....s........
	defb 0feh,01eh,031h,031h,0ffh,000h,0f0h,030h,0e3h,0e3h,0ffh,000h,0ebh,02bh,08ch,08ch	; 7896  ..11...0.....+..
	defb 0ffh,000h,0feh,01eh,01ch,01ch,0ffh,000h,0fdh,005h,07eh,066h,0ffh,000h,0feh,006h	; 78a6  ..........~f....
	defb 07fh,043h,0ffh,000h,0feh,002h,0feh,0c2h,0ffh,000h,0ffh,001h,0ffh,081h,0ffh,000h	; 78b6  .C..............
	defb 0ffh,000h,0ffh,001h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 78c6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 78d6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 78e6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 78f6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7906  ................
	defb 0ffh,000h,0ffh,080h,0ffh,000h,0ffh,000h,0ffh,0e0h,0ffh,000h,0ffh,000h,0ffh,0f8h	; 7916  ................
	defb 0ffh,000h,0ffh,000h,07fh,07eh,0ffh,000h,0ffh,000h,0ffh,0ffh,0ffh,000h,0ffh,000h	; 7926  .....~..........
	defb 05fh,05fh,0ffh,080h,0ffh,000h,0abh,0abh,0ffh,0c0h,0ffh,000h,077h,077h,0ffh,0e0h	; 7936  __..........ww..
	defb 0ffh,000h,0aah,0aah,0ffh,0f0h,0ffh,000h,055h,055h,07fh,078h,0ffh,000h,0eeh,0eeh	; 7946  ........UU.x....
	defb 0bfh,0beh,0ffh,000h,0d7h,0d7h,07fh,07fh,0ffh,000h,08ah,08ah,0afh,0afh,0ffh,080h	; 7956  ................
	defb 015h,015h,057h,057h,0ffh,0c0h,088h,088h,0afh,0afh,0ffh,0e0h,081h,081h,05fh,05fh	; 7966  ..WW..........__
	defb 0ffh,0f0h,020h,020h,02fh,02fh,0ffh,0f0h,009h,009h,05dh,05dh,0ffh,0f8h,014h,014h	; 7976  ..  //....]]....
	defb 03ah,03ah,0bfh,0bch,008h,008h,055h,055h,07fh,07ch,010h,010h,00ah,00ah,0bfh,0beh	; 7986  ::....UU.|......
	defb 042h,042h,041h,041h,05fh,05eh,064h,064h,00ah,00ah,0bfh,0beh,001h,001h,010h,010h	; 7996  BBAA_^dd........
	defb 07fh,07fh,082h,082h,002h,002h,0bfh,0bfh,024h,024h,045h,045h,05fh,05fh,088h,088h	; 79a6  ........$$EE__..
	defb 003h,003h,0bfh,0bfh,0c8h,0c8h,0a5h,0a5h,07fh,07fh,090h,090h,04bh,04bh,0dfh,0dfh	; 79b6  ............KK..
	defb 0d0h,050h,097h,097h,07fh,07fh,0e1h,021h,00eh,00eh,0ffh,0ffh,0e0h,020h,03dh,03dh	; 79c6  .P.....!..... ==
	defb 0f7h,0f7h,0e0h,020h,0ebh,0ebh,0ffh,0ffh,0c1h,041h,05fh,05fh,0afh,0afh,0c6h,046h	; 79d6  ... .....A__...F
	defb 0bfh,0bfh,01dh,01dh,0d3h,053h,0fah,0fah,0aah,0aah,0d1h,051h,0fch,0fch,015h,015h	; 79e6  .....S.....Q....
	defb 0e1h,021h,06ah,06ah,04ah,04ah,0e2h,022h,0f0h,0f0h,095h,095h,0e1h,021h,07ah,07ah	; 79f6  .!jjJJ.".....!zz
	defb 02ah,02ah,0f0h,010h,0fch,0ech,081h,081h,0f1h,011h,07ch,064h,00ah,00ah,0f0h,010h	; 7a06  **........|d....
	defb 0ffh,0e3h,001h,001h,0f9h,009h,0ffh,0e1h,080h,080h,0f8h,008h,0ffh,0c0h,0e4h,064h	; 7a16  ...............d
	defb 0f9h,009h,07fh,040h,0f9h,039h,0fch,004h,0ffh,0c0h,0feh,03eh,0fdh,005h,07fh,040h	; 7a26  ...@.9.....>...@
	defb 0ffh,01fh,0feh,002h,0ffh,0e0h,0f5h,035h,0ffh,003h,03fh,020h,0fbh,07bh,0feh,006h	; 7a36  .......5..? .{..
	defb 07fh,071h,0dfh,0dfh,0ffh,01fh,01fh,013h,0b7h,0b7h,0e9h,029h,0ffh,0f3h,05fh,058h	; 7a46  .q.........).._X
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7a56  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7a66  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7a76  ................
	defb 0ffh,080h,0ffh,000h,0ffh,000h,0ffh,0c0h,0ffh,000h,0ffh,000h,0ffh,0e0h,0ffh,000h	; 7a86  ................
	defb 0ffh,000h,0ffh,0f8h,0ffh,000h,0ffh,000h,0ffh,0feh,0ffh,000h,0ffh,000h,0bfh,0bfh	; 7a96  ................
	defb 0ffh,080h,0ffh,000h,05fh,05fh,0ffh,0e0h,0ffh,000h,0ebh,0ebh,0ffh,0fch,0ffh,000h	; 7aa6  ....__..........
	defb 055h,055h,07fh,07fh,0ffh,000h,0aeh,0aeh,0bfh,0bfh,0ffh,0c0h,055h,055h,05fh,05fh	; 7ab6  UU..........UU__
	defb 0ffh,0e0h,02ah,02ah,03fh,03fh,0ffh,0f0h,055h,055h,075h,075h,0ffh,0f8h,008h,008h	; 7ac6  ..**??..UUuu....
	defb 02ah,02ah,0bfh,0b8h,054h,054h,075h,075h,07fh,07ch,008h,008h,00ah,00ah,0bfh,0bch	; 7ad6  **..TTuu.|......
	defb 022h,022h,041h,041h,05fh,05eh,054h,054h,00ah,00ah,0bfh,0beh,021h,021h,010h,010h	; 7ae6  ""AA_^TT....!!..
	defb 07fh,07fh,082h,082h,002h,002h,0bfh,0bfh,0a4h,0a4h,045h,045h,05fh,05fh,008h,008h	; 7af6  ..........EE__..
	defb 003h,003h,0bfh,0bfh,008h,008h,0a5h,0a5h,07fh,07fh,010h,010h,04bh,04bh,0dfh,0dfh	; 7b06  ............KK..
	defb 050h,050h,097h,097h,07fh,07fh,0a1h,0a1h,00eh,00eh,0ffh,0ffh,0e0h,0e0h,03dh,03dh	; 7b16  PP............==
	defb 0f7h,0f7h,0e0h,060h,0ebh,0ebh,0ffh,0ffh,0c1h,041h,05fh,05fh,0afh,0afh,0c6h,046h	; 7b26  ...`.....A__...F
	defb 0bfh,0bfh,01dh,01dh,0d3h,053h,0fah,0fah,0aah,0aah,0d1h,051h,0fch,0fch,015h,015h	; 7b36  .....S.....Q....
	defb 0e1h,021h,06ah,06ah,04ah,04ah,0e2h,022h,0f0h,0f0h,095h,095h,0e1h,021h,07ah,07ah	; 7b46  .!jjJJ.".....!zz
	defb 02ah,02ah,0f0h,010h,0fch,0ech,081h,081h,0f1h,011h,07ch,064h,00ah,00ah,0f0h,010h	; 7b56  **........|d....
	defb 0ffh,0e3h,001h,001h,0f9h,009h,0ffh,0e1h,080h,080h,0f8h,008h,0ffh,0c0h,0e4h,064h	; 7b66  ...............d
	defb 0f9h,009h,07fh,040h,0f9h,039h,0fch,004h,0ffh,0c0h,0feh,03eh,0fdh,005h,07fh,040h	; 7b76  ...@.9.....>...@
	defb 0ffh,01fh,0feh,002h,0ffh,0e0h,0f5h,035h,0ffh,003h,03fh,020h,0fbh,07bh,0feh,006h	; 7b86  .......5..? .{..
	defb 07fh,071h,0dfh,0dfh,0ffh,01fh,01fh,013h,0b7h,0b7h,0e9h,029h,0ffh,0f3h,05fh,058h	; 7b96  .q.........).._X
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7ba6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7bb6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0e0h,0ffh,000h,0ffh,000h,0ffh,0f8h,0ffh,000h,0ffh,000h	; 7bc6  ................
	defb 0ffh,0ffh,0ffh,000h,0ffh,000h,07fh,07fh,0ffh,0c0h,0ffh,000h,0bfh,0bfh,0ffh,0f0h	; 7bd6  ................
	defb 0ffh,000h,057h,057h,0ffh,0feh,0ffh,000h,0aah,0aah,0ffh,0ffh,0ffh,080h,055h,055h	; 7be6  ..WW..........UU
	defb 0ffh,0ffh,0ffh,0c0h,0abh,0abh,0d7h,0d7h,0ffh,0e0h,055h,055h,0aeh,0aeh,0ffh,0f0h	; 7bf6  ..........UU....
	defb 00bh,00bh,0d5h,0d5h,07fh,070h,096h,096h,0aah,0aah,0ffh,0f8h,049h,049h,045h,045h	; 7c06  .....p......IIEE
	defb 07fh,078h,080h,080h,00ah,00ah,0bfh,0bch,002h,002h,025h,025h,07fh,07ch,008h,008h	; 7c16  .x........%%.|..
	defb 042h,042h,0bfh,0beh,010h,010h,005h,005h,07fh,07fh,030h,030h,00ah,00ah,0ffh,0ffh	; 7c26  BB........00....
	defb 0a4h,0a4h,05dh,05dh,07fh,07fh,048h,048h,08bh,08bh,0ffh,0ffh,041h,041h,01dh,01dh	; 7c36  ..]]..HH....AA..
	defb 0efh,0efh,082h,082h,03bh,03bh,0ffh,0ffh,081h,081h,077h,077h,0bfh,0bfh,002h,002h	; 7c46  ....;;....ww....
	defb 06fh,06fh,05fh,05fh,040h,040h,05dh,05dh,0abh,0abh,042h,042h,0bah,0bah,057h,057h	; 7c56  oo__@@]]..BB..WW
	defb 0c1h,0c1h,0fch,0fch,0aah,0aah,087h,087h,0f5h,0f5h,015h,015h,0c1h,041h,078h,078h	; 7c66  .............Axx
	defb 02ah,02ah,0c0h,040h,0f0h,0f0h,085h,085h,0e1h,021h,078h,078h,022h,022h,0e4h,024h	; 7c76  **.@.....!xx"".$
	defb 0bch,0a4h,005h,005h,0f2h,012h,07fh,063h,000h,000h,0f8h,008h,0ffh,0e0h,0c4h,0c4h	; 7c86  .......c........
	defb 0f8h,008h,07fh,040h,0f8h,038h,0fch,004h,0bfh,0a0h,0feh,03eh,0feh,006h,07fh,060h	; 7c96  ...@.8.....>...`
	defb 0ffh,01fh,0feh,002h,03fh,020h,0f5h,035h,0ffh,003h,01fh,010h,0fbh,07bh,0feh,006h	; 7ca6  ....? .5.....{..
	defb 03fh,031h,0dfh,0dfh,0ffh,01fh,01fh,01bh,0b7h,0b7h,0e9h,029h,0ffh,0f3h,05fh,058h	; 7cb6  ?1.........).._X
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,003h,0ffh,000h,0fdh,03dh	; 7cc6  ...............=
	defb 0ffh,001h,0eah,0eah,0ffh,001h,0d7h,0d7h,0ffh,003h,06eh,06eh,0ffh,003h,0d0h,0d0h	; 7cd6  ..........nn....
	defb 0feh,002h,085h,085h,0feh,002h,07bh,07bh,0ffh,003h,0aeh,0aeh,0ffh,003h,0f0h,0f0h	; 7ce6  ......{{........
	defb 0ffh,001h,002h,002h,0ffh,001h,08fh,08fh,0ffh,000h,0ffh,0f0h,0ffh,000h,0ffh,000h	; 7cf6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7d06  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,003h,0ffh,000h,0feh,006h	; 7d16  ................
	defb 0ffh,000h,0fch,004h,0ffh,000h,0fdh,005h,0ffh,000h,0ffh,003h,0ffh,000h,0ffh,001h	; 7d26  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7d36  ................
	defb 0ffh,07eh,0ffh,000h,0f7h,0f7h,0ffh,080h,0dbh,0dbh,0ffh,080h,05dh,05dh,0ffh,0c0h	; 7d46  .~..........]]..
	defb 0fbh,0fbh,0ffh,0c0h,0d5h,0d5h,0ffh,0e0h,0aah,0aah,0ffh,0f0h,025h,025h,0ffh,0feh	; 7d56  ............%%..
	defb 0cah,0cah,0bfh,0bfh,081h,081h,07fh,07fh,008h,008h,0b7h,0b7h,032h,032h,06ah,06ah	; 7d66  ............22jj
	defb 0e0h,0e0h,095h,095h,0e0h,020h,02ah,02ah,0f4h,014h,055h,055h,0f5h,015h,02eh,02eh	; 7d76  ..... **..UU....
	defb 0feh,00eh,01dh,01dh,0fch,00ch,02ah,02ah,0fch,004h,059h,059h,0fch,004h,032h,032h	; 7d86  ......**..YY..22
	defb 0feh,00eh,050h,050h,0f2h,072h,039h,039h,087h,087h,070h,070h,03ch,03ch,020h,020h	; 7d96  ..PP.r99..pp<<  
	defb 0c1h,0c1h,062h,062h,087h,087h,0c4h,0c4h,03fh,038h,0c0h,040h,05fh,050h,0e0h,020h	; 7da6  ..bb....?8.@_P. 
	defb 0bfh,0b0h,0f0h,030h,0ffh,060h,0f4h,014h,0ffh,000h,0f8h,008h,0ffh,000h,0fch,004h	; 7db6  ...0.`..........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,007h,0ffh,000h,0fdh,07dh	; 7dc6  ...............}
	defb 0ffh,001h,0eah,0eah,0ffh,003h,0d7h,0d7h,0ffh,003h,06eh,06eh,0ffh,003h,0d0h,0d0h	; 7dd6  ..........nn....
	defb 0feh,002h,084h,084h,0feh,002h,02bh,02bh,0ffh,001h,0dfh,0dfh,0ffh,000h,0fah,07ah	; 7de6  ......++.......z
	defb 0ffh,000h,0d4h,0d4h,0ffh,000h,0a1h,0a1h,0ffh,000h,0c7h,046h,0ffh,000h,0ffh,038h	; 7df6  ...........F...8
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7e06  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,003h,0ffh,000h,0feh,006h	; 7e16  ................
	defb 0ffh,000h,0fch,004h,0ffh,000h,0fdh,005h,0ffh,000h,0ffh,003h,0ffh,000h,0ffh,001h	; 7e26  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7e36  ................
	defb 0ffh,07eh,0ffh,000h,0f7h,0f7h,0ffh,080h,0dbh,0dbh,0ffh,080h,05dh,05dh,0ffh,0c0h	; 7e46  .~..........]]..
	defb 0fbh,0fbh,0ffh,0c0h,0d5h,0d5h,0ffh,0e0h,0a2h,0a2h,0ffh,0f0h,019h,019h,0ffh,0feh	; 7e56  ................
	defb 0f3h,0f3h,0bfh,0bfh,0c1h,0c1h,07fh,07fh,08ah,08ah,0b7h,0b7h,030h,030h,06ah,06ah	; 7e66  ............00jj
	defb 060h,060h,095h,095h,0e0h,0e0h,02ah,02ah,0f4h,014h,055h,055h,0f5h,015h,02eh,02eh	; 7e76  ``....**..UU....
	defb 0feh,00eh,01dh,01dh,0fch,00ch,02ah,02ah,0fch,004h,059h,059h,0fch,004h,032h,032h	; 7e86  ......**..YY..22
	defb 0feh,00eh,050h,050h,0f2h,072h,039h,039h,087h,087h,070h,070h,03ch,03ch,020h,020h	; 7e96  ..PP.r99..pp<<  
	defb 0c1h,0c1h,062h,062h,087h,087h,0c4h,0c4h,03fh,038h,0c0h,040h,05fh,050h,0e0h,020h	; 7ea6  ..bb....?8.@_P. 
	defb 0bfh,0b0h,0f0h,030h,0ffh,060h,0f4h,014h,0ffh,000h,0f8h,008h,0ffh,000h,0fch,004h	; 7eb6  ...0.`..........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,03eh,0ffh,000h,0ffh,07fh,0ffh,000h,0abh,0abh	; 7ec6  .......>........
	defb 0ffh,001h,0f5h,0f5h,0ffh,001h,0aah,0aah,0ffh,001h,0b5h,0b5h,0feh,002h,0e3h,0e3h	; 7ed6  ................
	defb 0ffh,003h,0c9h,0c9h,0fdh,005h,0cah,0cah,0feh,00eh,098h,098h,0fdh,01dh,038h,038h	; 7ee6  ..............88
	defb 0fah,01ah,078h,078h,0fch,03ch,0bdh,0b5h,0f5h,035h,0f9h,0e9h,0fdh,03dh,0f5h,0c5h	; 7ef6  ..xx.<...5...=..
	defb 0fah,01ah,0fdh,08dh,0ffh,00dh,0f5h,085h,0ffh,000h,0f9h,009h,0ffh,000h,0fbh,00ah	; 7f06  ................
	defb 0ffh,000h,0ffh,004h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,007h,0ffh,000h,0fah,01ah	; 7f16  ................
	defb 0ffh,000h,0f4h,014h,0ffh,000h,0fdh,01dh,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h	; 7f26  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7f36  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,080h,0ffh,000h,0ffh,0c0h,0ffh,000h	; 7f46  ................
	defb 07fh,078h,0ffh,0f8h,0ffh,0ffh,0ffh,0ffh,05fh,05fh,0ffh,0ffh,0bdh,0bdh,0dfh,0dfh	; 7f56  .x......__......
	defb 05ah,05ah,0bbh,0bbh,095h,095h,055h,055h,0aah,0aah,0eah,0eah,084h,084h,057h,057h	; 7f66  ZZ....UU......WW
	defb 08ch,08ch,0abh,0abh,008h,008h,055h,055h,028h,028h,0b2h,0b2h,0b8h,0b8h,079h,079h	; 7f76  ......UU((....yy
	defb 0f8h,078h,0a2h,0a2h,0f9h,009h,060h,060h,0f8h,008h,0c9h,0c9h,0fch,01ch,040h,040h	; 7f86  .x....``......@@
	defb 0eeh,06eh,0c0h,0c0h,0f8h,0f8h,0a0h,0a0h,080h,080h,0c6h,0c6h,01fh,01fh,0e2h,062h	; 7f96  .n.............b
	defb 0ffh,0e0h,0e8h,028h,0ffh,000h,0f4h,014h,0ffh,000h,0f8h,008h,0ffh,000h,0feh,006h	; 7fa6  ...(............
	defb 0ffh,000h,0ffh,003h,0ffh,000h,0ffh,001h,0ffh,000h,0ffh,001h,0ffh,000h,0ffh,001h	; 7fb6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,03eh,0ffh,000h,0dfh,05fh,0ffh,000h,0ebh,0ebh	; 7fc6  .......>..._....
	defb 0ffh,001h,0b5h,0b5h,0ffh,001h,0aah,0aah,0ffh,001h,0f5h,0f5h,0ffh,003h,048h,048h	; 7fd6  ..............HH
	defb 0feh,002h,0e1h,0e1h,0fdh,005h,0c4h,0c4h,0feh,00eh,089h,089h,0fdh,00dh,039h,039h	; 7fe6  ..............99
	defb 0fah,01ah,09ah,09ah,0fdh,01dh,033h,033h,0f6h,016h,067h,067h,0fch,01ch,0b3h,0b2h	; 7ff6  ......33..gg....
	defb 0fah,00ah,0e7h,0e4h,0ffh,007h,0c7h,0c4h,0ffh,000h,0ffh,078h,0ffh,000h,0ffh,000h	; 8006  ...........x....
	defb 0ffh,000h,0ffh,001h,0ffh,000h,0feh,00eh,0ffh,000h,0fbh,01bh,0ffh,000h,0f6h,016h	; 8016  ................
	defb 0ffh,000h,0fch,00ch,0ffh,000h,0fch,004h,0ffh,000h,0feh,006h,0ffh,000h,0ffh,003h	; 8026  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8036  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,080h,0ffh,000h,0ffh,0c0h,0ffh,000h	; 8046  ................
	defb 07fh,078h,0ffh,0f8h,0ffh,0ffh,0ffh,0ffh,07fh,07fh,0ffh,0ffh,03dh,03dh,07fh,07fh	; 8056  .x..........==..
	defb 01ah,01ah,0abh,0abh,015h,015h,055h,055h,02ah,02ah,0aah,0aah,004h,004h,057h,057h	; 8066  ......UU**....WW
	defb 000h,000h,0abh,0abh,008h,008h,055h,055h,0a8h,0a8h,032h,032h,0f8h,0f8h,059h,059h	; 8076  ......UU..22..YY
	defb 0f8h,038h,0b2h,0b2h,0f8h,008h,060h,060h,0fch,00ch,021h,021h,0fch,07ch,060h,060h	; 8086  .8....``..!!.|``
	defb 08eh,08eh,0a0h,0a0h,078h,078h,040h,040h,080h,080h,046h,046h,01fh,01fh,0e2h,0e2h	; 8096  ....xx@@..FF....
	defb 07fh,070h,0e8h,028h,0ffh,0c0h,0f4h,014h,0ffh,0c0h,0f8h,008h,0ffh,080h,0feh,006h	; 80a6  .p.(............
	defb 0ffh,000h,0ffh,003h,0ffh,000h,0ffh,001h,0ffh,000h,0ffh,001h,0ffh,000h,0ffh,001h	; 80b6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 80c6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,080h,0ffh,000h,0ffh,0c0h,0ffh,000h	; 80d6  ................
	defb 0ffh,0c0h,0ffh,000h,0ffh,0e0h,0ffh,000h,0ffh,0e0h,0ffh,000h,0ffh,0f0h,0ffh,000h	; 80e6  ................
	defb 0ffh,0f8h,0ffh,000h,0ffh,0f8h,0ffh,000h,0ffh,0fch,0ffh,000h,0dfh,0deh,0ffh,000h	; 80f6  ................
	defb 0bfh,0bfh,0ffh,000h,05fh,05fh,0ffh,080h,0efh,0efh,0ffh,0c0h,05fh,05fh,0ffh,0f0h	; 8106  ....__......__..
	defb 0abh,0abh,0ffh,0f8h,057h,057h,0bfh,0beh,02ah,02ah,0ffh,0ffh,055h,055h,05fh,05fh	; 8116  ....WW..**..UU__
	defb 00ah,00ah,0bbh,0bbh,015h,015h,057h,057h,080h,080h,0adh,0adh,070h,070h,052h,052h	; 8126  ......WW....ppRR
	defb 0ffh,08fh,001h,001h,0ffh,080h,0f8h,0f8h,0ffh,000h,0ffh,007h,0ffh,000h,0ffh,000h	; 8136  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8146  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8156  ................
	defb 0ffh,000h,0ffh,000h,0ffh,080h,0ffh,000h,0ffh,0c0h,0ffh,000h,0ffh,0c0h,0ffh,000h	; 8166  ................
	defb 0ffh,0e0h,0ffh,000h,0ffh,0f0h,0ffh,000h,0ffh,0f8h,0ffh,000h,0ffh,0fch,0ffh,000h	; 8176  ................
	defb 0bfh,0beh,0ffh,000h,07fh,07fh,0ffh,000h,0ffh,0ffh,0ffh,0c0h,05fh,05fh,0ffh,0f0h	; 8186  ............__..
	defb 0abh,0abh,0ffh,0f8h,057h,057h,0bfh,0beh,0aah,0aah,0ffh,0ffh,015h,015h,05fh,05fh	; 8196  ....WW........__
	defb 00ah,00ah,0bbh,0bbh,015h,015h,057h,057h,0c0h,0c0h,0adh,0adh,0f8h,038h,012h,012h	; 81a6  ......WW.....8..
	defb 0ffh,087h,089h,089h,0ffh,080h,0f8h,078h,0ffh,000h,0ffh,007h,0ffh,000h,0ffh,000h	; 81b6  .......x........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 81c6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 81d6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,003h,0ffh,080h,0ffh,000h,0ffh,007h,07fh,070h,0ffh,000h	; 81e6  .............p..
	defb 0ffh,00fh,0dfh,0dfh,0ffh,0c0h,0fdh,00dh,06bh,06bh,0ffh,0f0h,0f8h,008h,01fh,01fh	; 81f6  ........kk......
	defb 03fh,038h,0fbh,00bh,08dh,08dh,0ffh,0fch,0fdh,00dh,062h,062h,0dfh,0dch,0fdh,005h	; 8206  ?8........bb....
	defb 050h,050h,0afh,0aeh,0ffh,003h,0fch,0fch,057h,056h,0ffh,000h,0fah,0fah,02fh,02fh	; 8216  PP......WV....//
	defb 0ffh,001h,03fh,03fh,09fh,09fh,0feh,002h,0fdh,0fdh,02fh,02fh,0feh,002h,0b6h,0b6h	; 8226  ..??......//....
	defb 017h,017h,0fdh,005h,0a8h,0a8h,02fh,02fh,0fch,004h,000h,000h,0d5h,0d5h,0ffh,003h	; 8236  ......//........
	defb 007h,007h,08bh,08bh,0ffh,001h,0ffh,0ffh,007h,007h,0ffh,000h,0fdh,005h,02ah,02ah	; 8246  ..............**
	defb 0ffh,000h,0feh,002h,045h,045h,0ffh,000h,0feh,002h,0c2h,0c2h,0ffh,000h,0ffh,001h	; 8256  ....EE..........
	defb 085h,085h,0ffh,000h,0ffh,001h,082h,082h,0ffh,000h,0ffh,001h,005h,005h,0ffh,000h	; 8266  ................
	defb 0ffh,0c1h,04bh,04bh,0ffh,001h,03fh,031h,085h,085h,0ffh,003h,04fh,04dh,08bh,08bh	; 8276  ..KK..?1....OM..
	defb 0feh,002h,0a3h,0a3h,007h,007h,0ffh,003h,0f1h,0f1h,08eh,08eh,0ffh,001h,0f8h,008h	; 8286  ................
	defb 094h,094h,0ffh,000h,0fch,00ch,028h,028h,0ffh,000h,0f6h,016h,018h,018h,0ffh,000h	; 8296  ......((........
	defb 0efh,06fh,030h,030h,0ffh,000h,0cfh,0cdh,0e1h,0e1h,0ffh,001h,03fh,030h,0e0h,0e0h	; 82a6  .o00........?0..
	defb 0feh,002h,0bfh,0a0h,0d1h,0d1h,0ffh,003h,0ffh,0c0h,0a0h,0a0h,0ffh,001h,0ffh,040h	; 82b6  ...............@
	defb 0c0h,0c0h,0ffh,000h,0ffh,000h,0a0h,0a0h,0ffh,000h,0ffh,000h,0c9h,0c9h,0ffh,000h	; 82c6  ................
	defb 0ffh,000h,0c0h,040h,0ffh,000h,0ffh,000h,0c0h,040h,0ffh,000h,0ffh,000h,0e4h,064h	; 82d6  ...@.....@.....d
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 82e6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 82f6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8306  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,003h,0ffh,081h,0ffh,0e0h,0ffh,007h,0ffh,0ffh	; 8316  ................
	defb 0ffh,0f8h,0fah,00ah,0dbh,0dbh,07fh,07ch,0fdh,00dh,02eh,02eh,0dfh,0deh,0f8h,008h	; 8326  .......|........
	defb 01fh,01fh,0afh,0aeh,0ffh,00fh,043h,043h,057h,057h,0feh,006h,0b4h,0b4h,0afh,0afh	; 8336  ......CCWW......
	defb 0feh,002h,0eah,0eah,01fh,01fh,0fdh,00dh,0dfh,0dfh,0afh,0afh,0fah,00ah,054h,054h	; 8346  ..............TT
	defb 017h,017h,0fch,004h,000h,000h,0afh,0afh,0ffh,003h,0a3h,0a3h,075h,075h,0ffh,000h	; 8356  ............uu..
	defb 0feh,07eh,08bh,08bh,0ffh,000h,0fch,004h,017h,017h,0ffh,000h,0feh,002h,00ah,00ah	; 8366  .~..............
	defb 0ffh,000h,0feh,002h,085h,085h,0ffh,000h,0ffh,001h,08ah,08ah,0ffh,000h,0ffh,001h	; 8376  ................
	defb 015h,015h,0ffh,000h,0ffh,001h,002h,002h,0ffh,000h,0ffh,001h,005h,005h,0ffh,000h	; 8386  ................
	defb 0ffh,001h,043h,043h,0ffh,000h,0ffh,001h,045h,045h,0ffh,000h,0ffh,001h,042h,042h	; 8396  ..CC....EE....BB
	defb 0ffh,000h,0ffh,079h,005h,005h,0ffh,000h,0c7h,0c5h,08ah,08ah,0ffh,001h,053h,053h	; 83a6  ...y..........SS
	defb 085h,085h,0ffh,001h,0b0h,0b0h,08bh,08bh,0ffh,000h,0f8h,0f8h,056h,056h,0ffh,001h	; 83b6  ............VV..
	defb 00ch,00ch,00eh,00eh,0feh,002h,0bfh,0bfh,01ch,01ch,0feh,002h,0ffh,0e1h,09ch,09ch	; 83c6  ................
	defb 0ffh,003h,0ffh,080h,0f9h,0f9h,0ffh,000h,0ffh,000h,0a0h,0a0h,0ffh,000h,0ffh,000h	; 83d6  ................
	defb 0c0h,0c0h,0ffh,000h,0ffh,000h,080h,080h,0ffh,000h,0ffh,000h,0c9h,0c9h,0ffh,000h	; 83e6  ................
	defb 0ffh,000h,0e0h,060h,0ffh,000h,0ffh,000h,0c0h,040h,0ffh,000h,0ffh,000h,0e4h,064h	; 83f6  ...`.....@.....d
	defb 0ffh,000h,0ffh,067h,0ffh,000h,0ffh,000h,0fdh,0fdh,0ffh,0e0h,0ffh,000h,0d7h,0d7h	; 8406  ...g............
	defb 0ffh,0f0h,0ffh,000h,0aah,0aah,0cfh,0c8h,0ffh,001h,001h,001h,0ffh,0fch,0ffh,001h	; 8416  ................
	defb 0b0h,0b0h,0afh,0ach,0ffh,000h,0bah,0bah,057h,054h,0ffh,000h,0fbh,0fbh,02fh,02eh	; 8426  ........WT..../.
	defb 0ffh,000h,0ffh,07fh,0d7h,0d6h,0ffh,000h,0ffh,03fh,0ebh,0eah,0ffh,000h,0feh,07eh	; 8436  .........?.....~
	defb 097h,097h,0ffh,000h,0dbh,0dbh,02fh,02fh,0ffh,000h,0dah,0dah,01dh,01dh,0ffh,000h	; 8446  ......//........
	defb 0b4h,0b4h,06bh,06bh,0ffh,000h,0e1h,061h,0c5h,0c5h,0ffh,000h,0ffh,01fh,053h,053h	; 8456  ..kk...a......SS
	defb 0ffh,000h,0feh,002h,007h,007h,0ffh,000h,0ffh,001h,00ah,00ah,0ffh,000h,0ffh,001h	; 8466  ................
	defb 020h,020h,0ffh,000h,0ffh,001h,080h,080h,0ffh,000h,0ffh,003h,000h,000h,0ffh,000h	; 8476    ..............
	defb 0ffh,007h,080h,080h,0ffh,000h,0fdh,005h,041h,041h,0ffh,000h,0f9h,009h,086h,086h	; 8486  ........AA......
	defb 0ffh,000h,0fah,00ah,0c8h,0c8h,0ffh,007h,0f9h,089h,08ah,08ah,0fch,00ch,0f2h,0f2h	; 8496  ................
	defb 095h,095h,0f2h,012h,009h,009h,09dh,09dh,0f5h,015h,0a3h,0a3h,0c2h,0c2h,0fbh,01ah	; 84a6  ................
	defb 0f5h,075h,0e0h,060h,0ffh,014h,0fbh,01bh,0c0h,040h,0ffh,004h,0ffh,006h,0e4h,064h	; 84b6  .u.`.....@.....d
	defb 0ffh,000h,0ffh,000h,0d0h,050h,0ffh,000h,0ffh,000h,0e0h,020h,0ffh,000h,0ffh,000h	; 84c6  .....P..... ....
	defb 0f0h,030h,0ffh,000h,0ffh,000h,0e8h,028h,0ffh,000h,0ffh,000h,0f1h,011h,0ffh,000h	; 84d6  .0.....(........
	defb 0ffh,000h,0f8h,018h,0ffh,000h,0ffh,000h,0fch,00ch,0ffh,000h,0ffh,000h,0fdh,005h	; 84e6  ................
	defb 0ffh,000h,0ffh,000h,0feh,006h,0ffh,000h,0ffh,000h,0feh,002h,0ffh,000h,0ffh,000h	; 84f6  ................
	defb 0ffh,001h,0ffh,000h,0ffh,000h,0ffh,001h,0ffh,000h,0ffh,000h,0ffh,001h,0ffh,000h	; 8506  ................
	defb 0ffh,000h,0ffh,001h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8516  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,038h	; 8526  ...............8
	defb 0ffh,000h,0ffh,006h,0f7h,0f4h,0ffh,000h,0ffh,00fh,0dfh,0deh,0ffh,000h,0fah,00ah	; 8536  ................
	defb 0a5h,0a5h,0ffh,000h,0ffh,00fh,06fh,06fh,0ffh,000h,0f9h,019h,08dh,08dh,0ffh,080h	; 8546  ......oo........
	defb 0fch,01ch,072h,072h,0ffh,080h,0f5h,015h,0ddh,0ddh,07fh,040h,0fbh,00bh,076h,076h	; 8556  ..rr.......@..vv
	defb 0ffh,0c0h,0fbh,00bh,07fh,07fh,0ffh,0c0h,0f9h,009h,0ffh,0ffh,07fh,040h,0ffh,007h	; 8566  .............@..
	defb 0fbh,0fbh,0ffh,0e0h,0fdh,005h,0fah,0fah,0ffh,0e0h,0ffh,007h,0ach,0ach,0bfh,0b7h	; 8576  ................
	defb 0ffh,003h,0b8h,0b8h,0feh,0feh,0feh,002h,0c3h,0c3h,03dh,03dh,0ffh,001h,015h,015h	; 8586  ..........==....
	defb 048h,048h,0ffh,001h,0aeh,0aeh,090h,090h,0ffh,000h,0fch,0fch,040h,040h,0ffh,000h	; 8596  HH..........@@..
	defb 0f2h,032h,000h,000h,0ffh,000h,0e8h,028h,080h,080h,0ffh,01eh,0f1h,011h,001h,001h	; 85a6  .2.....(........
	defb 0e1h,021h,0f0h,010h,006h,006h,0d2h,052h,0edh,0adh,008h,008h,0eeh,0eeh,06ah,06ah	; 85b6  .!.....R......jj
	defb 00ah,00ah,0cfh,049h,025h,025h,047h,047h,0dfh,051h,016h,016h,085h,085h,0ffh,060h	; 85c6  ...I%%GG.Q.....`
	defb 087h,087h,043h,043h,0ffh,000h,0c6h,046h,0a8h,0a8h,0ffh,000h,0efh,02bh,0c2h,0c2h	; 85d6  ..CC...F.....+..
	defb 0ffh,000h,0ffh,019h,0a8h,0a8h,0ffh,000h,0ffh,000h,0d8h,0d8h,0ffh,000h,0ffh,000h	; 85e6  ................
	defb 0f5h,075h,0ffh,000h,0ffh,000h,0fah,01ah,0ffh,000h,0ffh,000h,0fdh,00dh,0ffh,000h	; 85f6  .u..............
	defb 0ffh,000h,0feh,006h,0ffh,000h,0ffh,000h,0ffh,007h,0ffh,000h,0ffh,000h,0ffh,007h	; 8606  ................
	defb 0ffh,000h,0ffh,000h,0fdh,005h,0ffh,000h,0ffh,000h,0feh,002h,0ffh,000h,0ffh,000h	; 8616  ................
	defb 0ffh,003h,0ffh,000h,0ffh,000h,0feh,002h,0ffh,000h,0ffh,000h,0ffh,001h,0ffh,000h	; 8626  ................
	defb 0ffh,000h,0ffh,001h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8636  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8646  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,003h,0ffh,000h	; 8656  ................
	defb 0ffh,000h,0ffh,00fh,0ffh,000h,0ffh,000h,0feh,01eh,0ffh,000h,0ffh,000h,0f1h,031h	; 8666  ...............1
	defb 0ffh,000h,0ffh,000h,0e8h,068h,0ffh,001h,0ffh,0f0h,0f5h,0f5h,0ffh,00fh,08fh,08fh	; 8676  .....h..........
	defb 0a4h,0a4h,0fbh,07bh,037h,037h,052h,052h,0d7h,0d7h,029h,029h,081h,081h,0d2h,0d2h	; 8686  ...{77RR..))....
	defb 079h,079h,083h,083h,0f8h,0f8h,08ch,08ch,08ch,08ch,0dch,05ch,0f9h,0f9h,0b1h,0b1h	; 8696  yy.........\....
	defb 0eeh,06eh,04ch,04ch,0c6h,0c6h,0dch,05ch,0f2h,0f2h,0a8h,0a8h,0b8h,0b8h,09ch,09ch	; 86a6  .nLL...\........
	defb 0c8h,0c8h,0d6h,0d6h,072h,072h,0d0h,0d0h,0d6h,0d6h,03bh,03bh,0f0h,070h,0fdh,07dh	; 86b6  ....rr....;;.p.}
	defb 07fh,07ch,0e2h,022h,0ffh,00fh,0ffh,0c0h,0f3h,073h,0ffh,000h,0ffh,003h,0ffh,01fh	; 86c6  .|.".....s......
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 86d6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,080h,0ffh,000h,0ffh,000h,0ffh,080h	; 86e6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0c0h,0ffh,000h,0ffh,000h,0bfh,0b0h,0ffh,000h,0ffh,000h	; 86f6  ................
	defb 04fh,04ch,0ffh,000h,0ffh,000h,097h,096h,0ffh,000h,0ffh,000h,00bh,00bh,0ffh,000h	; 8706  OL..............
	defb 0ffh,000h,007h,007h,0ffh,000h,0ffh,000h,049h,049h,0ffh,080h,0ffh,000h,0c2h,0c2h	; 8716  ........II......
	defb 0ffh,080h,0ffh,000h,0e1h,0e1h,07fh,040h,0ffh,000h,01ch,01ch,0ffh,0e0h,0ffh,000h	; 8726  .......@........
	defb 082h,082h,07fh,070h,0ffh,000h,0e0h,0e0h,03fh,038h,0ffh,000h,09ch,09ch,07fh,07ch	; 8736  ...p....?8.....|
	defb 0ffh,000h,003h,003h,02fh,02eh,0ffh,000h,001h,001h,0d7h,0d7h,0ffh,080h,002h,002h	; 8746  ..../...........
	defb 0afh,0afh,0ffh,0e0h,001h,001h,05dh,05dh,07fh,078h,004h,004h,0aah,0aah,0bfh,0bch	; 8756  ......]].x......
	defb 011h,011h,075h,075h,057h,056h,000h,000h,028h,028h,0bfh,0bfh,000h,000h,041h,041h	; 8766  ..uuWV..((....AA
	defb 057h,057h,080h,080h,0a2h,0a2h,0edh,0edh,000h,000h,0c0h,0c0h,057h,057h,001h,001h	; 8776  WW..........WW..
	defb 082h,082h,0ebh,0ebh,00bh,00bh,045h,045h,0dfh,0dfh,00dh,00dh,003h,003h,0abh,0abh	; 8786  ......EE........
	defb 01eh,01eh,007h,007h,057h,057h,006h,006h,00eh,00eh,0aeh,0aeh,00ch,00ch,005h,005h	; 8796  ....WW..........
	defb 07dh,07dh,085h,085h,00ah,00ah,0ebh,0ebh,084h,084h,017h,017h,0d5h,0d5h,044h,044h	; 87a6  }}............DD
	defb 0afh,0afh,0a0h,0a0h,0c2h,0c2h,085h,085h,004h,004h,0e1h,0e1h,0cah,0cah,088h,088h	; 87b6  ................
	defb 0f3h,073h,0a5h,0a5h,080h,080h,0f8h,018h,0d2h,0d2h,0c0h,0c0h,0fch,00ch,065h,065h	; 87c6  .s............ee
	defb 062h,062h,0feh,006h,030h,030h,0b0h,0b0h,0ffh,001h,0d8h,0d8h,058h,058h,0ffh,000h	; 87d6  bb..00......XX..
	defb 0edh,0edh,008h,008h,0ffh,000h,0feh,0feh,030h,030h,0ffh,000h,0dfh,05fh,010h,010h	; 87e6  ........00..._..
	defb 0ffh,000h,0f6h,076h,031h,031h,0ffh,000h,0eah,02ah,05ah,05ah,0ffh,000h,0f3h,013h	; 87f6  ...v11...*ZZ....
	defb 03dh,03dh,0ffh,000h,0feh,00eh,07fh,063h,0ffh,000h,0f5h,015h,03fh,020h,0ffh,000h	; 8806  ==.....c....? ..
	defb 0f8h,078h,03fh,020h,0ffh,000h,0a5h,0a5h,0ffh,0c0h,0ffh,000h,0dfh,0dfh,0ffh,000h	; 8816  .x? ............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8826  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8836  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0c0h,0ffh,000h,0ffh,000h	; 8846  ................
	defb 0ffh,0f0h,0ffh,000h,0ffh,000h,05fh,058h,0ffh,000h,0ffh,000h,02fh,02ch,0ffh,000h	; 8856  ......_X..../,..
	defb 0ffh,000h,097h,096h,0ffh,000h,0ffh,000h,00bh,00bh,0ffh,0e0h,0ffh,000h,046h,046h	; 8866  ..............FF
	defb 0ffh,0ffh,0ffh,0c0h,033h,033h,07bh,07bh,0ffh,0fch,0f9h,0f9h,0efh,0efh,05fh,05fh	; 8876  ....33{{......__
	defb 02dh,02dh,056h,056h,0abh,0abh,080h,080h,0adh,0adh,015h,015h,0f8h,0f8h,09ah,09ah	; 8886  --VV............
	defb 0aeh,0aeh,017h,017h,028h,028h,055h,055h,04ah,04ah,018h,018h,0aeh,0aeh,000h,000h	; 8896  ....((UUJJ......
	defb 031h,031h,05dh,05dh,036h,036h,054h,054h,0fah,0fah,060h,060h,010h,010h,07dh,07dh	; 88a6  11]]66TT..``..}}
	defb 000h,000h,072h,072h,016h,016h,081h,081h,028h,028h,02bh,02bh,016h,016h,031h,031h	; 88b6  ..rr....((++..11
	defb 015h,015h,00fh,00fh,011h,011h,00ah,00ah,007h,007h,0ach,0ach,001h,001h,012h,012h	; 88c6  ................
	defb 0e7h,0e7h,000h,000h,007h,007h,070h,070h,0d5h,0d5h,081h,081h,0dch,0dch,03ch,03ch	; 88d6  ......pp......<<
	defb 0a0h,0a0h,0aeh,0aeh,08ch,08ch,0d1h,0d1h,0bbh,0bbh,006h,006h,068h,068h,0cdh,0cdh	; 88e6  ............hh..
	defb 0c3h,0c3h,030h,030h,058h,058h,0a1h,0a1h,05ah,05ah,004h,004h,001h,001h,02dh,02dh	; 88f6  ..00XX..ZZ....--
	defb 000h,000h,001h,001h,0e6h,0e6h,0a8h,0a8h,001h,001h,0ffh,01fh,0d5h,0d5h,000h,000h	; 8906  ................
	defb 0ffh,000h,0fah,0fah,080h,080h,0ffh,000h,0ffh,03fh,050h,050h,0ffh,000h,0fbh,00bh	; 8916  .........?PP....
	defb 0fah,0fah,0ffh,000h,0ffh,007h,0fdh,0fdh,0ffh,000h,0feh,002h,0bfh,0b3h,0ffh,000h	; 8926  ................
	defb 0ffh,003h,05fh,058h,0ffh,000h,0fch,00ch,0efh,0e8h,0ffh,000h,0f9h,009h,03fh,030h	; 8936  .._X..........?0
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8946  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8956  ................
	defb 0ffh,000h,0ffh,03fh,0ffh,000h,0ffh,000h,0ffh,0ffh,0ffh,000h,0ffh,003h,0abh,0abh	; 8966  ...?............
	defb 0ffh,000h,0ffh,007h,075h,075h,0ffh,000h,0fdh,03dh,0cah,0cah,0ffh,000h,0fah,0fah	; 8976  ....uu...=......
	defb 0d5h,0d5h,0ffh,00fh,0ddh,0ddh,0c2h,0c2h,0ffh,03fh,0a8h,0a8h,085h,085h,0f5h,0f5h	; 8986  .........?......
	defb 056h,056h,0cbh,0cbh,0ebh,0ebh,0c5h,0c5h,095h,095h,075h,075h,001h,001h,00bh,00bh	; 8996  VV........uu....
	defb 0c2h,0c2h,041h,041h,087h,087h,069h,069h,005h,005h,02ah,02ah,0a0h,0a0h,011h,011h	; 89a6  ..AA..ii..**....
	defb 087h,087h,064h,064h,021h,021h,00ah,00ah,0a0h,0a0h,005h,005h,025h,025h,030h,030h	; 89b6  ..dd!!......%%00
	defb 00bh,00bh,093h,093h,050h,050h,087h,087h,027h,027h,0e0h,0e0h,01bh,01bh,08ah,08ah	; 89c6  ....PP..''......
	defb 008h,008h,01fh,01fh,041h,041h,010h,010h,037h,037h,080h,080h,000h,000h,00ah,00ah	; 89d6  ....AA..77......
	defb 098h,098h,002h,002h,0d7h,0d7h,0cdh,0cdh,045h,045h,0bfh,0bfh,043h,043h,01ah,01ah	; 89e6  ........EE..CC..
	defb 0f7h,0f7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,071h,0ffh,07bh,0ffh,08dh	; 89f6  ...........q.{..
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,080h,0ffh,000h	; 8a06  ................
	defb 0ffh,000h,0ffh,080h,0ffh,000h,0ffh,000h,0ffh,0c0h,0ffh,000h,0ffh,000h,0ffh,0c0h	; 8a16  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0c0h,0ffh,000h,0ffh,000h,0ffh,0e0h,0ffh,000h,0ffh,000h	; 8a26  ................
	defb 0ffh,0e0h,0ffh,000h,0ffh,000h,0bfh,0b0h,0ffh,000h,0ffh,000h,07fh,070h,0ffh,000h	; 8a36  .............p..
	defb 0ffh,000h,0bfh,0b8h,0ffh,000h,0ffh,000h,07fh,078h,0ffh,000h,0ffh,000h,0afh,0ach	; 8a46  .........x......
	defb 0ffh,000h,0ffh,000h,057h,056h,0ffh,000h,0ffh,000h,0afh,0afh,0ffh,000h,0ffh,000h	; 8a56  ....WV..........
	defb 057h,057h,0ffh,080h,0ffh,000h,08ah,08ah,0ffh,0c0h,0ffh,000h,015h,015h,0ffh,0e0h	; 8a66  WW..............
	defb 0ffh,000h,02ah,02ah,0ffh,0f0h,0ffh,000h,091h,091h,05fh,058h,0ffh,000h,022h,022h	; 8a76  ..**......_X..""
	defb 0afh,0aeh,0ffh,000h,005h,005h,057h,057h,0ffh,080h,010h,010h,08ah,08ah,0ffh,0e0h	; 8a86  ......WW........
	defb 001h,001h,015h,015h,07fh,07ah,000h,000h,02ah,02ah,0afh,0afh,040h,040h,011h,011h	; 8a96  .....z..**..@@..
	defb 056h,056h,0a0h,0a0h,000h,000h,0a9h,0a9h,0f5h,075h,001h,001h,014h,014h,0ffh,00fh	; 8aa6  VV.......u......
	defb 0a8h,0a8h,020h,020h,0ffh,000h,0fdh,0fdh,016h,016h,0ffh,000h,0ffh,007h,0fdh,0fdh	; 8ab6  ..  ............
	defb 0ffh,080h,0ffh,000h,0ffh,000h,0ffh,0c0h,0ffh,000h,0ffh,000h,0ffh,0e0h,0ffh,000h	; 8ac6  ................
	defb 0ffh,000h,07fh,060h,0ffh,000h,0ffh,000h,0ffh,0f0h,0ffh,000h,0ffh,000h,07fh,070h	; 8ad6  ...`...........p
	defb 0ffh,000h,0ffh,000h,0bfh,0b8h,0ffh,000h,0ffh,000h,07fh,078h,0ffh,000h,0ffh,000h	; 8ae6  ...........x....
	defb 0ffh,0f8h,0ffh,000h,0ffh,000h,0efh,0ech,0ffh,000h,0ffh,000h,0ffh,0feh,0ffh,000h	; 8af6  ................
	defb 0ffh,000h,0d7h,0d7h,0ffh,000h,0ffh,000h,06fh,06fh,0ffh,080h,0ffh,000h,0b7h,0b7h	; 8b06  ........oo......
	defb 0ffh,0c0h,0ffh,000h,03ah,03ah,0ffh,0e0h,0ffh,000h,055h,055h,07fh,070h,0ffh,000h	; 8b16  ....::....UU.p..
	defb 032h,032h,0bfh,0b8h,0ffh,000h,019h,019h,07fh,07ch,0ffh,000h,06ch,06ch,0afh,0afh	; 8b26  22.......|..ll..
	defb 0ffh,000h,095h,095h,057h,057h,0ffh,0c0h,028h,028h,02ah,02ah,0ffh,0f0h,018h,018h	; 8b36  ....WW..((**....
	defb 051h,051h,07fh,07ch,0d8h,0d8h,002h,002h,0afh,0afh,0ach,0ach,024h,024h,057h,057h	; 8b46  QQ.|........$$WW
	defb 0a4h,0a4h,000h,000h,08ah,08ah,068h,068h,000h,000h,005h,005h,038h,038h,088h,088h	; 8b56  ......hh....88..
	defb 088h,088h,055h,055h,001h,001h,002h,002h,0fah,0fah,0a8h,0a8h,020h,020h,0ffh,01fh	; 8b66  ..UU........  ..
	defb 0d5h,0d5h,054h,054h,0ffh,000h,0ffh,03fh,0eah,0eah,0ffh,000h,0ffh,000h,0ffh,01fh	; 8b76  ..TT...?........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8b86  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0c0h	; 8b96  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0f8h,0ffh,000h,0ffh,000h,0ffh,0feh,0ffh,000h,0ffh,000h	; 8ba6  ................
	defb 0ffh,0ffh,0ffh,000h,0ffh,000h,0efh,0efh,0ffh,080h,0ffh,000h,0dbh,0dbh,0ffh,0c0h	; 8bb6  ................
	defb 0ffh,000h,0efh,0efh,0ffh,0e0h,0ffh,000h,0d7h,0d7h,0ffh,0f8h,0ffh,000h,0abh,0abh	; 8bc6  ................
	defb 0dfh,0deh,0ffh,000h,0d7h,0d7h,0fbh,0fbh,0ffh,080h,0afh,0afh,077h,077h,0ffh,0e0h	; 8bd6  ............ww..
	defb 057h,057h,0beh,0beh,0ffh,0fch,0afh,0afh,075h,075h,0dfh,0dfh,05eh,05eh,0bah,0bah	; 8be6  WW......uu..^^..
	defb 0afh,0afh,0bdh,0bdh,057h,057h,05bh,05bh,0f6h,0f6h,0aah,0aah,0b7h,0b7h,0fdh,0fdh	; 8bf6  ....WW[[........
	defb 055h,055h,05bh,05bh,05fh,05fh,0eah,0eah,0b5h,0b5h,0abh,0abh,0a9h,0a9h,00ah,00ah	; 8c06  UU[[__..........
	defb 015h,015h,030h,030h,0a5h,0a5h,042h,042h,058h,058h,002h,002h,010h,010h,02ch,02ch	; 8c16  ..00..BBXX....,,
	defb 0c4h,0c4h,044h,044h,087h,087h,0a2h,0a2h,0ffh,0ffh,0c2h,0c2h,0d8h,0d8h,0fdh,0fdh	; 8c26  ..DD............
	defb 0f1h,071h,016h,016h,076h,066h,0ech,0cch,04bh,04bh,0fbh,08bh,0f7h,037h,0beh,0beh	; 8c36  .q..vf..KK...7..
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8c46  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8c56  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8c66  ................
	defb 0ffh,000h,0ffh,000h,0ffh,010h,0ffh,0c0h,0ffh,000h,0ffh,070h,0ffh,0fch,0ffh,00fh	; 8c76  ...........p....
	defb 0dfh,0d0h,05fh,05fh,0f5h,0f5h,03fh,020h,0aah,0aah,0b0h,0b0h,0ffh,0c0h,014h,014h	; 8c86  ..__..? ........
	defb 04fh,04fh,0ffh,000h,041h,041h,0ffh,0f0h,0ffh,000h,0ffh,0feh,0ffh,000h,0ffh,000h	; 8c96  OO..AA..........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,018h,0ffh,000h,0ffh,000h	; 8ca6  ................
	defb 0e7h,026h,0ffh,000h,0ffh,000h,0dfh,05fh,0ffh,000h,0ffh,000h,0fdh,065h,0ffh,000h	; 8cb6  .&....._.....e..
	defb 0ffh,000h,0ffh,04fh,0ffh,080h,0ffh,000h,0fdh,00dh,0ffh,0f0h,0ffh,000h,0f3h,032h	; 8cc6  ...O...........2
	defb 0ffh,0ffh,0ffh,003h,0ebh,0eah,057h,057h,0fdh,0fdh,057h,054h,0abh,0abh,0dah,0dah	; 8cd6  ......WW..WT....
	defb 08fh,08ch,054h,054h,0ach,0ach,01fh,018h,08ah,08ah,000h,000h,07fh,070h,000h,000h	; 8ce6  ..TT.........p..
	defb 015h,015h,0ffh,0c0h,0a4h,0a4h,07fh,07eh,0ffh,000h,0ffh,0ffh,0ffh,0c0h,0ffh,000h	; 8cf6  .......~........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,080h,0ffh,000h,0ffh,000h,0ffh,0e0h,0ffh,000h	; 8d06  ................
	defb 0ffh,000h,0ffh,0f8h,0ffh,000h,0ffh,000h,05fh,05fh,0ffh,080h,0ffh,000h,0b7h,0b7h	; 8d16  ........__......
	defb 0ffh,0f0h,0ffh,000h,05ah,05ah,0ffh,0ffh,0ffh,000h,0adh,0adh,0d6h,0d6h,0ffh,0e0h	; 8d26  ....ZZ..........
	defb 05ah,05ah,0abh,0abh,0ffh,0f8h,00dh,00dh,055h,055h,07fh,07fh,0c2h,0c2h,08ah,08ah	; 8d36  ZZ......UU......
	defb 0abh,0abh,014h,014h,025h,025h,057h,057h,00ah,00ah,0aah,0aah,00ah,00ah,0a7h,0a7h	; 8d46  ....%%WW........
	defb 0f0h,0f0h,061h,061h,0ddh,0dch,01eh,01eh,0d0h,090h,0feh,0a6h,00fh,089h,0ffh,0ffh	; 8d56  ..aa............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8d66  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8d76  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,078h,0ffh,0f1h,0a7h,0a6h,07fh,07fh,0f9h,0f9h	; 8d86  .......x........
	defb 0adh,0adh,053h,053h,01ah,01ah,087h,086h,040h,040h,03fh,038h,0ffh,0ffh,0ffh,0c0h	; 8d96  ..SS....@@?8....
	defb 0ffh,000h,0ffh,000h,0ffh,00fh,0ffh,000h,0ffh,000h,0f0h,070h,0ffh,000h,0ffh,001h	; 8da6  ...........p....
	defb 080h,080h,0ffh,000h,0feh,006h,000h,000h,0ffh,000h,0f8h,008h,000h,000h,0ffh,000h	; 8db6  ................
	defb 0f0h,010h,000h,000h,0ffh,000h,0e0h,020h,000h,000h,0ffh,000h,0d0h,050h,000h,000h	; 8dc6  ....... .....P..
	defb 0ffh,000h,0d0h,050h,010h,010h,0ffh,000h,090h,090h,00ah,00ah,0ffh,000h,0b8h,0a8h	; 8dd6  ...P............
	defb 00dh,00dh,0ffh,000h,0bch,0ach,007h,007h,0ffh,000h,0beh,0aeh,007h,004h,0ffh,001h	; 8de6  ................
	defb 03fh,027h,007h,004h,0ffh,001h,07eh,046h,00fh,008h,0ffh,001h,078h,048h,03fh,030h	; 8df6  ?'....~F....xH?0
	defb 0ffh,001h,078h,048h,0ffh,0e0h,0ffh,001h,079h,049h,0ffh,0c0h,0ffh,001h,07dh,04dh	; 8e06  ..xH....yI....}M
	defb 0ffh,080h,0feh,002h,07ah,04ah,0ffh,080h,0fch,004h,0feh,086h,07fh,040h,0ffh,007h	; 8e16  ....zJ.......@..
	defb 0fch,004h,0bfh,0a0h,0ffh,000h,0ffh,007h,0ffh,0e0h,0ffh,000h,0ffh,000h,0ffh,000h	; 8e26  ................
	defb 0ffh,000h,0ffh,000h,0ffh,03eh,0ffh,000h,0ffh,001h,0c1h,0c1h,0ffh,000h,0feh,006h	; 8e36  .....>..........
	defb 000h,000h,0ffh,000h,0f8h,018h,000h,000h,0ffh,000h,0e0h,020h,000h,000h,0ffh,000h	; 8e46  ........... ....
	defb 0c0h,040h,000h,000h,0ffh,000h,080h,080h,000h,000h,0ffh,001h,000h,000h,000h,000h	; 8e56  .@..............
	defb 0ffh,001h,001h,001h,000h,000h,0feh,002h,000h,000h,084h,084h,0feh,002h,080h,080h	; 8e66  ................
	defb 0aah,0aah,0fch,004h,080h,080h,0d5h,0d5h,0fdh,005h,0c0h,0c0h,07fh,07fh,0fdh,005h	; 8e76  ................
	defb 0c0h,0c0h,07fh,060h,0f9h,009h,0e0h,0e0h,07fh,040h,0fbh,00bh,070h,070h,07fh,040h	; 8e86  ...`.....@..pp.@
	defb 0f2h,012h,0fch,0cch,07fh,040h,0f6h,016h,0fch,084h,03fh,020h,0e5h,025h,0feh,002h	; 8e96  .....@....? .%..
	defb 03fh,020h,0cfh,04fh,0ffh,003h,03fh,020h,0f9h,079h,0ffh,001h,03fh,030h,0fah,01ah	; 8ea6  ? .O..? .y..?0..
	defb 0ffh,081h,00fh,008h,0ffh,007h,0ffh,081h,017h,014h,0ffh,000h,0ffh,001h,0ffh,0fch	; 8eb6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,003h,0ffh,000h,0ffh,000h,0fch,01ch,0ffh,000h,0ffh,000h	; 8ec6  ................
	defb 0e0h,0e0h,0ffh,000h,0ffh,003h,000h,000h,0ffh,000h,0fch,004h,000h,000h,0ffh,000h	; 8ed6  ................
	defb 0f8h,008h,000h,000h,0ffh,000h,0f0h,010h,000h,000h,0ffh,000h,0e0h,020h,008h,008h	; 8ee6  ............. ..
	defb 0ffh,000h,0d0h,050h,000h,000h,0ffh,000h,0d0h,050h,000h,000h,0ffh,000h,090h,090h	; 8ef6  ...P.....P......
	defb 004h,004h,0ffh,000h,0b0h,0b0h,004h,004h,0ffh,001h,078h,048h,007h,007h,0ffh,001h	; 8f06  ..........xH....
	defb 07ch,05ch,00fh,00fh,0ffh,001h,07ch,07ch,00fh,008h,0ffh,001h,07eh,07eh,01fh,010h	; 8f16  |\....||....~~..
	defb 0feh,002h,07ch,05ch,03fh,030h,0feh,002h,0fch,084h,02fh,028h,0feh,002h,0fch,084h	; 8f26  ..|\?0..../(....
	defb 05fh,058h,0feh,002h,0f8h,088h,0efh,0e8h,0fch,004h,0f9h,089h,0ffh,0f8h,0fdh,005h	; 8f36  _X..............
	defb 0f8h,008h,07fh,040h,0ffh,006h,0f8h,008h,0bfh,0a0h,0ffh,000h,0ffh,007h,0ffh,0e0h	; 8f46  ...@............
	defb 0ffh,000h,0ffh,000h,0ffh,07eh,0ffh,000h,0ffh,003h,081h,081h,0ffh,000h,0fch,00ch	; 8f56  .....~..........
	defb 000h,000h,0ffh,000h,0f0h,030h,000h,000h,0ffh,000h,0c0h,040h,000h,000h,0ffh,000h	; 8f66  .....0.....@....
	defb 080h,080h,000h,000h,0ffh,001h,000h,000h,000h,000h,0feh,002h,001h,001h,000h,000h	; 8f76  ................
	defb 0feh,002h,000h,000h,000h,000h,0fch,004h,000h,000h,000h,000h,0fdh,005h,000h,000h	; 8f86  ................
	defb 088h,088h,0f9h,009h,000h,000h,0d5h,0d5h,0fbh,00bh,000h,000h,0feh,0feh,0fbh,00bh	; 8f96  ................
	defb 001h,001h,0ffh,007h,0fbh,00bh,081h,081h,0ffh,000h,0f3h,013h,003h,003h,0ffh,000h	; 8fa6  ................
	defb 0f6h,016h,007h,006h,0ffh,000h,0f6h,016h,00fh,00eh,0ffh,000h,0f4h,014h,03bh,03ah	; 8fb6  ..............;:
	defb 0ffh,000h,0e8h,028h,0f1h,0d1h,0ffh,000h,0f1h,031h,0f8h,088h,0ffh,080h,0f0h,030h	; 8fc6  ...(.....1.....0
	defb 0f9h,089h,07fh,040h,0f1h,031h,07fh,047h,0ffh,0c0h,0ffh,01fh,0ffh,0c0h,0ffh,000h	; 8fd6  ...@.1.G........
	defb 0ffh,0c0h,0ffh,01ch,03fh,03fh,0e3h,0e3h,000h,000h,041h,041h,000h,000h,000h,000h	; 8fe6  ....??....AA....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h	; 8ff6  ................
	defb 042h,042h,000h,000h,0b2h,0b2h,002h,002h,05ch,05ch,003h,003h,0f4h,0f4h,006h,006h	; 9006  BB......\\......
	defb 0f8h,038h,00dh,00dh,0f8h,008h,01fh,01fh,0fch,004h,07fh,077h,0fch,004h,03eh,026h	; 9016  .8.........w..>&
	defb 0feh,002h,03eh,022h,0feh,002h,03eh,022h,0feh,002h,03fh,021h,0feh,002h,07fh,060h	; 9026  ..>"..>"..?!...`
	defb 0ffh,001h,03fh,020h,0ffh,001h,01fh,010h,0ffh,000h,0afh,0a8h,0ffh,000h,0ffh,078h	; 9036  ..? ...........x
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,0ffh,0e3h,002h,002h,01eh,01eh,000h,000h,002h,002h	; 9046  ................
	defb 000h,000h,001h,001h,000h,000h,001h,001h,000h,000h,000h,000h,004h,004h,000h,000h	; 9056  ................
	defb 000h,000h,001h,001h,008h,008h,008h,008h,088h,088h,009h,009h,048h,048h,01bh,01ah	; 9066  ............HH..
	defb 0b8h,0b8h,077h,074h,0d8h,0d8h,03fh,038h,0f4h,034h,01fh,018h,0feh,00eh,00fh,008h	; 9076  ..wt..?8.4......
	defb 0ffh,001h,087h,084h,0ffh,000h,0e7h,0e4h,0ffh,000h,087h,084h,0ffh,001h,04fh,04ch	; 9086  ..............OL
	defb 0ffh,001h,0f3h,0f2h,0ffh,000h,0e5h,025h,0ffh,000h,0ffh,01fh,0ffh,000h,0ffh,000h	; 9096  .......%........
	defb 0ffh,0f0h,0ffh,000h,00fh,00fh,0ffh,0c0h,000h,000h,03fh,03fh,000h,000h,040h,040h	; 90a6  ..........??..@@
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,002h,000h,000h,000h,000h	; 90b6  ................
	defb 000h,000h,000h,000h,000h,000h,001h,001h,000h,000h,080h,080h,0a8h,0a8h,080h,080h	; 90c6  ................
	defb 055h,055h,080h,080h,0fbh,0fbh,0c0h,0c0h,0fdh,00dh,040h,040h,0ffh,003h,0e0h,0e0h	; 90d6  UU........@@....
	defb 0ffh,000h,0f0h,0f0h,0ffh,001h,0b0h,0b0h,0ffh,001h,07ch,07ch,0feh,002h,03fh,023h	; 90e6  ..........||..?#
	defb 0feh,002h,01fh,010h,0ffh,001h,0afh,0a8h,0ffh,000h,0ffh,078h,0ffh,000h,0ffh,000h	; 90f6  ...........x....
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,0ffh,0e3h,004h,004h,01eh,01eh,000h,000h,00ah,00ah	; 9106  ................
	defb 000h,000h,001h,001h,000h,000h,001h,001h,000h,000h,010h,010h,000h,000h,000h,000h	; 9116  ................
	defb 008h,008h,001h,001h,000h,000h,008h,008h,010h,010h,001h,001h,050h,050h,013h,012h	; 9126  ............PP..
	defb 0b0h,0b0h,017h,014h,060h,060h,02fh,028h,0e0h,0e0h,07fh,078h,0e1h,021h,0dfh,0d8h	; 9136  ....``/(...x.!..
	defb 0e0h,020h,0bfh,0b0h,0f0h,010h,0ffh,0c0h,0f8h,008h,0ffh,080h,0f8h,008h,0ffh,0c0h	; 9146  . ..............
	defb 0fch,00ch,0ffh,0e0h,0f6h,016h,01fh,010h,0feh,01eh,02fh,028h,0ffh,001h,0ffh,0f8h	; 9156  ........../(....
	defb 0ffh,034h,0ffh,000h,0ebh,0ebh,0ffh,080h,024h,024h,07fh,040h,035h,035h,03fh,020h	; 9166  .4......$$.@55? 
	defb 011h,011h,0bfh,0a0h,000h,000h,01fh,010h,010h,010h,02fh,028h,010h,010h,01fh,018h	; 9176  ........../(....
	defb 009h,009h,05fh,058h,03eh,036h,0afh,0a8h,07fh,041h,0afh,0a8h,0ffh,081h,07fh,070h	; 9186  .._X>6...A.....p
	defb 0ffh,0c0h,0ffh,0c0h,0ffh,0c0h,0ffh,000h,03fh,020h,0ffh,000h,03fh,020h,0ffh,000h	; 9196  ........? ..? ..
	defb 01fh,010h,0ffh,000h,01fh,010h,0ffh,000h,00fh,008h,0ffh,000h,0c7h,0c6h,0ffh,000h	; 91a6  ................
	defb 0e1h,021h,0ffh,000h,0f2h,012h,0ffh,080h,0ffh,00fh,0ffh,080h,0ffh,000h,0ffh,000h	; 91b6  .!..............
	defb 0ffh,000h,0ffh,000h,0ffh,040h,0ffh,000h,0bfh,0b8h,0ffh,000h,047h,044h,0ffh,000h	; 91c6  .....@......GD..
	defb 053h,052h,0ffh,000h,01bh,01ah,0ffh,000h,009h,009h,0ffh,000h,002h,002h,0ffh,080h	; 91d6  SR..............
	defb 001h,001h,0ffh,080h,097h,097h,0ffh,080h,0eah,06ah,0ffh,080h,0fah,01ah,0ffh,080h	; 91e6  .........j......
	defb 0f7h,017h,0ffh,000h,0ffh,00ch,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 91f6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9206  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9216  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,034h,0ffh,000h,0ebh,0ebh,0ffh,080h	; 9226  .........4......
	defb 024h,024h,07fh,040h,015h,015h,03fh,020h,011h,011h,0bfh,0a0h,000h,000h,01fh,010h	; 9236  $$.@..? ........
	defb 000h,000h,02fh,028h,008h,008h,01fh,018h,005h,005h,07fh,078h,09eh,09ah,0afh,0a8h	; 9246  ../(.......x....
	defb 0bfh,0a1h,0afh,0a8h,0ffh,0c1h,07fh,070h,0ffh,080h,0ffh,0c0h,07fh,040h,0ffh,000h	; 9256  .......p.....@..
	defb 07fh,040h,0ffh,000h,03fh,020h,0ffh,000h,01fh,010h,0ffh,000h,00fh,008h,0ffh,000h	; 9266  .@..? ..........
	defb 0c7h,0c6h,0ffh,000h,0e1h,021h,0ffh,000h,0f2h,012h,0ffh,080h,0ffh,00fh,0ffh,080h	; 9276  .....!..........
	defb 0ffh,000h,0ffh,000h,0ffh,040h,0ffh,000h,0bfh,0b8h,0ffh,000h,047h,044h,0ffh,000h	; 9286  .....@......GD..
	defb 053h,052h,0ffh,000h,01bh,01ah,0ffh,000h,001h,001h,0ffh,000h,002h,002h,0ffh,080h	; 9296  SR..............
	defb 001h,001h,0ffh,080h,097h,097h,0ffh,080h,0eah,0eah,0ffh,080h,0fah,01ah,0ffh,080h	; 92a6  ................
	defb 0f7h,017h,0ffh,000h,0ffh,00ch,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 92b6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 92c6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 92d6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 92e6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 92f6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9306  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,03fh,0ffh,000h,0ffh,001h	; 9316  ...........?....
	defb 0c0h,0c0h,0ffh,000h,0feh,006h,000h,000h,0ffh,000h,0f8h,018h,000h,000h,0ffh,000h	; 9326  ................
	defb 0e2h,022h,000h,000h,0ffh,000h,0c1h,0c1h,000h,000h,0ffh,001h,040h,040h,000h,000h	; 9336  ."..........@@..
	defb 0feh,002h,080h,080h,040h,040h,0fch,004h,080h,080h,040h,040h,0f9h,009h,080h,080h	; 9346  ....@@....@@....
	defb 0d1h,0d1h,0fbh,00ah,080h,080h,0aah,0aah,0f3h,012h,081h,081h,0ffh,0ffh,0f7h,015h	; 9356  ................
	defb 081h,081h,07fh,040h,0f7h,015h,043h,043h,0ffh,0c0h,0e7h,025h,003h,003h,07fh,040h	; 9366  ...@..CC...%...@
	defb 0eeh,02ah,006h,006h,0ffh,080h,0ceh,04ah,01ch,01ch,0ffh,080h,0fch,074h,079h,069h	; 9376  .*.....J.....tyi
	defb 0ffh,000h,0fch,004h,0f9h,089h,0ffh,000h,0fdh,00dh,0fbh,09bh,0ffh,000h,0f8h,008h	; 9386  ................
	defb 070h,050h,0ffh,080h,0f8h,008h,0b1h,0b1h,07fh,040h,0ffh,007h,0ffh,0ffh,0ffh,0c0h	; 9396  pP.......@......
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 93a6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 93b6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 93c6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,00fh,0ffh,000h,0ffh,000h	; 93d6  ................
	defb 0f0h,070h,0ffh,000h,0ffh,001h,080h,080h,0ffh,000h,0feh,002h,010h,010h,0ffh,000h	; 93e6  .p..............
	defb 0fch,00ch,008h,008h,0ffh,000h,0f0h,010h,000h,000h,0ffh,000h,0e0h,020h,000h,000h	; 93f6  ............. ..
	defb 0ffh,000h,0d0h,050h,000h,000h,0ffh,000h,0a0h,0a0h,00ah,00ah,0ffh,001h,020h,020h	; 9406  ...P..........  
	defb 00dh,00dh,0ffh,001h,040h,040h,016h,016h,0feh,002h,040h,040h,03bh,03bh,0feh,002h	; 9416  ....@@....@@;;..
	defb 0c0h,0c0h,07fh,07eh,0fdh,005h,080h,080h,0dfh,0d8h,0ffh,003h,003h,003h,07fh,060h	; 9426  ...~...........`
	defb 0fch,004h,005h,005h,0ffh,080h,0f8h,018h,03fh,03eh,0ffh,000h,0e0h,020h,0cfh,0c8h	; 9436  ........?>... ..
	defb 0ffh,000h,0c3h,043h,09fh,090h,0ffh,000h,0eeh,06eh,07fh,060h,0ffh,000h,0deh,056h	; 9446  ...C.....n.`...V
	defb 0ffh,080h,0ffh,000h,0ffh,033h,0ffh,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9456  .....3..........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9466  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9476  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9486  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,01fh,0ffh,000h,0ffh,000h	; 9496  ................
	defb 0e0h,0e0h,0ffh,000h,0ffh,00fh,000h,000h,0ffh,000h,0f0h,070h,000h,000h,0ffh,001h	; 94a6  ...........p....
	defb 08ch,08ch,000h,000h,0feh,006h,038h,038h,000h,000h,0f8h,008h,0d0h,0d0h,000h,000h	; 94b6  ......88........
	defb 0f3h,013h,010h,010h,004h,004h,0f4h,014h,020h,020h,008h,008h,0e4h,024h,020h,020h	; 94c6  ........  ...$  
	defb 00dh,00dh,0c8h,048h,0e0h,0e0h,01eh,01eh,0f1h,071h,080h,080h,03fh,031h,087h,007h	; 94d6  ...H.....q..?1..
	defb 001h,001h,0ffh,0e0h,0b8h,038h,01fh,01fh,0ffh,0c0h,0e0h,060h,0e7h,0e6h,0ffh,000h	; 94e6  .....8.....`....
	defb 0c7h,047h,07fh,078h,0ffh,000h,0dch,05ch,0ffh,080h,0ffh,000h,0ffh,037h,0ffh,000h	; 94f6  .G.x...\.....7..
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9506  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9516  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9526  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9536  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9546  ................
	defb 0ffh,000h,0ffh,001h,0ffh,0feh,0ffh,000h,0feh,07eh,001h,001h,0ffh,001h,088h,088h	; 9556  .........~......
	defb 000h,000h,0feh,00eh,030h,030h,000h,000h,0f1h,011h,0f0h,0d0h,040h,040h,0e7h,066h	; 9566  ....00......@@.f
	defb 0e0h,020h,020h,020h,09fh,098h,0e0h,020h,000h,000h,0bfh,0a0h,0e0h,020h,000h,000h	; 9576  .   ... ..... ..
	defb 0ffh,0c0h,0c0h,0c0h,020h,020h,0ffh,001h,080h,080h,050h,050h,0feh,00eh,000h,000h	; 9586  ....  ....PP....
	defb 0eah,0eah,0f0h,070h,003h,003h,0fdh,0fdh,0c4h,0c4h,03fh,03ch,0ffh,003h,0afh,0afh	; 9596  ...p......?<....
	defb 0ffh,0c0h,0ffh,000h,0ffh,0f8h,0ffh,000h,0ffh,000h,0ffh,040h,0ffh,000h,0ffh,000h	; 95a6  ...........@....
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 95b6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 95c6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 95d6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 95e6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 95f6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9606  ................
	defb 0ffh,000h,0ffh,000h,0ffh,01fh,0ffh,000h,0ffh,001h,0e0h,0e0h,0ffh,000h,0feh,006h	; 9616  ................
	defb 000h,000h,0ffh,060h,0f8h,018h,000h,000h,0dfh,05ch,0f0h,070h,040h,040h,0e3h,023h	; 9626  ...`.....\.p@@.#
	defb 0d0h,0d0h,020h,020h,0fch,01ch,020h,020h,000h,000h,0ffh,003h,0e0h,0e0h,000h,000h	; 9636  ..  ..  ........
	defb 0ffh,000h,0e0h,020h,008h,008h,0ffh,000h,0f0h,010h,00dh,00dh,0ffh,000h,0f0h,010h	; 9646  ... ............
	defb 006h,006h,0ffh,000h,0f8h,008h,007h,007h,0ffh,000h,0ffh,00fh,007h,004h,0ffh,000h	; 9656  ................
	defb 0feh,006h,00fh,008h,0ffh,000h,0feh,006h,01fh,010h,0ffh,000h,0fch,00ch,03fh,020h	; 9666  ..............? 
	defb 0ffh,000h,0fch,00ch,07fh,040h,0ffh,000h,0f8h,018h,0ffh,080h,0ffh,000h,0f3h,013h	; 9676  .....@..........
	defb 0ffh,080h,0ffh,000h,0f8h,038h,0ffh,0c0h,0ffh,000h,0edh,02dh,07fh,040h,0ffh,000h	; 9686  .....8.....-.@..
	defb 0ffh,01bh,0ffh,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9696  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,01ah,0ffh,000h,0f5h,015h	; 96a6  ................
	defb 0ffh,000h,0f2h,012h,0ffh,000h,0fah,01ah,0ffh,000h,0e8h,028h,0ffh,003h,0c0h,0c0h	; 96b6  ...........(....
	defb 0fch,00ch,000h,000h,0f0h,0f0h,008h,008h,020h,020h,000h,000h,000h,000h,004h,004h	; 96c6  ........  ......
	defb 000h,000h,003h,003h,000h,000h,003h,002h,000h,000h,017h,014h,008h,008h,01fh,01ch	; 96d6  ................
	defb 000h,000h,017h,014h,008h,008h,01fh,018h,008h,008h,01fh,018h,0ach,0ach,03fh,030h	; 96e6  ..............?0
	defb 054h,054h,00fh,008h,0efh,0efh,007h,004h,0fdh,01dh,0c3h,0c2h,0f8h,008h,0f3h,0b3h	; 96f6  TT..............
	defb 0f9h,019h,0f9h,009h,0e3h,063h,0fdh,00dh,08fh,08ch,0fbh,00bh,0bfh,0b0h,0ffh,006h	; 9706  .....c..........
	defb 0ffh,060h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9716  .`..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,003h,0ffh,000h,0feh,002h	; 9726  ................
	defb 0ffh,000h,0feh,002h,0ffh,000h,0ffh,003h,0ffh,000h,0fdh,00dh,0ffh,000h,0f0h,0f0h	; 9736  ................
	defb 0ffh,07fh,080h,080h,082h,082h,001h,001h,000h,000h,000h,000h,000h,000h,004h,004h	; 9746  ................
	defb 000h,000h,000h,000h,000h,000h,003h,003h,000h,000h,081h,081h,000h,000h,000h,000h	; 9756  ................
	defb 000h,000h,080h,080h,000h,000h,040h,040h,045h,045h,060h,060h,0aah,0aah,0b0h,0b0h	; 9766  ......@@EE``....
	defb 0ffh,0ffh,0fah,0fah,0ffh,000h,0ffh,00fh,0ffh,000h,0feh,002h,0ffh,000h,0ffh,001h	; 9776  ................
	defb 0ffh,000h,0ffh,001h,0ffh,000h,0feh,002h,0ffh,000h,0ffh,003h,0ffh,000h,0ffh,000h	; 9786  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9796  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 97a6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,003h	; 97b6  ................
	defb 0ffh,000h,0feh,01eh,0ffh,080h,0e0h,060h,07fh,07fh,080h,080h,000h,000h,000h,000h	; 97c6  .......`........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,040h,040h	; 97d6  ..............@@
	defb 000h,000h,000h,000h,000h,000h,000h,000h,051h,051h,060h,060h,0aah,0aah,0a0h,0a0h	; 97e6  ........QQ``....
	defb 0ffh,0ffh,050h,050h,0ffh,007h,0fch,0fch,0ffh,000h,0feh,006h,0ffh,000h,0ffh,001h	; 97f6  ..PP............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9806  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9816  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9826  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0fdh,005h	; 9836  ................
	defb 0ffh,000h,0fch,004h,0ffh,0c0h,0feh,006h,03fh,03ch,0fah,00ah,003h,003h,0f0h,0f0h	; 9846  ........?<......
	defb 001h,001h,000h,000h,000h,000h,004h,004h,000h,000h,002h,002h,000h,000h,000h,000h	; 9856  ................
	defb 004h,004h,001h,001h,000h,000h,000h,000h,001h,001h,000h,000h,041h,041h,001h,001h	; 9866  ............AA..
	defb 0aah,0aah,081h,081h,0fdh,07dh,080h,080h,0ffh,007h,0c0h,0c0h,0ffh,000h,0c1h,0c1h	; 9876  .....}..........
	defb 0ffh,000h,0c0h,040h,0ffh,000h,0f0h,030h,0ffh,000h,0feh,00eh,0ffh,000h,0ffh,001h	; 9886  ...@...0........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9896  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 98a6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 98b6  ................
	defb 0ffh,0c0h,0ffh,001h,03fh,030h,0ffh,001h,00fh,00fh,0ffh,083h,000h,000h,07ch,07ch	; 98c6  ....?0........||
	defb 000h,000h,080h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 98d6  ................
	defb 000h,000h,000h,000h,001h,001h,000h,000h,0a0h,0a0h,004h,004h,0d5h,0d5h,002h,002h	; 98e6  ................
	defb 0fbh,07bh,000h,000h,0fdh,00dh,081h,081h,0ffh,003h,081h,081h,0ffh,000h,0c1h,0c1h	; 98f6  .{..............
	defb 0ffh,000h,0c3h,043h,0ffh,000h,0e1h,021h,0ffh,000h,0e0h,020h,0ffh,000h,0f0h,010h	; 9906  ...C...!... ....
	defb 0ffh,000h,0fch,00ch,0ffh,000h,0ffh,003h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9916  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0c0h,0ffh,000h	; 9926  ................
	defb 03fh,020h,0ffh,000h,09fh,090h,0ffh,000h,0dfh,0d0h,0ffh,000h,00fh,008h,0ffh,000h	; 9936  ? ..............
	defb 017h,014h,0ffh,000h,06fh,06ch,0ffh,000h,0d7h,0d4h,0ffh,000h,0d7h,0d4h,0ffh,000h	; 9946  ....ol..........
	defb 06fh,068h,0ffh,000h,09fh,090h,0ffh,000h,0ffh,070h,0ffh,000h,0ffh,000h,0ffh,000h	; 9956  oh.......p......
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9966  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9976  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9986  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9996  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,040h,0ffh,000h,0bfh,0b8h,0ffh,000h	; 99a6  .........@......
	defb 047h,044h,0ffh,000h,053h,052h,0ffh,000h,019h,019h,0ffh,000h,002h,002h,0ffh,080h	; 99b6  GD..SR..........
	defb 00dh,00dh,0ffh,080h,01ah,01ah,0ffh,080h,03ah,03ah,0ffh,080h,097h,095h,0ffh,000h	; 99c6  ........::......
	defb 0dfh,0dch,0ffh,000h,0e7h,026h,0ffh,000h,0ffh,01ch,0ffh,000h,0ffh,080h,0ffh,000h	; 99d6  .....&..........
	defb 0ffh,080h,0ffh,000h,07fh,060h,0ffh,000h,01fh,01ch,0ffh,000h,003h,003h,0ffh,0c0h	; 99e6  .....`..........
	defb 000h,000h,07fh,060h,0f8h,0f8h,03fh,030h,07eh,04eh,05fh,050h,0bfh,0a1h,0ffh,0e0h	; 99f6  ...`..?0~N_P....
	defb 03fh,020h,0ffh,000h,07fh,040h,0ffh,000h,0ffh,080h,0ffh,000h,0ffh,000h,0ffh,000h	; 9a06  ? ...@..........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9a16  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9a26  ................
	defb 0ffh,078h,0ffh,000h,0d7h,057h,0ffh,000h,0c8h,048h,0ffh,0e0h,0aah,0aah,03fh,020h	; 9a36  .x...W...H....? 
	defb 023h,023h,05fh,050h,000h,000h,0ffh,0f0h,001h,001h,05fh,050h,003h,003h,05fh,050h	; 9a46  ##_P......_P.._P
	defb 012h,012h,0ffh,0e0h,003h,003h,0ffh,080h,089h,089h,0ffh,0c0h,05ch,05ch,07fh,040h	; 9a56  ............\\.@
	defb 07fh,067h,0ffh,0c0h,03fh,020h,0ffh,000h,03fh,030h,0ffh,000h,02fh,028h,0ffh,000h	; 9a66  .g..? ..?0../(..
	defb 037h,036h,0ffh,000h,00fh,00fh,0ffh,000h,001h,001h,0ffh,080h,080h,080h,07fh,040h	; 9a76  76.............@
	defb 0feh,07eh,03fh,020h,0ffh,003h,0bfh,0a0h,0ffh,001h,07fh,060h,0ffh,000h,0ffh,0c0h	; 9a86  .~? .......`....
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9a96  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9aa6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,080h,0ffh,000h,07fh,070h,0ffh,000h	; 9ab6  .............p..
	defb 08fh,088h,0ffh,000h,0a7h,0a4h,0ffh,000h,037h,034h,0ffh,000h,003h,002h,0ffh,000h	; 9ac6  ........74......
	defb 005h,005h,0ffh,000h,01bh,01bh,0ffh,000h,03bh,03ah,0ffh,000h,037h,034h,0ffh,000h	; 9ad6  ........;:..74..
	defb 01fh,01ch,0ffh,000h,0c7h,0c4h,0ffh,000h,0ffh,0bch,0ffh,000h,0ffh,080h,0ffh,000h	; 9ae6  ................
	defb 0ffh,080h,0ffh,000h,0ffh,0c0h,0ffh,000h,0bfh,0a0h,0ffh,000h,0dfh,0d8h,0ffh,000h	; 9af6  ................
	defb 0e7h,0e6h,0ffh,000h,039h,039h,0ffh,080h,00ch,00ch,07fh,040h,0c6h,0c6h,07fh,040h	; 9b06  ....99.....@...@
	defb 0f1h,031h,0ffh,080h,0f9h,009h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,000h	; 9b16  .1..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9b26  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9b36  ................
	defb 0ffh,0d0h,0ffh,000h,02fh,02eh,0ffh,000h,011h,011h,0ffh,000h,0d4h,0d4h,0ffh,080h	; 9b46  ..../...........
	defb 046h,046h,0ffh,080h,000h,000h,07fh,040h,080h,080h,0bfh,0a0h,003h,003h,07fh,060h	; 9b56  FF.....@.......`
	defb 006h,006h,0bfh,0a0h,026h,026h,0bfh,0a0h,01bh,01bh,07fh,040h,07ch,064h,0ffh,080h	; 9b66  ....&&.....@|d..
	defb 0ffh,083h,0ffh,080h,0ffh,0c0h,0ffh,000h,0ffh,0e0h,0ffh,000h,0bfh,0a0h,0ffh,000h	; 9b76  ................
	defb 01fh,010h,0ffh,000h,08fh,088h,0ffh,000h,0c7h,0c4h,0ffh,000h,073h,073h,0ffh,000h	; 9b86  ............ss..
	defb 038h,038h,0ffh,080h,00dh,00dh,07fh,040h,0afh,0abh,0ffh,0c0h,0ffh,078h,0ffh,000h	; 9b96  88.....@.....x..
	defb 0ffh,000h,0ffh,029h,0ffh,000h,0ffh,000h,0ffh,00ch,0ffh,010h,0ffh,000h,0f7h,09dh	; 9ba6  ...)............
	defb 0ffh,0c0h,0ffh,000h,0efh,02fh,0ffh,080h,0ffh,000h,0fdh,03dh,0ffh,0f0h,0ffh,000h	; 9bb6  ...../.....=....
	defb 0f0h,070h,0dfh,0d8h,0ffh,000h,0c5h,0c5h,07fh,070h,0ffh,000h,0cch,0cch,07fh,060h	; 9bc6  .p.......p.....`
	defb 0ffh,001h,09ah,09ah,0ffh,0e0h,0ffh,003h,091h,091h,07fh,060h,0ffh,003h,03ah,03ah	; 9bd6  ...........`..::
	defb 0bfh,0b0h,0ffh,007h,097h,097h,0bfh,0b0h,0feh,006h,0efh,0efh,0dfh,0d8h,0ffh,00fh	; 9be6  ................
	defb 05bh,05bh,0cfh,0cch,0fdh,01dh,0f7h,0f7h,0efh,06ch,0feh,006h,0a3h,0a3h,0ffh,07ch	; 9bf6  [[.......l.....|
	defb 0feh,006h,031h,031h,0ffh,0b8h,0ffh,00fh,079h,079h,0ffh,080h,0fch,00ch,041h,041h	; 9c06  ..11....yy....AA
	defb 0ffh,080h,0fdh,01dh,087h,087h,0ffh,000h,0f3h,033h,05fh,05eh,0ffh,000h,0e4h,064h	; 9c16  .........3_^...d
	defb 07fh,078h,0ffh,000h,0ech,06ch,0ffh,0e0h,0ffh,000h,0feh,03eh,07fh,070h,0ffh,000h	; 9c26  .x...l.....>.p..
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0f0h,0ffh,000h	; 9c36  ................
	defb 0ffh,000h,0ffh,03fh,0ffh,0ffh,0ffh,000h,0ffh,00fh,0ffh,0ffh,04dh,04dh,0ffh,0c0h	; 9c46  ...?........MM..
	defb 0ffh,03fh,0feh,0d6h,033h,033h,0ffh,0e0h,0f2h,072h,0abh,0a3h,0b1h,0b1h,07fh,070h	; 9c56  .?..33...r.....p
	defb 0e6h,0e6h,085h,085h,05ah,05ah,05fh,058h,0cdh,0cdh,0eeh,0eeh,0f7h,0f7h,0dfh,0d8h	; 9c66  ....ZZ_X........
	defb 0ffh,000h,0ffh,000h,0ffh,03fh,0ffh,000h,0ffh,007h,0e0h,0e0h,0ffh,000h,0fch,07ch	; 9c76  .....?.........|
	defb 000h,000h,0ffh,001h,0c0h,0c0h,020h,020h,0ffh,007h,006h,006h,010h,010h,0fch,00ch	; 9c86  ......  ........
	defb 000h,000h,000h,000h,0fah,01ah,000h,000h,080h,080h,0f4h,034h,000h,000h,020h,020h	; 9c96  ...........4..  
	defb 0e4h,024h,000h,000h,014h,014h,0e8h,068h,008h,008h,019h,019h,0c8h,048h,070h,070h	; 9ca6  .$.....h.....Hpp
	defb 016h,016h,0ddh,05dh,080h,080h,03dh,03dh,0ceh,04eh,004h,004h,0ffh,0ffh,0e5h,065h	; 9cb6  ...]..==.N.....e
	defb 07fh,07fh,0ffh,0c0h,0feh,07eh,0ffh,0f0h,0ffh,000h,0ffh,00fh,0ffh,080h,0ffh,000h	; 9cc6  .....~..........
	defb 0ffh,0ffh,0ffh,09eh,000h,000h,0fbh,0fbh,000h,000h,019h,019h,001h,001h,005h,005h	; 9cd6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,020h,020h,022h,022h,000h,000h,008h,008h	; 9ce6  ........  ""....
	defb 020h,020h,005h,005h,050h,050h,003h,003h,0b8h,0b8h,005h,005h,0eeh,0eeh,000h,000h	; 9cf6    ..PP..........
	defb 0ffh,0ffh,0a0h,0a0h,0ffh,000h,0fch,0fch,0ffh,000h,0ffh,00fh,0ffh,000h,0ffh,000h	; 9d06  ................
	defb 0ffh,060h,0ffh,000h,0dfh,0d0h,0ffh,000h,0ffh,0f8h,0ffh,000h,00fh,00ch,0ffh,000h	; 9d16  .`..............
	defb 04fh,04ch,0ffh,000h,067h,066h,0ffh,000h,007h,007h,0ffh,000h,009h,009h,0ffh,000h	; 9d26  OL..gf..........
	defb 003h,003h,0ffh,080h,051h,051h,0ffh,080h,0efh,0efh,0ffh,0c0h,03eh,03eh,07fh,060h	; 9d36  ....QQ......>>.`
	defb 000h,000h,03fh,020h,002h,002h,0bfh,0a0h,0ffh,0ffh,0ffh,0e0h,0ffh,000h,0ffh,000h	; 9d46  ..? ............

; ----------------------------------------------------------------------
; DATOS tabla_de_dibujos: Ciento nueve: alto, ancho y donde esta
;   0x9d56..0x9f0a  (436 bytes)
DATA_tabla_de_dibujos:
	defb 020h,003h,096h,058h,020h,003h,056h,059h,020h,003h,016h,05ah,020h,003h,0d6h,05ah	; 9d56   ..X .VY ..Z ..Z
	defb 020h,003h,096h,05bh,020h,003h,056h,05ch,020h,003h,016h,05dh,020h,003h,0d6h,05dh	; 9d66   ..[ .V\ ..] ..]
	defb 020h,003h,096h,05eh,018h,002h,056h,05fh,018h,002h,0b6h,05fh,018h,002h,016h,060h	; 9d76   ..^..V_..._...`
	defb 018h,002h,076h,060h,018h,002h,0d6h,060h,018h,002h,036h,061h,018h,002h,0d6h,060h	; 9d86  ..v`...`..6a...`
	defb 018h,002h,036h,061h,020h,003h,096h,061h,020h,003h,056h,062h,020h,003h,016h,063h	; 9d96  ..6a ..a .Vb ..c
	defb 020h,003h,0d6h,063h,020h,003h,096h,064h,020h,003h,056h,065h,028h,003h,016h,066h	; 9da6   ..c ..d .Ve(..f
	defb 028h,003h,006h,067h,028h,003h,0f6h,067h,020h,002h,0e6h,068h,020h,002h,066h,069h	; 9db6  (..g(..g ..h .fi
	defb 020h,002h,0e6h,069h,028h,003h,066h,06ah,028h,002h,056h,06bh,028h,003h,0f6h,06bh	; 9dc6   ..i(.fj(.Vk(..k
	defb 020h,003h,0e6h,06ch,020h,003h,0a6h,06dh,020h,003h,066h,06eh,020h,003h,026h,06fh	; 9dd6   ..l ..m .fn .&o
	defb 020h,002h,0e6h,06fh,020h,002h,066h,070h,020h,002h,0e6h,070h,020h,002h,066h,071h	; 9de6   ..o .fp ..p .fq
	defb 010h,003h,0e6h,071h,020h,003h,046h,072h,020h,003h,006h,073h,020h,003h,0c6h,073h	; 9df6  ...q .Fr ..s ..s
	defb 020h,003h,086h,074h,020h,003h,046h,075h,028h,003h,006h,076h,028h,003h,0f6h,076h	; 9e06   ..t .Fu(..v(..v
	defb 028h,003h,0e6h,077h,040h,003h,0d6h,078h,038h,003h,056h,07ah,030h,003h,0a6h,07bh	; 9e16  (..w@..x8.Vz0..{
	defb 020h,002h,0c6h,07ch,020h,002h,046h,07dh,020h,002h,0c6h,07dh,020h,002h,046h,07eh	; 9e26   ..| .F} ..} .F~
	defb 020h,002h,0c6h,07eh,020h,002h,046h,07fh,020h,002h,0c6h,07fh,020h,002h,046h,080h	; 9e36   ..~ .F. ... .F.
	defb 020h,002h,0c6h,080h,020h,002h,046h,081h,030h,003h,0c6h,081h,030h,003h,0e6h,082h	; 9e46   ... .F.0...0...
	defb 030h,003h,006h,084h,030h,003h,026h,085h,018h,003h,046h,086h,038h,003h,0d6h,086h	; 9e56  0...0.&...F.8...
	defb 030h,003h,026h,088h,020h,003h,046h,089h,020h,003h,006h,08ah,020h,003h,0c6h,08ah	; 9e66  0.&. .F. ... ...
	defb 020h,003h,086h,08bh,010h,003h,046h,08ch,010h,003h,0a6h,08ch,010h,003h,006h,08dh	; 9e76   .....F.........
	defb 010h,002h,066h,08dh,018h,003h,0a6h,08dh,018h,003h,036h,08eh,018h,003h,0c6h,08eh	; 9e86  ..f.......6.....
	defb 018h,003h,056h,08fh,018h,002h,0e6h,08fh,018h,002h,046h,090h,018h,002h,0a6h,090h	; 9e96  ..V.......F.....
	defb 018h,002h,006h,091h,018h,002h,066h,091h,018h,002h,0c6h,091h,018h,002h,026h,092h	; 9ea6  ......f.......&.
	defb 018h,002h,086h,092h,020h,003h,0e6h,092h,020h,003h,0a6h,093h,020h,003h,066h,094h	; 9eb6  .... ... ... .f.
	defb 020h,003h,026h,095h,020h,003h,0e6h,095h,020h,002h,0a6h,096h,020h,002h,026h,097h	; 9ec6   .&. ... ... .&.
	defb 020h,002h,0a6h,097h,020h,002h,026h,098h,020h,002h,0a6h,098h,020h,002h,026h,099h	; 9ed6   ... .&. ... .&.
	defb 020h,002h,0a6h,099h,020h,002h,026h,09ah,020h,002h,0a6h,09ah,020h,002h,026h,09bh	; 9ee6   ... .&. ... .&.
	defb 018h,003h,0a6h,09bh,008h,004h,036h,09ch,010h,003h,076h,09ch,010h,002h,0d6h,09ch	; 9ef6  ......6...v.....
	defb 010h,002h,016h,09dh	; 9f06

; ======================================================================
; CODIGO 0x9f0a..0x9f2c  (34 bytes)
; ======================================================================


sonido_y_musica:		; El sonido pedido, y las tres voces
	ld hl,0115dh		;9f0a   ; el sonido pedido
	ld a,(hl)			;9f0d   ; lee el sonido pedido
	cp 0ffh		;9f0e   ; es 0xFF?
	jr z,sonido_y_musica_1		;9f10   ; si: adelante, a 0x9F28: las tres voces
	ld (hl),0ffh		;9f12   ; 0xFF, en el sonido pedido
	ld hl,09f2ch		;9f14   ; la voz y la partitura
	ld b,a			;9f17   ; el sonido pedido, a B
	add a,a			;9f18   ; x 2: el sonido pedido
	add a,b			;9f19   ; el sonido pedido + el sonido pedido + el sonido pedido
	add a,l			;9f1a   ; el sonido pedido + el sonido + el + la voz y la partitura, byte bajo
	ld l,a			;9f1b   ; el sonido pedido + el sonido + la voz y la, a L
	ld a,h			;9f1c
	adc a,000h		;9f1d   ; A + 0, con el acarreo
	ld h,a			;9f1f
	ld a,(hl)			;9f20   ; lee el byte que toca
	inc hl			;9f21   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;9f22   ; E, byte bajo: borra la ficha de la voz A y le apunta
	inc hl			;9f23   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;9f24   ; D, byte alto: borra la ficha de la voz A y le apunta
	call prepara_la_voz		;9f25   ; borra la ficha de la voz A y le apunta la partitura DE
sonido_y_musica_1:
	call toca_la_musica		;9f28   ; las tres voces, la envolvente del ruido y al PSG
	ret			;9f2b   ; fin de sonido_y_musica

; ----------------------------------------------------------------------
; DATOS sonidos: La voz y la partitura
;   0x9f2c..0x9f41  (21 bytes)
DATA_sonidos:
	defb 000h,055h,0a5h,000h,062h,0a5h,000h,070h,0a5h,001h,084h,0a5h,001h,084h,0a5h,001h	; 9f2c  .U..b..p........
	defb 084h,0a5h,001h,084h,0a5h	; 9f3c

; ======================================================================
; CODIGO 0x9f41..0xa353  (1042 bytes)
; ======================================================================


prepara_la_voz:		; Borra la ficha de la voz A y le apunta la partitura DE
	push af			;9f41   ; guarda A y banderas mientras llama a multiplica
	push de			;9f42   ; guarda DE mientras llama a multiplica
	ld de,0002eh		;9f43
	call multiplica		;9f46   ; HL = A por DE
	ld de,0a43eh		;9f49   ; las fichas de las voces
	add hl,de			;9f4c   ; HL + las fichas de las voces
	push hl			;9f4d   ; guarda HL: el bucle lo gasta
	xor a			;9f4e   ; A a cero, y sin acarreo
	ld b,02eh		;9f4f   ; 46 vueltas
prepara_la_voz_1:
	ld (hl),a			;9f51   ; lo guarda donde apunta HL
	inc hl			;9f52   ; HL al byte siguiente, para la proxima
	djnz prepara_la_voz_1		;9f53   ; repite desde 0x9F51, 46 vueltas
	pop hl			;9f55   ; HL otra vez, como en 0x9F4D
	pop de			;9f56   ; DE otra vez, como en 0x9F42
	ld (hl),e			;9f57
	inc hl			;9f58   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;9f59
	inc hl			;9f5a   ; HL al byte siguiente, que es el que toca
	ld (hl),e			;9f5b
	inc hl			;9f5c   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;9f5d
	pop af			;9f5e   ; A y banderas otra vez, como en 0x9F41
	ret			;9f5f   ; fin de prepara_la_voz
toca_la_musica:		; Las tres voces, la envolvente del ruido y al PSG
	push af			;9f60   ; guarda A y banderas mientras llama a mezcla_del_canal y elemento_de_la_tabla
	ld b,003h		;9f61
	xor a			;9f63   ; A a cero, y sin acarreo
	ld ix,0a43eh		;9f64   ; las fichas de las voces
	ld de,0a433h		;9f68   ; la copia de los registros del PSG
	ld hl,0a43bh		;9f6b   ; la copia de los volumenes
una_voz:		; Descuenta su nota y, si se acaba, lee la siguiente
	push af			;9f6e   ; guarda A y banderas mientras llama a mezcla_del_canal y elemento_de_la_tabla
	push hl			;9f6f   ; guarda HL mientras llama a mezcla_del_canal y elemento_de_la_tabla
	push de			;9f70   ; guarda DE mientras llama a mezcla_del_canal y elemento_de_la_tabla
	push bc			;9f71   ; guarda BC mientras llama a mezcla_del_canal y elemento_de_la_tabla
	ld (0a431h),a		;9f72   ; guarda que voz es
	ld a,(ix+004h)		;9f75   ; lo que queda de la nota
	or (ix+005h)		;9f78   ; lo que queda, byte alto
	jp nz,sigue_la_nota		;9f7b   ; no: un cuadro menos de esta nota
	xor a			;9f7e   ; A a cero, para pone los bits de esta voz en el registro 7
	call mezcla_del_canal		;9f7f   ; pone los bits de esta voz en el registro 7
	ld c,(ix+002h)		;9f82   ; por donde va la partitura
	ld b,(ix+003h)		;9f85   ; por donde va, byte alto
	ld a,b			;9f88   ; BC es cero? (por donde va, byte alto)
	or c			;9f89   ; cero si los dos bytes de BC lo son
	jp z,saca_la_voz		;9f8a   ; si: volumen y periodo de esta voz, a la copia de los registros
lee_la_partitura:		; Una nota, o una orden si el byte pasa de 0x7F
	ld a,(bc)			;9f8d
	cp 080h		;9f8e   ; 0x80?
	jp c,es_una_nota		;9f90   ; si: saca su periodo de la tabla, con el transporte de la voz
	sub 080h		;9f93   ; A - 0x80
	ld hl,0a413h		;9f95   ; la rutina de cada orden, de 0x80 a 0x8E
	call elemento_de_la_tabla		;9f98   ; HL, la palabra A de la tabla HL
	jp (hl)			;9f9b   ; salta a donde diga HL
es_una_nota:		; Saca su periodo de la tabla, con el transporte de la voz
	push af			;9f9c   ; guarda A y banderas mientras llama a transporte_de_la_voz
	call transporte_de_la_voz		;9f9d   ; HL, donde se guarda
	pop af			;9fa0   ; A y banderas otra vez: el periodo del PSG para cada nota, 96
	add a,(hl)			;9fa1
	ld hl,0a353h		;9fa2   ; el periodo del PSG para cada nota, 96
	call elemento_de_la_tabla		;9fa5   ; HL, la palabra A de la tabla HL
	ld (ix+00ah),l		;9fa8   ; guarda el periodo
	ld (ix+00bh),h		;9fab   ; guarda el periodo, byte alto
	inc bc			;9fae   ; BC, uno mas
empieza_la_nota:		; Enciende el canal y arranca las envolventes
	ld a,(ix+008h)		;9faf   ; si hay tono o ruido
	call mezcla_del_canal		;9fb2   ; pone los bits de esta voz en el registro 7
	call arranca_el_volumen		;9fb5   ; carga las dos partes de la envolvente de volumen
	ld (ix+02ah),000h		;9fb8   ; lo que suma la envolvente al volumen, a cero
	call arranca_el_tono		;9fbc   ; carga las tres partes de la envolvente de tono
	ld (ix+02bh),000h		;9fbf   ; lo que suma la envolvente al periodo, a cero
	ld (ix+02ch),000h		;9fc3   ; lo que suma al periodo, byte alto, a cero
deja_la_partitura:		; Guarda por donde va y pone la duracion
	ld (ix+002h),c		;9fc7   ; guarda por donde va la partitura
	ld (ix+003h),b		;9fca   ; guarda por donde va, byte alto
	ld l,(ix+006h)		;9fcd   ; la duracion de las notas
	ld h,(ix+007h)		;9fd0   ; la duracion, byte alto
	ld (ix+004h),l		;9fd3   ; guarda lo que queda de la nota
	ld (ix+005h),h		;9fd6   ; guarda lo que queda, byte alto
sigue_la_nota:		; Un cuadro menos de esta nota
	ld l,(ix+004h)		;9fd9   ; lo que queda de la nota
	ld h,(ix+005h)		;9fdc   ; lo que queda, byte alto
	dec hl			;9fdf   ; HL, al byte de antes
	ld (ix+004h),l		;9fe0   ; guarda lo que queda de la nota
	ld (ix+005h),h		;9fe3   ; guarda lo que queda, byte alto
	push ix		;9fe6   ; IX pasa a IY
	pop iy		;9fe8   ; y ya esta en IY
	ld d,002h		;9fea
	ld c,000h		;9fec
paso_de_volumen:		; Una de las dos partes de la envolvente de volumen
	ld a,(iy+00ch)		;9fee   ; espera del volumen
	or a			;9ff1   ; espera del volumen: es cero?
	jr z,paso_de_volumen_1		;9ff2   ; si: adelante, a 0x9FFB: escalones de volumen que quedan
	dec a			;9ff4   ; espera del volumen - 1
	ld (iy+00ch),a		;9ff5   ; guarda espera del volumen
	inc c			;9ff8
	jr paso_de_volumen_3		;9ff9   ; adelante, a 0xA01C: mira el bit 0: que envolventes dan vueltas
paso_de_volumen_1:
	ld a,(iy+00eh)		;9ffb   ; escalones de volumen que quedan
	or a			;9ffe   ; escalones de volumen que quedan: es cero?
	jr z,paso_de_volumen_2		;9fff   ; si: adelante, a 0xA017
	dec a			;a001   ; escalones de volumen que quedan - 1
	ld (iy+00eh),a		;a002   ; guarda escalones de volumen que quedan
	ld a,(ix+02ah)		;a005   ; lo que suma la envolvente al volumen
	add a,(iy+01bh)		;a008   ; lo que suma cada escalon de volumen
	ld (ix+02ah),a		;a00b   ; guarda lo que suma la envolvente al volumen
	ld a,(iy+020h)		;a00e   ; cuadros por escalon de volumen
	ld (iy+00ch),a		;a011   ; guarda espera del volumen
	inc c			;a014
	jr paso_de_volumen_3		;a015   ; adelante, a 0xA01C: mira el bit 0: que envolventes dan vueltas
paso_de_volumen_2:
	inc iy		;a017   ; IY al byte siguiente
	dec d			;a019
	jr nz,paso_de_volumen		;a01a   ; no: una de las dos partes de la envolvente de volumen
paso_de_volumen_3:
	ld a,c			;a01c
	or a			;a01d   ; A es cero?
	jr nz,paso_de_volumen_4		;a01e   ; no: adelante, a 0xA027: espera del tono
	bit 0,(ix+02dh)		;a020   ; mira el bit 0: que envolventes dan vueltas
	call nz,arranca_el_volumen		;a024   ; carga las dos partes de la envolvente de volumen
paso_de_volumen_4:
	push ix		;a027   ; IX pasa a IY
	pop iy		;a029   ; y ya esta en IY
	ld d,003h		;a02b
	ld c,000h		;a02d
paso_de_tono:		; Una de las tres partes de la envolvente de tono
	ld a,(iy+010h)		;a02f   ; espera del tono
	or a			;a032   ; espera del tono: es cero?
	jr z,paso_de_tono_1		;a033   ; si: adelante, a 0xA03C: escalones de tono que quedan
	dec a			;a035   ; espera del tono - 1
	ld (iy+010h),a		;a036   ; guarda espera del tono
	inc c			;a039
	jr paso_de_tono_5		;a03a   ; adelante, a 0xA087: mira el bit 1: que envolventes dan vueltas
paso_de_tono_1:
	ld a,(iy+013h)		;a03c   ; escalones de tono que quedan
	or a			;a03f   ; escalones de tono que quedan: es cero?
	jr z,paso_de_tono_4		;a040   ; si: adelante, a 0xA082
	dec a			;a042   ; escalones de tono que quedan - 1
	ld (iy+013h),a		;a043   ; guarda escalones de tono que quedan
	ld a,(iy+01dh)		;a046   ; lo que suma cada escalon de tono
	or a			;a049   ; lo que suma cada escalon de tono: es cero?
	jp p,paso_de_tono_2		;a04a   ; el tono sube
	ld a,(iy+01dh)		;a04d   ; lo que suma cada escalon de tono
	cpl			;a050
	inc a			;a051   ; lo que suma cada escalon de tono + 1
	ld e,a			;a052   ; lo que suma cada escalon de tono, a E
	ld a,(ix+02bh)		;a053   ; lo que suma la envolvente al periodo
	sub e			;a056   ; lo que suma la envolvente al periodo - lo que suma cada escalon de tono
	ld (ix+02bh),a		;a057   ; guarda lo que suma la envolvente al periodo
	ld a,(ix+02ch)		;a05a   ; lo que suma al periodo, byte alto
	sbc a,000h		;a05d   ; lo que suma al periodo, byte alto - 0, con el acarreo
	and 00fh		;a05f   ; lo que suma al periodo, byte alto: solo los bits de 0x0F
	ld (ix+02ch),a		;a061   ; guarda lo que suma al periodo, byte alto
	jr paso_de_tono_3		;a064   ; adelante, a 0xA079: cuadros por escalon de tono
paso_de_tono_2:
	ld a,(ix+02bh)		;a066   ; lo que suma la envolvente al periodo
	add a,(iy+01dh)		;a069   ; lo que suma cada escalon de tono
	ld (ix+02bh),a		;a06c   ; guarda lo que suma la envolvente al periodo
	ld a,(ix+02ch)		;a06f   ; lo que suma al periodo, byte alto
	adc a,000h		;a072   ; lo que suma al periodo, byte alto + 0, con el acarreo
	and 00fh		;a074   ; lo que suma al periodo, byte alto: solo los bits de 0x0F
	ld (ix+02ch),a		;a076   ; guarda lo que suma al periodo, byte alto
paso_de_tono_3:
	ld a,(iy+022h)		;a079   ; cuadros por escalon de tono
	ld (iy+010h),a		;a07c   ; guarda espera del tono
	inc c			;a07f
	jr paso_de_tono_5		;a080   ; adelante, a 0xA087: mira el bit 1: que envolventes dan vueltas
paso_de_tono_4:
	inc iy		;a082   ; IY al byte siguiente
	dec d			;a084
	jr nz,paso_de_tono		;a085   ; no: una de las tres partes de la envolvente de tono
paso_de_tono_5:
	ld a,c			;a087
	or a			;a088   ; A es cero?
	jr nz,saca_la_voz		;a089   ; no: volumen y periodo de esta voz, a la copia de los registros
	bit 1,(ix+02dh)		;a08b   ; mira el bit 1: que envolventes dan vueltas
	call nz,arranca_el_tono		;a08f   ; carga las tres partes de la envolvente de tono
saca_la_voz:		; Volumen y periodo de esta voz, a la copia de los registros
	pop bc			;a092   ; BC otra vez: el volumen
	pop de			;a093   ; DE otra vez: el volumen
	pop hl			;a094   ; HL otra vez: el volumen
	ld a,(ix+009h)		;a095   ; el volumen
	add a,(ix+02ah)		;a098   ; lo que suma la envolvente al volumen
	and 00fh		;a09b   ; el volumen: solo los bits de 0x0F
	ld (hl),a			;a09d   ; lo guarda donde apunta HL: lo que suma la envolvente al volumen
	ld a,(ix+00ah)		;a09e   ; el periodo
	add a,(ix+02bh)		;a0a1   ; lo que suma la envolvente al periodo
	ld (de),a			;a0a4   ; lo guarda donde apunta DE: lo que suma la envolvente al periodo
	inc de			;a0a5   ; DE al byte siguiente, que es el que toca
	ld a,(ix+00bh)		;a0a6   ; el periodo, byte alto
	adc a,(ix+02ch)		;a0a9   ; lo que suma al periodo, byte alto
	ld (de),a			;a0ac   ; lo guarda donde apunta DE: lo que suma al periodo, byte alto
	inc de			;a0ad   ; DE al byte siguiente, para la proxima
	push de			;a0ae   ; guarda DE: hace falta para otra cosa
	ld de,0002eh		;a0af   ; 46: para sumarlo
	add ix,de		;a0b2   ; IX, 46 mas: a lo que sigue
	pop de			;a0b4   ; DE otra vez, como en 0xA0AE
	pop af			;a0b5   ; A y banderas otra vez, como en 0x9F6E
	inc a			;a0b6
	inc hl			;a0b7   ; HL al byte siguiente, para la proxima
	dec b			;a0b8
	jp nz,una_voz		;a0b9   ; no: descuenta su nota y, si se acaba, lee la siguiente
	ld iy,0a4c8h		;a0bc   ; las cuentas del ruido
	ld d,002h		;a0c0
	ld c,000h		;a0c2
envolvente_del_ruido:		; Mueve el periodo del ruido
	ld a,(iy+000h)		;a0c4   ; espera del ruido
	or a			;a0c7   ; espera del ruido: es cero?
	jr z,envolvente_del_ruido_1		;a0c8   ; si: adelante, a 0xA0D1: escalones del ruido que quedan
	dec a			;a0ca   ; espera del ruido - 1
	ld (iy+000h),a		;a0cb   ; guarda espera del ruido
	inc c			;a0ce
	jr envolvente_del_ruido_3		;a0cf   ; adelante, a 0xA0F2: que envolventes se repiten
envolvente_del_ruido_1:
	ld a,(iy+002h)		;a0d1   ; escalones del ruido que quedan
	or a			;a0d4   ; escalones del ruido que quedan: es cero?
	jr z,envolvente_del_ruido_2		;a0d5   ; si: adelante, a 0xA0ED
	dec a			;a0d7   ; escalones del ruido que quedan - 1
	ld (iy+002h),a		;a0d8   ; guarda escalones del ruido que quedan
	ld a,(0a4d4h)		;a0db   ; lo que suma su envolvente
	add a,(iy+006h)		;a0de   ; lo que suma cada escalon de ruido
	ld (0a4d4h),a		;a0e1   ; guarda lo que suma su envolvente
	ld a,(iy+008h)		;a0e4   ; cuadros por escalon de ruido
	ld (iy+000h),a		;a0e7   ; guarda espera del ruido
	inc c			;a0ea
	jr envolvente_del_ruido_3		;a0eb   ; adelante, a 0xA0F2: que envolventes se repiten
envolvente_del_ruido_2:
	inc iy		;a0ed   ; IY al byte siguiente
	dec d			;a0ef
	jr nz,envolvente_del_ruido		;a0f0   ; no: mueve el periodo del ruido
envolvente_del_ruido_3:
	ld a,c			;a0f2
	or a			;a0f3   ; A es cero?
	jr nz,envolvente_del_ruido_4		;a0f4   ; no: adelante, a 0xA0FE: el ruido de base
	ld a,(0a4d2h)		;a0f6   ; que envolventes se repiten
	bit 2,a		;a0f9   ; bit 2 de que envolventes se repiten?
	call nz,arranca_el_ruido		;a0fb   ; carga las dos partes de la envolvente del ruido
envolvente_del_ruido_4:
	ld a,(0a4d3h)		;a0fe   ; el ruido de base
	ld e,a			;a101   ; el ruido de base, a E
	ld a,(0a4d4h)		;a102   ; lo que suma su envolvente
	add a,e			;a105   ; lo que suma su envolvente + el ruido de base
	ld (0a439h),a		;a106   ; guarda el periodo del ruido
	call manda_al_psg		;a109   ; los once primeros registros, de la copia al PSG
	pop af			;a10c   ; A y banderas otra vez, como en 0x9F60
	ret			;a10d   ; fin de envolvente_del_ruido
arranca_el_volumen:		; Carga las dos partes de la envolvente de volumen
	push ix		;a10e   ; guarda IX: hace falta para otra cosa (cuadros por escalon de volumen)
	ld d,002h		;a110
arranca_el_volumen_1:
	ld a,(ix+020h)		;a112   ; cuadros por escalon de volumen
	ld (ix+00ch),a		;a115   ; guarda espera del volumen
	ld a,(ix+016h)		;a118   ; cuantos escalones de volumen
	ld (ix+00eh),a		;a11b   ; guarda escalones de volumen que quedan
	inc ix		;a11e   ; IX al byte siguiente
	dec d			;a120
	jr nz,arranca_el_volumen_1		;a121   ; no: atras, a 0xA112: cuadros por escalon de volumen
	pop ix		;a123   ; IX otra vez, como en 0xA10E
	ret			;a125   ; fin de arranca_el_volumen
arranca_el_tono:		; Carga las tres partes de la envolvente de tono
	ld d,003h		;a126
	push ix		;a128   ; guarda IX: hace falta para otra cosa (cuadros por escalon de tono)
arranca_el_tono_1:
	ld a,(ix+022h)		;a12a   ; cuadros por escalon de tono
	ld (ix+010h),a		;a12d   ; guarda espera del tono
	ld a,(ix+018h)		;a130   ; cuantos escalones de tono
	ld (ix+013h),a		;a133   ; guarda escalones de tono que quedan
	inc ix		;a136   ; IX al byte siguiente
	dec d			;a138
	jr nz,arranca_el_tono_1		;a139   ; no: atras, a 0xA12A: cuadros por escalon de tono
	pop ix		;a13b   ; IX otra vez, como en 0xA128
	ret			;a13d   ; fin de arranca_el_tono
arranca_el_ruido:		; Carga las dos partes de la envolvente del ruido
	ld d,002h		;a13e
	push iy		;a140   ; guarda IY: hace falta para otra cosa (las cuentas del ruido)
	ld iy,0a4c8h		;a142   ; las cuentas del ruido
arranca_el_ruido_1:
	ld a,(iy+008h)		;a146   ; cuadros por escalon de ruido
	ld (iy+000h),a		;a149   ; guarda espera del ruido
	ld a,(iy+004h)		;a14c   ; cuantos escalones de ruido
	ld (iy+002h),a		;a14f   ; guarda escalones del ruido que quedan
	inc iy		;a152   ; IY al byte siguiente
	dec d			;a154
	jr nz,arranca_el_ruido_1		;a155   ; no: atras, a 0xA146: cuadros por escalon de ruido
	pop iy		;a157   ; IY otra vez, como en 0xA140
	ret			;a159   ; fin de arranca_el_ruido
orden_volumen:		; El byte que sigue es el volumen
	inc bc			;a15a   ; BC, uno mas
	ld a,(bc)			;a15b
	ld (ix+009h),a		;a15c   ; guarda el volumen
	inc bc			;a15f   ; BC, uno mas
	jp lee_la_partitura		;a160   ; una nota, o una orden si el byte pasa de 0x7F
orden_duracion:		; El byte que sigue es la duracion, por el tempo
	inc bc			;a163   ; BC, uno mas
	ld a,(bc)			;a164
	ld de,(0a432h)		;a165   ; el tempo
	ld d,000h		;a169
	call multiplica		;a16b   ; HL = A por DE
	ld (ix+006h),l		;a16e   ; guarda la duracion de las notas
	ld (ix+007h),h		;a171   ; guarda la duracion, byte alto
	inc bc			;a174   ; BC, uno mas
	jp lee_la_partitura		;a175   ; una nota, o una orden si el byte pasa de 0x7F
orden_mezcla:		; Tono, ruido o los dos
	inc bc			;a178   ; BC, uno mas
	ld a,(bc)			;a179
	and 009h		;a17a   ; A: solo los bits de 9
	ld (ix+008h),a		;a17c   ; guarda si hay tono o ruido
	inc bc			;a17f   ; BC, uno mas
	jp lee_la_partitura		;a180   ; una nota, o una orden si el byte pasa de 0x7F
orden_fin:		; Calla la voz
	push ix		;a183   ; IX pasa a HL
	pop hl			;a185   ; y ya esta en HL
	xor a			;a186   ; A a cero, y sin acarreo
	ld b,02eh		;a187   ; 46 vueltas
orden_fin_1:
	ld (hl),a			;a189   ; lo guarda donde apunta HL
	inc hl			;a18a   ; HL al byte siguiente, para la proxima
	djnz orden_fin_1		;a18b   ; repite desde 0xA189, 46 vueltas: que voz es
	ld a,(0a431h)		;a18d   ; que voz es
	ld hl,0a4d5h		;a190   ; que voz lleva el ruido
	xor (hl)			;a193   ; que voz es, comparado, bit a bit, con que voz lleva el ruido
	jp nz,saca_la_voz		;a194   ; no: volumen y periodo de esta voz, a la copia de los registros
	ld hl,0a4c8h		;a197   ; las cuentas del ruido
	ld de,0a4c9h		;a19a
	ld bc,0000ah		;a19d   ; 10 bytes
	ld (hl),a			;a1a0   ; lo guarda en las cuentas del ruido
	ldir		;a1a1   ; copia las cuentas del ruido
	inc de			;a1a3   ; DE al byte siguiente, que es el que toca
	ld (de),a			;a1a4   ; lo guarda donde apunta DE
	jp saca_la_voz		;a1a5   ; volumen y periodo de esta voz, a la copia de los registros
orden_tempo:		; Saca el tempo de una division
	inc bc			;a1a8   ; BC, uno mas
	ld a,(bc)			;a1a9
	push bc			;a1aa   ; guarda BC mientras llama a multiplica y divide
	ld de,00010h		;a1ab
	call multiplica		;a1ae   ; HL = A por DE
	ld bc,00bb8h		;a1b1
	push hl			;a1b4   ; HL pasa a DE
	pop de			;a1b5   ; y ya esta en DE
	call divide		;a1b6   ; BC entre DE
	ld a,c			;a1b9
	ld (0a432h),a		;a1ba   ; guarda el tempo
	pop bc			;a1bd   ; BC otra vez, como en 0xA1AA
	inc bc			;a1be   ; BC, uno mas
	jp lee_la_partitura		;a1bf   ; una nota, o una orden si el byte pasa de 0x7F
orden_ruido:		; Fija el periodo del ruido
	inc bc			;a1c2   ; BC, uno mas
	ld a,(bc)			;a1c3
	push af			;a1c4   ; guarda A y banderas mientras llama a arranca_el_ruido
	and 01fh		;a1c5   ; A: solo los bits de 0x1F
	ld (0a4d3h),a		;a1c7   ; guarda el ruido de base
	call arranca_el_ruido		;a1ca   ; carga las dos partes de la envolvente del ruido
	pop af			;a1cd   ; A y banderas otra vez: salta
	inc bc			;a1ce   ; BC, uno mas
	or a			;a1cf   ; sin acarreo
	jp m,lee_la_partitura		;a1d0   ; salta: una nota, o una orden si el byte pasa de 0x7F
	jp empieza_la_nota		;a1d3   ; enciende el canal y arranca las envolventes
orden_silencio:		; Espera sin tocar
	inc bc			;a1d6   ; BC, uno mas
	jp deja_la_partitura		;a1d7   ; guarda por donde va y pone la duracion
orden_desde_el_principio:		; Vuelve al comienzo de la partitura
	ld c,(ix+000h)		;a1da   ; el principio de la partitura
	ld b,(ix+001h)		;a1dd   ; el principio, byte alto
	ld (ix+002h),c		;a1e0   ; guarda por donde va la partitura
	ld (ix+003h),b		;a1e3   ; guarda por donde va, byte alto
	jp lee_la_partitura		;a1e6   ; una nota, o una orden si el byte pasa de 0x7F
orden_ligadura:		; Suma varias duraciones
	inc bc			;a1e9   ; BC, uno mas
	ld a,(bc)			;a1ea
	inc bc			;a1eb   ; BC, uno mas
	ld de,00000h		;a1ec
orden_ligadura_1:
	push af			;a1ef   ; guarda A y banderas mientras llama a multiplica
	ld a,(bc)			;a1f0
	push de			;a1f1   ; guarda DE mientras llama a multiplica
	ld de,(0a432h)		;a1f2   ; el tempo
	ld d,000h		;a1f6
	call multiplica		;a1f8   ; HL = A por DE
	pop de			;a1fb   ; DE otra vez, como en 0xA1F1
	add hl,de			;a1fc   ; HL + DE
	ex de,hl			;a1fd   ; HL pasa a DE, y al reves
	inc bc			;a1fe   ; BC, uno mas
	pop af			;a1ff   ; A y banderas otra vez: la duracion de las notas
	dec a			;a200
	jr nz,orden_ligadura_1		;a201   ; no: atras, a 0xA1EF: el tempo
	ld (ix+006h),l		;a203   ; guarda la duracion de las notas
	ld (ix+007h),h		;a206   ; guarda la duracion, byte alto
	jp lee_la_partitura		;a209   ; una nota, o una orden si el byte pasa de 0x7F
orden_dan_vueltas:		; Marca que envolventes se repiten
	inc bc			;a20c   ; BC, uno mas
	ld a,(bc)			;a20d
	ld e,a			;a20e
	or (ix+02dh)		;a20f   ; que envolventes dan vueltas
	ld (ix+02dh),a		;a212   ; guarda que envolventes dan vueltas
	ld a,(0a4d2h)		;a215   ; que envolventes se repiten
	or e			;a218   ; que envolventes se repiten, junto con E
	ld (0a4d2h),a		;a219   ; guarda que envolventes se repiten
	inc bc			;a21c   ; BC, uno mas
	jp lee_la_partitura		;a21d   ; una nota, o una orden si el byte pasa de 0x7F
orden_instrumento:		; Copia 15 bytes de la tabla de instrumentos
	inc bc			;a220   ; BC, uno mas
	res 0,(ix+02dh)		;a221   ; quita el bit 0: que envolventes dan vueltas
	res 1,(ix+02dh)		;a225   ; quita el bit 1: que envolventes dan vueltas
	ld a,(bc)			;a229
	ld de,0000fh		;a22a
	call multiplica		;a22d   ; HL = A por DE
	ld de,0a4dfh		;a230   ; seis, de quince bytes
	add hl,de			;a233   ; HL + seis, de quince bytes
	push ix		;a234   ; guarda IX: hace falta para otra cosa (cuantos escalones de volumen)
	ld d,00fh		;a236
orden_instrumento_1:
	ld a,(hl)			;a238   ; lee el byte que toca: cuantos escalones de volumen
	ld (ix+016h),a		;a239   ; guarda cuantos escalones de volumen
	inc hl			;a23c   ; HL al byte siguiente, para la proxima
	inc ix		;a23d   ; IX al byte siguiente: espera del volumen, a cero
	dec d			;a23f
	jp nz,orden_instrumento_1		;a240   ; no: atras, a 0xA238: cuantos escalones de volumen
	pop ix		;a243   ; IX otra vez: espera del volumen, a cero
	inc bc			;a245   ; BC, uno mas
	ld (ix+00ch),000h		;a246   ; espera del volumen, a cero
	ld (ix+00dh),000h		;a24a   ; espera del volumen, parte 2, a cero
	ld (ix+010h),000h		;a24e   ; espera del tono, a cero
	ld (ix+011h),000h		;a252   ; espera del tono, parte 2, a cero
	ld (ix+012h),000h		;a256   ; espera del tono, parte 3, a cero
	ld (ix+02ah),000h		;a25a   ; lo que suma la envolvente al volumen, a cero
	ld (ix+02bh),000h		;a25e   ; lo que suma la envolvente al periodo, a cero
	ld (ix+02ch),000h		;a262   ; lo que suma al periodo, byte alto, a cero
	jp lee_la_partitura		;a266   ; una nota, o una orden si el byte pasa de 0x7F
orden_instrumento_de_ruido:		; Copia 6 bytes de la tabla del ruido
	inc bc			;a269   ; BC, uno mas
	ld a,(0a4d2h)		;a26a   ; que envolventes se repiten
	res 2,a		;a26d   ; quita el bit 2 de que envolventes se repiten
	ld (0a4d2h),a		;a26f   ; guarda que envolventes se repiten
	ld a,(bc)			;a272
	ld de,00006h		;a273
	call multiplica		;a276   ; HL = A por DE
	ld de,0a539h		;a279   ; cuatro, de seis bytes
	add hl,de			;a27c   ; HL + cuatro, de seis bytes
	ld iy,0a4c8h		;a27d   ; las cuentas del ruido
	ld (iy+000h),000h		;a281   ; espera del ruido, a cero
	ld (iy+001h),000h		;a285   ; espera del ruido, parte 2, a cero
	ld d,006h		;a289
orden_instrumento_de_ruido_1:
	ld a,(hl)			;a28b   ; lee el byte que toca: cuantos escalones de ruido
	ld (iy+004h),a		;a28c   ; guarda cuantos escalones de ruido
	inc hl			;a28f   ; HL al byte siguiente, para la proxima
	inc iy		;a290   ; IY al byte siguiente
	dec d			;a292
	jr nz,orden_instrumento_de_ruido_1		;a293   ; no: atras, a 0xA28B: cuantos escalones de ruido
	xor a			;a295   ; A a cero, para lo que suma su envolvente
	ld (0a4d4h),a		;a296   ; guarda lo que suma su envolvente
	inc bc			;a299   ; BC, uno mas
	ld a,(0a431h)		;a29a   ; que voz es
	ld (0a4d5h),a		;a29d   ; guarda que voz lleva el ruido
	jp lee_la_partitura		;a2a0   ; una nota, o una orden si el byte pasa de 0x7F
mezcla_del_canal:		; Pone los bits de esta voz en el registro 7
	push de			;a2a3   ; guarda DE: hace falta para otra cosa (que voz es)
	cpl			;a2a4
	ld e,a			;a2a5
	ld d,009h		;a2a6
	ld a,(0a431h)		;a2a8   ; que voz es
mezcla_del_canal_1:
	dec a			;a2ab   ; que voz es - 1
	jp m,mezcla_del_canal_2		;a2ac   ; ya esta en la voz que toca
	scf			;a2af   ; acarreo: mezcla_del_canal dice que no
	rl e		;a2b0   ; E: a la izquierda, con el acarreo
	sla d		;a2b2   ; D: x 2
	jr mezcla_del_canal_1		;a2b4   ; atras, a 0xA2AB: ya esta en la voz que toca
mezcla_del_canal_2:
	ld a,(0a43ah)		;a2b6   ; la mezcla de los canales
	or d			;a2b9   ; la mezcla de los canales, junto con D
	and e			;a2ba   ; la mezcla de los canales, solo lo comun con E
	ld (0a43ah),a		;a2bb   ; guarda la mezcla de los canales
	pop de			;a2be   ; DE otra vez, como en 0xA2A3
	ret			;a2bf   ; fin de mezcla_del_canal
orden_frase:		; Salta a una frase y guarda por donde iba
	ld a,(0a431h)		;a2c0   ; que voz es
	inc bc			;a2c3   ; BC, uno mas
	add a,a			;a2c4   ; x 2: que voz es
	ld l,a			;a2c5   ; que voz es + que voz es, a L
	ld h,000h		;a2c6
	ld a,(bc)			;a2c8
	inc bc			;a2c9   ; BC, uno mas
	ld de,0a4d6h		;a2ca   ; por donde seguir en cada voz
	add hl,de			;a2cd   ; HL + por donde seguir en cada voz
	ld (hl),c			;a2ce   ; guarda C en por donde seguir en cada voz
	inc hl			;a2cf   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;a2d0   ; guarda B en por donde seguir en cada voz
	ld hl,0a551h		;a2d1   ; los efectos
	call elemento_de_la_tabla		;a2d4   ; HL, la palabra A de la tabla HL
	ld b,h			;a2d7
	ld c,l			;a2d8
	jp lee_la_partitura		;a2d9   ; una nota, o una orden si el byte pasa de 0x7F
orden_fin_de_frase:		; Vuelve a donde estaba
	ld a,(0a431h)		;a2dc   ; que voz es
	add a,a			;a2df   ; x 2: que voz es
	ld l,a			;a2e0   ; que voz es + que voz es, a L
	ld h,000h		;a2e1
	ld de,0a4d6h		;a2e3   ; por donde seguir en cada voz
	add hl,de			;a2e6   ; HL + por donde seguir en cada voz
	ld c,(hl)			;a2e7   ; C, byte bajo de la direccion leida
	inc hl			;a2e8   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;a2e9   ; B, byte alto de la direccion leida
	jp lee_la_partitura		;a2ea   ; una nota, o una orden si el byte pasa de 0x7F
orden_transporte:		; Sube o baja las notas de esta voz
	inc bc			;a2ed   ; BC, uno mas
	call transporte_de_la_voz		;a2ee   ; HL, donde se guarda
	ld a,(bc)			;a2f1
	inc bc			;a2f2   ; BC, uno mas
	ld (hl),a			;a2f3   ; lo guarda donde apunta HL: HL, donde se guarda
	jp lee_la_partitura		;a2f4   ; una nota, o una orden si el byte pasa de 0x7F
transporte_de_la_voz:		; HL, donde se guarda
	ld a,(0a431h)		;a2f7   ; que voz es
	ld l,a			;a2fa   ; que voz es, a L
	ld h,000h		;a2fb
	ld de,0a4dch		;a2fd   ; el transporte de cada voz
	add hl,de			;a300   ; HL + el transporte de cada voz
	ret			;a301   ; fin de transporte_de_la_voz
multiplica:		; HL = A por DE
	ld hl,00000h		;a302
	and a			;a305   ; mira si A es cero
	ret z			;a306   ; sale de multiplica si es cero
	push bc			;a307   ; guarda BC: el bucle lo gasta
	ld b,008h		;a308   ; 8 vueltas
multiplica_1:
	srl a		;a30a   ; A: entre 2
	jr nc,multiplica_2		;a30c   ; no: adelante, a 0xA30F
	add hl,de			;a30e   ; HL + DE
multiplica_2:
	sla e		;a30f   ; E: x 2
	rl d		;a311   ; D: a la izquierda, con el acarreo
	djnz multiplica_1		;a313   ; repite desde 0xA30A, 8 vueltas
	pop bc			;a315   ; BC otra vez, como en 0xA307
	ret			;a316   ; fin de multiplica
divide:		; BC entre DE
	push af			;a317   ; guarda A y banderas: el bucle lo gasta
	ld hl,00000h		;a318
	ld a,b			;a31b
	ld b,010h		;a31c   ; 16 vueltas
divide_1:
	rl c		;a31e   ; C: a la izquierda, con el acarreo
	rla			;a320   ; A: a la izquierda, con el acarreo
	adc hl,hl		;a321   ; HL + HL
	sbc hl,de		;a323   ; HL - DE
	jr nc,divide_2		;a325   ; no: adelante, a 0xA328
	add hl,de			;a327   ; HL + DE
divide_2:
	ccf			;a328   ; el acarreo, del reves: ahora avisa de lo contrario
	djnz divide_1		;a329   ; repite desde 0xA31E, 16 vueltas
	rl c		;a32b   ; C: a la izquierda, con el acarreo
	rla			;a32d   ; A: a la izquierda, con el acarreo
	ld b,a			;a32e
	pop af			;a32f   ; A y banderas otra vez, como en 0xA317
	ret			;a330   ; fin de divide
elemento_de_la_tabla:		; HL, la palabra A de la tabla HL
	push af			;a331   ; guarda A y banderas: hace falta para otra cosa (dos bytes por palabra)
	add a,a			;a332   ; dos bytes por palabra
	add a,l			;a333
	ld l,a			;a334
	jr nc,elemento_de_la_tabla_1		;a335   ; no: adelante, a 0xA338
	inc h			;a337
elemento_de_la_tabla_1:
	ld a,(hl)			;a338   ; lee el byte que toca
	inc hl			;a339   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;a33a
	ld l,a			;a33b
	pop af			;a33c   ; A y banderas otra vez, como en 0xA331
	ret			;a33d   ; fin de elemento_de_la_tabla
manda_al_psg:		; Los once primeros registros, de la copia al PSG
	ld hl,0a433h		;a33e   ; la copia de los registros del PSG
	ld a,000h		;a341
	ld d,00bh		;a343
manda_al_psg_1:
	push af			;a345   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	ld c,(hl)			;a346   ; C, de la copia de los registros del PSG
	out (0a0h),a		;a347   ; elige el registro del PSG
	ld a,c			;a349   ; la copia de los registros del PSG, a A
	out (0a1h),a		;a34a   ; su valor
	pop af			;a34c   ; A y banderas otra vez, como en 0xA345
	inc a			;a34d
	inc hl			;a34e   ; HL al byte siguiente de la copia de los registros del PSG
	dec d			;a34f
	jr nz,manda_al_psg_1		;a350   ; no: atras, a 0xA345: elige el registro del PSG
	ret			;a352   ; fin de manda_al_psg

; ----------------------------------------------------------------------
; DATOS periodos: El periodo del PSG para cada nota, 96
;   0xa353..0xa413  (192 bytes)
DATA_periodos:
	defb 05dh,00dh,09dh,00ch,0e7h,00bh,03ch,00bh,09bh,00ah,003h,00ah,073h,009h,0ebh,008h	; a353  ].....<.....s...
	defb 06bh,008h,0f2h,007h,080h,007h,014h,007h,0aeh,006h,04eh,006h,0f4h,005h,09eh,005h	; a363  k.........N.....
	defb 04dh,005h,001h,005h,0b9h,004h,075h,004h,035h,004h,0f9h,003h,0c0h,003h,08ah,003h	; a373  M.....u.5.......
	defb 057h,003h,027h,003h,0fah,002h,0cfh,002h,0a7h,002h,081h,002h,05dh,002h,03bh,002h	; a383  W.'.........].;.
	defb 01bh,002h,0fch,001h,0e0h,001h,0c5h,001h,0ach,001h,094h,001h,07dh,001h,068h,001h	; a393  ............}.h.
	defb 053h,001h,040h,001h,02eh,001h,01dh,001h,00dh,001h,0feh,000h,0f0h,000h,0e2h,000h	; a3a3  S.@.............
	defb 0d6h,000h,0cah,000h,0beh,000h,0b4h,000h,0aah,000h,0a0h,000h,097h,000h,08fh,000h	; a3b3  ................
	defb 087h,000h,07fh,000h,078h,000h,071h,000h,06bh,000h,065h,000h,05fh,000h,05ah,000h	; a3c3  ....x.q.k.e._.Z.
	defb 055h,000h,050h,000h,04ch,000h,047h,000h,043h,000h,040h,000h,03ch,000h,039h,000h	; a3d3  U.P.L.G.C.@.<.9.
	defb 035h,000h,032h,000h,030h,000h,02dh,000h,02ah,000h,028h,000h,026h,000h,024h,000h	; a3e3  5.2.0.-.*.(.&.$.
	defb 022h,000h,020h,000h,01eh,000h,01ch,000h,01bh,000h,019h,000h,018h,000h,016h,000h	; a3f3  ". .............
	defb 015h,000h,014h,000h,013h,000h,012h,000h,011h,000h,010h,000h,00fh,000h,00eh,000h	; a403  ................

; ----------------------------------------------------------------------
; DATOS ordenes_de_la_musica: La rutina de cada orden, de 0x80 a 0x8E
;   0xa413..0xa431  (30 bytes)
DATA_ordenes_de_la_musica:
	defb 05ah,0a1h,078h,0a1h,0dah,0a1h,063h,0a1h,0d6h,0a1h,0a8h,0a1h,0e9h,0a1h,020h,0a2h	; a413  Z.x...c....... .
	defb 0c2h,0a1h,069h,0a2h,00ch,0a2h,083h,0a1h,0c0h,0a2h,0dch,0a2h,0edh,0a2h	; a423  ..i...........

; ----------------------------------------------------------------------
; DATOS estado_de_la_musica: La voz en curso, el tempo, la copia de los
;   registros del PSG y las tres fichas de 46 bytes
;   0xa431..0xa4d6  (165 bytes)
DATA_estado_de_la_musica:
	defb 023h,015h,020h,0f3h,0c9h,05dh,00dh,09dh,00ch,0e7h,00bh,03ch,00bh,09bh,00ah,003h	; a431  #. ..].....<....
	defb 00ah,073h,009h,0ebh,008h,06bh,008h,0f2h,007h,080h,007h,014h,007h,0aeh,006h,04eh	; a441  .s...k.........N
	defb 006h,0f4h,005h,09eh,005h,04dh,005h,001h,005h,0b9h,004h,075h,004h,035h,004h,0f9h	; a451  .....M.....u.5..
	defb 003h,0c0h,003h,08ah,003h,057h,003h,027h,003h,0fah,002h,0cfh,002h,0a7h,002h,081h	; a461  .....W.'........
	defb 002h,05dh,002h,03bh,002h,01bh,002h,0fch,001h,0e0h,001h,0c5h,001h,0ach,001h,094h	; a471  .].;............
	defb 001h,07dh,001h,068h,001h,053h,001h,040h,001h,02eh,001h,01dh,001h,00dh,001h,0feh	; a481  .}.h.S.@........
	defb 000h,0f0h,000h,0e2h,000h,0d6h,000h,0cah,000h,0beh,000h,0b4h,000h,0aah,000h,0a0h	; a491  ................
	defb 000h,097h,000h,08fh,000h,087h,000h,07fh,000h,078h,000h,071h,000h,06bh,000h,065h	; a4a1  .........x.q.k.e
	defb 000h,05fh,000h,05ah,000h,055h,000h,050h,000h,04ch,000h,047h,000h,043h,000h,040h	; a4b1  ._.Z.U.P.L.G.C.@
	defb 000h,03ch,000h,039h,000h,035h,000h,032h,000h,030h,000h,02dh,000h,02ah,000h,028h	; a4c1  .<.9.5.2.0.-.*.(
	defb 000h,026h,000h,024h,000h	; a4d1

; ----------------------------------------------------------------------
; DATOS vueltas_de_la_musica: Por donde seguir tras cada frase, y el
;   transporte de cada voz
;   0xa4d6..0xa4df  (9 bytes)
DATA_vueltas_de_la_musica:
	defb 022h,000h,020h,000h,01eh,000h,01ch,000h,01bh	; a4d6  ". ......

; ----------------------------------------------------------------------
; DATOS instrumentos: Seis, de quince bytes
;   0xa4df..0xa539  (90 bytes)
DATA_instrumentos:
	defb 007h,000h,000h,000h,000h,0feh,000h,000h,000h,000h,001h,000h,000h,000h,000h,00ah	; a4df  ................
	defb 000h,000h,000h,000h,0ffh,000h,000h,000h,000h,002h,000h,000h,000h,000h,006h,000h	; a4ef  ................
	defb 01eh,000h,000h,0feh,000h,0e2h,000h,000h,001h,000h,001h,000h,000h,001h,001h,000h	; a4ff  ................
	defb 000h,000h,004h,0fch,000h,000h,000h,001h,001h,000h,000h,000h,001h,001h,001h,001h	; a50f  ................
	defb 000h,004h,0fch,003h,0fdh,000h,001h,001h,001h,001h,000h,001h,001h,014h,001h,000h	; a51f  ................
	defb 000h,0f1h,000h,000h,000h,003h,001h,000h,000h,000h	; a52f  ..........

; ----------------------------------------------------------------------
; DATOS instrumentos_de_ruido: Cuatro, de seis bytes
;   0xa539..0xa551  (24 bytes)
DATA_instrumentos_de_ruido:
	defb 00ah,000h,003h,000h,001h,000h,01eh,000h,0f7h,000h,001h,000h,001h,003h,00fh,0fbh	; a539  ................
	defb 000h,001h,020h,000h,0ffh,000h,00ah,000h	; a549  .. .....

; ----------------------------------------------------------------------
; DATOS partituras: Los efectos
;   0xa551..0xa5f7  (166 bytes)
DATA_partituras:
	defb 055h,0a5h,055h,0a5h,085h,064h,083h,004h,081h,009h,080h,00eh,089h,000h,088h,016h	; a551  U.U..d..........
	defb 08bh,085h,064h,083h,006h,081h,009h,080h,00fh,087h,000h,00fh,020h,008h,08bh,085h	; a561  ..d......... ...
	defb 064h,081h,008h,080h,00fh,083h,001h,000h,081h,009h,080h,00ah,083h,003h,00ch,010h	; a571  d...............
	defb 004h,000h,08bh,085h,064h,081h,008h,080h,00fh,083h,001h,000h,081h,001h,080h,00ch	; a581  ....d...........
	defb 083h,001h,001h,000h,002h,002h,001h,003h,004h,003h,005h,081h,001h,080h,009h,008h	; a591  ................
	defb 007h,009h,010h,00fh,011h,018h,017h,019h,020h,01fh,021h,030h,02fh,031h,040h,03fh	; a5a1  ........ .!0/1@?
	defb 041h,048h,047h,049h,08bh,085h,064h,083h,006h,081h,009h,080h,00fh,089h,000h,088h	; a5b1  AHGI..d.........
	defb 010h,083h,005h,081h,008h,00fh,00ch,010h,08bh,085h,064h,083h,004h,081h,009h,080h	; a5c1  ..........d.....
	defb 008h,083h,001h,023h,081h,001h,083h,001h,009h,00ah,08bh,085h,064h,083h,001h,081h	; a5d1  ...#........d...
	defb 009h,080h,00fh,087h,000h,003h,058h,032h,08bh,085h,064h,083h,008h,081h,008h,080h	; a5e1  ......X2..d.....
	defb 00ah,089h,000h,088h,046h,08bh	; a5f1

; ======================================================================
; CODIGO 0xa5f7..0xa635  (62 bytes)
; ======================================================================


calla_las_tres_voces:		; Las tres, a una partitura vacia
	ld de,00000h		;a5f7
	xor a			;a5fa   ; A a cero, para borra la ficha de la voz A y le apunta
	call prepara_la_voz		;a5fb   ; borra la ficha de la voz A y le apunta la partitura DE
	ld de,00000h		;a5fe
	ld a,001h		;a601
	call prepara_la_voz		;a603   ; borra la ficha de la voz A y le apunta la partitura DE
	ld de,00000h		;a606
	ld a,002h		;a609
	call prepara_la_voz		;a60b   ; borra la ficha de la voz A y le apunta la partitura DE
	ei			;a60e   ; vuelven las interrupciones, y con ellas la musica
	halt			;a60f
	halt			;a610
	halt			;a611
	halt			;a612
	halt			;a613
	ret			;a614   ; fin de calla_las_tres_voces
ensenia_el_marcador:		; -
	ld a,000h		;a615
	call pantalla_de_un_color		;a617   ; borra los puntos y pone el color A
	ld hl,0a635h		;a61a   ; siete filas de treinta casillas
	ld d,007h		;a61d
	ld e,01eh		;a61f
	ld b,080h		;a621
	ld c,008h		;a623
	push bc			;a625   ; guarda BC mientras llama a ensenia_un_dibujo
	call ensenia_un_dibujo		;a626   ; E filas de D casillas, a la VRAM
	pop bc			;a629   ; BC otra vez: -
	ld hl,0acc5h		;a62a   ; -
	ld d,007h		;a62d
	ld e,01eh		;a62f
	call colores_de_un_dibujo		;a631   ; los del Spectrum, pasados a los del MSX
	ret			;a634   ; fin de ensenia_el_marcador

; ----------------------------------------------------------------------
; DATOS marcador: Siete filas de treinta casillas; luego es el bufer de la
;   ventana
;   0xa635..0xacc5  (1680 bytes)
DATA_marcador:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a635  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a645  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a655  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c4h	; a665  ................
	defb 03fh,0ffh,0ffh,0ffh,0ffh,0fah,00bh,0ffh,0ffh,0ffh,0ffh,0fah,00bh,0ffh,0ffh,0ffh	; a675  ?...............
	defb 0ffh,0fah,00bh,0ffh,0ffh,0fch,023h,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,033h,05fh,0ffh	; a685  ......#......3_.
	defb 0ffh,0ffh,0ffh,00bh,0fch,07fh,0ffh,0ffh,0ffh,00bh,0fch,07fh,0ffh,0ffh,0ffh,00bh	; a695  ................
	defb 0fch,07fh,0ffh,0fah,0cch,07fh,0ffh,0ffh,0ffh,0ffh,0fdh,0efh,0a7h,0ffh,0ffh,0ffh	; a6a5  ................
	defb 0e4h,0fch,003h,09fh,0ffh,0ffh,0e4h,0fch,003h,09fh,0ffh,0ffh,0e4h,0fch,003h,09fh	; a6b5  ................
	defb 0ffh,0e5h,0f7h,0bfh,0ffh,0ffh,0ffh,0ffh,0fbh,0f8h,077h,0ffh,0ffh,0ffh,0cbh,000h	; a6c5  ..........w.....
	defb 03ch,0f5h,0ffh,0ffh,0cbh,000h,03ch,0f5h,0ffh,0ffh,0cbh,000h,03ch,0f5h,0ffh,0eeh	; a6d5  <.....<.....<...
	defb 01fh,0dfh,0ffh,0ffh,0ffh,0ffh,0fah,07bh,08fh,0ffh,0ffh,0efh,05eh,00eh,000h,01eh	; a6e5  .......{....^...
	defb 07fh,0efh,05eh,00eh,000h,01eh,07fh,0efh,05eh,00eh,000h,01eh,0ffh,0f1h,0deh,05fh	; a6f5  ..^.....^......_
	defb 0ffh,0ffh,0ffh,0ffh,0f5h,0fdh,0ffh,0dfh,0ffh,0f5h,001h,040h,003h,003h,0bfh,0f5h	; a705  ...........@....
	defb 001h,040h,003h,003h,0bfh,0f5h,001h,040h,003h,003h,0fbh,0ffh,0bfh,0afh,0ffh,0ffh	; a715  .@.....@........
	defb 0ffh,0ffh,0eeh,09ch,0feh,0bfh,0ffh,0f1h,0ceh,000h,0c0h,0ffh,0ffh,0f1h,0ceh,000h	; a725  ................
	defb 0c0h,0ffh,0ffh,0f1h,0ceh,000h,0c0h,0ffh,0fdh,07fh,039h,077h,0ffh,0ffh,01fh,0ffh	; a735  ..........9w....
	defb 0dbh,08fh,071h,0ffh,0ffh,0f9h,008h,040h,001h,0ffh,0ffh,0f9h,008h,040h,001h,0ffh	; a745  ..q....@.....@..
	defb 0ffh,0f9h,008h,040h,001h,0ffh,0ffh,08eh,0f1h,0dbh,0ffh,0f8h,05fh,0ffh,0d6h,06fh	; a755  ...@........_..o
	defb 0afh,0ffh,0e3h,0fdh,091h,080h,03fh,0ffh,0e3h,0fdh,091h,080h,03fh,0ffh,0e3h,0fdh	; a765  ......?.....?...
	defb 091h,080h,03fh,0ffh,0ffh,0f5h,0f6h,06bh,0ffh,0fah,04fh,0ffh,0bdh,0e7h,0ffh,0bfh	; a775  ..?....k..O.....
	defb 0cbh,0fch,088h,002h,07fh,0ffh,0cbh,0fch,088h,002h,07fh,0ffh,0cbh,0fch,088h,002h	; a785  ................
	defb 07fh,0ffh,0fdh,0ffh,0e7h,0bdh,0ffh,0f2h,067h,0ffh,073h,0c7h,0efh,0ffh,0a7h,0fch	; a795  ........g.s.....
	defb 0c4h,000h,0ffh,0ffh,0a7h,0fch,0c4h,000h,0ffh,0ffh,0a7h,0fch,0c4h,000h,0ffh,0ffh	; a7a5  ................
	defb 0ffh,0f7h,0e3h,0ceh,0ffh,0e6h,0b1h,0ffh,06fh,0dfh,07fh,0ffh,04fh,0fdh,0f0h,013h	; a7b5  ........o...O...
	defb 0ffh,0ffh,04fh,0fdh,0f0h,013h,0ffh,0ffh,04fh,0fdh,0f0h,013h,0ffh,0ffh,0ffh,0feh	; a7c5  ..O.....O.......
	defb 0fbh,0f6h,0ffh,08dh,0ach,07fh,06fh,09fh,0bbh,0feh,09fh,0fdh,0b2h,023h,0ffh,0feh	; a7d5  ......o......#..
	defb 09fh,0fdh,0b2h,023h,0ffh,0feh,09fh,0fdh,0b2h,023h,0ffh,0ffh,03fh,0ddh,0f9h,0f6h	; a7e5  ...#.....#..?...
	defb 0feh,035h,0d7h,01fh,09fh,03fh,0ffh,0feh,0bfh,0fdh,062h,047h,0ffh,0feh,0bfh,0fdh	; a7f5  .5...?....bG....
	defb 062h,047h,0ffh,0feh,0bfh,0fdh,062h,047h,0ffh,0ffh,03fh,0ffh,0fch,0f9h,0f8h,0ebh	; a805  bG....bG..?.....
	defb 0eah,0c3h,0fch,07fh,0ffh,0f9h,03fh,0fdh,0c0h,007h,0ffh,0f9h,03fh,0fdh,0c0h,007h	; a815  ......?.....?...
	defb 0ffh,0f9h,03fh,0fdh,0c0h,007h,0ffh,0fch,000h,03fh,0feh,03fh,0c3h,057h,0f7h,078h	; a825  ..?......?.?.W.x
	defb 041h,0c7h,0ffh,0f0h,0bfh,0fbh,08ah,00fh,0ffh,0f0h,0bfh,0fbh,08ah,00fh,0ffh,0f0h	; a835  A...............
	defb 0bfh,0fbh,08ah,00fh,0ffh,0fch,01fh,03fh,0ffh,082h,01eh,0efh,0efh,0efh,0efh,09fh	; a845  .......?........
	defb 0ffh,0c6h,05fh,0f5h,01ch,08fh,0ffh,0c6h,05fh,0f5h,01ch,08fh,0ffh,0c6h,05fh,0f5h	; a855  .._....._....._.
	defb 01ch,08fh,0ffh,0ffh,030h,0c1h,0c3h,0f7h,0f7h,0f7h,0ebh,055h,07ah,03fh,0ffh,0fdh	; a865  ....0......Uz?..
	defb 027h,0eah,068h,01fh,0ffh,0fdh,027h,0eah,068h,01fh,0ffh,0fdh,027h,0eah,068h,01fh	; a875  '.h...'.h...'.h.
	defb 0ffh,0ffh,026h,04ch,099h,05eh,0aah,0d7h,0e7h,0b0h,01dh,0ffh,0ffh,092h,061h,080h	; a885  ..&L.^........a.
	defb 0a0h,01fh,0ffh,092h,061h,080h,0a0h,01fh,0ffh,092h,061h,080h,0a0h,01fh,0ffh,0ffh	; a895  ....a.....a.....
	defb 026h,04ch,099h,0b8h,00dh,0e7h,0eah,0dbh,0c3h,0ffh,0ffh,04dh,010h,001h,052h,01fh	; a8a5  &L.........M..R.
	defb 0cfh,04dh,010h,001h,052h,01fh,0cfh,04dh,010h,001h,052h,01fh,0ffh,0ffh,010h,081h	; a8b5  .M..R..M..R.....
	defb 0c3h,0c3h,0dbh,057h,0edh,067h,0f0h,0ffh,0ffh,0beh,08ch,029h,025h,04ch,016h,0beh	; a8c5  ...W.g.....)%L..
	defb 08ch,029h,025h,04ch,016h,0beh,08ch,029h,025h,04ch,0ffh,0ffh,08fh,00fh,0ffh,00fh	; a8d5  .)%L...)%L......
	defb 0e6h,0b7h,0dah,0dfh,0ffh,0ffh,0ffh,07fh,05fh,0c0h,00ah,003h,0ech,07fh,05fh,0c0h	; a8e5  ........_....._.
	defb 00ah,003h,0ech,07fh,05fh,0c0h,00ah,003h,0ffh,0f8h,042h,015h,05bh,0ffh,0fbh,05bh	; a8f5  ...._.....B.[..[
	defb 0d5h,0bfh,0ffh,0ffh,0fch,0c7h,03fh,0f4h,041h,0fch,014h,0c7h,03fh,0f4h,047h,0fch	; a905  ......?.A...?.G.
	defb 014h,0c7h,03fh,0ffh,020h,033h,0c6h,00fh,0e2h,03fh,0ffh,0ffh,0fdh,0abh,0dbh,0bfh	; a915  ..?. 3...?......
	defb 0feh,038h,0fch,0c7h,09fh,0ffh,027h,047h,0ech,0c7h,09fh,0ffh,02dh,08bh,0cch,0c7h	; a925  .8....'G....-...
	defb 09fh,0ffh,08ch,000h,019h,0f1h,07fh,0ffh,0ffh,0ffh,0fdh,0dbh,0f7h,07fh,0f3h,096h	; a935  ................
	defb 03dh,0c7h,09fh,0ffh,0feh,0f8h,0f5h,0c7h,09fh,0ffh,0fah,045h,075h,0c7h,09fh,0ffh	; a945  =..........Eu...
	defb 0f8h,0e7h,0f7h,0feh,03fh,0ffh,0ffh,0ffh,0feh,0efh,0dah,0ffh,0eeh,05dh,09fh,0c7h	; a955  ....?........]..
	defb 09fh,0ffh,0fbh,0d4h,03fh,0c7h,09fh,0ffh,0ech,020h,0bfh,0c7h,09fh,0ffh,0ffh,0e0h	; a965  ....?.... ......
	defb 089h,0ffh,01fh,0ffh,0ffh,0ffh,0ffh,05bh,0d6h,0ffh,0fbh,09bh,00fh,0c7h,01fh,0ffh	; a975  .......[........
	defb 0f3h,0f8h,05fh,0c7h,01fh,0ffh,0f9h,000h,02fh,0c7h,01fh,0ffh,0ffh,0ffh,0cfh,0ffh	; a985  .._...../.......
	defb 0bfh,0ffh,0ffh,0ffh,0ffh,06bh,0ddh,0ffh,0dfh,01fh,08fh,0c7h,03fh,0ffh,0dfh,0edh	; a995  .....k......?...
	defb 08fh,0c7h,03fh,0ffh,0f4h,0a9h,01fh,0c7h,03fh,0ffh,0ffh,0ffh,0e7h,0ffh,0ffh,0ffh	; a9a5  ..?.....?.......
	defb 0ffh,0ffh,0ffh,0bbh,0d5h,0ffh,0dch,0ach,027h,0c7h,07fh,0ffh,0bfh,0ffh,0dfh,0c7h	; a9b5  ........'.......
	defb 07fh,0ffh,0dah,010h,0a7h,0c7h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9c5  ................
	defb 0ffh,0abh,0ddh,0ffh,0ffh,02fh,003h,0c7h,0ffh,0ffh,0bfh,0feh,0afh,0c7h,0ffh,0ffh	; a9d5  ...../..........
	defb 0dch,055h,00fh,0c7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0bbh	; a9e5  .U..............
	defb 0d5h,0ffh,0beh,046h,063h,0c7h,0ffh,0ffh,0ffh,0feh,0ffh,0c7h,0ffh,0ffh,0aah,0aah	; a9f5  ...Fc...........
	defb 08bh,0c7h,0ffh,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0abh,0bbh,0ffh	; aa05  ................
	defb 0b3h,0c3h,097h,0c7h,0ffh,0ffh,0ffh,0f9h,0ffh,0c7h,0ffh,0ffh,0c7h,067h,057h,0c7h	; aa15  .............gW.
	defb 0ffh,08fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ddh,033h,0ffh,0f0h,018h	; aa25  ............3...
	defb 013h,0c7h,0ffh,0ffh,0ffh,0c0h,0ffh,0c7h,0ffh,0ffh,076h,0c3h,08fh,0c7h,0ffh,083h	; aa35  ..........v.....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0cch,0b7h,0ffh,0d3h,0c7h,097h,0c7h	; aa45  ................
	defb 0ffh,0ffh,0f8h,000h,03fh,0c7h,0ffh,0ffh,0dch,000h,0f3h,0c7h,0ffh,081h,0ffh,0ffh	; aa55  ....?...........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0edh,0d7h,0ffh,0f9h,0efh,02fh,0c7h,0ffh,0ffh	; aa65  ............/...
	defb 0f3h,0abh,0bfh,0c7h,0ffh,0ffh,0bbh,086h,047h,0c7h,0ffh,083h,0ffh,0ffh,0ffh,0ffh	; aa75  ........G.......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ebh,0d3h,0ffh,0aah,07ch,0abh,0c7h,0ffh,0ffh,0b1h,0efh	; aa85  .........|......
	defb 03bh,0c7h,0ffh,0ffh,0d4h,001h,037h,0c7h,0ffh,08fh,055h,055h,055h,055h,055h,055h	; aa95  ;.....7...UUUUUU
	defb 055h,055h,0ffh,0cbh,0ebh,0ffh,0aah,028h,0abh,0c7h,0ffh,0ffh,0b3h,0cfh,0bbh,0c7h	; aaa5  UU.....(........
	defb 0ffh,0ffh,0b1h,086h,02fh,0c7h,0ffh,0bfh,000h,000h,000h,000h,000h,000h,000h,000h	; aab5  ..../...........
	defb 0ffh,0d7h,0ebh,0ffh,0f6h,028h,0dbh,0c7h,0ffh,0ffh,099h,0c6h,073h,0c7h,0ffh,0ffh	; aac5  .....(......s...
	defb 0f7h,04bh,09fh,0c7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0d7h	; aad5  .K..............
	defb 0f3h,0ffh,0d5h,0e7h,057h,0c7h,0ffh,0ffh,0d8h,020h,077h,0c7h,0ffh,0ffh,0aah,085h	; aae5  ....W.... w.....
	defb 027h,0c7h,0ffh,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0cfh,0f3h,0ffh	; aaf5  '...............
	defb 0fch,060h,07fh,0c7h,0ffh,0ffh,0fch,020h,01fh,0c7h,0ffh,0ffh,0a8h,000h,02fh,0c7h	; ab05  .`..... ....../.
	defb 0ffh,08fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0cfh,0fbh,0ffh,0f6h,0c8h	; ab15  ................
	defb 0dfh,0c7h,0ffh,0ffh,0d4h,020h,057h,0c7h,0ffh,0ffh,0dch,000h,077h,0c7h,0ffh,083h	; ab25  ..... W.....w...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0dfh,0fbh,0ffh,0f2h,0c0h,09fh,0c7h	; ab35  ................
	defb 0ffh,0ffh,0f4h,040h,05fh,0c7h,0ffh,0ffh,0dch,000h,05fh,0c7h,0ffh,081h,0ffh,0ffh	; ab45  ...@_....._.....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0dfh,0ffh,0ffh,0f6h,06ch,0dfh,0c7h,0ffh,0ffh	; ab55  ...........l....
	defb 0fah,068h,03fh,0c7h,0ffh,0ffh,0ech,028h,0afh,0c7h,0ffh,083h,0ffh,0ffh,0ffh,0ffh	; ab65  .h?....(........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f9h,0bbh,03fh,0c7h,0ffh,0ffh,0fah,030h	; ab75  ..........?....0
	defb 0bfh,0c7h,0ffh,0ffh,0dah,010h,0b7h,0c7h,0ffh,08fh,055h,055h,055h,055h,055h,055h	; ab85  ..........UUUUUU
	defb 055h,055h,0ffh,0ffh,0ffh,0ffh,0f8h,010h,03fh,0c7h,0ffh,0ffh,0f8h,000h,03fh,0c7h	; ab95  UU......?.....?.
	defb 0ffh,0ffh,0fah,000h,02fh,0c7h,0ffh,0bfh,000h,000h,000h,000h,000h,000h,000h,000h	; aba5  ..../...........
	defb 0ffh,0ffh,0ffh,0ffh,0fdh,07dh,07fh,0c7h,0ffh,0ffh,0fch,030h,07fh,0c7h,0ffh,0ffh	; abb5  .....}.....0....
	defb 0edh,010h,07fh,0c7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abc5  ................
	defb 0ffh,0bfh,0fch,0bbh,07fh,0c7h,0ffh,0bfh,0fch,07ch,07fh,0c7h,0ffh,0bfh,0fch,078h	; abd5  .........|.....x
	defb 05fh,0c7h,0ffh,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,08fh	; abe5  _...............
	defb 0fch,002h,07fh,0c7h,0ffh,08fh,0fch,000h,07fh,0c7h,0ffh,08fh,0f6h,000h,0dfh,0c7h	; abf5  ................
	defb 0ffh,08fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,083h,0deh,0b8h	; ac05  ................
	defb 0f7h,0c7h,0ffh,083h,0deh,030h,0f7h,0c7h,0ffh,083h,0dfh,031h,0f7h,0c7h,0ffh,083h	; ac15  .....0.....1....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,081h,02fh,081h,0e9h,0c7h	; ac25  ............/...
	defb 0ffh,081h,02fh,001h,0e9h,0c7h,0ffh,081h,02fh,083h,0e9h,0c7h,0ffh,081h,0ffh,0ffh	; ac35  ../...../.......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,083h,0afh,0d3h,0eah,0c7h,0ffh,083h	; ac45  ................
	defb 0afh,093h,0eah,0c7h,0ffh,083h,0afh,0c7h,0eah,0c7h,0ffh,083h,0ffh,0ffh,0ffh,0ffh	; ac55  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,08fh,057h,0ffh,0d1h,0c7h,0ffh,08fh,057h,0ffh	; ac65  ........W.....W.
	defb 0d1h,0c7h,0ffh,08fh,057h,0ffh,0d1h,0c7h,0ffh,08fh,055h,055h,055h,055h,055h,055h	; ac75  ....W.....UUUUUU
	defb 055h,055h,0ffh,0ffh,0ffh,0bfh,0b3h,0ffh,0abh,0c7h,0ffh,0bfh,0b3h,0ffh,0a9h,0c7h	; ac85  UU..............
	defb 0ffh,0bfh,0b3h,0ffh,0a9h,0c7h,0ffh,0bfh,000h,000h,000h,000h,000h,000h,000h,000h	; ac95  ................
	defb 0ffh,0ffh,0ffh,0ffh,0dfh,0ffh,0ffh,0c7h,0ffh,0ffh,0dfh,0ffh,0f3h,0c7h,0ffh,0ffh	; aca5  ................
	defb 0dfh,0ffh,0f3h,0c7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; acb5  ................

; ----------------------------------------------------------------------
; DATOS colores_del_marcador: -
;   0xacc5..0xad97  (210 bytes)
DATA_colores_del_marcador:
	defb 028h,028h,060h,060h,060h,060h,078h,028h,028h,028h,028h,028h,028h,028h,028h,028h	; acc5  ((````x(((((((((
	defb 028h,028h,028h,028h,028h,028h,028h,028h,028h,060h,060h,060h,028h,028h,060h,060h	; acd5  (((((((((```((``
	defb 060h,060h,060h,060h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h	; ace5  ````((((((((((((
	defb 028h,028h,028h,028h,028h,058h,018h,060h,060h,060h,060h,060h,060h,060h,060h,060h	; acf5  (((((X.`````````
	defb 028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h	; ad05  ((((((((((((((((
	defb 028h,028h,078h,018h,018h,018h,018h,060h,060h,060h,060h,028h,038h,038h,068h,058h	; ad15  ((x....````(88hX
	defb 068h,028h,068h,068h,068h,058h,068h,038h,068h,038h,028h,058h,028h,028h,028h,028h	; ad25  h(hhhXh8h8(X((((
	defb 028h,028h,058h,010h,078h,078h,060h,060h,060h,028h,030h,030h,038h,018h,078h,078h	; ad35  ((X.xx```(008.xx
	defb 038h,030h,030h,018h,078h,078h,030h,030h,038h,018h,078h,070h,078h,078h,078h,078h	; ad45  800.xx008.xpxxxx
	defb 078h,078h,078h,078h,078h,060h,060h,078h,038h,030h,038h,050h,078h,078h,030h,030h	; ad55  xxxxx``x808Pxx00
	defb 038h,050h,078h,078h,038h,030h,030h,050h,078h,058h,078h,078h,078h,078h,078h,078h	; ad65  8Pxx800PxXxxxxxx
	defb 078h,078h,078h,060h,078h,070h,060h,038h,060h,010h,078h,058h,068h,030h,068h,010h	; ad75  xxx`xp`8`.xXh0h.
	defb 078h,050h,058h,030h,058h,010h,078h,050h,078h,078h,078h,078h,078h,078h,078h,078h	; ad85  xPX0X.xPxxxxxxxx
	defb 078h,078h	; ad95

; ======================================================================
; CODIGO 0xad97..0xadcb  (52 bytes)
; ======================================================================


pide_la_clave:		; Y no sigue hasta que vale
	xor a			;ad97   ; A a cero, para borra los puntos y pone el color A
	call pantalla_de_un_color		;ad98   ; borra los puntos y pone el color A
	ld hl,0ade2h		;ad9b   ; la clave escrita
	push hl			;ad9e   ; guarda HL: el bucle lo gasta
	ld de,0ade3h		;ad9f
	ld bc,00007h		;ada2   ; 7 bytes
	ld (hl),020h		;ada5   ; 0x20, en la clave escrita
	ldir		;ada7   ; copia la clave escrita
	pop hl			;ada9   ; HL otra vez: 8 vueltas
	ld b,008h		;adaa   ; 8 vueltas
pide_la_clave_1:
	push bc			;adac   ; guarda BC mientras llama a escribe_los_textos y pide_una_letra
	push hl			;adad   ; guarda HL mientras llama a escribe_los_textos y pide_una_letra
	ld ix,0adcbh		;adae   ; -
	call escribe_los_textos		;adb2   ; columna, linea y texto, hasta un 0xFF
pide_la_clave_2:
	call pide_una_letra		;adb5   ; recorre el teclado
	and a			;adb8   ; es cero? (recorre el teclado)
	jr z,pide_la_clave_2		;adb9   ; si: atras, a 0xADB5: recorre el teclado
	pop hl			;adbb   ; HL otra vez, como en 0xADAD
	pop bc			;adbc   ; BC otra vez, como en 0xADAC
	cp 00dh		;adbd   ; 0x0D?
	jr z,pide_la_clave_3		;adbf   ; si: adelante, a 0xADC5: una de ocho
	ld (hl),a			;adc1   ; lo guarda donde apunta HL
	inc hl			;adc2   ; HL al byte siguiente, para la proxima
	djnz pide_la_clave_1		;adc3   ; repite desde 0xADAC, 8 vueltas: -
pide_la_clave_3:
	call mira_la_clave		;adc5   ; una de ocho
	ret c			;adc8   ; sale de pide_la_clave si mira_la_clave vuelve con C
	jr pide_la_clave		;adc9   ; Y no sigue hasta que vale

; ----------------------------------------------------------------------
; DATOS textos_de_la_clave: -
;   0xadcb..0xade2  (23 bytes)
DATA_textos_de_la_clave:
	defb 008h,008h,007h,043h,04ch,041h,056h,045h,020h,044h,045h,020h,041h,043h,043h,045h	; adcb  ...CLAVE DE ACCE
	defb 053h,04fh,020h,0a0h,00bh,00ah,047h	; addb

; ----------------------------------------------------------------------
; DATOS clave_escrita: -
;   0xade2..0xadec  (10 bytes)
DATA_clave_escrita:
	defb 031h,032h,033h,034h,035h,036h,037h,038h,0a0h,0ffh	; ade2  12345678..

; ======================================================================
; CODIGO 0xadec..0xae2c  (64 bytes)
; ======================================================================


mira_la_clave:		; Una de ocho: siete combinaciones, y el truco, POFAVO
	ld hl,0ae2ch		;adec   ; ocho
	ld a,008h		;adef
mira_la_clave_1:
	ex af,af'			;adf1   ; guarda A en el otro juego: la clave escrita
	push hl			;adf2   ; guarda HL mientras llama a compara_ocho
	ld de,0ade2h		;adf3   ; la clave escrita
	call compara_ocho		;adf6   ; -
	pop hl			;adf9   ; HL otra vez, como en 0xADF2
	jr c,mira_la_clave_2		;adfa   ; si: adelante, a 0xAE06: quien viene de la fase 2
	ld bc,0000bh		;adfc   ; 11: para sumarlo
	add hl,bc			;adff   ; HL + 11: para sumarlo
	ex af,af'			;ae00   ; recupera el A guardado
	dec a			;ae01
	jr nz,mira_la_clave_1		;ae02   ; no: atras, a 0xADF1: la clave escrita
	and a			;ae04   ; sale sin acarreo, y con Z si A es cero
	ret			;ae05   ; sale con Z si A es cero, y sin acarreo de mira_la_clave
mira_la_clave_2:
	ld bc,00008h		;ae06   ; 8: para sumarlo
	add hl,bc			;ae09   ; HL + 8: para sumarlo
	ld de,03197h		;ae0a   ; quien viene de la fase 2
	ld bc,00003h		;ae0d   ; 3 bytes
	ldir		;ae10   ; copia BC bytes de HL a DE en: quien viene de la fase 2
	ex af,af'			;ae12   ; guarda A en el otro juego: un ret, si era POFAVO
	cp 008h		;ae13   ; 8?
	jr nz,mira_la_clave_3		;ae15   ; no: adelante, a 0xAE1C: con acarreo: la clave vale
	ld a,0c9h		;ae17   ; un ret, si era POFAVO
	ld (02ca8h),a		;ae19   ; en la rutina que quita energia: ya no hay manera de perderla
mira_la_clave_3:
	scf			;ae1c   ; con acarreo: la clave vale
	ret			;ae1d   ; sale con acarreo de mira_la_clave
compara_ocho:		; -
	ld b,008h		;ae1e   ; 8 vueltas
compara_ocho_1:
	ld a,(de)			;ae20   ; lee el byte que toca
	cp (hl)			;ae21
	jr nz,compara_ocho_2		;ae22   ; no: adelante, a 0xAE2A
	inc hl			;ae24   ; HL al byte siguiente, para la proxima
	inc de			;ae25   ; DE al byte siguiente, para la proxima
	djnz compara_ocho_1		;ae26   ; repite desde 0xAE20, 8 vueltas
	scf			;ae28   ; acarreo: compara_ocho dice que no
	ret			;ae29   ; sale con acarreo de compara_ocho
compara_ocho_2:
	and a			;ae2a   ; sale sin acarreo, y con Z si A es cero
	ret			;ae2b   ; sale con Z si A es cero, y sin acarreo de compara_ocho

; ----------------------------------------------------------------------
; DATOS claves: Ocho: las letras, y quien viene
;   0xae2c..0xae84  (88 bytes)
DATA_claves:
	defb 050h,04fh,046h,041h,056h,04fh,020h,020h,000h,001h,002h,052h,045h,04dh,020h,020h	; ae2c  POFAVO  ...REM  
	defb 020h,020h,020h,080h,001h,002h,053h,049h,053h,054h,045h,052h,020h,020h,000h,081h	; ae3c     ...SISTER  ..
	defb 002h,047h,04fh,044h,046h,041h,054h,048h,020h,000h,001h,082h,053h,055h,047h,041h	; ae4c  .GODFATH ...SUGA
	defb 052h,020h,043h,020h,080h,081h,002h,053h,04dh,049h,054h,048h,053h,020h,020h,080h	; ae5c  R C ...SMITHS  .
	defb 001h,082h,050h,04fh,047h,055h,045h,053h,020h,020h,000h,081h,082h,04ch,04fh,055h	; ae6c  ..POGUES  ...LOU
	defb 020h,052h,045h,045h,044h,000h,001h,002h	; ae7c   REED...

; ======================================================================
; CODIGO 0xae84..0xae95  (17 bytes)
; ======================================================================


tabla_de_bytes_girados:		; 256, en 0xB800
	ld hl,0b800h		;ae84   ; la tabla de bytes girados
tabla_de_bytes_girados_1:
	ld c,l			;ae87   ; la tabla de bytes girados, byte bajo, a C
	ld b,008h		;ae88   ; 8 vueltas
tabla_de_bytes_girados_2:
	rr c		;ae8a   ; la tabla de bytes girados, byte bajo: a la derecha, con el acarreo
	rl a		;ae8c   ; A: a la izquierda, con el acarreo
	djnz tabla_de_bytes_girados_2		;ae8e   ; repite desde 0xAE8A, 8 vueltas
	ld (hl),a			;ae90   ; lo guarda en la tabla de bytes girados
	inc l			;ae91   ; la tabla de bytes girados, byte bajo + 1
	jr nz,tabla_de_bytes_girados_1		;ae92   ; no: atras, a 0xAE87: 8 vueltas
	ret			;ae94   ; fin de tabla_de_bytes_girados

; ----------------------------------------------------------------------
; DATOS resto_AE95: Nadie lo lee
;   0xae95..0xafc8  (307 bytes)
DATA_resto_AE95:
	defb 0fbh,0c9h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a9h,0beh,0bfh,0a4h,0ffh	; ae95  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aea5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ech,0c0h,0f5h,0d0h,0ffh	; aeb5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aec5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0e3h,0ebh,0e4h,0ffh	; aed5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aee5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f1h,0fch,0f7h,0f1h,0ffh	; aef5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af05  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f3h,0f6h,0fah,0ffh,0ffh	; af15  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af25  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,07eh,07dh,07ch,0ffh	; af35  ............~}|.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af45  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fbh,0fah,0f8h,0ffh	; af55  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af65  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,05fh,05dh,05dh,05dh,0ffh	; af75  ..........._]]].
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af85  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0bch,0bfh,0beh,0bfh,0ffh	; af95  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afa5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,05ch,05fh,05dh,05dh,0ffh	; afb5  ...........\_]].
	defb 0ffh,0ffh,0ffh	; afc5
