; -----------------------------------------------------------------------
;
;	27/06/26
;

Actualiza_punteros_de_Nivel:


	ld hl,Nivel
	inc (hl)

	ld hl,(Puntero_de_mensajes_de_niveles)
	inc hl
	inc hl
	ld (Puntero_de_mensajes_de_niveles),hl

	ld hl,(Puntero_indice_NIVELES)
	inc hl
	inc hl
    ld (Puntero_indice_NIVELES),hl

    inc hl
    inc (hl)
	dec (hl)
	ret nz

	ld hl,Indice_de_niveles
	ld (Puntero_indice_NIVELES),hl

	ld hl,Msg_level_index
	ld (Puntero_de_mensajes_de_niveles),hl

	ret

; -----------------------------------------------------------------------
;
;	27/06/26
;

Clean_and_initcialize_Draw1:

	ld hl,Variables_DRAW1
	ld bc,(Variables_DRAW2-Variables_DRAW1)-1
	call Clean_mem

	call Inicializa_Variables_DRAW1

	ret

; -----------------------------------------------------------------------------------------
;
;	27/06/26
;
;	Inicializa las variables DRAW. Nueva partida/nuevo nivel.
;

Inicializa_Variables_DRAW:

	ld a,7
	ld (Numero_de_disparos_de_entidades),a

	ld hl,Tabla_de_pintado
	ld (India_SP),hl
	ld hl,Tabla_de_borrado
	ld (India_3_SP),hl

	ld hl,Clock_explosion 									; (Clock_explosion)="4", (Clock_explosion_Amadeus)="5", (Temp_new_live)="100".
	ld (hl),4
	inc hl
	ld (hl),5
	inc hl
	ld (hl),100

	ld hl,Numeros_aleatorios
	ld (RND_SP),hl
;	ld (Puntero_num_aleatorios_disparos),hl

	ld a,$a0
	ld hl,Repone_CLOCK_disparos 							; (Repone_CLOCK_disparos) y (CLOCK_disparos_de_entidades) con "$a0".
	ld (hl),a
	inc hl
	ld (hl),a

	inc hl
	inc hl
	inc hl

	ld (hl),5 												; (Start_counter_2) con "$05".

	ld hl,Almacen_de_movimientos_masticados_1
	ld (Puntero_indice_de_almacenes),hl

	ld hl,Datos_Shield
	ld (hl),4
	inc hl
	ld (hl),1
	inc hl
	ld (hl),4
	inc hl
	ld (hl),1

	inc hl
	inc hl
	inc hl

	ld (hl),100

	ld hl,Laser_sound_init_value
	ld (Laser_sound),hl

	ld a,80
	ld (Temp_Amadeus_exit),a

    xor a

    ret

;	Inicializa Variables de nivel DRAW1, (GAME OVER only).

Inicializa_Variables_DRAW1:

	ld hl,Nivel
	ld (hl),1

	ld hl,Indice_de_niveles
	ld (Puntero_indice_NIVELES),hl

	ld hl,Msg_level_index
	ld (Puntero_de_mensajes_de_niveles),hl

	ld hl,Lives
	ld (hl),3
	inc hl
	ld (hl),3

	ld hl,Tabla_marcador_de_escudos
	ld (Puntero_de_escudos),hl
	ld hl,Tabla_marcador_de_vidas
	ld (Puntero_de_vidas),hl

	ld a,%01000110
	ld (Attr_big_counter),a

	ld hl,Cero_Score

	ld (Puntero_de_unidades_Score),hl
	ld (Puntero_de_decenas_Score),hl
	ld (Puntero_de_centenas_Score),hl
	ld (Puntero_de_um_Score),hl
	ld (Puntero_de_dm_Score),hl

	ret

; -----------------------------------------------------------------------------------------
;
;	25/06/26
;
;	Reiniciamos partida.
;
;	Limpia Scanlines albums, cajas de disparos y de entidades, tablas de pintado/borrado y_
;	_nº aleatorios y almacenes de movimientos masticados.
;
;	También limpia la bandeja DRAW.

Clean_boxes_and_albums:

;	En 1er lugar limpiamos ((Scanlines_album)) y ((Scanlines_album_2)).

	ld hl,Scanlines_album
	ld bc,562
	call Clean_mem

;	Limpiamos el álbum de disparos de las entidades.

	ld hl,Entidades_disparos_scanlines_album
	ld bc,100
	call Clean_mem

;	Limpiamos todas las cajas de disparos de las entidades.

	ld hl,Disparo_7-5
	ld bc,41
	call Clean_mem

;	Cajas 1 y 2 de Entidades.

	ld hl,Caja_1
	ld bc,27
	call Clean_mem

;	Cajas 3,4 y 5

	ld hl,Caja_3
	ld bc,41
	call Clean_mem

; --------------------------------------------------------------------------------------------

;	Limpiamos:

;	Numeros_aleatorios ds 7
;	Numeros_aleatorios_baile ds 7

;	Tabla_de_pintado ds 30
;	Tabla_de_borrado ds 24

	ld hl,Numeros_aleatorios
	ld bc,67
	call Clean_mem

	ld hl,Almacen_de_movimientos_masticados_2
	ld bc,(Contador_general_de_mov_masticados_3-Almacen_de_movimientos_masticados_2)+1
	call Clean_mem

;	Limpiamos las 3 cajas Master.

	ld hl,Caja_master_1
	ld bc,41
	call Clean_mem

;	Limpiamos la caja de Amadeus.

	ld hl,Amadeus_BOX
	push hl
	ld bc,13
	call Clean_mem
	pop hl

	inc hl
	inc hl
	inc hl

	ld (hl),15

;	Limpiamos Almacenes de movimientos masticados, (Amadeus y entidades).

	ld hl,Almacen_de_movimientos_masticados_Amadeus
	ld bc,$36fe
	call Clean_mem

	ld hl,Amadeus_scanlines_album
	call Inicializa_Amadeus_scanline_album

	ld hl,Amadeus_scanlines_album_2
	call Inicializa_Amadeus_scanline_album

	ld hl,Variables
	ld bc,(Variables_DRAW1-Variables)-1
	call Clean_mem

	ret

; ---------------------------------------------------------------------------------------------------------------------------------------------
;
; 	12/11/26
;
; 	Almacena en (A) uno de los 7 nº pseudo aleatorios generados, ($00-$ff) y avanza el puntero (RND_SP) a la posición de mem. del siguiente nº.
; 	Reiniciamos el puntero (RND_SP) a su posición inicial, 'Numeros_aleatorios' cuando este apunta a: 'Numeros_aleatorios+7'.
;
;	MODIFY: HL,DE,A
;
;	OUTPUTS: (A) contiene un Nº aleatorio. Actualiza el puntero de nº aleatorios (RND_SP).
;
;	Variables implicadas: (RND_SP).

Extrae_numero_aleatorio_y_avanza:

	ld hl,Numeros_aleatorios+7						; Dirección de memoria donde se almacena el último n° pseudo aleatorio generado +1.
	ld de,(RND_SP) 									; Puntero que se irá desplazando por el SET de nº aleatorios. Inicialmente apunta al 1°.

;													; (HL) contiene la dirección del n° aleatorio que vamos a extraer.
;													; (DE)     "           "      "  último n° aleatorio +1, (detecta reinicio).

	and a 											; Carry a "0".

	sbc hl,de 										; Detecta el final de la caja de n° pseudo aleatorios.
	jr nz,1F

; 	Inicializa el puntero al principio de la caja de nº aleatorios pseudo aleatorios.

	ld hl,Numeros_aleatorios
	ld (RND_SP),HL

	jr 2F

;	Almacena el nº aleatorio en A y avanza el puntero (RND_SP) al siguiente nº.

1 ex de,hl

2 ld a,(hl)
	inc hl
	ld (RND_SP),hl

	ret

; ----------------------------------------------------------------------------------------

Inicializa_Amadeus_scanline_album:

;	Nota: No cambia el byte alto.

; 	Amadeus_scanlines_album equ $8234	            ;	($8234 - $8256) 	; Inicialmente 34 bytes, $22.
; 	Amadeus_scanlines_album_2 equ $8258	            ;	($8258 - $827a)

;	Encabezado:

	xor a

	ld (hl),a
	inc l
	ld (hl),a
	inc l
	ld (hl),$10

;	Scanlines:

	ld a,2

2 ld de,$5000
	ld b,8

1 inc l
	ld (hl),e
	inc l
	ld (hl),d 

	inc d

	djnz 1B

	dec a

	jr nz,2B

	ret

;---------------------------------------------------------------------------------------------------------------
;
;   23/12/26
;
;	Genera las CAJAS MASTER y MOVIMIENTOS PROCESADOS de todos los (Tipo)s de entidades que componen el nivel.
;	Sólo disponemos de tres CAJAS MASTER y de tres almacenes de movimientos procesados de entidades; esto significa sólo podemos utilizar tres "Clases" diferentes_
;	_ de entidades por nivel pues cada clase dispone de su propio SET de movimientos, (aunque sean del mismo tipo, Badsat, Badplate, etc...
;
;	Cada NIVEL consta de tres "Clases" de entidades, por ejemplo: el Nivel_1 consta de entidades de clase 3,2 y 5.
;
;	Nivel_1 db $f0,$0a,$70,$70                  ; FLIES !!!
;
;                                               ; 1er byte: Define el valor inicial de (Max_time_to_appear_entities).
;                                               ; 2º byte: Define el valor de (Decrease_top_time_entities).
;                                               ; 3er byte: Valor inicial de (Min_time_to_appear_entities).
;                                               ; 4º byte: Valor inicial de (CLOCK_disparos_de_entidades).
;	db 10										; Nº de entidades que tiene el nivel.
;
;	db 3,2,5,3,2                                ; Clases de entidades. (Irán apareciendo por este orden).
;   db 5,2,5,2,5
;
;
;
;	El (Tipo) de la entidad define su "tipo" de movimientos o coreografía.
;
;	Así, una entidad de clase 1 y clase 3 son del "Tipo" Badsat, (comparten) patrón de movimiento PERO pero nunca tendrán la misma coreografía.
;	Sólo disponemos de espacio para generar tres sets de movimientos, esta es la principal limitación a la hora de diseñar cada nivel.
;
;	A continuación se muestra el "Tipo" de las distintas "Clases" de entidades:
;
;		Entidades "Tipo" Badsat 				; (Clase) 1,2 y 3.
;		Entidades "Tipo" Badplate 				; (Clase) 4,5 y 6.
;
;	La rutina hace llamadas a varias sub-routines importantes:
;
;		[Situa_en_Caja_Master] ..... Tras ejecutarla, HL apuntará al 1er byte, (Clase) de la Caja_Master vacía que vamos a generar, ((siempre que (A)="0")).
;									 Si (A)<>"0" indica que ya hemos generado una Caja_Master con esta (Clase) de entidad, por lo que desplazaremos_
; 									 _ (Puntero_de_entidades) a la siguiente entidad del nivel.
;
;		[Determina_posicion_de_inicio] ..... Esta sub-rutina genera una posición de inicio aleatoria y "distinta" para cada una de las entidades que_
; 											 _ aparecen en el nivel. Esta dirección de pantallá se almacenará en la variable: (Posicion_inicio).

;
;	INPUTS:		B contiene (Numero_de_entidades).
;				C contiene la (Clase) de la 1ª entidad del nivel.
; 				HL contiene (Puntero_de_entidades).

Prepara_Cajas_Master:

	push hl															; Push (Puntero_de_entidades).
	push bc															; Push (Numero_de_entidades)/(Clase).

;	Preparamos el puntero_master para que apunte al .defw correspondiente del índice según el (Tipo) de entidad.

	ld a,c
	ex af,af
	ld a,c 															; (Clase) de la entidad en A y A´.

	call Situa_en_Caja_Master	; v2. Ok.

;	Tras ejecutar [Situa_en_Caja_Master]:
;																	; A="0" Indica que hemos de generar los movimientos masticados de esta (Clase) de entidad.
; 																	; A=NZ indica que esta (Clase) de entidad ya tiene generados los mov_masticados.
; 																	; Saltaremos a la siguiente entidad del nivel.
	and a
	jr nz, Avanza_siguiente_entidad_del_nivel	; v2. Ok.


;	En 1er lugar cargaremos las variables con los datos que definen este (Tipo) de entidad para poder generar su set de movimientos.

	ld a,c 															; (A) = (Clase).
	ld (Clase),a 													; (Clase) de la entidad en la Bandeja Draw. La definición de la entidad no contiene (Clase).


	call Definicion_segun_tipo	; v2. Ok.							; HL apunta al 1er .db que define la entidad.

	call Definicion_de_entidad_a_Variables	; v2. Ok.				; Vuelca los datos de la definición de entidad en DRAW.

;	Antes de fabricar los movimientos masticados de una entidad generaremos un set de 7 nº aleatorios.
;	Así nos aseguramos de que dos entidades `del mismo (Tipo)', (que comparten PATRÓN_DE_MOV) tengan_
;	coreografías distintas.

	ld b,7   											 						
	ld hl,Numeros_aleatorios_baile 							
	call Derivando_RND	; v2. Ok. 									; Generamos 7 nº RND para construir los mov. masticados.

;> Comentando las 3 siguientes líneas eliminamos la aleatoriedad de la danza de la entidad.	---------------------------------------------------------------------------------

;	ld a,(Tipo)
;	call Situa_en_Tabla_Random 										; Sitúa HL en el 1er .db de la `Tabla_Random´ del (Tipo) de entidad correspondiente.
;	call Aplica_rnd_al_baile 										; Esta rutina es la encargada de aplicar aleatoriedad a la danza de esta (Clase) de enemigo.;

;> --------------------------------------------------------------------------------------------------------------------------------------------------------------------------

	pop bc
	pop hl

	push hl															; Push (Puntero_de_entidades).
	push bc															; Push (Numero_de_entidades)/(Clase).

; 	Antes de empezar a generar los movimientos de esta entidad necesitamos determinar su (Posicion_inicio) y situar el puntero de movimiento_
;	_ en los datos de la coreografía correspondiente:

	call Determina_posicion_de_inicio	; v2. Ok.  					; Genera una columna aleatoria de inicio distinta para cada entidad del nivel.

	ld a,(Tipo)

;	jr $

	call Situa_Puntero_indice_mov			 	 					; Sitúa (Puntero_indice_mov) según el (Tipo) de entidad en el 1er .defw del índice de su coreogradía.

;	Ya disponemos de una (Posicion_inicio) aleatoria y la definición de la entidad en la "Bandeja DRAW". 
;	Generamos "Movimientos masticados" de la entidad.

	call Construye_movimientos_masticados_entidad

Movimientos_masticados_construidos:

	ld hl,(Puntero_indice_master)
	call Extrae_address

	ld e,l
	ld d,h

	call Parametros_de_Variables_a_Caja_Master	 				; Caja de entidades Master completa.

;	Limpiamos la Variables y las variables de movimiento para poder generar los mov. masticados_
;	_de otro (Tipo) de entidad.
;
;	Limpiamos bandeja y variables.

	xor a
	ld (Ctrl_3),a 													; (Ctrl_3) ha de inicializarse pués lo utilizamos para indicar_
;																	; _, (entre otras cosas) cuando finalizamos de generar los mov. masticados.
	ld hl,Clase
	ld bc,Gestion_de_ENTIDADES_y_CAJAS-Variables

	dec bc

	call Clean_mem

; 	Avanza a la siguiente entidad del nivel.

Avanza_siguiente_entidad_del_nivel:

	pop bc															; Pop (Numero_de_entidades)/(Tipo).
	pop hl															; Pop (Puntero_de_entidades).

	inc hl															; Puntero_de_entidades +1 en HL.
	ld (Puntero_de_entidades),hl 									; Actualizamos (Puntero_de_entidades).

	ld c,(hl)														; (Tipo) de la siguiente entidad en C.

	djnz Prepara_Cajas_Master 										; dec (Numero_de_entidades).

; Una vez terminados los movimientos procesados de los distintos TIPOS de entidades,
; _ inicializamos (Puntero_de_entidades), situándolo en la 1ª entidad del nivel.

	ld hl,(Puntero_indice_NIVELES)
	call Extrae_address

	inc hl
	inc hl
	inc hl
	inc hl
	inc hl

	ld (Puntero_de_entidades),hl

	ret

; -----------------------------------------------------------------------------------
;
;	23/12/26
;
;	Sub. [Prepara_Cajas_Master].

;	Asigna una (Posicion_inicio) aleatoria y distinta a cada una de las 3 (Clases) de entidades que aparecen en el nivel.
;
;	MODIFY: AF, HL y DE.

Determina_posicion_de_inicio:

	ld hl,Numeros_aleatorios_baile+4
	ld a,(hl)
	and $1f															; N° de columna aleatorio en A, ($00-$1f).

;	Tenemos un nº aleatorio, (Columna de inicio) en A.
; 	No queremos que se repita la posición de inicio en dos clases distintas de entidades.

	ld d,a

	call No_repeat	; v2. Ok.

;	Ya podemos asignar una posición de inicio en función del (Tipo) de entidad:

	ld a,(Tipo)														; (Tipo) $81 Badsat, $82 Badplate.
	and 2
	ld a,d

	jr z,1F

; 	Entidad tipo Badplate. Si nuestro nº RND es "<= $0f" aparecerá por la izquierda. Si es superior iniciará por la derecha.
;	Badplate sólo tendrá dos posibles posiciones de inicio: "$00 o $1f".

	cp $0f
	jr c,2F

	ld a,$1f
	jr 1F

2 xor a

;	Entidad (Tipo)="$81", BadSat. Puede iniciar su baile desde cualquier columna.

1 ld hl,Posicion_de_inicio_entidades
	add l
	ld l,a

	ld (Posicion_inicio),hl 										; Ya tenemos una (Posicion_inicio) para esta unidad.

	ret

; -------------------------------------------------------------------
;
;	23/12/26
;
;	Sub. [Determina_posicion_de_inicio].
;
;	La rutina compara la columna de inicio obtenida, su inmediato superior e inmediato inferior con las columnas de inicio de las otras_
;	_ entidades que componen el nivel.
;
;	Si la sub-rutina [Comparador] activa el FLAG "Z", significará que este (n°), (n°+1) o (n°-1) coincide con uno almacenado anteriormente_
;	_ en el ((Almacen_de_movimientos_masticados_Amadeus)).
;
;	En ese caso, le sumaremos o restaremos DOS unidades, (en función de si el n° obtenido es sup. o inferior a "$10") y volveremos a "comparar"_
;	_ con los ya existentes en el almacén.
;
; 	INPUTS: (A) y (D) contienen la columna de inicio, n° comprendido entre ($00-$1f).
;	MODIFY: HL.

No_repeat:

1 ld hl, Almacen_de_movimientos_masticados_Amadeus        	; Utilizamos el almacén de mov. de Amadeus pués aún no está inicializado.

2 call Comparador	; v2. Ok.

	ld a,d 													; Recupera el n° rnd en A tras la comparación.

;	Volvemos a tener la columna de inicio aleatoria en (A) y (D).
;
;	Si el Flag "Z" esta activo significa que esta columna está repetida, saltamos a Posicion_rep.

	call z, Posicion_rep	; v2. Ok.
	jr z,1B

;	Esta columna de inicio NO ESTA REPETIDA, PODEMOS USARLA. Averiguamos si ya hay almacenada una columna de inicio en este byte del almacén. Si es así,_
;	_ nos situamos en el byte siguiente para poder almacenarla.

	inc (hl)
	jr z, Almacena_pos 										; No hay ninguna columna de inicio almacenada en esta dirección de memoria. Podemos almacenarla.

	dec (hl)

;	Siguiente posición almacenada.

	inc hl 													; Salta al siguiente byte del almacén.

	jr 2B

Almacena_pos:

	ld (hl),a 												; Almacena columna de inicio.

	ret

; ------------------------------------------------
;
;	23/12/26
;
;	Sub. [No_repeat].
;
;	Esta columna de inicio, o su "inmediato superior o inferior" ya está siendo usada por otra entidad del nivel.
;
;	Si la columna de inicio se encuentra en el lado izquierdo de la pantalla, (posiciones $00-$0f), le sumaremos 2 unidades.
;	Si por el contrario la columna tiene un valor comprendido entre ($10-$1f), le retaremos 2 unidades.

;	INPUT: A y D contienen un n° aleatorio ($00-$1f).
;
;	MODIFY: A y D
;
;	OUTPUT: A y D contienen un nuevo n° RND ($00-$1f).
;			Flag "Z" activo.
;

Posicion_rep:

	cp $10
	jr c,1F

	dec a
	dec a

	jr 2F

1 inc a
	inc a

2 ld d,a

	xor a 													 ; Necesitamos salir de la sub-rutina con el flag "Z" activo.

	ld a,d

	ret

; -------------------------------------------------------------------------------------------------------y
;
;	22/12/26
;
; 	Antes de crear los movimientos procesados de Amadeus utilizamos los 3 primeros bytes de el ((Almacen_de_movimientos_masticados_Amadeus))_
; 	_ para almacenar la columna aleatoria de inicio de las tres clases de entidad que componen el nivel. Esto lo hacemos para evitar que se_
; 	_ repita la columna por la que se inician dos entidades de distinta clase.
;
; 	La rutina [No_zeros] coloca los tres primaros bytes del almacén a ($ff), así, si la columna de inicio obtenida es "$00" no la considerará_
; 	_ una posición repetida y nos permitirá almacenarla.
;
;	MODIFY: HL.
;

No_zeros:

	ld hl,Almacen_de_movimientos_masticados_Amadeus + 2

	dec (hl)
	dec hl
	dec (hl)
	dec hl
	dec (hl)

	ret

; ----------------------------------------------------------------------------------------------------
;
;	22/12/26
;
;	Sub. [No_repeat].
;
;	La rutina compara:
;
;	(n°_de_columna -1), (n°_de_columna) y (n°_de_columna +1) con las posiciones de inicio generadas anteriormente para el resto de_
;	_ entidades del nivel.
;
;	INPUTS: HL apunta al 1er byte del ((Almacen_de_movimientos_masticados_Amadeus)).

;	OUTPUT: Flag "Z" activo si alguna de las tre cantidades se repite.
; 			Flag "NZ" indica que podemos utilizar esta posición de inicio.

Comparador:

	and a
	jr z,1F													; Salta si la columna de inicio es "$00".

	dec a

	cp $1e
	jr nc,1F  												; Salta si la columna de inicio es "$1f".

	cp (hl) 												; Averigua si (Columna-1) coincide con una posición de inicio generada anteiormente.
	ret z

	inc a

1 cp (hl) 													; Averigua si (Columna) coincide con una posición de inicio generada anteiormente.
	ret z

	inc a

	cp (hl) 												; Averigua si (Columna+1) coincide con una posición de inicio generada anteiormente.

	ret

; **********************************************************************************************************************************************************
;
;   15/06/26
;
;	Recompone_posicion_inicio
;
; 	La rutina hace una llamada a [Mov_right] o [Mov_left] según su posición de inicio.
;	Así conseguimios que la entidad esté completamente oculta a la hora de aparecer por la izquierda_
;	_ o derecha. Tomaremos la columna de (Posicion_inicio) como referencia para hacer la llamada_
;	_ a una u otra rutina.

Recompone_posicion_inicio:

	ld a,1

	ld hl,Vel_left
	ld (hl),a

	inc hl

	ld (hl),a 														; (Vel_left) y (Vel_right) a "1".

;	El primer Sprite que se imprime en pantalla en cualquier patrón de movimientos será un "sprite vacío".
;	El objeto "SIEMPRE" ha de aparecer `oculto'. Tanto si aparece de arriba a abajo como si lo hace por los extremos de la pantalla.

	ld hl,Ctrl_2
	set 0,(hl)														; Indica que fijamos un "sprite vacío" en (Puntero_objeto).

	ld hl,(Posicion_inicio)
	ld (Posicion_actual),hl 										; (Posicion_actual) no puede contener "0" para poder ejecutar (Mov_lef) o (Mov_right).

	ld a,l
	and $1f
	jr z,1F

	cp $1f
	jr nz,2F

;	Vamos a aparecer por la parte derecha de la pantalla.

	call Mov_left

; No vamos a aparecer por ningún extremo. Cargamos Sprite vacío pues vamos a ir apareciendo por la_
; _parte alta de la pantalla.

2 ld hl,(Puntero_objeto)
	ld (Repone_puntero_objeto),hl

	ld hl,Sprite_vacio
	ld (Puntero_objeto),hl

; Colocamos (Posicion_actual) a "$00" para que la rutina DRAW inicialice esta entidad.

	ld hl,0
	ld (Posicion_actual),hl

	ret

; Vamos a aparecer por la parte izquierda de la pantalla.

1 call Mov_right

	jr 2B

; *************************************************************************************************************************************************************
;
;	14/6/26
;
;	Iniciamos (Puntero_DESPLZ_der) y (Puntero_DESPLZ_izq).
;	Sitúa (Puntero_objeto) en el Sprite correspondiente en función de su (Posicion_inicio).
;
;   Destruye HL y BC !!!!!,
;
;	BIT 7 (Ctrl_0). "1" ..... Derecha.
;					"0" ..... Izquierda.

Inicia_Puntero_objeto:

	ld a,(Posicion_inicio)
	and $1f
	cp $10
	jr c,Inicia_puntero_objeto_der

; Arrancamos desde la parte derecha de la pantalla.
; Iniciamos (Indice_Sprite_izq).

Inicia_puntero_objeto_izq:

	ld hl,(Indice_Sprite_izq) 								; La definición de la entidad asigna .defw a (Indice_Sprite_izq) cuando iniciamos la Variables.
	ld (Puntero_DESPLZ_izq),hl

	call Extrae_address

	ld (Puntero_objeto),hl

	ld hl,(Indice_Sprite_der) 								; La definición de la entidad asigna .defw a (Indice_Sprite_der) cuando iniciamos la Variables.
	ld (Puntero_DESPLZ_der),hl

	ret

; Arrancamos desde la parte izquierda de la pantalla.
; Iniciamos (Indice_Sprite_der).

Inicia_puntero_objeto_der:

	ld hl,(Indice_Sprite_der)
	ld (Puntero_DESPLZ_der),hl 								; La definición de la entidad asigna .defw a (Indice_Sprite_der) cuando iniciamos la Variables.

	call Extrae_address

	ld (Puntero_objeto),hl

	ld hl,(Indice_Sprite_izq)								; La definición de la entidad asigna .defw a (Indice_Sprite_izq) cuando iniciamos la Variables.
	ld (Puntero_DESPLZ_izq),hl

	ret

; -----------------------------------------------------------------------------------
;
;	20/01/24
;
;

Construye_movimientos_masticados_entidad:


	ld hl,(Puntero_indice_de_almacenes) 							; Inicialmente situado en el 1er .defw del índice, Almacen_de_movimientos_masticados_1.
	call Extrae_address

	ld (Puntero_de_almacen_de_mov_masticados),hl 					; $c9e6 es la dirección del 1er almacén de mov. masticados. (Puntero_de_almacen_de_mov_masticados) es el puntero que se irá desplazando por el almacén de movimientos masticados_
; 																	; _para ir creando la coreografía de este (Tipo) de entidad.
	push hl


	call Actualiza_Puntero_de_almacen_de_mov_masticados 			; Actualizamos (Puntero_de_almacen_de_mov_masticados) e incrementa_
;																	; _ el (Contador_de_mov_masticados).

	call Inicia_Puntero_objeto										; Inicializa (Puntero_DESPLZ_der) y (Puntero_DESPLZ_izq).
;																	; Inicializa (Puntero_objeto) en función de la (Posicion_inicio) de la entidad.

	call Recompone_posicion_inicio


1 call Draw

; ****************************************************************************
; ****************************************************************************
; ****************************************************************************
; ****************************************************************************
; ****************************************************************************
; ****************************************************************************
; ****************************************************************************
; ****************************************************************************

;	Depurador_de_danzas_v01	;	--- macro ---

; ****************************************************************************
; ****************************************************************************
; ****************************************************************************
; ****************************************************************************
; ****************************************************************************
; ****************************************************************************
; ****************************************************************************
; ****************************************************************************

	call Codifica_Puntero_de_impresion
	call Guarda_movimiento_masticado
	call Movimiento

	ld a,(Ctrl_3)													; El bit1 de (Ctrl_3) a "1" indica que hemos completado todo el patrón de movimiento_
	bit 1,a 														; _ que corresponde a esta entidad.
	jr z,1B

	xor a
	ld (Sprite_completo),a

; Hemos completado un ^ Almacén_de_mov_masticados ^.
; Vamos a asignar una dirección de comienzo al almacén siguiente.

	call Prepara_nuevo_almacen 										; DE contiene (Puntero_de_almacen_de_mov_masticados).

;	Hemos completado el almacén de movimientos masticados de la entidad. 
;	Reinicializamos (Puntero_de_almacen_de_mov_masticados).

	pop hl 															; Recuperamos la dirección inicial de (Puntero_de_almacen_de_mov_masticados).

	ld (Puntero_de_almacen_de_mov_masticados),hl

; Guardamos el nº total de movimientos masticados de esta entidad en su (Contador_general_de_mov_masticados). 

	call Situa_en_contador_general_de_mov_masticados

; HL apunta al 1er byte del 1er (Contador_general_de_mov_masticados) vacío.
; Guardamos (Contador_de_mov_masticados) en el (Contador_general_de_mov_masticados) de esta entidad.

	ld bc,(Contador_de_mov_masticados)

	ld (hl),c
	inc hl
	ld (hl),b

	ret

; --------------------------------------------------------------------------------------------------------------
;
;	13/9/26
;
;	INPUTS: HL a de contener (Puntero_de_almacen_de_mov_masticados).

Actualiza_Puntero_de_almacen_de_mov_masticados:

	ld hl,(Puntero_de_almacen_de_mov_masticados)

	inc hl
	inc hl
	inc hl
	inc hl

	ld (Puntero_de_almacen_de_mov_masticados),hl

	ret

; -----------------------------------------------------------------------------------
;
;	2/9/26
;
;	Guarda el "movimiento_masticado" en el {Almacen_de_movimientos_masticados} de la entidad.
;	Actualiza el (Puntero_de_almacen_de_mov_masticados) tras el guardado.

Guarda_movimiento_masticado:

	ld (Stack),sp
	ld sp,(Puntero_de_almacen_de_mov_masticados)					; Guardamos el movimiento masticado en el almacén.

	push ix 														; Pushea el Puntero_de_impresión, (1er scanline).
	push iy 														; Pushea Puntero_objeto.

	ld sp,(Stack)

	ld hl,(Contador_de_mov_masticados)								; Incrementa en una unidad el (Contador_de_mov_masticados).
	inc hl
	ld (Contador_de_mov_masticados),hl

	call Actualiza_Puntero_de_almacen_de_mov_masticados 			; Actualizamos (Puntero_de_almacen_de_mov_masticados) e incrementa_
;																	; _ el (Contador_de_mov_masticados).
	ret

; ---------------------------------------------------------------------
;
;	15/4/25

Prepara_nuevo_almacen:

	ld hl,(Puntero_de_almacen_de_mov_masticados)

	dec hl
	dec hl

	ex de,hl

	ld hl,(Puntero_indice_de_almacenes)
	inc hl
	inc hl
	ld (Puntero_indice_de_almacenes),hl

	ld (hl),e
	inc hl
	ld (hl),d

	ret

; ----------------------------------------------------------------------
;
;   14/4/25
;
;   Sitúa HL en el .defw del 1er (Contador_general_de_mov_masticados) vacío.
;

Situa_en_contador_general_de_mov_masticados:

;   Sitúa en la 1ª de las tres variables.

	ld hl,Contador_general_de_mov_masticados_1

1 ld a,(hl)
	and a
	ret z

;	Avanzamos a la siguiente si esta ya contiene una cantidad.

	inc hl
	inc hl

	jr 1B

; --------------------------------------------------------------------------------------------------------------
;
;	2/7/26
;
;	En 1er lugar identificamos si existe .db de CTRL, ($00).
;	Al .db de CTRL $00 le seguirá otro .db indicando el nº de .defw que compartirán nº aleatorio. 
;
;	El siguiente .defw indica:
;
;	Byte alto: Límite superior que puede tener como máximo nuestro nº rnd.
;	Byte bajo: Límite inferior que puede tener como mínimo nuestro nº rnd.
;
;	Los sucesivos .defw indican la dirección o direcciones de memoria correspondientes donde se almacenará el nº aleatorio.
;	
;	Tabla_Random_Entidad_tipo_1

;	defw $0f01
;	defw Random_2_1_15

;	db 0,1
;	defw $0f01
;	defw Random_3_1_15	;	Igual
;	defw Random_4_1_15	;	Igual

;	defw 0

Aplica_rnd_al_baile:

	call RND_ini

	xor a

2 ex af,af 															; Digito de control en A'. Inicialmente "0".

; 	digit ctrl ??
;   Yes if "$00".
;	HL se encuentra en el 1er .db de la Tabla_Random de la entidad correspondiente.	

	ld a,(hl)
	and a
	jr nz,1F 														; NZ indica que este .defw contiene límites. El próximo nº RND que vamos a obtener sólo se introducirá en una unica dirección de memoria.

; Almacenamos en A' el nº de direcciones que compartiran nº RND y sitúamos HL en el .defw que indica los límites.

	inc hl

	ld a,(hl)
	and a
	ret z

	ex af,af

	inc hl 															; Sitúa HL en el defw que define los límites.
	ld a,(hl)

1 call Load_limits_and_place_registers
	call Get_RND
	call Filtra_RND

;	Introducimos nº rnd filtrado.

3 ld (hl),a

	ex de,hl 														; Siguiente .defw de la Tabla_Random en HL.

;	Consulta dígito de control. Z pasamos a otro nº y otra dirección de memoria.

	ex af,af
	jr z,2B

;	Siguiente dirección con el mismo nº RND.

	dec a
	ex af,af

	call Extrae_address

	inc de
	inc de

	jr 3B

; ----- ----- -----
;
;	HL' será el puntero que se irá desplazando por los distintos nº aleatorios.
;	Comenzamos por el último, (Numeros_aleatorios+6).
;	B actúa como contador, (7 nº aleatorios).	

RND_ini:

	exx

	ld hl,Numeros_aleatorios_baile+6                        		; HL apunta al 7° n° aleatorio de baile.
	ld b,7

	exx

	ret

; ----- ----- -----
;
;	Extrae el nº aleatorio, decrementa el contador de nº RND, (B) y actualiza el puntero HL' situándolo en el siguiente nº.
;	Inicializamos HL y B cuando hemos terminado de introducir todos los nº., (call RND_ini).
;		

Get_RND:

	exx

	ld a,(hl)
	djnz 1F

	exx

	call RND_ini

	ret

1 dec hl

	exx

	ret

Filtra_RND:

	and %00111100													; Convertimos el byte, (RND), en Nibble, valores comprendidos entre (0-15).

	srl a
	srl a  															; % 00001111, nº RND (0-15).

	cp b
	ret z 															; RET, nºrnd = Límite sup.

	jr c,1F 														; Estamos por debajo del límite sup. Hemos de comprobar el límite inf.

;	El n° aleatorio está por encima del límite superior. El n° RND adoptará el valor del límite sup.

	ld a,b 															; RET, nº rnd = Límite sup.

	ret

;	Comprobamos el límite inferior.

1 cp c
	ret z 															; RET, nº rnd = Límite inf.

	ret nc 															; RET, nº rnd dentro de los límites.

	ld a,c 															; RET, nº rnd = Límite inf.

	ret

; ----- ----- -----
;
;	2/7/26
;
;	OUTPUT:
;
;	Límites que tendrá este nº RND en BC.
;	B contiene lím.sup. y C contiene límite inf.
;
;	Sitúa HL en la dirección de memoria donde introduciremos el nº aleatorio, (que estará acotado por los límites).
;	DE apunta al siguiente .defw de la Tabla_RANDOM del tipo de entidad correspondiente.

Load_limits_and_place_registers:

	ld c,a

	inc hl
	ld b,(hl)

	inc hl

	call Extrae_address

	inc de
	inc de

	ret

;---------------------------------------------------------------------------------------------------------------
;
;   17/11/26
;
;	Inicializa cualquier nivel del juego.
;	
;	Nivel_x db $f0,$0a,$70,$70 						
;
;												; 1er byte: Define el valor inicial de (Max_time_to_appear_entities).
;												; 2º byte: Define el valor de (Decrease_top_time_entities).
;												; 3er byte: Valor inicial de (Min_time_to_appear_entities).
; 												; 4º byte: Valor inicial de (CLOCK_disparos_de_entidades).
;	db 5 										; Nº de entidades que tiene el nivel.
;
;	db 1,2,3,2,1 								; Clases de entidades. (Irán apareciendo por este orden).
;
;	---------------------------------------------------------------------------------------------
;
;	MODIFY: A,HL,BC y DE.
;
;	OUTPUT: Inicializa las siguientes variables de nivel: (Max_time_to_appear_entities).
;                                   					  (Decrease_top_time_entities).
;	                                                      (Min_time_to_appear_entities).				   
; 														  (CLOCK_disparos_de_entidades).
; 														  (Repone_CLOCK_disparos).
; 														  (Numero_de_entidades).
; 														  (Puntero_unidades_grandes).
; 														  (Puntero_decenas_grandes).
; 	 													  (Puntero_de_entidades).													  
;
;
;					B contiene (Numero_de_entidades).
;					C contiene el (Tipo) de la 1ª entidad del nivel.



Inicializa_Nivel:

; Actualiza (Puntero_indice_NIVELES).

	ld hl,(Puntero_indice_NIVELES) 									; Inicialmente situado en el 1er puntero del índice de niveles, (defw Nivel_1).
	call Extrae_address   						 					; Sitúa HL en el 1er byte que define: (Max_time_to_appear_entities).

	ld a,(hl)
	ld (Max_time_to_appear_entities),a 								; Valor máximo que tarda una entidad en aparecer en pantalla.

	inc hl

	ld a,(hl)
	ld (Decrease_top_time_entities),a 								; Cada vez que aparece una nueva entidad decrementa (Max_time_to_appear_entities) con el valor de esta variable.

	inc hl

	ld a,(hl)
	ld (Min_time_to_appear_entities),a 								; Valor mínimo que tarda una entidad en aparecer en pantalla.

	inc hl

	ld a,(hl)
	ld (CLOCK_disparos_de_entidades),a 								; Habilita el permiso de disparo a las entidades cuando este contador llega a "0".
	ld (Repone_CLOCK_disparos),a 									; Repone a su valor inicial el contador (CLOCK_disparos_de_entidades) cuando llega a "0". 

	inc hl 

	ld a,(hl)
	ld (Numero_de_entidades),a					 					; Nº total de entidades maliciosas que contiene el nivel.
	ld b,a

;	Convertimos (Numero_de_entidades) a sistema DECIMAL para poder representarlo en pantalla.

	call Num_de_entidades_a_decimal									
;																				
	inc hl

	ld (Puntero_de_entidades),hl									; Inicializa (Puntero_de_entidades), .defw que define el (Tipo) de la 1ª entidad del Nivel.
	ld c,(hl)													

	ret 										 

; ------------------------------------------------------------------------------------------------------------------------
;
;	20/12/26
;
;	La rutina comprueba si ya se ha "generado" una Caja_Master con esta (Clase) de entidad.
;	Si no es así, sitúa el registro HL en el 1er byte, (Clase) de la siguiente Caja_Master vacía de las TRES existente.
;
;	MODIFY: AF, HL y DE.

;	INPUT: A, A' y C contienen la (Clase) de la entidad.
;		   (B) contiene el nº de entidades que tiene el nivel.
;

;	OUTPUT: Flag Z activo:
;				   (A) = "0"     .....   Indica que tenemos que generar los movimientos masticados de esta (Clase) de entidad.
;	 			   (A) = "1,2,3, .....   Indica que esta Caja_Master ya está iniciada con esta (Clase) de entidad.

Situa_en_Caja_Master:

	ld hl,Indice_de_cajas_master
	ld (Puntero_indice_master),hl 									; Ahora (Puntero_indice_master) contiene el 1er puntero del índice, (apunta a la 1a Caja_Master).

1 call Extrae_address
	cp (hl) 																							
	ret z 															; RET Z. Indica que esta Caja_Master ya está iniciada con una entidad de esta (Clase).

; 	Esta Caja_Master no contiene una entidad de esta misma (Clase).
;	Comprobamos si la caja está vacía. RET si es así.

	xor a

	inc (hl)
	dec (hl)

	ret z 															; RET. Flag Z y A="$00". Indica que esta Caja_Master está vacía. Hay que generar los movimientos_
; 																	; _masticados de esta (Clase) de entidad.

; Caja_Master iniciada con otra (Clase) de entidad.
; Saltamos a la siguiente:

	ld a,c 		

	inc de
	inc de 	

	ld (Puntero_indice_master),de

	ex de,hl 														; Esta caja está iniciada con otra (Clase) de entidad.

	jr 1B

; -------------------------------------------------------------------------------------------------
;
;	10/9/26
;
;	Busca en las tres Cajas_Master una entidad de la (Clase) que contiene el registro A_
;	_para completar las Cajas_de_entidades.
;
;	INPUT: A contiene la (Clase) de entidad.

Obtiene_datos_de_Caja_Master:

	ld hl,Indice_de_cajas_master	
	ld (Puntero_indice_master),hl

1 call Extrae_address
	cp (hl) 																							
	ret z 															; RET pues esta Caja_Master es de la (Clase) que necesitamos.

	inc de
	inc de

	ld (Puntero_indice_master),de
	ex de,hl 																						

	jr 1B

; -----------------------------------------------------------
;
;	7/3/25

;	INPUTS: A contiene el (Tipo) de la entidad que estamos iniciando.

Situa_en_Tabla_Random:

	call Calcula_salto_en_BC

	ld hl,Indice_de_tablas_Random
	and a
	adc hl,bc
	ld (Puntero_tabla_Random),hl

	call Extrae_address

	ret

; -----------------------------------------------------------
;
;	23/12/26
;
;	Sub. [Prepara_Cajas_Master].
;


Situa_Puntero_indice_mov:

	jr $

	ld a,(Tipo)
	ld c,a

	call Calcula_salto_en_BC	; v2. Ok.

	ld hl,Indice_de_mov_segun_tipo_de_entidad
	and a
	adc hl,bc

	call Extrae_address

; 	Hay que seleccionar una "danza izq. o derecha", dependiendo del lado de la pantalla desde el que se inicia la entidad.

; 	Seleccionamos Danza.

	ld a,(Posicion_inicio)
	and $1f
	cp $10
	jr c,1F

	inc hl
	inc hl

1 call Extrae_address
	ld (Puntero_indice_mov),hl

	ret

;---------------------------------------------------------------------------------------------------------------
;
;   13/9/26
;
;	Esta rutina se encarga de prepara todas las cajas de entidades. Cuando comienza un nivel han de estar todas completas.


Prepara_Cajas_de_Entidades:

; Preparamos los punteros de las cajas de entidades:

	call Inicia_punteros_de_cajas									; Situa (Puntero_store_caja) en el 1er .db de la 1ª caja del índice de entidades.
;																	; Situa (Puntero_restore_caja) en el 1er .db de la 2ª caja del índice de cajas de entidades.
	call Inicializa_Numero_parcial_de_entidades						; Actualiza (Numero_de_entidades) y (Numero_parcial_de_entidades).

	ld hl,(Puntero_de_entidades)									; (Puntero_de_entidades) contiene la dirección de mem. donde se encuentra la (Clase) de la 1ª entidad del nivel.

; En este punto:

;
; HL está situado en el 1er .db del Nivel que indica la `Clase´ de entidad a volcar en la 1ª caja de entidades.
; B contiene (Numero_parcial_de_entidades).

1 push bc 															; Push (Numero_parcial_de_entidades).

	ld a,(hl)

	call Obtiene_datos_de_Caja_Master								; HL apunta al 1er .db, (Tipo) de la "Caja Master" correspondiente al (Tipo) de entidad.

	ld de,(Puntero_store_caja)										; DE apunta al 1er .db de la "Caja de entidades" en curso.

	push de
	pop ix 															; ! A partir de ahora IX apunta al 1er .db (Tipo) de la entidad, (caja de entidades correspondiente).

	ld bc,12
	ldir															; Caja de entidades completa. HL apuntará ahora al 1er .db de la siguiente caja "Master".

;																	; DE apunta ahora al 1er .db de la siguiente caja de entidades.

	call Scanlines_generator

;	Borramos las variables DRAW que hemos utilizado para preparar la Tabla_de_pintado y los scanlines_
;	_en el álbum_de_pintado.

; Variables DRAW utilizadas:

;	(Columnas).
;	(Puntero_de_impresion).
;	(Coordenada_X).
;	(Coordenada_Y).

	ld hl,0
	ld (Coordenada_X),hl
	ld (Puntero_de_impresion),hl
	ld (Columnas),hl 												; También limpia (Sprite_completo).

	call Incrementa_punteros_de_cajas

; Siguiente entidad del Nivel.

	ld hl,(Puntero_de_entidades)									; (Clase) de la siguiente entidad del nivel.
	inc hl
	ld (Puntero_de_entidades),hl

	pop bc 															; Recuperamos (Numero_parcial_de_entidades), (nº de cajas que vamos a rellenar)

	djnz 1B

	ret

; -------------------------------------------------------------------------------------------------------------------
;
;	27/5/24
;
;	Inicia,genera mov. masticados y sitúa en el centro de la pantalla a Amadeus.
;

; 	Cargamos la definición de Amadeus en DRAW.
;	Nos situamos en el 1er .db, (Tipo), de la definición de Amadeus.

Inicia_Amadeus:

	ld hl,Definicion_Amadeus
	call Definicion_de_entidad_a_Variables						; Vuelca los datos de la definición de Amadeus en DRAW.

	ld hl,Almacen_de_movimientos_masticados_Amadeus
	ld (Puntero_de_almacen_de_mov_masticados),hl	

;	Inicializamos los perfiles de velocidad antes de crear la danza de Amadeus.
;	(Vel_left), (Vel_right), (Vel_up) y (Vel_down) a "1".

	ld hl,257
	ld (Vel_left),hl
	ld (Vel_up),hl

Construye_movimientos_masticados_Amadeus

	ld hl,(Puntero_de_almacen_de_mov_masticados)					; Guardamos en la pila la dirección inicial del puntero, (para reiniciarlo más tarde).
	call Actualiza_Puntero_de_almacen_de_mov_masticados 			; Actualizamos (Puntero_de_almacen_de_mov_masticados) e incrementa_
;																	; _ el (Contador_de_mov_masticados).
	call Inicia_Puntero_objeto										; Inicializa (Puntero_DESPLZ_der) y (Puntero_DESPLZ_izq).
;																	; Inicializa (Puntero_objeto) en función de la (Posicion_inicio) de la entidad.

; Generamos movimientos masticados de Amadeus.

	ld hl,Ctrl_0
	set 6,(hl) 														; Indica a Mov_right que se están generando los movimientos masticados de Amadeus.

	ld b,121														; $0079, 121d.

1 push bc
	call Draw

;	Posicion_actual ..... Puntero_de_impresion

;	$50c1					$50c0

	call Guarda_movimiento_masticado 								; PUSH IX, (Puntero_de_impresion) / PUSH IY, (Puntero_objeto).

	call Mov_right
	call Mov_right													; Amadeus se mueve x2 pixel.

	pop bc
	djnz 1B

	ld hl,Ctrl_0
	res 6,(hl)

; Todos los movimientos masticados de Amadeus se han creado.

;	(Contador_de_mov_masticados) de Amadeus ="$0079", 121d movimientos en total. Amadeus se encuentra ahora en el extremo derecho de la pantalla.
;	Ahora hay que modificar la posición del (Puntero_de_almacen_de_mov_masticados), (está 4 posiciones de memoria adelantado para seguir creando desplazamientos).

	ld hl,(Puntero_de_almacen_de_mov_masticados)
	ld bc,8
	and a
	sbc hl,bc
	ld (Puntero_de_almacen_de_mov_masticados),hl

	ret

; ---------------------------------------------------------------------
;
;	21/12/26
;
;	Sub. [Prepara_Cajas_Master].
;
;	Nos situamos en el 1er .db de datos de la definición de este (Tipo) de entidad.
;
;	INPUT: C contiene la (Clase) de la entidad para la que estamos generando esta Caja_Master.

Definicion_segun_tipo: 											

	call Calcula_salto_en_BC	; v2. Ok.							; Calcula el salto para situarnos en el puntero correcto del [Indice_de_definiciones_de_entidades].

	ld hl,Indice_de_definiciones_de_entidades

	and a

	adc hl,bc

	call Extrae_address   

	ld (Entity_definition_data_pointer),hl 							; HL está situado en el 1er byte de los .db que definen este (Tipo) de entidad.

	ret

; ---------------------------------------------------------------------
;
;	13/9/26
;
;	Actualiza el (Contador_de_mov_masticados) de la entidad.

Decrementa_Contador_de_mov_masticados:

	ld l,(ix+8)
	ld h,(ix+9)

	dec hl

	ld (ix+8),l
	ld (ix+9),h

	ret

; ---------------------------------------------------------------------
;
;	10/9/26

Reinicia_entidad_maliciosa:

	ld a,(ix+00)

;	(Clase) de la entidad en A.
;	Hemos completado todos los movimientos masticados de la entidad.
;	Inicializamos el contador de mov_masticados de la Caja_Master correspondiente.

	call Obtiene_datos_de_Caja_Master

;	En este punto:
;
;	HL apunta al 1er .db de la CAJA MASTER correspondiente.
;	IX apunta al 1er .db de la CAJA DE ENTIDADES correspondiente.

;	Inicializamos (Puntero_de_almacen_de_mov_masticados) y (Contador_de_mov_masticados).

	ld bc,6

	and a
	adc hl,bc

	call Extrae_address

	ld (ix+6),l
	ld (ix+7),h 								; (Puntero_de_almacen_de_mov_masticados) inicializado en la caja correspondiente.

	inc de
	inc de

	ex de,hl

	call Extrae_address

	inc hl 																		;	(Contador_de_mov_masticados)+1. Cuando regresemos, [Take_movement] le restará una unidad.

	ld (ix+8),l
	ld (ix+9),h

;	El formato: FBPPPIII (Flash, Brillo, Papel, Tinta).
;
;	COLORES: 0 ..... NEGRO
;    		 1 ..... AZUL 
; 			 2 ..... ROJO  ..... "20".
;			 3 ..... MAGENTA .... "10".
; 			 4 ..... VERDE ..... 
; 			 5 ..... CIAN ..... "8".
;			 6 ..... AMARILLO ..... "4".
; 			 7 ..... BLANCO
;

; Incrementa (Contador_de_vueltas)x2. 
; (Velocidad) de la entidad será: (Contador_de_vueltas)/4.

;	1ª vuelta: (Contador_de_vueltas)="$02" --- (Velocidad)="0".
;	2ª vuelta: 	""	""	""	""	""  ="$04" ---   ""	 ""	  ="1".
;	3ª vuelta: 	""	""	""	""	""  ="$08" ---   ""	 ""	  ="2".
;	4ª vuelta: 	""	""	""	""	""  ="$10" ---   ""	 ""	  ="4".
;	5ª vuelta: 	""	""	""	""	""  ="$20" ---   ""	 ""	  ="8".   

	sla (ix+2)														; sla x2 (Contador_de_vueltas). Inicialmente es "1".

	ld a,(ix+2)   													; ld a,(Contador_de_vueltas)
	sra a
	sra a

	ld (ix+10),a 													; ld (Velocidad),a
	and a

; Attr. 

; A contiene (Velocidad).

	call nz, Define_attr 											; No modificamos attr. si no hay cambio de velocidad.

; Límitador. 

	ld a,$40
	cp (ix+2)
	jr z,1F

	xor a															; Siempre salimos de esta rutina con un "Z".

	ret


;	Limita el valor de (Contador_de_vueltas) a "$40" y de (Velocidad) a "$08".

1 sra (ix+2)
	sra (ix+10)

	xor a															; Siempre salimos de esta rutina con un "Z".

	ret

; ----- ----- ----- ----- -----
;
;	10/9/26
;
;	Define (Attr) en función de la (Velocidad).
;

Define_attr:

	dec a
	jr z,Amarillo
	inc a

	cp 2
	jr z,Blanco

	cp 4
	jr z,Magenta

Rojo ld a,%01000010	
	jr 2F

Magenta ld a,%01000011
	jr 2F

Blanco ld a,%01000111
	jr 2F

Amarillo ld a,%01000110

2 ld (ix+11),a

	ret

;	------------------------------------------------------------------------------------
;
;	21/12/26
;
;	Sub. [Definicion_segun_tipo].
;
;	INPUTS:	C contiene la (Clase)) de la entidad.
;
;	MODIFY: BC
;
;	Esta pequeña sub-rutina carga BC con 0,2,4,6,8 ... en función de la (Clase) de entidad: (1,2,3,4,...). 
;	Calcula "el salto" para situarnos en los DATOS que definen este (Tipo) de entidad según su (Clase).

Calcula_salto_en_BC:

	sla c										

	dec c
	dec c 															; (Clase)*2-2.

	ld b,0 										

	ret

; ----------------------------------------------------------------------------------------------------------
;
;	22/12/26
;
; 	Sub. [Prepara_Cajas_Master].

;	Introduce los bytes que definen el Tipo de entidad en sus respectivas variables para procesar sus movimientos.
;
;	INPUTS: HL apunta al 1º de los bytes que definen este (Tipo) de entidad.
;			
;	MODIFY: HL,DE y BC


Definicion_de_entidad_a_Variables:

	ld de,Tipo
	ld bc,9
	ldir

	ret

; ----------------------------------------------------------------------------------------------------------
;
;	7/7/26
;

Parametros_de_Variables_a_Caja_Master:

	ld hl,Variables
	ld bc,12
	ldir													 

	ret

;---------------------------------------------------------------------------------------------------------------
;
;	13/9/26
;
;	INICIALIZA (Numero_parcial_de_entidades).
;
;	Si el nº total de entidades del nivel, (Numero_de_entidades) > 6, (Numero_parcial_de_entidades)="6".
;	Si el nº total de entidades del nivel, (Numero_de_entidades) < 6, (Numero_parcial_de_entidades)=(Numero_de_entidades).

;	OUTPUT: B contiene (Numero_parcial_de_entidades). Nº de cajas que vamos a preparar o rellenar.
;			- Actualiza (Numero_de_entidades).

;	MODIFICA: A y B. 

;> Aumentaremos el nº de entidades en pantalla !!!!!!!!!!!!!!!!!!!!!!!!!!
;> !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!

Inicializa_Numero_parcial_de_entidades 

	ld a,(Numero_de_entidades)										; Nº TOTAL de las entidades del NIVEL.
	cp 4												 			; "5" es el nº total de cajas de entidades de las que disponemos.
	jr c,1F
	jr z,1F

; El nº de entidades es superior al que cabe en las cajas DRAW.
; Actualizamos variables.

	sub 4
	ld (Numero_de_entidades),a

	ld a,4
	ld (Numero_parcial_de_entidades),a

	ld b,a

	ret

; El nº total de entidades no supera el nº de cajas de entidades. 
; (Numero_de_entidades)="0".

1 ld (Numero_parcial_de_entidades),a
	ld b,a

	xor a
	ld (Numero_de_entidades),a

	ret

;---------------------------------------------------------------------------------------------------------------
;
;	17/11/26
;
;	Convierte el valor hexadecimal de (Numero_de_entidades) en un valor decimal que almacenaremos en DOS variables:
;
;   (UNIDADES_Marcador_decimal_de_entidades)
;	(DECENAS_Marcador_decimal_de_entidades)
;
;	Utilizaremos estas variables para construir el marcador decimal de dos dígitos que muestra el nº de entidades_
;	_ que quedan por eliminar para completar el nivel.
;
;	INPUTS: (A) Contiene (Numero_de_entidades).
;
;	MODIFY: AF, HL, BC, (UNIDADES_Marcador_decimal_de_entidades), (DECENAS_Marcador_decimal_de_entidades).
;
;	OUTPUT: Actualiza las variables: (UNIDADES_Marcador_decimal_de_entidades) y (DECENAS_Marcador_decimal_de_entidades).



Num_de_entidades_a_decimal:

	push hl
	push bc 											; Hay tres llamadas a esta rutina: La primera desde [Inicializa_Nivel], cuando iniciamos el marcador,_	
; 														; _ (antes de empezar la partida) y las DOS restantes desde [Genera_explosion], (cada vez que eliminamos_
; 														; _ a una entidad).
;
;														; Guardamos los registros BC y HL dentro de la rutina para ahorrarnos PUSH y POP.									

	ld hl,UNIDADES_Marcador_decimal_de_entidades
	ld b,9
	ld c,0 												; (C) actúa como contador de decenas.

2 cp b

	jr z,1F
	jr c,1F 											; Si (Numero_de_entidades) es < "9" volcamos resultado en las variables.

;	(Numero_de_entidades) es > "9".
;	Descontamos una decena y aumentamos el contador de decenas, (C).

	sub 10

	inc c

	jr 2B 												; Return to compare with "9".

;	Volcamos resultado en variables:

1 ld (hl),a

	inc hl

	ld (hl),c

;	Inicializa los punteros de dígitos.

;	Unidades:

	call Situa_en_indice_de_digitos_grandes 			
	call Extrae_address
	ld (Puntero_unidades_grandes),hl

;	Decenas:

	ld a,c

	call Situa_en_indice_de_digitos_grandes
	call Extrae_address
	ld (Puntero_decenas_grandes),hl

	pop bc
	pop hl

	ret

; ---------------------------------

Situa_en_indice_de_digitos_grandes: 					; Subrutina de [Num_de_entidades_a_decimal].

	and a 												; Identifica si las unidades son "0".
	ld b,a

	ld hl,Index_big_numbers

	ret z

;	Bucle que nos sitúa en el puntero apropiado del índice.

1 inc hl
	inc hl

	djnz 1B

	ret






