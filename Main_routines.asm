; 	------------------------------------------------------------------------
; 	------------------------------------------------------------------------
; 	------------------------------------------------------------------------

; 	----- ----- ----- ----- ----- ----- ----- ----- -----
;
;	24/07/24

Reinicia_Amadeus:

;	Reinicia posición y estado.

	ld hl,$50de
	ld (p.imp.amadeus),hl									; Inicializa el puntero de impresión.
	ld hl,Almacen_de_movimientos_masticados_Amadeus + $f0
	ld (Pamm_Amadeus),hl									; Inicializa el puntero de almacén de movimientos masticados.
	ld hl,$003d
	ld (Comm_Amadeus),hl									; Inicializa el contador de movimientos masticados.
	ld a,%01000101
	ld (Attr_Amadeus),a 									; Tras la explosión volvemos a ser azules.

;	limpiamos el álbum de borrado.

	ld hl,(Album_de_borrado_Amadeus)

	xor a
	ld (hl),a
	inc hl
	ld (hl),a

; 	Restauramos el FLAG: Amadeus vivo.

	ld hl,Ctrl_3
	res 6,(hl)

	call Genera_datos_de_impresion_Amadeus

;	Reinicia temporizaciones.

	call Inicia_Shield

	ld a,90
	ld (Shield),a 											; Hemos iniciado SHIELD, inicializamos el temporizador SHIELD.

	ld a,100
	ld (Temp_new_live),a

;	Fuerza la impresión de la nave en el siguiente frame.

	ld hl,Ctrl_3
	set 5,(hl)

	ret

; --------------------------------------------------------------------------------------------------------------
;
;	13/9/26

Ajusta_velocidad_entidad:

	ld a,(ix+10)											; ld a,(Velocidad)
	and a
	ret z 													; En la 1ª vuelta (Contador_de_vueltas) será "1" o "2", dependiendo de si queremos_
	;									  					_ una o dos vueltas "lentas" iniciales. En ambos casos, (Velocidad)="0", pues:
	;									  					_ (Velocidad)=(Contador_de_vueltas)/4.


; Incrementa (Contador_de_vueltas)x2.
; (Velocidad) de la entidad será: (Contador_de_vueltas)/4.

;	1ª vuelta: (Contador_de_vueltas)="$02" --- (Velocidad)="0".
;	2ª vuelta: 	""	""	""	""	""  ="$04" ---   ""	 ""	  ="1".
;	3ª vuelta: 	""	""	""	""	""  ="$08" ---   ""	 ""	  ="2".
;	4ª vuelta: 	""	""	""	""	""  ="$10" ---   ""	 ""	  ="4".
;	5ª vuelta: 	""	""	""	""	""  ="$20" ---   ""	 ""	  ="8".

	sla a 													; Multiplica x2 (Velocidad) en cada FRAME.
	ld (ix+10),a											; ld (Velocidad),a
	and $10
	ret z


; Restaura (Velocidad) a razón del nº de vueltas. Se ha superado (Velocidad)x8.

;	Decrementa (Contador_de_mov_masticados), (SI SU CONTENIDO NO ES "0").

	ld l,(ix+8)
	ld h,(ix+9)

	ld a,h
	and a
	jr nz,1F

	inc l
	dec l

	ret z													; RET. Hay que REINICIAR LA ENTIDAD. (Contador_de_mov_masticados) = "0".

1 dec hl

	ld (ix+8),l
	ld (ix+9),h

	ld a,(ix+2)												; ld a,(Contador_de_vueltas)
	sra a
	sra a
	ld (ix+10),a

	ld l,(ix+6)
	ld h,(ix+7)												; HL contiene (Puntero_de_almacen_de_mov_masticados)

	inc hl
	inc hl
	inc hl
	inc hl

	ld (ix+6),l
	ld (ix+7),h												; (Puntero_de_almacen_de_mov_masticados) actualizado.

	ret

; --------------------------------------------------------------------------------------------------------------
;
;	25/08/24

Change:

	ld a,(Switch)
	xor 1
	ld (Switch),a

	ld hl,(Album_de_pintado)
	ld de,(Album_de_borrado)

	ex de,hl

	ld (Album_de_pintado),hl
	ld (Scanlines_album_SP),hl
	ld (Album_de_borrado),de

	ret

Change_Amadeus:

	ld hl,(Album_de_pintado_Amadeus)
	ld de,(Album_de_borrado_Amadeus)

	ex de,hl

	ld (Album_de_pintado_Amadeus),hl
	ld (Album_de_borrado_Amadeus),de

	ret

Change_Disparos:

; Álbumes de Amadeus.

1 ld hl,(Album_de_pintado_disparos_Amadeus)
	ld de,(Album_de_borrado_disparos_Amadeus)

	ex de,hl

	ld (Album_de_pintado_disparos_Amadeus),hl
	ld (Album_de_borrado_disparos_Amadeus),de

	call Limpia_album_de_pintado_disparos_Amadeus

; Álbumes de entidades.

	ld hl,(Album_de_pintado_disparos_Entidades)
	ld de,(Album_de_borrado_disparos_Entidades)

	ex de,hl

	ld (Album_de_pintado_disparos_Entidades),hl
	ld (Album_de_borrado_disparos_Entidades),de
	ld (Nivel_scan_disparos_album_de_pintado),hl

	ld a,(Num_de_bytes_album_de_disparos)
	ld (Num_de_bytes_album_de_disparos_borrado),a

	ret

; ------------------------------------
;
; 	3/7/26
;
;	INPUTS: A contiene un nº aleatorio comprendido entre ($00 y $ff).
;
;			La rutina sumará este valor a (FRAMES) siendo este nuevo valor el tiempo que tardará en aparecer una nueva entidad, (Clock_next_entity).
;
;			Antes de sumar el valor de (A) a (FRAMES), la rutina "filtra" esa cantidad manteniéndola entre 2 valores:
;			(Max_time_to_appear_entities) ... Valor máximo de tiempo. (A) no podrá superar nunca este valor.
;			(Min_time_to_appear_entities) ... Valor mínimo. (A) no podrá tener un valor más bajo que este.
;
;			Nota: Se puede dar el caso de que (Max_time_to_appear_entities) y (Min_time_to_appear_entities) contengan el mismo valor debido a que_
;				  _la rutina [Decrementa_techo] irá decrementando el valor de (Max_time_to_appear_entities) un nº de unidades definido por:
;				  _(Decrease_top_time_entities) cada vez que eliminamos a una entidad. De esta manera iremos aumentando la dificultad del nivel a_
;				  _medida que transcurre el tiempo.
;
;	OUTPUT: Define (Clock_next_entity).

Define_Clock_next_entity:

	ld hl,Max_time_to_appear_entities
	cp (hl)

	ld c,a 												; Nº aleatorio ($00 - $ff) en A.

	jr c,1F

;	Por encima o igual que (Max_time_to_appear_entities).

	ld c,(hl)
	jr 2F

;	El nº aleatorio no supera el valor de (Max_time_to_appear_entities).
;	Por debajo del mínimo?, (Min_time_to_appear_entities)??.

1 inc hl
	inc hl

	cp (hl)

	jr nc,2F

;	Por DEBAJO de (Min_time_to_appear_entities).

	ld c,(hl)

2 ld a,(FRAMES)
	add c
	ld (Clock_next_entity),a

	ret

; ------------------------------------
;
; 	13/9/26

Borra_diferencia:

	ld bc,(Scanlines_album_SP)

	ld a,(Switch)
	and a
	jr z,2F

	ld hl,(Techo_Scanlines_album_2)
	ld de,Techo_Scanlines_album_2
	jr 3F

2 ld hl,(Techo_Scanlines_album)
	ld de,Techo_Scanlines_album

; Diferencia.

3 sbc hl,bc

	ret z
	ret c

; Nuevo techo, (más bajo que el anterior).
; Fijamos nuevo techo y borramos bytes sobrantes.

	ex de,hl

	ld (hl),c
	inc hl
	ld (hl),b

	xor a
	ld b,e

	ld hl,(Scanlines_album_SP)

1 ld (hl),a
	inc hl
	djnz 1B

; Indicamos que tenemos nuevo techo más bajo con el FLAG:

	ld hl,Ctrl_3
	set 3,(hl)

	ret

; --------------------------------------------------------------------------------------------------------------
;
;	13/9/26
;
;	INPUT: IX apunta al 1er .db (Tipo) de la entidad, (caja de entidades correspondiente).
;
;	Estructura de cada línea en la (Tabla_de_pintado):
;
;	(Columna_Y), (Attr), (Columnas) y .defw (Album_de_pintado).
;	.db, .db, .db, .defw

Entidad_a_Tabla_de_pintado:

	ld hl,Sprite_completo
	inc (hl)		 										; (Sprite_completo) actúa ahora como contador de entidades imprimibles.
;                                                           ; El nº de entidades almacenadas en la Tabla_de_pintado lo utilizara [Ordena_tabla_de_impresion] más adelante.

	ld hl,(India_SP) 	 									; (India_SP) es el puntero que se mueve por la tabla de pintado.

	ld e,(ix+13)
	ld d,(ix+11)
	ld a,(Columnas)

	ld (hl),e        										; (Columna_Y).
	inc hl
	ld (hl),d 		 										; (Attr).
	inc hl
	ld (hl),a 		 										; (Columnas).
	inc hl

	ld de,(Repone_puntero_objeto)				 			; .defw (Album_de_pintado).

	ld (hl),e
	inc hl
	ld (hl),d
	inc hl 			 										; (Album_de_pintado).

	ld (India_SP),hl

	ret

; --------------------------------------------------------------------------------------------------------------
;
;	27/03/24
;
;	Limpia el `resto de la tabla de impresión? y sitúa el puntero de la tabla, (India_SP) al_
;	_comienzo de la misma.


Inicializa_India_y_limpia_Tabla_de_impresion

	ld hl,(India_SP)
	ld bc,Tabla_de_borrado-1								; Bytes de (Tabla_de_pintado)-1.

	ld a,c
	sub l
	jr z,2F
	ld b,a													; Nº de bytes a limpiar de la tabla. Si la Tabla está completa, omitimos limpiar_
;															; _ y pasamos a inicializar (India_SP).
	xor a

1 ld (hl),a
	inc hl
	djnz 1B													; Limpia Tabla.

2 ld hl,Tabla_de_pintado									; Inicializa (India_SP).
	ld (India_SP),hl

	ret

; --------------------------------------------------------------------------------------------------------------
;
;	28/3/25

Ordena_tabla_de_pintado

;	INPUT: HL está situado en el 1er byte de la Tabla de pintado.

	ld a,(Sprite_completo)
	cp 4
	ret c 													; < 4 entidades, no ordenamos la Tabla.

	dec a
	ld c,a 													; (Entidades_en_curso)-1 en C.
	ld d,c 													; Copia de respaldo.

	ld a,(hl)												; Nº de Fila de la 1ª entidad, (1er byte de la tabla).
	ld hl,Tabla_de_pintado+5
	ld b,(hl) 												; Nº de Fila de la 2ª entidad a comparar.

	ld (India_2_SP),hl										; Apunta a la segunda entidad a comparar.

; --- --- --- --- --- --- ---
;
;	Comparador.

1 cp b

	jr c, Avanza_India_2_SP
	jr z, Avanza_India_2_SP
;
; --- --- --- --- --- --- ---

	call Trueque

	jr Avanza_India_2_SP

	ret

Avanza_India_2_SP

	dec c
	call z,Avanza_punteros_indios
	ret z 													; Tabla_de_pintado ordenada !!!

	inc hl
	inc hl
	inc hl
	inc hl
	inc hl

	ld b,(hl)

	ld (India_2_SP),hl 										; Siguiente entidad en la Tabla.

	jr 1B 													; Salta al comparador.

Trueque

	push de 												; Preservo (Entidades_en_curso)-1.
	push hl													; Preservo (India_2_SP).

;	Intercambia (Fila).

	ld de,(India_SP)
	ex de,hl
	ld (hl),b
	ld (de),a												; Intercambio de Fila, (Coordenada_Y).

	call Intercambia_1_byte 								; Intercambio de Attrs.
	call Intercambia_1_byte									; Intercambio de Columna.

;	Intercambiamos (Scanlines_album) .defw

	call Intercambia_1_byte									; low byte.
	call Intercambia_1_byte									; high byte.

; Volvemos a iniciar A. Vuelve a contener `el nuevo contenido, (Fila), de (India_SP).
; Recuperamos (India_2_SP) en HL.

	ld hl,(India_SP)
	ld a,(hl)

	pop hl
	pop de

	ret

; --------------------------------------------------------------------------------------------------------------

Avanza_punteros_indios

	dec d
	jr z,Prepara_salida

	ld c,d

	ld hl,(India_SP)

	inc hl
	inc hl
	inc hl
	inc hl
	inc hl

	ld a,(hl)
	ld (India_SP),hl

	ret

Prepara_salida

	ld hl,Tabla_de_pintado
	ld (India_SP),hl
	xor a

	ret

;	----- ----- ----- ----- -----

Intercambia_1_byte

	inc hl
	inc de

	ld b,(hl)
	ld a,(de)
	ex de,hl
	ld (hl),b
	ld (de),a												; Byte de menor peso de las dos direcciones de memoria, ----- INTERCAMBIADAS -----.

	ret

; --------------------------------------------------------------------------------------------------------------
;
;	8/9/26
;
;	INPUTS: IX contiene (Puntero_de_impresion)
;			IY contiene (Puntero_objeto)

;	El nibble alto del byte alto de una dirección de memoria de pantalla sólo utiliza los bits 6 y 4 para codificar dicha dirección:
;
;	$4xxx, $5xxx ........ %0100 xxxx xxxx xxxx, %0101 xxxx xxxx xxxx
;
;	Como los bits 7 y 5 quedan libres, los utilizaremos para codificar el n° de (Columnas) que podremos imprimir del sprite.
;
;	La rutina también posiciona (Puntero_objeto) una o dos columnas a la derecha cuando estamos apareciendo o desapareciendo por la parte_
;	_izquierda de la pantalla.


Codifica_Puntero_de_impresion:

	ld a,(Columnas)
	dec a
	jr z,Una_Columna

	dec a
	jr z,Dos_Columnas

	ret

Dos_Columnas

	ld a,ixh
	set 7,a
	ld ixh,a

;	Si nos encontramos en el lado derecho de la pantalla no modificamos (Puntero_objeto).

1 ld a,(Cuad_objeto)
	and 1
	ret z

	call Ajusta_Puntero_objeto

	ret

Una_Columna

	ld a,ixh
	set 5,a
	ld ixh,a

	jr 1B

; ----- ----- ----- ----- -----

Ajusta_Puntero_objeto:

	ld a,(Columnas)
	ld b,a
	ld a,(Columns)
	sub b
	ret z
	ld b,a

1 inc iyl
	djnz 1B

	ret

; ------------------------------------------
;
;	10/9/26
;
;	Extraemos movimiento del (Almacen_de_mov_masticados):
;
;	INPUTS: IX,(Puntero_store_caja).
;		    (1er .db de la caja de la entidad en curso, (Tipo).)
;
;	OUTPUTS: (Puntero_objeto) en DE.
;	         (Puntero_de_impresion) codificado en BC.
;			 (Puntero_de_almacen_de_mov_masticados) actualizado en su correspondiente caja de entidades.
;
;	MODIFY: A,BC,DE y HL.


Take_movement:

	ld l,(ix+8)
	ld h,(ix+9)                                            ; (Contador_de_mov_masticados) en HL.

	ld a,h
	or l
	jr nz,1F

	call z,Reinicia_entidad_maliciosa 					   ; El (Contador_de_mov_masticados) no ha llegado a "0". Dec.

1 dec hl

	ld (ix+8),l
	ld (ix+9),h 											; (Contador_de_mov_masticados) actualizado.

	ld l,(ix+6)
	ld h,(ix+7) 											; (Puntero_de_almacen_de_mov_masticados) en HL.

	ld (Stack),sp
	ld sp,hl

	ld hl,0

	pop de													; (Puntero_objeto) en DE.
	pop bc													; (Puntero_de_impresion) codificado en BC.

	add hl,sp

	ld (ix+6),l
	ld (ix+7),h												; (Puntero_de_almacen_de_mov_masticados) de la caja de entidades actualizado.

	ld sp,(Stack)

	ret

; ----- ----- ----- ----- ----- ----- ----- ----- ----- -----
;
;	13/9/26
;
;	Tras ejecutar esta rutina tendremos:
;
;	DE ..... (Puntero_objeto) de la explosión.
;	IX ..... (Puntero_de_impresion) de la explosión.

Cargamos_registros_con_explosion:

	ld l,(ix+6)
	ld h,(ix+7)

; (Puntero_de_almacen_de_mov_masticados) en HL.

	call Extrae_address
	ex de,hl												; Puntero objeto de la (Explosión), en DE.

	ld l,(ix+4)
	ld h,(ix+5)

	push hl
	pop ix													; (Puntero_de_impresion) en IX.

	ret

; ---------------------------------------------------------------------------------------------------------------------
;
; 13/9/26
;
; (Puntero_store_caja) contendrá la dirección donde se encuentran los parámetros de la 1ª entidad del índice.
; (Indice_restore_caja) se sitúa en la 2ª entidad del índice.
; (Puntero_restore_caja) contendrá la dirección donde se encuentran los parámetros de la 2ª entidad del índice.

; Destruye HL y DE !!!!!

Inicia_punteros_de_cajas:

	ld hl,Indice_de_cajas_de_entidades
    call Extrae_address
    ld (Puntero_store_caja),hl

    ld hl,Indice_de_cajas_de_entidades+2
	ld (Indice_restore_caja),hl
	call Extrae_address
	ld (Puntero_restore_caja),hl

	ret

; **************************************************************************************************
;
;	13/9/26
;
;	INPUT: IX contiene (Puntero_store_caja).
;
;	No situamos en la siguiente caja de entidades si esta está vacía.

Salta_caja_de_entidades_vacia:

	ld a,(ix+1)
	and a
	ret nz

	call Incrementa_punteros_de_cajas
	ld ix,(Puntero_store_caja)

	jr Salta_caja_de_entidades_vacia

	ret

; **************************************************************************************************
;
;	13/9/26
;
;	Incrementamos los dos punteros de entidades. (+1).

Incrementa_punteros_de_cajas:

	ld hl,(Puntero_restore_caja)
	ld (Puntero_store_caja),hl
	ld hl,(Indice_restore_caja)

	inc hl
	inc hl

	ld (Indice_restore_caja),hl
    call Extrae_address
    ld (Puntero_restore_caja),hl

    ret

; **************************************************************************************************
;
; Temporización.

; $0320 ..... El RASTER va a empezar a pintar el 1er scanline de la primera FILA de la pantalla.
;       ..... (14175 T/States) + 71 es lo que tarda el RASTER en llegar al 1er SCANLINE de la 1ª FILA.
; $00ff ..... Es lo que tarda el RASTER en pintar 1 SCANLINE. (31 T/States) + 71. ..... 102 T/States aprox.
;		..... 224 T/States es lo que tarda el raster en pintar 1 scanline.

; $0045 ..... Es lo que tardamos en pintar 1 FILA completa, (8 Scanlines). (1794 T/States) + 71 ..... 1 FILA.
;       ..... (14920 T/States) + 71  ..... Es lo que tarda el RASTER en pintar 1 TERCIO.
; $0365 ..... Llegamos al final de la 1ª FILA, (8 Scanlines).

; A partir de $4f61 no hace falta DELAY.
;
;	INPUT: BC, ($0000).
;
;	!!!!!!!! DESTRUYE BC !!!!!!!!!!!

DELAY:
;															;$0320 ..... Delay mínimo
	dec bc  												;Sumaremos $0045 por FILA a esta cantidad inicial. Ejempl: si el Sprite ocupa la 1ª y 2ª_

	ld a,b
	or c
	jr nz,DELAY

	ret

; ---------------------------------------------------------------------------------------------------------------
;
;	13/07/24
;

; Temporizaciones Shield, (Variables SHIELD).

; Datos_Shield db 4,1,4,1									; Tiempos. (Frecuencia del parpadeo de Amadeus).
; Puntero_datos_shield defw 0								; Señala distintos tiempos para introducirlos en (Shield_2).
; Shield db 100												; Temporización principal. Indica el tiempo que el escudo está activo. No hay escudo cuando (Shield)="0".
; Shield_2 db 0 											; Estado Shield, (tiempo encendido - tiempo apagado - tiempo encendido - tiempo apagado). 4,1,4,1.
; Shield_3 db 0

Inicia_Shield:

	ld hl,Datos_Shield
	ld (Puntero_datos_shield),hl 							; Inicia el puntero (Puntero_datos_shield), lo situamos en la 1ª temporización.

	ld a,(hl)
	ld (Shield_2),a											; (Shield_2) contiene la primera temporización.

	ld a,1
	ld (Shield_3),a											; (Shield_3) se inicia con "1".

;	Sonido, (Efecto_escudo).

	ld a,Shield_sound_init_value 							; Inicia sonido.
	ld (Shield_sound),a 									; $c0

	xor a

	ret

; ---------- ---------- ---------- ---------- ----------
;
;	30/11/24
;
;	Limpia la caja de entidades de una entidad eliminada.
;
;	INPUT: IX contiene el 1er .db de la entidad en curso.
;	MODIFY: A,BC,DE y HL.

Limpia_caja_de_entidades:

	push ix
	pop hl

	xor a
	ld (hl),a

	ld e,l
	ld d,h

	inc de
	ld bc,13
	ldir

	ret

; ---------- ---------- ---------- ---------- ---------- ---------- ---------- ---------- ----------
;
;	13/9/26
;
;	Es la 1ª rutina que se ejcuta tras la rutina de interrupciones.
;
;	ACTUALIZA LA PANTALLA siempre que se haya producido algún movimiento, (entidades, Amadeus).
;

Actualiza_pantalla:

	ld a,2
	out ($fe),a

	ld a,(Ctrl_3)
	bit 2,a
	jr z,Ejecuta_escudo                                     ; No hay movimiento de entidades. Saltamos a Amadeus.

;	Inicializamos el (Puntero_de_columnas) para el borrado, (Puntero_indice_mov).

Borrando_entidades:

	ld hl,(India_3_SP) 										; (Attr), (Columnas) y (.defw).

	ld a,(hl)
	and a
	jr z,Pintando_entidades

	ld c,a 													; (Attr) en C.

;	Limpiamos (Attr) de (India_3_SP).

	xor a
	ld (hl),a

	inc hl

	ld a,(hl) 												; (Columnas) en A.
	ld (Columnas),a

;	Limpiamos (Columnas) de (India_3_SP).

	xor a
	ld (hl),a

;	Adquirimos dirección de Scanlies_album.

	inc hl

	call Extrae_address

	ld (de),a
	inc de
	ld (de),a
	inc de
	ld (India_3_SP),de

	call Extrae_address
	call Pinta_Sprites

	jr Borrando_entidades

Pintando_entidades:

;	(Columna_Y), (Attr), (Columnas) y .defw (Album_de_pintado).
;	.db, .db, .db, .defw

	ld hl,Tabla_de_borrado
	ld (India_3_SP),hl 										; Inicializa el puntero de la (Tabla_de_borrado).

;	Recabamos los datos de la (Tabla_de_pintado).

3 ld hl,(India_SP) 										; (India_SP) se encuentra al comienzo de la TABLA_DE_PINTADO.

	inc hl													; Nota: No cambia el byte alto en las tablas de pintado y borrado.

	ld a,(hl)
	and a
	jr z,Ejecuta_escudo 									; (Tabla_de_pintado) vacía. Saltamos a Amadeus.

	ld (Attr),a
	ld c,a 	 												; (Attr) en C.

	inc hl

	ld a,(hl)
	ld (Columnas),a

	inc hl

	call Extrae_address 									; .defw (Album_de_pintado) en HL.

	inc de
	inc de

	ld (India_SP),de 										; Puntero (India_SP) situado en la siguiente línea de la tabla.
;
;															; Tenemos: 	C, (Attr).
; 												  			 			A, (Columnas).
;																	   HL, (Datos_en_album_de_pintado).

; Datos a Tabla_de_borrado.

	ex de,hl
	ld hl,(India_3_SP)

	ld (hl),c 												; (Attr).
	inc hl
	ld (hl),a 												; (Columnas).
	inc hl
	ld (hl),e 												; (.defw) dentro del (Album_de_pintado).
	inc hl
	ld (hl),d
	inc hl

	ld (India_3_SP),hl

	ex de,hl

; ----- ----- ----- -----

	call Extrae_address
	call Pinta_Sprites
	jr 3B

; --------------------- ----------------------- ---------------------- ---------------------- ---------------

Ejecuta_escudo

	ld a,3
	ld (Columnas),a

	ld a,(Attr_Amadeus)
	ld c,a

	call Force_Amd_attr 									; Siempre fijamos attr. Exista o no exista movimiento de Amadeus.

	ld a,(Shield)
	and a
	jr nz,Aplica_Shield

Borrando_Amadeus

	ld hl,Ctrl_3
	bit 5,(hl)
	jr z,1F													; No borramos. No ha habido movimiento.

	ld a,6
	out ($fe),a 											; Morado. Indica (borrado-Pintado) de Amadeus.

	ld hl,(Album_de_borrado_Amadeus)
	call Extrae_address
	inc h
	dec h
	jr z,Pintando_Amadeus

	call Pinta_Sprites

Pintando_Amadeus

	ld hl,(Album_de_pintado_Amadeus)
	call Extrae_address
	inc h
	dec h
	jr z,1F

	call Pinta_Sprites

; --------------------- ----------------------- ---------------------- ---------------------- ---------------

1 ld a,1													; Borde azul.
	out ($fe),a

	ld hl,Ctrl_3
	res 0,(hl)												; Reinicia el flag de FRAME completo.
	res 2,(hl)												; Reinicia el flag DETECTA MOVIMIENTO, (entidades).
	res 5,(hl)												; Reinicia el flag MOVIMIENTO DE AMADEUS.

	ret

;	Ejecuta Shield.

Aplica_Shield:

;	Bit 1 "1" (Shield_3) Sólo borra.
;		  "0"     ""     Borra/Pinta.
;	Bit 2    ""  RET.	 No borra, no pinta.

	ld hl,Shield_3

	bit 3,(hl)

	jr nz,Pintando_Amadeus

	bit 2,(hl)
	jr nz,1B

	bit 1,(hl)
	call nz,Borra_Amadeus_shield

	jr z,Borrando_Amadeus
	jr 1B

; ----- ----- ----- ----- ----- ----- ----- ----- -----

Borra_Amadeus_shield:

	ld a,(Ctrl_3)
	bit 5,a
	jr z,1F

	ld hl,(Album_de_borrado_Amadeus)
	call Extrae_address
	jr 2F

1 ld hl,(Album_de_pintado_Amadeus)
	call Extrae_address

2 call Pinta_Sprites

	xor a
	inc a													; Asegura NZ en la salida de la rutina.

	ret

Pinta_Amadeus_shield

	ld hl,(Album_de_pintado_Amadeus)
	call Extrae_address
	call Pinta_Sprites

	xor a
	inc a													; Asegura NZ en la salida de la rutina.

	ret

Borra_Pinta_Amadeus_shield

	call Borra_Amadeus_shield
	call Pinta_Amadeus_shield

	ret

; ------------------------------------------------------------------------------------------------------------------------
;
;	29/12/25
;

Genera_explosion:

;	En primer lugar activamos el sonido de la explosión.

	call Init_Burst_sound	; v2. Ok.
	call Play_burst_sound_effect	; v2. Ok.

	ld hl,Clock_explosion
	dec (hl)
	jr z,Siguiente_frame_explosion							; Gestionamos la siguiente entidad.

Borra_entidad_colisionada:

	ld a,(Filas)
	and a
	jr nz,1F

	ld a,%01000110
	ld (ix+11),a 											; Cambia a AMARILLO los attrs. de la entidad.

1 push ix 													; Push 1er .db (Clase) de la entidad, (caja de entidades correspondiente).

	call Cargamos_registros_con_explosion
	call calcula_CColumnass_Explosion_entidad

;	HL e IX contienen (Puntero_de_impresion). de la explosión.
;	DE contiene (Puntero_objeto).

	pop ix													; Pop 1er .db (Clase) de la entidad, (caja de entidades correspondiente).
	call Explosion_scanlines_generator

	xor a
	inc a 													; Necesario NZ a la salida de la subrutina.

	ret

Siguiente_frame_explosion:

	ld a,%01000010  										; Rojo.
	ld (ix+11),a

	ld a,(Filas)
	xor 1
	ld (Filas),a 											; 2ª función de (Filas). Ahora almacena 1 bit que alterna su estado para cambiar los attr. de la explosión.
;															; _de la explosión amarillo-rojo.

	ld (hl),4 												; Inicializamos (Clock_explosion), (velocidad de la explosión).

; Avanza Frame de explosión.

	ld l,(ix+6)
	ld h,(ix+7)												; ld hl,(Puntero_de_almacen_de_mov_masticados).

	ld bc,Indice_Explosion_entidades+4

	ld a,c
	sub l
	jr nz,1F

; Fín de la entidad !!!!!!!!!!!!!
; Gestionamos entidades !!!!!!!!!!!!!!!!!!!!!!!!!!

; Numero_de_entidades db 0									; Nº total de entidades maliciosas que contiene el nivel.
; Numero_parcial_de_entidades db 0							; Nº de cajas que contiene un bloque de entidades. (6 Cajas).
; Entidades_en_curso db 0									; Entidades en pantalla.

;	PUNTUACIÓN:

	call Actualiza_Score	; v2. Ok.
	call Score_to_decimal	; v2. Ok.
	call Actualiza_Punteros_Score	; v2. Ok. 				; Actualizamos los dígitos BCD del marcador Score, (Score_hex) y fijamos los punteros BCD_Score.

	call Decrementa_techo 									; Cada vez que eliminamos a una entidad decrementamos el valor de (Max_time_to_appear_entities).

; La entidad eliminada, es la última del nivel ?

	ld a,(Numero_de_entidades)
	and a
	jr z,2F

; Decrementa (Numero_de_entidades)

	dec a
	ld (Numero_de_entidades),a

	ld hl,Entidades_en_curso
	dec (hl)

	ld hl,Numero_parcial_de_entidades
	add (hl)

; ----------------------------------

	call nz, Num_de_entidades_a_decimal								; Actualizamos la representación BCD de (Numero_de_entidades) + (Numero_parcial_de_entidades).

; Restauramos una nueva entidad de la caja "Master" correspondiente.
; IX apunta al 1er .db de la entidad eliminada.

	ld hl,(Puntero_de_entidades)
	ld a,(hl) 												; Clase de la siguiente entidad que hay que reponer en la caja.

	inc hl

	ld (Puntero_de_entidades),hl

	call Obtiene_datos_de_Caja_Master						; HL apunta al 1er .db, (Tipo) de la "Caja Master" correspondiente al (Tipo) de entidad.

	push ix
	pop de

	ld bc,12
	ldir

; Generamos (Puntero_de_impresion) y coordenadas de la nueva entidad restaurada.

	call Take_movement
	call Decodifica_Puntero_de_impresion

	ld l,(ix+4)
	inc l
	ld h,(ix+5)												; (Puntero_de_impresion) en HL.

	call Genera_coordenadas

	ld bc,(Coordenada_X)

	ld (ix+12),c
	ld (ix+13),b												; (Coordenada_X) y (Coordenada_Y) en caja de entidad.

	xor a
	inc a 													; Necesario NZ a la salida de la subrutina.

	ret

; Decrementa (Numero_parcial_de_entidades) y (Entidades_en_curso).

2 ld hl,Numero_parcial_de_entidades
	dec (hl)

	ld a,(hl)
	call Num_de_entidades_a_decimal									; Actualizamos la representación BCD de (Numero_de_entidades) + (Numero_parcial_de_entidades).

	inc hl
	dec (hl)

	call Limpia_caja_de_entidades
	jp Borra_entidad_colisionada

1 inc hl
	inc hl

	ld (ix+6),l
	ld (ix+7),h												; (Puntero_de_almacen_de_mov_masticados) a la siguiente explosión.

	jp Borra_entidad_colisionada

; ----- ----- ----- ----- -----
;
;	14/9/26

calcula_CColumnass_Explosion_entidad:

	ld a,l
	and $1f
	jr z,Aparece_izquierda

	ex af,af

	ld a,3
	ld (Columnas),a

	ex af,af

	cp $1e
	ret c

	jr z,Dos_columnas_derecha

Aparece_derecha:

	ld a,1
	ld (Columnas),a

	ret

Dos_columnas_derecha:

	ld a,2
	ld (Columnas),a

	ret

Aparece_izquierda:

	inc a
	inc a
	ld (Columnas),a

	inc e

	ret

; ----- ----- ----- ----- ----- ----- ----- ----- ----- ----- ----- ----- ----- -----
;
;	24/07/25
;

Genera_explosion_Amadeus:

;	Autoriza sonido de explosión.

	call Init_Burst_sound	; v2. Ok.

	ld hl,Clock_explosion_Amadeus
	dec (hl)
	jr z,Siguiente_frame_explosion_Amadeus					; Gestionamos la siguiente entidad.

Borra_Amadeus_impactado

	ld a,(Columns)
	and a

	jr nz,3F

	ld a,%01000110 											; Amarillo.
	ld (Attr_Amadeus),a

3 call Change_Amadeus
	call Cargamos_registros_con_explosion_Amadeus

;	Situación actual:
;
;	DE y HL contienen (Puntero_objeto) de la explosión de Amadeus.
;	IX contiene el (Puntero_de_impresión) de la nave.

;	Detecta si Amadeus esta pegado al extremo derecho de la pantalla.
;	IX contiene (Puntero_de_impresion) de Amadeus.

	ld a,ixl
	and $1f
	cp $1e
	jr nz,2F

;	La explosión de Amadeus ocupa tres columnas por lo que corregiremos su (Puntero_de_impresion) para_
;	_que no aparezca parte de la explosión en la 1ª columna de pantalla.

	dec ixl 												; ($1d).

2 call Genera_datos_de_impresion_Amadeus

	ld hl,Ctrl_3
	set 5,(hl)												; Indicamos que hay movimiento, (se modifica el Sprite debido a la explosión).

	xor a
	inc a 													; Necesario NZ a la salida de la subrutina.

	ret

Siguiente_frame_explosion_Amadeus

	ld (hl),5 												; Inicializamos (Clock_explosion_Amadeus), (velocidad de la explosión).

	ld a,%01000010  										; Rojo.
	ld (Attr_Amadeus),a

	ld a,(Columns)
	xor 1
	ld (Columns),a

; Avanza Frame de explosión.

	ld hl,(Pamm_Amadeus)
	ld bc,Indice_Explosion_Amadeus+4

	ld a,c
	sub l
	jr nz,1F

; Fín de Amadeus !!!!!!!!!!!!!
; Activamos el FLAG de Amadeus destruido, ( bit_6 Ctrl_3 ).

	xor a
	ld (Impacto_Amadeus),a

	ld hl,Ctrl_3
	set 6,(hl)												; Indica que Amadeus ha sido destruido. Ya se imprimió en pantalla la última explosión.

	ld hl,Ctrl_4
	set 6,(hl)												; Indica al reloj que ha de borrar una vida de la pantalla.

;	Evitamos que la rutina [Pintando_Amadeus] llame a la rutina de pintado, [Pinta_sprites] y vuelva a pintar la última explosión.
;	Hace que la rutina [Pintando_Amadeus] interprete que (Album_de_pintado_Amadeus) está vacío.

	xor a

	ld hl,(Album_de_borrado_Amadeus)
	ld (hl),a

	inc hl

	ld (hl),a

	call Change_Amadeus

	ld hl,Ctrl_3
	set 5,(hl)												; Indicamos que hay movimiento, (se modifica el Sprite debido a la explosión).

	xor a
	inc a

	ret

1 inc hl
	inc hl

	ld (Pamm_Amadeus),hl
	jr Borra_Amadeus_impactado

; ---------------------------------------------------------------
;
;	29/06/26
;
;	Decrementa el valor de (Max_time_to_appear_entities) en (Decrease_top_time_entities) unidades.
;	(Max_time_to_appear_entities) nunca será mayor que (Min_time_to_appear_entities).

Decrementa_techo:

	ld hl, Max_time_to_appear_entities
	ld a,(hl)

	inc hl

	sub (hl)

	call z,$
	call c,$

;	New TOP-time in A.

	inc hl

	cp (hl)

	jr nc,1F

;	Si estamos por debajo del valor mínimo corregimos:

	ld a,(hl)

1 dec hl
	dec hl

	ld (hl),a

	ret

; ------------------------------
;
;	1/12/26
;
;	Actualiza la puntuación, (Score_hex).
;
;	Los dos factores a tener en cuenta para actualizar la puntuación son:
;
;		1. Tercio de pantalla donde se encuentra la entidad alcanzada, (máx. puntuación en el 1er tercio, mín. en el 3°).
;		2. Velocidad de la entidad, (Contador_de_vueltas) = "$01,$02,$04,$08,$10 y $20". A mayor n° de vueltas, mayor velocidad de la entidad y por lo tanto,_
; 			_ mayor puntuación.
;
;	(Score_hex)= (Tercio_de_pantalla) + (Contador_de_vueltas).
;
;	INPUTS: IX apunta al primer byte, (Clase) de la caja de la entidad en curso.
;	MODIFY:	AF, HL y BC, (Score_hex).
;
;	OUTPUT;	Update (Score_hex).


Actualiza_Score:

	ld b,(ix+1) 							; (Tipo) de entidad en B. (BadSat, Badplate, ...).

	ld hl,Tabla_de_puntuacion -1

1 inc hl
	djnz 1B

	ld c,(hl) 								; C contiene la puntuación BASE de la entidad (Tipo).

;											; Tabla_de_puntuacion base, (1er tercio de pantalla).

;											; db 20 ..... $14 Tipo BadSat
;          									; db 30 ..... $1e Tipo Badplate
;     										; db 40 .....
;          	                                ; db 50 .....
;                                           ; db 60 .....

	ld l,(ix+4)
	ld h,(ix+5) 							; Carga HL con el (Puntero_de_impresion) de esta entidad para calcular en que tercio de la pantalla se encuentra.

	call calcula_tercio	; v2. Ok.

	jr z,Add_vel                            ; Puntuación BASE si la entidad se encuentra en el 1er tercio de pantalla.

	dec c
	dec c
	dec c

	dec a
	jr z,Add_vel 							; (Puntuación Base)-3 si la entidad se encuentra en el 2º tercio.

	dec c
	dec c 									; (Puntuación Base)-5 si la entidad se encuentra en el 3er tercio.

Add_vel:

	ld a,(ix+2) 							; Cargamos A con el (Contador_de_vueltas): "$01,$02,$04,$08,$10 y $20".

	add c
	ld c,a 									; A la puntuación le sumamos el perfil de velocidad, (Contador_de_vueltas).

Update_SCORE:

	and a

	ld hl,(Score_hex)
	adc hl,bc

	ld (Score_hex),hl 						; Puntuación actualizada.

	ret

;---------------------------------------------------------------------------------------------------------------
;
;	03/12/26
;
;	Convierte el contenido hexadecimal de (Score_hex) a un valor DECIMAL. 
;	El valor "decimal" de cada uno de los 5 dígitos es almacenado en las variables:
;
;	Unidades_marcador_SCORE
;	Decenas_marcador_SCORE
;	Centenas_marcador_SCORE
;	Unidades_de_millar_marcador_SCORE
;	Decenas_de_millar_marcador_SCOREr 
;
;	10000d ..... $2710 ..... set (4) (Score_Ctrl)
;	 1000d ..... $03e8 .....  "  (3)
;	  100d ..... $0064 .....     (2)
;	   10d ..... $000a .....     (1)
;
;	Utilizaremos estas variables para construir el marcador de 5 dígitos digital que muestra nuestra puntuación.
;
;	La byte contenido en la variable (Score_Ctrl) nos indica si el marcador dispone de decenas y/o unidades de millar, centenas o decenas.
;	Se utiliza para no mostrar todos los dígitos de Score en pantalla.
;
; 															; Se irán imprimiendo dñigitos conforme la puntuación vaya creciendo.
;
;															; Inicialmente "%0000 0000"
;
;															; Bit_3 a "1" Imprime el marcador SCORE completo, (indica que existen decenas de millar).
; 															; Bit_2 a "1" Existen unidades de millar.
; 															; Bit_1 a "1" Existen centenas.
; 															; Bit_0 a "1" Existen decenas.
;
; 															; Las unidades siempre se imprimirán en pantalla.
;
;	MODIFY: AF, HL, BC y DE.
;
;			(Unidades_marcador_SCORE)
;			(Decenas_marcador_SCORE)
;			(Centenas_marcador_SCORE) 
;			(Unidades_de_millar_marcador_SCORE)
;			(Decenas_de_millar_marcador_SCORE)
; 			(Score_Ctrl) 						
;
;	OUTPUT: Actualiza:
;
;			(Unidades_marcador_SCORE)
;			(Decenas_marcador_SCORE)
;			(Centenas_marcador_SCORE) 
;			(Unidades_de_millar_marcador_SCORE)
;			(Decenas_de_millar_marcador_SCORE)
; 			(Score_Ctrl) 				

Score_to_decimal:

; Cada vez que iniciamos la rutina, inicializamos las variables:

	xor a 											; También coloca a "0" el FLAG "C".

	ld (Unidades_marcador_SCORE),a
	ld (Decenas_marcador_SCORE),a
	ld (Centenas_marcador_SCORE),a
	ld (Unidades_de_millar_marcador_SCORE),a
	ld (Decenas_de_millar_marcador_SCORE),a

	ld hl,(Score_hex)
	ld de,Score_Ctrl 								; DE apunta a la variable de control

Decenas_de_millar:

	ld bc,$2710 									; $2710 = 10000d.

;	Averigua cuantas decenas de millar contiene (Score_hex).

1 sbc hl,bc
	jr c, Unidades_de_millar

	push hl

	ld hl, Decenas_de_millar_marcador_SCORE
	inc (hl) 										; Incrementa las decenas de millar.

	pop hl

; 	Set el bit_3 de (Score_Ctrl). Indica que la cantidad tiene decenas de millar, (print el marcador completo).

	ex de,hl
	set 3,(hl) 										; Indica: existen decenas de millar.
	ex de,hl

	jr 1B

Unidades_de_millar:

	and a                                           ; Elimina la suma del Carry a ADC.
	adc hl,bc 										; Recupera valor de (Score_hex) en HL tras comprobar que no hay decenas de millar.

	ld bc,$03e8 									; $03e8 = 1000d.

	and a 											; Elimina la resta del Carry a SBC.
2 sbc hl,bc 										; Averigua cuantas unidades de millar contiene (Score_hex).

	jr c, Centenas

	push hl

	ld hl, Unidades_de_millar_marcador_SCORE
	inc (hl) 										; Incrementa las unidades de millar.

	pop hl

; Activamos FLAG. Permiso para imprimir los 4 últimos dígitos BCD de Score.

	ex de,hl
	set 2,(hl) 										; Indica: existen unidades de millar.
	ex de,hl

	jr 2B

Centenas:

	and a 											; Elimina la suma del Carry a ADC.
	adc hl,bc 										; Recupera valor de (Score_hex) en HL tras comprobar que no hay unidades de millar.

	ld bc,$0064 									; $0064 = 100d.

	and a 											; Elimina la resta del Carry a SBC.
3 sbc hl,bc 										; Averigua cuantas centenas contiene (Score_hex).

	jr c, Decenas

	push hl

	ld hl, Centenas_marcador_SCORE
	inc (hl) 										; Incrementa las centenas.

	pop hl

; Activamos FLAG. Permiso para imprimir los 3 últimos dígitos BCD de Score.

	ex de,hl
	set 1,(hl) 										; Indica: existen centenas.
	ex de,hl

	jr 3B

Decenas:

	and a 											; Elimina la suma del Carry a ADC.
	adc hl,bc 										; Recupera valor de (Score_hex) en HL tras comprobar que no hay centenas.

	ld bc,$000a										; $000a = 10d.

	and a 											; Elimina la resta del Carry a SBC.
4 sbc hl,bc 										; Averigua cuantas decenas contiene (Score_hex).

	jr c, Unidades

	push hl

	ld hl, Decenas_marcador_SCORE
	inc (hl) 										; Incrementa las decenas.

	pop hl

; Activamos FLAG. Permiso para imprimir los 2 últimos dígitos BCD de Score.

	ex de,hl
	set 0,(hl) 										; Indica: existen decenas.
	ex de,hl

	jr 4B

Unidades:

	and a 											; Elimina la suma del Carry a ADC.
	adc hl,bc 										; Recupera valor de (Score_hex) en HL tras comprobar que no hay decenas.

	ld a,l
	ld (Unidades_marcador_SCORE),a 					; Incrementa las unidades.

	ret
	
; -------------------------------------------------------------------
;
;	10/12/26
;
;	En función del contenido de las variables:
;
;	Unidades_marcador_SCORE db 0 								; Almacena las unidades, (decimal) del marcador SCORE.
;	Decenas_marcador_SCORE db 0 								; Almacena las decenas, (decimal) del marcador SCORE.
;	Centenas_marcador_SCORE db 0 								; Almacena las centenas, (decimal) del marcador SCORE.
;	Unidades_de_millar_marcador_SCORE db 0 						; Almacena las unidades de millar, (decimal) del marcador SCORE.
;	Decenas_de_millar_marcador_SCORE db 0 						; Almacena las decenas de millar, (decimal) del marcador SCORE.
;
;	Actualiza las variables:
;
;	Puntero_de_unidades_Score defw Cero_Score 					
;	Puntero_de_decenas_Score defw Cero_Score
;	Puntero_de_centenas_Score defw Cero_Score
;	Puntero_de_um_Score defw Cero_Score
;	Puntero_de_dm_Score defw Cero_Score
;
;	Cada una de estas variables almacena la dirección de memoria (ROM) donde se encuentran los 8 bytes que componen el dígito correspondiente.
;
;	MODIFY: AF y HL.

Actualiza_Punteros_Score:

	call Init_Score_Pointers 									; Todos los Punteros_Score se inicializan con "Cero_Score".

	ld (Stack),sp 												

Fija_Puntero_de_UNIDADES_SC:

	ld a,(Unidades_marcador_SCORE)
	and a
	jr z,Fija_Puntero_de_DECENAS_SC

	ld sp,Indice_de_digitos_score 								; Utilizamos SP para desplazarnos por el Indice_de_digitos_score y_
; 																; _volcar la dirección ROM correspondiente en HL.
	ld b,a

1 inc sp
	inc sp
	djnz 1B

	pop hl

	ld (Puntero_de_unidades_Score),hl

Fija_Puntero_de_DECENAS_SC:

	ld a,(Decenas_marcador_SCORE)
	and a
	jr z,Fija_Puntero_de_CENTENAS_SC

	ld b,a

	ld sp,Indice_de_digitos_score

2 inc sp
	inc sp
	djnz 2B

	pop hl

	ld (Puntero_de_decenas_Score),hl

Fija_Puntero_de_CENTENAS_SC:

	ld a,(Centenas_marcador_SCORE)
	and a
	jr z,Fija_Puntero_UNIDADES_MILLAR_SC

	ld b,a

	ld sp,Indice_de_digitos_score

3 inc sp
	inc sp
	djnz 3B

	pop hl

	ld (Puntero_de_centenas_Score),hl

Fija_Puntero_UNIDADES_MILLAR_SC:

	ld a,(Unidades_de_millar_marcador_SCORE)
	and a
	jr z,Fija_Puntero_DECENAS_MILLAR_SC

	ld b,a

	ld sp,Indice_de_digitos_score

4 inc sp
	inc sp
	djnz 4B

	pop hl

	ld (Puntero_de_um_Score),hl

Fija_Puntero_DECENAS_MILLAR_SC:

	ld a,(Decenas_de_millar_marcador_SCORE)
	and a
	jr z,6F

	ld b,a

	ld sp,Indice_de_digitos_score

5 inc sp
	inc sp
	djnz 5B

	pop hl 

	ld (Puntero_de_dm_Score),hl

6 ld sp,(Stack)

	ret

; ----------------------------------------------------
;
;	04/12/26
;
;	Sub. [Actualiza_Punteros_Score].
;
;	Inicializa los cinco (Punteros_Score) con "Cero_Score", ($3d80).
;
;	MODIFY: HL. 
;
;	OUTPUT: HL = Puntero_de_unidades_Score
;
;			(Puntero_de_unidades_Score) = Cero_Score, ($3d80).
;			(Puntero_de_decenas_Score) = Cero_Score, ($3d80).
;			(Puntero_de_centenas_Score) = Cero_Score, ($3d80).
;			(Puntero_de_um_Score) = Cero_Score, ($3d80).
;			(Puntero_de_dm_Score) = Cero_Score, ($3d80).

Init_Score_Pointers:

	ld hl,Cero_Score

	ld (Puntero_de_unidades_Score),hl
	ld (Puntero_de_decenas_Score),hl
	ld (Puntero_de_centenas_Score),hl
	ld (Puntero_de_um_Score),hl
	ld (Puntero_de_dm_Score),hl

	ret

; ------------------------------------------------------------------------
;
;	08/04/26
;
;	Inizializa el siguiente nivel.

Next_level:

	di

;	Eliminamos el disparo de Amadeus y su sonido.

    xor a

    ld b,4
    ld hl,Disparo_Amad

1 ld (hl),a
    inc hl
    djnz 1B

	ld hl,0
	ld (Shot_sound),hl

	call Change_Disparos							; Intercambiamos los álbumes de disparos.
    call Pinta_disparos_Amadeus
	call Change_Disparos							; Intercambiamos los álbumes de disparos.

	call Done_melody	; v2. Ok.

	ld bc,$05ff
    call DELAY

	ld hl,Ctrl_4
	res 5,(hl)

	call Clean_DONE   								;	Inicializa FLAF: (Nivel superado) y limpia el mensaje DONE.

	call Replace_Amadeus_attr_zone 					;	Repone los atributos de las 2 últimas líneas de pantalla para que la entrada de Amadeus del siguiente nivel sea azul.

	call Clean_boxes_and_albums

	call Inicializa_Variables_DRAW

	call Actualiza_punteros_de_Nivel

	jp Init_level

