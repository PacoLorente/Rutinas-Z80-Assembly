
	DEVICE ZXSPECTRUM48

;	include "Macros_y_herramientas.asm"

	include "Equates.asm"
	include "Clock_IM2.asm"
	include "Graphics.asm"
	include "Sprites_e_indices.asm"
	include "Indexes_&_Tables.asm"
	include "Cajas_y_disparos.asm"
	include "Storage_boxes.asm"
	include "Text_Strings.asm"
	include "Patrones_de_mov.asm"
	include "Variables_de_programa.asm"
	include "Main_routines.asm"
	include "Generic_functions.asm"
	include "Keyboard_routines.asm"
	include "Rutinas_de_inicio_y_niveles.asm"
	include "Transiciones_y_efectos.asm"
	include "Genera_datos_de_impresion.asm"
	include "Print_routines.asm"
	include "Draw_XOR.asm"
	include "Direcciones.asm"
	include "Movimiento.asm"
	include "Disparo.asm"
	include "Sound.asm"
	include "Print_text_msg.asm"
	include "Niveles.asm"

; 	Main routine  ------------------------------------
;
;	19/7/25

START:

	ld sp,0													; Situamos el inicio de Stack.
	ld a,$fe 												; IM2 ON. Vector de interrupciones a $fcff, (defw debajo de la pila).
	ld i,a 													; Byte alto de la dirección donde se encuentra el vector de interrupciones.
	IM 2 											   		; Habilitamos el modo 2 de INTERRUPCIONES.

	di

Main_menu:

	call Clean_and_logo	; v2. Ok.
	call Print_Main_menu	; v2. Ok.
	call Firma	; v2. Ok.

;	Print Best Score if it exist.

	ld a,(Ctrl_7)
	bit 0,a

	call nz,Print_new_best_score	; v2. Ok. 				; Hemos superado la puntuación máxima. Imprimimos la nueva puntuación.

	call Main_menu_key	; v2. Ok.							; Bucle cerrado de escaneo del teclado buscando: "K", "E", "S" y "D".

	ld a,(Ctrl_6)
	bit 1,a
	jr nz,Main_menu 										; No hemos pulsado "FIRE" en los menús: KEYBOARD, KEMPSTON, SINCLAIR o hemos definido teclas.

INICIALIZACION:

;	Marcadores. -------------------------------------

;	Clean screen.

	ld a,%01000101											; Attrs.: BRIGHT, BLACK PAPER, CYAN INK.
	call Cls	; v2. Ok.

;	Print Lives and Shields.

	call Pinta_Vida	; v2. Ok.
	call Pinta_Vida
	call Pinta_Vida

	call Pinta_Escudo	; v2. Ok.
	call Pinta_Escudo
	call Pinta_Escudo

;	Imprime el logo "Score:" en el marcador.

	call Print_SCORE_Logo	; v2. Ok.

;	Make Stars & moon.

	call Print_Moon	; v2. Ok.
	call make_stars	; v2. Ok.

Init_level:

;	Fabrica 7 n° pseudo aleatorios.

	ld b,7
	ld hl,Numeros_aleatorios 								; Dirección de mem. donde almacenamos los nº generados.

	call Derivando_RND	; v2. Ok.

	call Extrae_numero_aleatorio_y_avanza	; v2. Ok.
	ld (Clock_next_entity),a 								; El 1er nº aleatorio define cuando aparece la 1ª entidad en pantalla.

	call Inicializa_Nivel	; v2. Ok.

; 	After [Inicializa_Nivel], BC contains:

;					B contain (Numero_de_entidades).
;					C contain (Tipo), (first level's entity).
;
; 					HL apunta al .db que define la (Clase) de la primera entidad de este nivel.

	push hl 												; PUSH (Puntero_de_entidades).

	call Print_enemy_counter	; v2. Ok. 					; Imprime Contador de entidades

;	Imprime Puntuación.

	push bc 												; PUSH (Numero_de_entidades) / (Clase).

	call Print_Score_Counter	; v2. Ok.

;	Retardo antes de que aparezca el msg. del nivel.

	ld bc,$ffff
    call DELAY	; v2. Ok.
	ld bc,$afff
    call DELAY	; v2. Ok.

;	Imprime mensaje de nivel.

	call Print_level_msg	; v2. Ok.

;	En este punto HL apunta al último byte de la definición del mensaje de nivel en curso, por lo tanto (HL)=¨$00".
;	 "   "   "    DE   "    a la dirección de memoria de pantalla donde se imprimió el último char.

	call No_zeros	; v2. Ok. 								; Antes de crear los movimientos procesados de Amadeus utilizamos los 3 primeros bytes de el ((Almacen_de_movimientos_masticados_Amadeus))_
; 															; _ para almacenar la columna aleatoria de inicio de las tres clases de entidad que componen el nivel. Esto lo hacemos para evitar que se_
; 															; _ repita la columna por la que se inician dos entidades de distinta clase.
;
;															; La rutina [No_zeros] coloca los tres primaros bytes del almacén a ($ff), así, si la columna de inicio obtenida es "$00" no la considerará_
; 															; _ una posición repetida y nos permitirá almacenarla.

	pop bc 													; POP (Numero_de_entidades) / (Clase).
	pop hl 													; POP (Puntero_de_entidades).

;	Prepara cajas.

	call Prepara_Cajas_Master	 							; Generamos las distintas coreografías de la entidades que componen el nivel. También se inicializan las cajas "Master".
	call Prepara_Cajas_de_Entidades

;	Inicia Amadeus. -----------------------------------------------------------------------------------------------------------

	call Inicia_Amadeus
;														 	; La rutina [Genera_datos_de_impresion] habilita las interrupciones antes del RET.
;														 	; DI nos asegura que no vamos a ejecutar FRAME hasta que no tengamos todas las entidades iniciadas.
;														 	; La rutina [Genera_datos_de_impresion] activa las interrupciones antes del RET.

	ld de,Amadeus_BOX
	call Parametros_de_Variables_a_Caja_Master	 		; Volcamos Amadeus en (Amadeus_BOX).

;	Limpiamos la bandeja DRAW.

	ld bc,Perfiles_de_velocidad-Clase-1
	ld hl,Clase
	call Clean_mem

; 	Situamos a Amadeus en el centro de la pantalla.

	ld b,60
2 call Amadeus_a_izquierda
	djnz 2B

	call Genera_datos_de_impresion_Amadeus

;! ------------------

	call Inicia_punteros_de_cajas						 	; Situa (Puntero_store_caja) en el 1er .db de la 1ª caja del índice de entidades.
	call Inicia_Shield

	ld hl,(Scanlines_album_SP)
	ld (Techo_Scanlines_album),hl

	ld hl,(Album_de_borrado)
	ld (Scanlines_album_SP),hl

	ld hl,Tabla_de_pintado
	ld (India_SP),hl

	ld hl,Ctrl_3
	set 0,(hl) 												; Indica Frame completo.
	set 2,(hl)
	set 5,(hl)												; Imprimimos Amadeus.

	call Clear_level_msg

;	Transicion_de_entrada

	call Transicion_de_entrada

;	Borramos el mensaje de nivel.

	ld a,4
	ld (Cuad_objeto),a 										; Retardo, (transición de salida de Amadeus cuando superamos un nivel).

	ei

	halt

; ------------------------------------
;
;	02/12/25

Main: 

	ld hl,Ctrl_4
	bit 5,(hl)
	jp nz,Next_level 										; Nivel Superado !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!

; 	Gestión de disparos.

	call Change_Disparos									; Intercambiamos los álbumes de disparos.
	call Motor_de_disparos_entidades
	call Motor_Disparos_Amadeus								; Mueve y detecta colisión de los disparos de Amadeus.

; 	En el FRAME que acabamos de pintar puede existir una posible colisión entre alguna entidad y Amadeus.
; 	Si alguna de las coordenadas_X de alguna entidad que esté en zona de Amadeus coincide con alguna de las coordenadas_X de Amadeus, habrá que comprobar si existe colisión.
; 	Este hecho lo indica el bit2 de (Impacto2).

	call Detecta_colision_nave_entidad 						; La rutina verifica la colisión entre una entidad y Amadeus, (RES 2 Impacto2).

; 	TEMPORIZACIONES !!!!!!!!!!!!!!!!

	ld a,(Permiso_de_disparo_Amadeus)
	and a
	jr z,8F

	dec a
	ld (Permiso_de_disparo_Amadeus),a

8 ld hl,CLOCK_disparos_de_entidades
	dec (hl)

;>  *****************************************************************************
;>	*****************************************************************************
;>	***** Comentando la siguiente línea eliminamos los disparos de las entidades.
	call z,Autoriza_disparo_de_entidades
;>  *****************************************************************************
;>	*****************************************************************************

;	(Clock_next_entity) contiene un nº de 16 bits. El 1er nº aleatorio de los 7 generados define su valor inicial, ($0000 - $00ff).
;	Si en el FRAME anterior hemos eliminado a una entidad, programamos la salida de una nueva entidad para dentro de 0,8 segundos.

; 	GESTIÓN DE ENTIDADES.

;	Si aún quedan entidades por aparecer del bloque de entidades, (4 cajas), incrementaremos (Entidades_en_curso) y calcularemos_
;	_ (Clock_next_entity) para la siguiente entidad.

;	--- Numero_de_entidades db 0							; Nº total de entidades maliciosas que contiene el nivel.
; 	--- Numero_parcial_de_entidades db 5					; Nº de cajas que contiene un bloque de entidades. (5 Cajas).
; 	--- Entidades_en_curso db 0								; Entidades en pantalla.

	ld hl,Numero_parcial_de_entidades
	ld b,(hl)

; ----------------------------------------------------------------

	ld a,(Entidades_en_curso)									; Entidades que hay en pantalla.
	cp b

	jr z,1F

	ld a,(FRAMES)
	ld b,a
	ld a,(Clock_next_entity)
	sub b
	jr nz,1F

; - Define el tiempo que ha de transcurrir para que aparezca la siguiente entidad. ----------------------------

	call Extrae_numero_aleatorio_y_avanza 					; A contiene un nº aleatorio (0-255). De 0 a 5 segundos, aproximadamente.
	call Define_Clock_next_entity

;	Incrementamos (Entidades_en_curso) y DEC (Numero_parcial_de_entidades) y (Numero_de_entidades).

	ld hl,Entidades_en_curso
	inc (hl)

	ld hl,Ctrl_4
	set 0,(hl)												; Permiso para activar a una entidad "dormida".

1 ld a,(Entidades_en_curso)
	and a
	jp z,Gestion_de_Amadeus									; Si no hay entidades en curso saltamos a [Avanza_puntero_de_Scanlines_album_de_entidades].

	ld b,a													; No hay entidades que gestionar.

; ( Código que ejecutamos con cada entidad: ).

; --------------------------------------- GESTIÓN DE ENTIDADES. !!!!!!!!!!

	ld hl,Tabla_de_pintado 									; Inicializa `Tabla_de_pintado?.
	ld (India_SP),hl

	ld hl,Ctrl_3 											; Indica que se produce movimiento.
	set 2,(hl)

	call Change 											; Intercambio `Album_de_pintado - Album_de_borrado?.
;															; `Album_de_pintado' pasa a ser ahora `Album_de_borrado' y_
;	 														; _viceversa.
	xor a
	ld (Sprite_completo),a 									; Inicializa el contador de entidades "visibles" en pantalla, (se cargan en la Tabla_de_pintado).

Bucle_de_entidades:

	push bc 												; Nº de entidades en curso.

;	En primer lugar vamos a crear un puntero para ir almacenando las columnas de las distintas unidades.
;	Utilizamos (Puntero_indice_mov) como puntero e Indice_Sprite_der como primer .db de almacenamiento.

6 ld ix,(Puntero_store_caja)								; A partir de ahora IX apunta al 1er .db (Clase) de la entidad, (caja de entidades correspondiente).
	call Salta_caja_de_entidades_vacia

; Esta caja contiene datos. Es una entidad "dormida"???. Si no es así gestionamos esta entidad, (jr 5F).

	ld a,(ix+1) 
	bit 7,a 
	jr z,5F

; Esta entidad esta "dormida", tenemos permiso para despertarla. ???

	ld hl,Ctrl_4
	bit 0,(hl)
	call z,Incrementa_punteros_de_cajas 					; Si no tenemos permiso para despertarla saltaremos a la siguiente entidad activa.

	jr z,6B 

	res 0,(hl)												; Restaura bit "despertador".
	res 7,a
	ld (ix+1),a												; Convierte esta entidad dormilona en una entidad ACTIVA.

; En 1er lugar, ... existe (Impacto) de un disparo de Amadeus en esta entidad ???
; Si es así, comprobamos si es la entidad en curso la alcanzada por nuestro disparo. 

5 ld a,(Impacto2)
	bit 3,a

	call nz,Compara_con_coordenadas_de_disparo

; Existe colisión en esta entidad por un disparo de Amadeus ???

	ld a,(ix+3)												; (ix+3) - (Impacto)
	bit 1,a
	call nz,Genera_explosion
	jr nz,Gestiona_siguiente_entidad

	ld a,(ix+3)												; ld a,(Impacto)
	and a
	jr z,3F

; IMPACTO en entidad por colisión con Amadeus.

; 5/7/24
; Nota importante: 
; Dos entidades pueden chocar entre ellas en zona de Amadeus. La rutina [Detecta_colision_nave_entidad] comprobará si existe colisión con la última entidad gestionada, (colisionada) y _
;	_en caso de no existir colisión pondrá su .db (Impacto) a "0" pero esa 1ª entidad "colisionada" seguirá manteniendo su .db (Impacto) a "1" por lo que para considerarse "colisión",_
;	_es requisito imprescindible que Amadeus tenga su .db (Impacto) también a "1"; en caso contrario colocaremos el .db (Impacto) de la entidad a "0" para que se vuelva a gestionar.

	ld a,(Impacto_Amadeus)
	and a
	call nz,Genera_explosion
	jr nz,Gestiona_siguiente_entidad

; 	Falsa colisión !!!
	
	ld (Impacto),a											; Colocamos el .db (Impacto) de la entidad en curso a "0".

; -------------------------------------------
 
; 	Movement !!!

3 call Ajusta_velocidad_entidad								; Ajusta el perfil de velocidad de la entidad en función de (Contader_de_vueltas).
	call Scanlines_generator

; -------------------------------------------

;	TODO: Generamos disparo ???

	ld a,(Permiso_de_disparo_Entidades)
	and a
	call nz,Entidad_genera_disparo_si_procede

4 call Colision_Entidad_Amadeus								; Si hay posibilidad de COLISION, set 2,(Impacto2) y (Impacto) de entidad en curso a "1".

Gestiona_siguiente_entidad:
 
	call Incrementa_punteros_de_cajas

	pop bc

	dec b
	jp nz,Bucle_de_entidades

	ld hl,Impacto2 											; Inicializamos el FLAG de impacto.
	res 3,(hl)

; 	Hemos gestionado todas las entidades.					--------------------------------------------------------------------------------------------------

	call Inicializa_India_y_limpia_Tabla_de_impresion 		; Inicializa el puntero (India_SP) y sanea la (Tabla_para_ordenar_entidades_antes_de_pintar).
	call Ordena_tabla_de_pintado
	call Inicia_punteros_de_cajas 							; Hemos terminado de mover todas las entidades. Nos situamos al principio del índice de entidades.

	call Borra_diferencia

	ld a,(Ctrl_3)
	bit 3,a
	jr nz,Gestion_de_Amadeus

	ex de,hl
	ld (hl),c
	inc hl
	ld (hl),b												; Nuevo techo, mayor que el anterior.

;	! GESTIONA AMADEUS !!!!!!!!!!

Gestion_de_Amadeus:

	ld hl,Ctrl_5
	bit 6,(hl)
	jr z,7F

;	El bit 6 de (Ctrl_5) indica que la partida ha terminado. Ahora el .defw (Entidad_sospechosa_de_colision) es un temporizador_
;	_de 16 bits que determina cuanto tiempo va a estar el mensaje "GAME OVER" en pantalla.

;	GAME OVER !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!

;	Desactiva controles KEMPSTON.
;	Reponemos los controles KEYBOARD en caso de haber seleccionado joystick SINCLAIR.
;	Si la caja de 4 bytes (Sinclair_db_box) está vacía no habrá transvase de datos.

	call Game_over_noise	; v2. Ok.

	ld hl,Ctrl_7
	res 1,(hl)

	ld hl,Keyboard_db_box
	ld a,(hl)
	and a
	jr z,Game_over_00

;	Restaura los controles de teclado. Partida anterior con SINCLAIR JOYSTICK..

	ld b,4
	dec hl
	ld de,Move_LEFT-1

Restore_keyboard_controls

	inc hl
	inc de

	ld a,(hl)
	ld (de),a
	xor a
	ld (hl),a

	djnz Restore_keyboard_controls

Game_over_00

	ld hl,(Entidad_sospechosa_de_colision)
	dec hl

	ld a,h
	or l
	call z,Enter_name_screen

	jp z,Main_menu

	ld (Entidad_sospechosa_de_colision),hl
	jr End_frame

7 ld hl,Ctrl_3
	bit 6,(hl)
	jr z,Amadeus_vivo

; 	Amadeus ha sido destruido.
; 	Decrementa (Temp_new_live).

	ld hl,Temp_new_live
	dec (hl)
	jr nz,End_frame

; 	Una vida menos. Reinicia Amadeus, reinicia Shield. (aparece nueva nave).

	ld hl,Lives
	dec (hl)

	call z,game_over	; v2. Ok.
	jr z,End_frame

New_Amadeus:

	call Reinicia_Amadeus
	jr End_frame

; 	Hay Impacto???, Existe movimiento???, Disparamos???, Pausamos el juego???

Amadeus_vivo:

	ld a,(Impacto_Amadeus)
	and a
	call nz,Genera_explosion_Amadeus
	jr nz,End_frame

	ld a,(Numero_parcial_de_entidades)
	and a
	call z,Dispara_salida_de_amadeus

;	Control.

	call Main_keyboard_routine
	call Kempston_control

	ld hl,Ctrl_2
	bit 6,(hl)
	jr z,2F

;	Se ha iniciado la salida de Amadeus por la parte baja de la pantalla, NIVEL SUPERADO.

	ld hl,Cuad_objeto                                       ; 2ª Función de (Cuad_objeto).
	dec (hl)												; DEC temporizador, (FRAME rate) de la transición de salida.
	jr nz,2F												; No forzamos la impresión de Amadeus si no ha habido pulsación de teclas.

;	Forzamos la impresión de Amadeus e inicializamos el temporizador.

	ld a,2
	ld (hl),a												; INICIALIZA el temporizador, (FRAME/rate) de la transición de salida.

	ld hl,Ctrl_3
	set 5,(hl)

	jr Vivo_y_coleando

2 ld hl,Ctrl_3
	bit 5,(hl)
	jr z,End_frame											; NO hemos pulsado tecla, NO hay transición.

Vivo_y_coleando

	call Change_Amadeus
	call Genera_datos_de_impresion_Amadeus					; Genera los datos de impresión de la nave.

End_frame:

; 	23/08/24 Llegados a este punto: NO HAY POSIBILIDAD DE GENERAR MÁS DISPAROS.
; 	Generamos los datos de impresión en el álbum_de_pintado y limpiamos el sobrante de datos del anterior FRAME si toca.

	call Genera_datos_de_impresion_disparos_Entidades
	call Genera_datos_de_impresion_disparos_Amadeus			; Genera los datos de impresión de los disparos de Amadeus y entidades.
	call Calcula_bytes_pintado_disparos
	call Limpia_album_de_pintado_disparos_entidades

; ------------ ------------- --------------

	ld hl,(Album_de_borrado)
	ld (Scanlines_album_SP),hl

	ld hl,Tabla_de_borrado
	ld (India_3_SP),hl

	ld hl,Ctrl_3
	set 0,(hl) 												; Indica Frame completo.

	res 3,(hl)
	res 4,(hl)

	ld hl,Ctrl_4
	res 0,(hl)

	xor a
	out ($fe),a

	halt												

	jp Main

	SAVESNA "Amadeus.sna", START




