; ==========================================================================
; VIAJE AL CENTRO DE LA TIERRA - MSX (Topo Soft) - el cargador
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0dc60


; ======================================================================
; CODIGO 0xdc60..0xdda5  (325 bytes)
; ======================================================================


carga_y_salta:		; La presentacion, la pantalla y el menu
	call 0c350h		;dc60
	call ram_en_la_pagina_2		;dc63   ; la que encontro ranuras
	ld ix,09470h		;dc66
	ld de,0109eh		;dc6a
	ld a,0ffh		;dc6d
	scf			;dc6f   ; acarreo: carga_y_salta dice que no
	call lee_un_bloque		;dc70   ; la LD-BYTES del Spectrum, con los puertos del MSX
	ei			;dc73   ; vuelven las interrupciones, y con ellas la musica
	call 09470h		;dc74
	call ram_en_la_pagina_0		;dc77   ; la que encontro ranuras
	call ram_en_la_pagina_1		;dc7a   ; la que encontro ranuras
	ld ix,09500h		;dc7d
	ld de,01c8ch		;dc81
	ld a,0ffh		;dc84
	scf			;dc86   ; acarreo: carga_y_salta dice que no
	call lee_un_bloque		;dc87   ; la LD-BYTES del Spectrum, con los puertos del MSX
	call 09580h		;dc8a
	ld sp,carga_y_salta		;dc8d   ; la rutina: la presentacion, la pantalla y el menu
	ld ix,01000h		;dc90
	ld de,040dch		;dc94
	ld a,0ffh		;dc97
	scf			;dc99   ; acarreo: carga_y_salta dice que no
	call lee_un_bloque		;dc9a   ; la LD-BYTES del Spectrum, con los puertos del MSX
	ld a,0c9h		;dc9d
	ld (00038h),a		;dc9f
	jp 01060h		;dca2
lee_un_bloque:		; La LD-BYTES del Spectrum, con los puertos del MSX; si falla, se para para siempre
	ld hl,lee_un_bloque_16		;dca5   ; la rutina: sigue en lee_un_bloque
	push hl			;dca8   ; guarda HL: se saca mas adelante, en otra parte
	push af			;dca9   ; guarda A y banderas: hace falta para otra cosa (el motor del casete)
	ld a,008h		;dcaa
	out (0abh),a		;dcac   ; el motor del casete
	ld a,00eh		;dcae
	out (0a0h),a		;dcb0   ; elige el registro del PSG
	pop af			;dcb2   ; A y banderas otra vez, como en 0xDCA9
	inc d			;dcb3
	ex af,af'			;dcb4   ; guarda A en el otro juego
	dec d			;dcb5
	di			;dcb6   ; sin interrupciones: va a usar la pila o el VDP
	ld a,005h		;dcb7
	ld c,a			;dcb9
	cp a			;dcba
lee_un_bloque_1:
	call lee_un_bloque_13		;dcbb   ; adelante, a 0xDD2D
	jr nc,lee_un_bloque_1		;dcbe   ; no: atras, a 0xDCBB
	ld hl,00415h		;dcc0
lee_un_bloque_2:
	djnz lee_un_bloque_2		;dcc3   ; repite desde 0xDCC3, B vueltas
	dec hl			;dcc5
	ld a,h			;dcc6   ; queda algo en HL?
	or l			;dcc7   ; cero si los dos bytes de HL lo son
	jr nz,lee_un_bloque_2		;dcc8   ; no: atras, a 0xDCC3
	call lee_un_bloque_12		;dcca   ; adelante, a 0xDD29
	jr nc,lee_un_bloque_1		;dccd   ; no: atras, a 0xDCBB
lee_un_bloque_3:
	ld b,09ch		;dccf
	call lee_un_bloque_12		;dcd1   ; adelante, a 0xDD29
	jr nc,lee_un_bloque_1		;dcd4   ; no: atras, a 0xDCBB
	ld a,0c6h		;dcd6
	cp b			;dcd8
	jr nc,lee_un_bloque_1		;dcd9   ; no: atras, a 0xDCBB
	inc h			;dcdb
	jr nz,lee_un_bloque_3		;dcdc   ; no: atras, a 0xDCCF
lee_un_bloque_4:
	ld b,0c9h		;dcde
	call lee_un_bloque_13		;dce0   ; adelante, a 0xDD2D
	jr nc,lee_un_bloque_1		;dce3   ; no: atras, a 0xDCBB
	ld a,b			;dce5
	cp 0d4h		;dce6
	jr nc,lee_un_bloque_4		;dce8   ; no: atras, a 0xDCDE
	call lee_un_bloque_13		;dcea   ; adelante, a 0xDD2D
	ret nc			;dced   ; sale de lee_un_bloque si la llamada vuelve con NC
	ld h,000h		;dcee
	ld b,0b0h		;dcf0
	jr lee_un_bloque_9		;dcf2   ; adelante, a 0xDD0C
lee_un_bloque_5:
	ex af,af'			;dcf4   ; recupera el A guardado
	jr nz,lee_un_bloque_6		;dcf5   ; no: adelante, a 0xDCFC
	ld (ix+000h),l		;dcf7
	jr lee_un_bloque_7		;dcfa   ; adelante, a 0xDD06
lee_un_bloque_6:
	rr c		;dcfc
	xor l			;dcfe
	ret nz			;dcff   ; sale de lee_un_bloque si no es cero
	ld a,c			;dd00
	rla			;dd01
	ld c,a			;dd02
	inc de			;dd03   ; DE al byte siguiente, para la proxima
	jr lee_un_bloque_8		;dd04   ; adelante, a 0xDD08
lee_un_bloque_7:
	inc ix		;dd06   ; IX al byte siguiente
lee_un_bloque_8:
	dec de			;dd08
	ex af,af'			;dd09   ; guarda A en el otro juego
	ld b,0b2h		;dd0a
lee_un_bloque_9:
	ld l,001h		;dd0c
lee_un_bloque_10:
	call lee_un_bloque_12		;dd0e   ; adelante, a 0xDD29
	ret nc			;dd11   ; sale de lee_un_bloque si la llamada vuelve con NC
	ld a,0cbh		;dd12
	cp b			;dd14
	rl l		;dd15
	ld b,0b0h		;dd17
	jp nc,lee_un_bloque_10		;dd19   ; no: atras, a 0xDD0E
	ld a,h			;dd1c
	xor l			;dd1d
	ld h,a			;dd1e
	ld a,d			;dd1f   ; DE es cero?
	or e			;dd20   ; cero si los dos bytes de DE lo son
	jr nz,lee_un_bloque_5		;dd21   ; no: atras, a 0xDCF4
	ld a,h			;dd23
	cp 001h		;dd24
	ret c			;dd26   ; sale de lee_un_bloque si es menor
lee_un_bloque_11:
	jr lee_un_bloque_11		;dd27   ; adelante, a 0xDD27
lee_un_bloque_12:
	call lee_un_bloque_13		;dd29   ; adelante, a 0xDD2D
	ret nc			;dd2c   ; sale de lee_un_bloque si la llamada vuelve con NC
lee_un_bloque_13:
	ld a,016h		;dd2d
lee_un_bloque_14:
	dec a			;dd2f
	jr nz,lee_un_bloque_14		;dd30   ; no: atras, a 0xDD2F
	and a			;dd32   ; mira si A es cero
lee_un_bloque_15:
	inc b			;dd33
	nop			;dd34
	ret z			;dd35   ; sale de lee_un_bloque si es cero
	ld a,000h		;dd36
	in a,(0a2h)		;dd38   ; lee del PSG
	cpl			;dd3a
	xor c			;dd3b
	and 080h		;dd3c
	jp z,lee_un_bloque_15		;dd3e   ; si: atras, a 0xDD33
	ld a,c			;dd41
	cpl			;dd42
	ld c,a			;dd43
	ld a,r		;dd44
	and 00fh		;dd46
	out (099h),a		;dd48   ; al VDP
	ld a,087h		;dd4a
	out (099h),a		;dd4c   ; al VDP
	scf			;dd4e   ; acarreo: lee_un_bloque dice que no
	ret			;dd4f   ; sale con acarreo de lee_un_bloque
lee_un_bloque_16:
	ld e,013h		;dd50
	ld a,009h		;dd52
	out (0abh),a		;dd54   ; el motor del casete
	ld a,001h		;dd56
	out (099h),a		;dd58   ; al VDP
	ld a,087h		;dd5a
	out (099h),a		;dd5c   ; al VDP
	ret			;dd5e   ; fin de lee_un_bloque
ram_0_de_antes:		; Con las ranuras que habia; nadie la llama
	ld hl,0e291h		;dd5f
	jr ram_en_la_pagina_2_1		;dd62   ; adelante, a 0xDD7D
ram_1_de_antes:		; Nadie la llama
	ld hl,0e291h		;dd64
	jr ram_en_la_pagina_2_2		;dd67   ; adelante, a 0xDD83
ram_2_de_antes:		; Nadie la llama
	ld hl,0e291h		;dd69
	jr ram_en_la_pagina_2_3		;dd6c   ; adelante, a 0xDD89
ram_en_la_pagina_0:		; La que encontro ranuras.asm
	ld hl,0e293h		;dd6e
	jr ram_en_la_pagina_2_1		;dd71   ; adelante, a 0xDD7D
ram_en_la_pagina_1:		; La que encontro ranuras.asm
	ld hl,0e293h		;dd73
	jr ram_en_la_pagina_2_2		;dd76   ; adelante, a 0xDD83
ram_en_la_pagina_2:		; La que encontro ranuras.asm
	ld hl,0e293h		;dd78
	jr ram_en_la_pagina_2_3		;dd7b   ; adelante, a 0xDD89
ram_en_la_pagina_2_1:
	ld d,003h		;dd7d
	ld e,0fch		;dd7f
	jr cambia_de_ranura		;dd81   ; la secundaria y la primaria, solo los bits de esa pagina
ram_en_la_pagina_2_2:
	ld d,00ch		;dd83
	ld e,0f3h		;dd85
	jr cambia_de_ranura		;dd87   ; la secundaria y la primaria, solo los bits de esa pagina
ram_en_la_pagina_2_3:
	ld d,030h		;dd89
	ld e,0cfh		;dd8b
cambia_de_ranura:		; La secundaria y la primaria, solo los bits de esa pagina
	di			;dd8d   ; sin interrupciones: va a usar la pila o el VDP
	ld a,(hl)			;dd8e   ; lee el byte que toca
	and d			;dd8f
	ld b,a			;dd90
	ld a,(0ffffh)		;dd91
	cpl			;dd94
	and e			;dd95
	or b			;dd96
	ld (0ffffh),a		;dd97
	dec hl			;dd9a
	ld a,(hl)			;dd9b   ; lee el byte que toca
	and d			;dd9c
	ld b,a			;dd9d
	in a,(0a8h)		;dd9e   ; las ranuras de las cuatro paginas
	and e			;dda0
	or b			;dda1
	out (0a8h),a		;dda2   ; las ranuras de las cuatro paginas
	ret			;dda4   ; fin de cambia_de_ranura

; ----------------------------------------------------------------------
; DATOS suelto_DDA5: Un byte que nadie usa
;   0xdda5..0xdda6  (1 bytes)
DATA_suelto_DDA5:
	defb 0ffh	; dda5
