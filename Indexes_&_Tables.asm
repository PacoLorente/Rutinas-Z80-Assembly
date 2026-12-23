Tabla_de_conversion_KEYCODE_ASCII_CODE:

    defm "B"
    defm "H"
    defm "Y"
    defm "6"
    defm "5"
    defm "T"
    defm "G"
    defm "V"

    defm "N"
    defm "J"
    defm "U"
    defm "7"
    defm "4"
    defm "R"
    defm "F"
    defm "C"

    defm "M"
    defm "K"
    defm "I"
    defm "8"
    defm "3"
    defm "E"
    defm "D"
    defm "X"

    db $18													; SYMBOL SHIFT no dispone de código ASCII.
    defm "L"
    defm "O"
    defm "9"
    defm "2"
    defm "W"
    defm "S"
    defm "Z"

    db $20 													; SPACE ASCII CODE.
    db $21 													; ENTER ASCII CODE.
    defm "P"
    defm "0"
    defm "1"
    defm "Q"
    defm "A"
	db $27 													; CAPS SHIFT no dispone de código ASCII.

; ---------- ---------- ---------- ---------- ----------
; ---------- ---------- ---------- ---------- ----------
; ---------- ---------- ---------- ---------- ----------

; Index and table. DEFINE MENU.

Define_menu_index_parameters:

	defw Left_key_parameters
	defw Right_key_parameters
	defw Fire_key_parameters
	defw Shield_key_parameters
	defw 0


Left_key_parameters: defw b1                                ; Cadena de texto: "LEFT".
    defw Line_12 + 12                                       ; Dirección de pantalla, Fila 12, columna 12.
    defw Move_LEFT
    defw Move_LEFT_ASCII_CODE
    db 4                                                    ; N° de espacios.
    db 4                                                    ; N° de chars. "LEFT".

Right_key_parameters: defw b2                               ; Cadena de texto: "RIGHT".
    defw Line_14 + 12                                       ; Dirección de pantalla, Fila 14, columna 12.
    defw Move_RIGHT
    defw Move_RIGHT_ASCII_CODE
    db 3                                                    ; SPACES.
    db 5                                                    ; N° de chars. que forman la cadena "RIGHT".

Fire_key_parameters: defw b3                                ; Cadena de texto: "FIRE".
    defw Line_16 + 12                                       ; Dirección de pantalla, Fila 14, columna 12.
    defw Move_FIRE
    defw Move_FIRE_ASCII_CODE
    db 4                                                    ; SPACES.
    db 4                                                    ; N° de chars. que forman la cadena "FIRE".

Shield_key_parameters: defw b4                              ; Cadena de texto: "SHIELD".
    defw Line_18 + 12                                       ; Dirección de pantalla, Fila 14, columna 12.
    defw Move_SHIELD
    defw Move_SHIELD_ASCII_CODE
    db 2                                                    ; SPACES.
    db 6                                                    ; N° de chars. que forman la cadena "FIRE".

; ---------- ---------- ---------- ---------- ----------
; ---------- ---------- ---------- ---------- ----------
; ---------- ---------- ---------- ---------- ----------

;   Index and notes. GAME OVER NOISE.

Game_over_noise_index:

	defw Note_1x
	defw Note_2x
	defw Note_1x
	defw Note_2x
	defw Note_1x
	defw Note_2x
	defw Note_1x
	defw Note_2x
	defw Note_1x
	defw Note_2x
	defw 0

Note_1x:

	defw $0020
	defw $0100
	defw $0000

Note_2x:

	defw $0020
	defw $0000
	defw $0020

; --------------------------------------------------------------------------------------------------------------

Tabla_marcador_de_vidas:

; (Puntero_de_impresion), (Puntero_objeto).

	defw Vida_1,Amadeus
	defw Vida_2,Amadeus_Fb
	defw Vida_3,Amadeus

Tabla_marcador_de_escudos:

	defw Escudo_1,Escudo_00,$0201
	defw Escudo_2,Escudo_00_Fb,$0301
	defw Escudo_3,Escudo_00,$0201

; --------------------------------------------------------------------------------------------------------------

Msg_level_index:

    defw Msg_1
    defw Msg_2
    defw Msg_3
;   defw Msg_4

    defw 0
    defw 0

Msg_1 db 8,5                                    ; El 1er .db indica que sumamos +8 columnas a la dirección donde se imprimen los mensajes: $4826.
    defm "FLIES",0

Msg_2 db 8,5                                    ; El 1er .db indica que sumamos +8 columnas a la dirección donde se imprimen los mensajes: $4826.
    defm "UFOS",0

Msg_3 db 4,12
    defm "FLIES & UFOS",0

; --------------------------------------------------------------------------------------------------------------

Index_big_numbers:

    DEFW Cero
    DEFW Uno
    DEFW Dos
    DEFW Tres
    DEFW Cuatro
    DEFW Cinco
    DEFW Seis
    DEFW Siete
    DEFW Ocho
    DEFW Nueve

; --------------------------------------------------------------------------------------------------------------
; --------------------------------------------------------------------------------------------------------------
; --------------------------------------------------------------------------------------------------------------
; --------------------------------------------------------------------------------------------------------------
; --------------------------------------------------------------------------------------------------------------

; LEVELS.

Indice_de_niveles:

    defw Nivel_1 
    defw Nivel_2
    defw Nivel_3
;   defw Nivel_4

;   ...
;   ...
;   + Niveles ...

    defw 0
;   defw 0

; --------------------------------------------------------------------------------------------------------------
; --------------------------------------------------------------------------------------------------------------
; --------------------------------------------------------------------------------------------------------------
; --------------------------------------------------------------------------------------------------------------
; --------------------------------------------------------------------------------------------------------------

; SCORE.

Tabla_de_puntuacion:

	db 20
	db 30
	db 40
	db 50
	db 60

Indice_de_digitos_score:

    DEFW    Cero_Score
    DEFW    Uno_Score
    DEFW    Dos_Score
    DEFW    Tres_Score
    DEFW    Cuatro_Score
    DEFW    Cinco_Score
    DEFW    Seis_Score
    DEFW    Siete_Score
    DEFW    Ocho_Score
    DEFW    Nueve_Score

; --------------------------------------------------------------------------------------------------------------
; --------------------------------------------------------------------------------------------------------------
; --------------------------------------------------------------------------------------------------------------
; --------------------------------------------------------------------------------------------------------------
; --------------------------------------------------------------------------------------------------------------

; ENTIDADES.

Indice_de_definiciones_de_entidades:

	defw Entidad_Tipo_Badsat 						; (Clase) 1,2 y 3
    defw Entidad_Tipo_Badsat
	defw Entidad_Tipo_Badsat

	defw Entidad_Tipo_Badplate 						; (Clase) 4,5 y 6
    defw Entidad_Tipo_Badplate
    defw Entidad_Tipo_Badplate


; Entidades (Tipo) BADSAT. (Satélites poseidos).
; (Clase)s: 1,2 y 3

Entidad_Tipo_Badsat:

	db $81,2,2		                				; (Tipo) / (Filas) / (Columns).
	db 2											; (Contador_de_vueltas). "2": Sólo una vuelta lenta. "1" Dos vueltas lentas.
	defw Indice_Badsat_der							; (Indice_Sprite_der).
	defw Indice_Badsat_izq							; (Indice_Sprite_izq).
	db %01000100 									; (Attr).

; Entidades (Tipo) BADPLATE. (Platillos volantes).
; (Clase)s: 4 y 5

Entidad_Tipo_Badplate:

	db $82,2,2						                ; (Tipo) / (Filas) / (Columns).
	db 2											; (Contador_de_vueltas). "2": Sólo una vuelta lenta. "1" Dos vueltas lentas.
	defw Indice_Badplate_der						; (Indice_Sprite_der).
	defw Indice_Badplate_izq						; (Indice_Sprite_izq).
	db %01000100 									; (Attr).

;	Definición de Amadeus.

Definicion_Amadeus:

	db 0,2,2		                     			; (Tipo) / (Filas) / (Columns).
	db 0
	defw Indice_Amadeus_der							; (Indice_Sprite_der).
	defw Indice_Amadeus_izq							; (Indice_Sprite_izq).
	db %01000101									; (Attr).

; ------------------------------------------------------------------------------------

Indice_de_cajas_master:

	defw Caja_master_1
	defw Caja_master_2
	defw Caja_master_3

Indice_de_cajas_de_entidades:

	defw Caja_1
	defw Caja_2
	defw Caja_3
	defw Caja_4
	defw Caja_5

;	defw Caja_6
;	defw Caja_7

	defw 0
	defw 0

; --------------------------------------------------------------------------------------------------------------
; --------------------------------------------------------------------------------------------------------------
; --------------------------------------------------------------------------------------------------------------
; --------------------------------------------------------------------------------------------------------------
; --------------------------------------------------------------------------------------------------------------

; MOVIMIENTO:

Indice_de_mov_segun_tipo_de_entidad:

	defw Indice_mov_Baile_de_BadSat											;	(Tipo)="$81"
	defw Indice_mov_Baile_de_Badplate 										;	(Tipo)="$82"
; 	defw ...
	defw 0













