; ------------------------------------------------------------------------
;
;	16/09/26
;
;	Imprime en pantalla la imagen del logo principal.
;
;	Nota: El logo principal está compuesto por varios fragmentos.
;
;	MODIFY: BC, DE y HL.


Imprime_Logo_principal:

;	Datos de entrada.

	ld hl,Direccion_Logo_principal 									; $4049,$404a,$404b ..... $5849,$584a,$584b
;																	; $4069,$406a,$406b
; 																	; $4089,$408a,$408b

	ld de,Logo_nave													; (3x24)
	ld a,%01000101													; Attr. en A. --- Bright, black paper, ink cyan.
	ld bc,$0303 													; Nº de Columnas en B y nº de Filas en C.

	push hl
	call Pinta_imagen	; v2. Ok.									; Pinta la nave.
	pop hl

;	Calculamos la dirección de pantalla de la siguiente imagen que forma el logo. ""ma"".

	call Down_File	; v2. Ok. 										; Coloca HL en la siguiente Fila.

	inc l															; Sitúa en la columna correspondiente.
	inc l
	inc l

;	Datos.

	ld de,Logo_ma													; (3x16)

;																	; $406c, $406d, $406e ..... $586c
;																	; $408c, $408d, $408e

	ld a,%01000101													; Attr. en A. --- Bright, black paper, ink cyan.
	ld bc,$0302 													; Nº de Columnas en B y nº de Filas en C.

	push hl
	call Pinta_imagen												; Pinta "ma".
	pop hl

;	Calculamos la dirección de pantalla de la siguiente imagen que forma el logo. ""ad"".

	call Up_File	; v2. Ok.  										; Coloca HL en la anterior Fila.

	inc l
	inc l
	inc l 															; Sitúa en la columna correspondiente.

;	Datos.

;								 									; $404f,$4050,$4051 ..... $584f,$5850,$5851
;																	; $406f,$4070,$4071
; 																	; $408f,$4090,$4091

	ld de,logo_ad													; (3x24)

	ld a,%01000101													; Attr. en A. --- Bright, black paper, ink cyan.
	ld bc,$0303 													; Nº de Columnas en B y nº de Filas en C.

	push hl
	call Pinta_imagen												; Pinta "ad".
	pop hl

;	Calculamos la dirección de pantalla de la siguiente imagen que forma el logo. ""eu"".

	call Down_File 													; Coloca HL en la siguiente Fila.

	inc l															; Sitúa en la columna correspondiente.
	inc l
	inc l

;	Datos.

;																	; $4072, $4073, $4074 ..... $5872, ...
;																	; $4092, $4093, $4094

	ld de,logo_eu													; (3x16)

	ld a,%01000101													; Attr. en A.
	ld bc,$0302 													; Nº de Columnas en B y nº de Filas en C.

	push hl
	call Pinta_imagen												; Pinta "eu".
	pop hl

;	Calculamos la dirección de pantalla de la siguiente imagen que forma el logo. ""us"".

	inc l															; Sitúa en la columna correspondiente.
	inc l
	inc l

;	Datos.

;																	; $4075, $4076, $4077 ..... $5875, ...
;																	; $4095, $4096, $4097

	ld de,logo_us													; (3x16)

	ld a,%01000101													; Attr. en A.
	ld bc,$0302                                                     ; Nº de Columnas en B y nº de Filas en C.

	push hl
	call Pinta_imagen												; Pinta "us".
	pop hl

	ret

; ---------------------------------------------------------------------------
;
;   9/10/26
;
;   Print "Best Score" in Main menu, (esquina inferior izquierda).
;
;   El gráfico Best_Score está compuesto por siete bloques de datos:
;
;   Best_Score_1
;   Best_Score_2
;   Best_Score_3
;   Best_Score_4
;   Best_Score_5
;   Best_Score_6
;   Best_Score_7
;
;   MODIFY: AF, HL, DE y BC.

Cartel_Best_Score:

    ld hl,Best_Score_address        ; Dirección de pantalla del 1er bloque.
    ld de,Best_Score_1              ; Data.
    ld a,%01000110                  ; Attrs.
    ld bc,$0101                     ; Columnas/Filas.

    call Pinta_imagen   ; v2. Ok.   ; Print Best_Score_1.

    ld hl,Best_Score_address        ; Dirección de pantalla del 2° bloque de datos.
    call Down_File
    ld de,Best_Score_2
    ld a,%01000110
    ld bc,$0101

    call Pinta_imagen

    ld hl,Best_Score_address + 1
    ld de,Best_Score_3
    ld a,%01000110
    ld bc,$0101

    call Pinta_imagen

    ld hl,Best_Score_address + 2
    ld de,Best_Score_4
    ld a,%01000110
    ld bc,$0102

    call Pinta_imagen

    ld hl,Best_Score_address + 1
    call Down_File
    ld de,Best_Score_5
    ld a,%01000110
    ld bc,$0101

    call Pinta_imagen

    ld hl,Best_Score_address + 3
    ld de,Best_Score_6
    ld a,%01000110
    ld bc,$0102

    call Pinta_imagen

    ld hl,Best_Score_address + 4
    ld de,Best_Score_7
    ld a,%01000110
    ld bc,$0202

    call Pinta_imagen

    ret

; ---------------------------------------------------------------------------
;
;   9/10/26
;
;   Imprime Firma en pantalla, (esquina inferior derecha en el menú principal.)
;
;   El gráfico Firma está compuesto por tres bloques de datos:
;
;   Firma_Lorente_1
;   Firma_Lorente_2
;   Fecha_Firma
;
;   MODIFY: AF, HL, DE y BC.

Firma:

    ld hl,Firma_address
    ld de,Firma_Lorente_1       ; Data.
    ld a,%01000110
    ld bc,$0201

    call Pinta_imagen   ; v2. Ok.

    ld hl,Firma_address + 2     ; Dirección de pantalla.
    ld de,Firma_Lorente_2       ; Data.
    ld a,%01000110
    ld bc,$0201

    call Pinta_imagen

    ld hl,Firma_address + 4     ; Dirección de pantalla.
    ld de,Fecha_Firma           ; Data.
    ld a,%01000110
    ld bc,$0101

    call Pinta_imagen

    ret

; ---------------------------------------------------------------------------
;
;   11/05/26
;
;   Fija los atributos de Amadeus.
;
;   MODIFY: A,HL


Force_Amd_attr:

    ld a,(Temp_new_live)
    cp 100
    ret nz                                                          ; No fijamos attrs. cuando Amadeus ha desaparecido. Los enemigos cambiarán de color.                                              
    
    ld a,(p.imp.amadeus)
    ld l,a
    ld h,$5a

    ld (hl),c
    inc l
    ld (hl),c
    inc l
    ld (hl),c
    
    add 32

    ld l,a

    ld (hl),c
    inc l
    ld (hl),c
    inc l
    ld (hl),c

    ret

; ---------------------------------------------------------------------------
;
;   10/12/26
;
;   Imprime el marcador de la PUNTUACIÓN en pantalla.
;
;   Direcciones de memoria ROM. Datos que forman los dígitos decimales del Spectrum.
;
;   Cero_Score equ $3d80
;   Uno_Score equ $3d88
;   Dos_Score equ $3d90
;   Tres_Score equ $3d98
;   Cuatro_Score equ $3da0
;   Cinco_Score equ $3da8
;   Seis_Score equ $3db0
;   Siete_Score equ $3db8
;   Ocho_Score equ $3dc0
;   Nueve_Score equ $3dc8
;
;   MODIFY: AF, B y HL.

Print_Score_Counter:

;   En 1er lugar fijamos los attr. del marcador de puntuación.

    ld hl,$5857                                                     ; Dirección de atributos de pantalla de las unidades del marcador de puntuación.
    ld a,%01000111                                                  ; Attrs.: BRIGHT, BLACK PAPER, WHITE INK.
    ld b,5                                                          ; Nº de chars. que tiene el marcador, (00000).

1 ld (hl),a
    dec l
    djnz 1B

;   PRINT UNIDADES.

    ld hl,(Puntero_de_unidades_Score)                               ; 1º de los 7 bytes, (DATA ROM).
 
    ld a,(hl)
    ld (Unidades_Score),a
    
    inc l

    ld a,(hl)
    ld (Unidades_Score_1),a

    inc l

    ld a,(hl)
    ld (Unidades_Score_2),a

    inc l

    ld a,(hl)
    ld (Unidades_Score_3),a

    inc l

    ld a,(hl)
    ld (Unidades_Score_4),a

    inc l

    ld a,(hl)
    ld (Unidades_Score_5),a

    inc l

    ld a,(hl)
    ld (Unidades_Score_6),a

    inc l

    ld a,(hl)
    ld (Unidades_Score_7),a

;   Consulta dígito de Ctrl.

    ld a,(Score_Ctrl)
    and %11111111
    jp z,Exit_1

;   PRINT DECENAS.

    ld hl,(Puntero_de_decenas_Score)

    ld a,(hl)
    ld (Decenas_Score),a

    inc l

    ld a,(hl)
    ld (Decenas_Score_1),a

    inc l

    ld a,(hl)
    ld (Decenas_Score_2),a

    inc l

    ld a,(hl)
    ld (Decenas_Score_3),a

    inc l

    ld a,(hl)
    ld (Decenas_Score_4),a

    inc l

    ld a,(hl)
    ld (Decenas_Score_5),a

    inc l

    ld a,(hl)
    ld (Decenas_Score_6),a

    inc l

    ld a,(hl)
    ld (Decenas_Score_7),a

;   Consulta dígito de Ctrl.

    ld a,(Score_Ctrl)
    and %11111110
    jp z,Exit_1

;   Centenas.

    ld hl,(Puntero_de_centenas_Score)

    ld a,(hl)
    ld (Centenas_Score),a

    inc l

    ld a,(hl)
    ld (Centenas_Score_1),a

    inc l

    ld a,(hl)
    ld (Centenas_Score_2),a

    inc l

    ld a,(hl)
    ld (Centenas_Score_3),a

    inc l

    ld a,(hl)
    ld (Centenas_Score_4),a

    inc l

    ld a,(hl)
    ld (Centenas_Score_5),a

    inc l

    ld a,(hl)
    ld (Centenas_Score_6),a

    inc l

    ld a,(hl)
    ld (Centenas_Score_7),a

;   Consulta dígito de Ctrl.

    ld a,(Score_Ctrl)
    and %11111100
    jr z,Exit_1

;   Unidades_de_millar.

    ld hl,(Puntero_de_um_Score)

    ld a,(hl)
    ld (Unidades_de_millar_Score),a

    inc l

    ld a,(hl)
    ld (Unidades_de_millar_Score_1),a

    inc l

    ld a,(hl)
    ld (Unidades_de_millar_Score_2),a

    inc l

    ld a,(hl)
    ld (Unidades_de_millar_Score_3),a

    inc l

    ld a,(hl)
    ld (Unidades_de_millar_Score_4),a

    inc l

    ld a,(hl)
    ld (Unidades_de_millar_Score_5),a

    inc l

    ld a,(hl)
    ld (Unidades_de_millar_Score_6),a

    inc l

    ld a,(hl)
    ld (Unidades_de_millar_Score_7),a

;   Decenas_de_millar.

;   Consulta dígito de Ctrl.

    ld a,(Score_Ctrl)
    and %11111000
    jr z,Exit_1

    ld hl,(Puntero_de_dm_Score)

    ld a,(hl)
    ld (Decenas_de_millar_Score),a

    inc l

    ld a,(hl)
    ld (Decenas_de_millar_Score_1),a

    inc l

    ld a,(hl)
    ld (Decenas_de_millar_Score_2),a

    inc l

    ld a,(hl)
    ld (Decenas_de_millar_Score_3),a

    inc l

    ld a,(hl)
    ld (Decenas_de_millar_Score_4),a

    inc l

    ld a,(hl)
    ld (Decenas_de_millar_Score_5),a

    inc l

    ld a,(hl)
    ld (Decenas_de_millar_Score_6),a

    inc l

    ld a,(hl)
    ld (Decenas_de_millar_Score_7),a

Exit_1

    xor a
    ld (Score_Ctrl),a                                               ; Inicializa (Score_Ctrl) siempre que imprimimos el marcador.

    ret

;---------------------------------------------------------------------
;
;   29/10/26
;
;   Imprime el logo "Score:" en el marcador, (parte sup. de la pantalla).
;
;   Para ello haremos TRES llamadas a la rutina de pintado [Pinta_imagen].
;
;   El logo consta de tres grupos de datos de 2x2, (Columnas/Filas).
;
;   El 1er grupo construye el gráfico "Sc".
;   El 2° construye "or".
;   El 3er grupo de datos: "e:".
;
;   MODIFY: AF, HL, DE y BC.

Print_SCORE_Logo:

    ld hl,Cartel_Score_address                          ; (HL) contendrá la dirección de pantalla donde imprimiremos el logo del panel marcador: "Score:".
    ld de,_Sc                                           ; (DE) contiene la dirección de memoria donde se encuentran los datos del primer bloque, ("Sc").

    call Subroutine_001                                 ; [Subroutine_001] asigna (Columnas/Filas) en BC, Attrs. en (A) y pinta imagen, (call Pinta_imagen ).

    ld de,_or                                           ; (DE) contiene la dirección de memoria donde se encuentran los datos del 2° bloque, ("or").

    call Subroutine_001                                 ; [Subroutine_001] asigna (Columnas/Filas) en BC, Attrs. en (A) y pinta imagen, (call Pinta_imagen ).

    ld de,_e                                            ; (DE) contiene la dirección de memoria donde se encuentran los datos del 3er bloque, ("e:").

    call Subroutine_001                                 ; [Subroutine_001] asigna (Columnas/Filas) en BC, Attrs. en (A) y pinta imagen, (call Pinta_imagen ).

    ret

Subroutine_001:

    push hl                                             ; PUSH Cartel_Score_address (actualizado).

    ld bc,$0202                                         ; (BC) contiene (Columnas/Filas).
    ld a,%01000101                                      ; Attrs.: BRIGHT, BLACK PAPER, CYAN INK.

;   Parámetros necesarios antes de llamar a [Pinta_imagen]:

;   INPUTS: HL contiene la dirección de memoria de pantalla donde queremos imprimir la imagen, (esquina superior izquierda).
;           DE contiene la dirección del 1er .db que conforman los datos de la imagen.
;            A contiene los Attr.
;            B contiene el nº de Columnas.
;            C contiene el nº de Filas.

    call Pinta_imagen   ; v2. Ok.

    pop hl                                              ; POP Cartel_Score_address (actualizado).

;   Actualiza Cartel_Score_address, screen's address donde imprimiremos el siguiente bloque de datos.

    inc l
    inc l

    ret

; ------------------------------------------------------------------------
;
;	30/10/26
;
;	Imprime en pantalla la Luna lunera llamando a la rutina de pintado [Pinta_imagen].
;
;   Parámetros necesarios antes de llamar a [Pinta_imagen]:

;   INPUTS: HL contiene la dirección de memoria de pantalla donde queremos imprimir la imagen, (esquina superior izquierda).
;           DE contiene la dirección del 1er .db que conforman los datos de la imagen.
;            A contiene los Attr.
;            B contiene el nº de Columnas.
;            C contiene el nº de Filas.
;
;   MODIFY: A,HL,DE y BC.


Print_Moon:

	ld hl,Luna_lunera
	ld de,Moon_data
	ld a,%01000111                                       ; Attrs.: BRIGHT, BLACK PAPER, WHITE INK.
	ld b,6
	ld c,5

	call Pinta_imagen

	ret

;---------------------------------------------------------------------
;   
;   18/11/26
;
;   Imprime el contador: ENEMIGOS RESTANTES en pantalla.
;
;   Cada dígito del contador ocupa 48 bytes. (3 Files X 2 Columns).
;
;   MODIFY: AF y HL.
;

Print_enemy_counter:

;   Vamos a utilizar el puntero de pila, (SP) para extraer los datos que componen el dígito.

;   Decenas.

    ld (Stack),sp
    ld sp,(Puntero_decenas_grandes)                      ; SP apaunta ahora a los datos que componen el dígito DECENAS del contador de enemigos.

    pop hl
    ld (Decenas_cont_ent),hl                             ; ($400b) / ($400c).

    pop hl
    ld (Decenas_cont_ent_1),hl                           ; ($410b) / ($410c).

    pop hl
    ld (Decenas_cont_ent_2),hl                           ; ($420b) / ($420c).

    pop hl
    ld (Decenas_cont_ent_3),hl                           ; ($430b) / ($430c).

    pop hl
    ld (Decenas_cont_ent_4),hl

    pop hl
    ld (Decenas_cont_ent_5),hl

    pop hl
    ld (Decenas_cont_ent_6),hl

    pop hl
    ld (Decenas_cont_ent_7),hl

    pop hl
    ld (Decenas_cont_ent_8),hl

    pop hl
    ld (Decenas_cont_ent_9),hl

    pop hl
    ld (Decenas_cont_ent_10),hl

    pop hl
    ld (Decenas_cont_ent_11),hl

    pop hl
    ld (Decenas_cont_ent_12),hl

    pop hl
    ld (Decenas_cont_ent_13),hl

    pop hl
    ld (Decenas_cont_ent_14),hl

    pop hl
    ld (Decenas_cont_ent_15),hl

    pop hl
    ld (Decenas_cont_ent_16),hl

    pop hl
    ld (Decenas_cont_ent_17),hl

    pop hl
    ld (Decenas_cont_ent_18),hl

    pop hl
    ld (Decenas_cont_ent_19),hl

    pop hl
    ld (Decenas_cont_ent_20),hl

    pop hl
    ld (Decenas_cont_ent_21),hl

    pop hl
    ld (Decenas_cont_ent_22),hl

    pop hl
    ld (Decenas_cont_ent_23),hl

;   Unidades.

    ld sp,(Puntero_unidades_grandes)                     ; SP apaunta ahora a los datos que componen el dígito DECENAS del contador de enemigos.

    pop hl
    ld (Unidades_cont_ent),hl                            ; ($400d) / ($400e).

    pop hl
    ld (Unidades_cont_ent_1),hl                          ; ($410d) / ($420e).

    pop hl
    ld (Unidades_cont_ent_2),hl                          ; ($410d) / ($420e).

    pop hl
    ld (Unidades_cont_ent_3),hl                          ; ($410d) / ($420e).

    pop hl
    ld (Unidades_cont_ent_4),hl

    pop hl
    ld (Unidades_cont_ent_5),hl

    pop hl
    ld (Unidades_cont_ent_6),hl

    pop hl
    ld (Unidades_cont_ent_7),hl

    pop hl
    ld (Unidades_cont_ent_8),hl

    pop hl
    ld (Unidades_cont_ent_9),hl

    pop hl
    ld (Unidades_cont_ent_10),hl

    pop hl
    ld (Unidades_cont_ent_11),hl

    pop hl
    ld (Unidades_cont_ent_12),hl

    pop hl
    ld (Unidades_cont_ent_13),hl

    pop hl
    ld (Unidades_cont_ent_14),hl

    pop hl
    ld (Unidades_cont_ent_15),hl

    pop hl
    ld (Unidades_cont_ent_16),hl

    pop hl
    ld (Unidades_cont_ent_17),hl

    pop hl
    ld (Unidades_cont_ent_18),hl

    pop hl
    ld (Unidades_cont_ent_19),hl

    pop hl
    ld (Unidades_cont_ent_20),hl

    pop hl
    ld (Unidades_cont_ent_21),hl

    pop hl
    ld (Unidades_cont_ent_22),hl

    pop hl
    ld (Unidades_cont_ent_23),hl

    ld sp,(Stack)

;   Imprime 3 Filas de atributos, (4 columnas).

    ld a, Attr_big_counter                               ;  %01000110 
;                                                        ;  Attrs.: BRIGHT, BLACK PAPER, YELLOW INK.

    ld hl,Entyties_counter_address_attrs_1               ;  $580b
    call Pintor_de_attrs

    ld hl,Entyties_counter_address_attrs_2               ;  $582b
    call Pintor_de_attrs

    ld hl,Entyties_counter_address_attrs_3               ;  $584b
    call Pintor_de_attrs

Pintor_de_attrs:

    ld (hl),a
    inc l
    ld (hl),a
    inc l
    ld (hl),a
    inc l
    ld (hl),a

    ret

; ------------------------------------------------------------------------
;
;   26/10/26
;
;   Pinta un sprite de Amadeus en la parte superior izquierda de la pantalla. IT's a LIFE !!!
;
;   Los datos de pintado de la vida vienen dados por la tabla:
;
;   Tabla_marcador_de_vidas:
;
;	defw Vida_1,Amadeus       							; (Puntero_de_impresion), (Puntero_objeto)
;	defw Vida_2,Amadeus_Fb
;	defw Vida_3,Amadeus
;
;   (Puntero_de_vidas) almacenará el puntero SP que será el encargado de ir desplazandose por la tabla abasteciendo de datos_
;   _ a los registros HL y DE:
;
;    pop hl                                             ; Dirección de pantalla donde se imprime Vida_X, (Puntero_de_impresion).
;    pop de                                             ; Dirección de memoria donde se encuentran los .db que componen Amadeus, (Puntero_objeto).
;
;   Al ser el n° de (Columnas/Filas) una constante, ($0302) lo cargamos directamente en el par de registros (BC).
;   Los attrs. serían la 2a constante que será almacenada en (A).
;
;   Con estos datos, la rutina [Pinta_imagen] imprimirá la imagen en la parte superior izquierda de la pantalla.
;
;   MODIFY: A,HL,BC y DE
;           (Puntero_de_vidas)

Pinta_Vida:

    ld (Stack),sp                                       ; Guarda el vector (SP).
    ld sp,(Puntero_de_vidas)                            ; Utilizaremos el puntero SP para extraer la información de la ((Tabla_marcador_de_vidas))_
;                                                       ; _ y abastecer REGs.

    pop hl                                              ; Dirección de pantalla donde se imprime Vida_X, (Puntero_de_impresion).
    pop de                                              ; Dirección de memoria donde se encuentran los .db que componen Amadeus, (Puntero_objeto).

    ld (Puntero_de_vidas),sp                            ; Sitúa (Puntero_de_vidas) en los datos de la tabla de la siguiente vida.

    ld sp,(Stack)                                       ; Recupera la dirección que contenía el vector SP.

    ld a,%01000101                                      ; Attrs.: BRIGHT, BLACK PAPER, CYAN INK.

    ld bc,$0302                                         ; (Columnas/Filas )

    call Pinta_imagen   ; v2. Ok.                       ; Imprime AMADEUS.

    ret

; ------------------------------------------------------------------------
;
;   30/10/26
;
;   Borra el último Sprite de Amadeus impreso en la parte superior izquierda de la pantalla. CLEAR a LIFE !!!
;
;   Tabla_marcador_de_vidas:
;
;	defw Vida_1,Amadeus       							; (Puntero_de_impresion), (Puntero_objeto)
;	defw Vida_2,Amadeus_Fb
;	defw Vida_3,Amadeus
;
;   MODIFY: HL,BC
;           (Puntero_de_vidas)

Borra_vida:

    ld hl,Ctrl_4
    res 6,(hl)                                          ; Inicializa FLAG, (para que no siga borrando vidas en el siguiente FRAME).

;   (Puntero de vidas) se encuentra siempre actualizado, (final de la línea de la Tabla_marcador_de_vidas) de la última vida IMPRESA en pantalla.

;   Sitúa (Puntero_de_vidas) al principio de la línea de la Tabla de la última vida impresa en pantalla.

    ld hl,(Puntero_de_vidas)

    dec hl
    dec hl
    dec hl
    dec hl

    ld (Puntero_de_vidas),hl

;   PUSH/POP (Puntero_de_vidas) debido a que la rutina [Pinta_Vida] vuelve a situarlo al final de la línea de la tabla de la vida "BORRADA".

    push hl

    call Pinta_Vida ; v2. Ok.

    pop hl

    ld (Puntero_de_vidas),hl

    ret

; ------------------------------------------------------------------------
;
;   29/10/26
;
;   Pinta un sprite (SHIELD) en la parte superior izquierda de la pantalla, justo debajo del sprite de Amadeus que simboliza una vida.
;
;   Los datos de pintado del Sprite "SHIELD".
;
;   Tabla_marcador_de_escudos:
;
;   	defw Escudo_1,Escudo_00,$0201
;   	defw Escudo_2,Escudo_00_Fb,$0301
;   	defw Escudo_3,Escudo_00,$0201
;
;   (Puntero_de_escudos) almacenará el puntero SP que será el encargado de ir desplazandose por la tabla abasteciendo de datos_
;   _ a los registros HL,DE y BC:
;
;    pop hl                                             ; Dirección de pantalla donde se imprime Vida_X, (Puntero_de_impresion).
;    pop de                                             ; Dirección de memoria donde se encuentran los .db que componen Amadeus, (Puntero_objeto).
;    pop bc                                             ; BC contendrá el n° de (Columnas/Filas) del Sprite a imprimir.
;
;   (A) Contendrá los attrs. del Sprite a imprimir.
;
;   Con estos datos, la rutina [Pinta_imagen] imprimirá el escudo en la parte superior izquierda de la pantalla.
;
;   MODIFY: A,HL,BC y DE
;           (Puntero_de_escudos)

Pinta_Escudo:

    ld (Stack),sp
    ld sp,(Puntero_de_escudos)

    pop hl
    pop de
    pop bc

    ld (Puntero_de_escudos),sp

    ld sp,(Stack)

    ld a,%01000111                                                  ; White.

    call Pinta_imagen

    ret

Borra_escudo:

    ld hl,Ctrl_2
    res 7,(hl)                                                      ; Inicializa FLAG, para poder seguir borrando escudos.

    ld bc,6

    ld hl,(Puntero_de_escudos)
    sbc hl,bc
    ld (Puntero_de_escudos),hl

    push hl

    call Pinta_Escudo

    pop hl

    ld (Puntero_de_escudos),hl

    ret

; --------------------------------------------------------------------------------------
;
;   2/4/25
;

;   Estructura de un disparo de entidades.

;   Disparo_1 defw 0                                ; Puntero objeto.
;   defw 0                                          ; Puntero de impresión.
;   defw 0                                          ; Control.

;   El byte bajo de Control indica la velocidad a la que fué lanzado el disparo, (Velocidad)_
;   _de la entidad en el momento de disparar.

;   El byte de control muestra la siguiente información:

;   Nibble alto    ..... Bits (6) y (7) ..... Indican si el disparo va hacia la derecha o hacia la izquierda.
;
;                        10xx ..... Izquierda.
;                        01xx ..... Derecha.
;                        00xx ..... Recto.

Pinta_disparos_Entidades:

    ld (Stack),sp 
    ld sp,(Album_de_borrado_disparos_Entidades)

    ld a,2
    ex af,af

    ld c,%01000111         ; (Attr). de los disparos.

3 ld b,7                           ; Nº máximo de disparos. Fuerza la salida del album cuando hemos pintado 7 veces_
;                                      _ aunque IYL+IYH+E no sea "0". (No hay separacíon entre el álbum de borrado y el de pintado).
;                                      _ No encontraría "0".

4 pop iy
    pop de                              ; 1er .db IYL
;                                      ; 2º  .db IYH
;                                      ; 3er .db E.
;                                      ; .db que pintan el disparo, ej.: $18 $00 $00, (Puntero_objeto) del disparo, 3 .db's.

;   Album vacío ???

    ld a,iyl
    add iyh
    add e
    jr z,1F                          ; Álbum vacío salta a 1F.

;   Imprime album, (contiene datos).   

    dec sp

    pop hl                          ; Puntero de impresión del 1er scanline en HL.
    push hl

; Atributos.

    ld a,h                                  
    and $18
    sra a
    sra a
    sra a
    add $58
    ld h,a

    dec l
    dec l
    ld (hl),c                                           
    inc l
    ld (hl),c
    inc l
    ld (hl),c
    inc l
    ld (hl),c
    inc l
    ld (hl),c

; Imprime el 1er scanline del disparo.

    pop hl

    ld a,iyl    
    xor (hl)
    ld (hl),a

    inc l

    ld a,iyh
    xor (hl)
    ld (hl),a

    inc l

    ld a,e
    xor (hl)
    ld (hl),a

; Imprime el 2º scanline del disparo.

    pop hl                          ; Puntero de impresión del 2º scanline en HL.

    ld a,iyl    
    xor (hl)
    ld (hl),a

    inc l

    ld a,iyh
    xor (hl)
    ld (hl),a

    inc l

    ld a,e
    xor (hl)
    ld (hl),a    

    djnz 4B

1 ex af,af
    dec a
    jr nz,2F

    ld sp,(Stack)
    ret    

2 ld sp,(Album_de_pintado_disparos_Entidades) 
    ex af,af
    jr 3B

; --------------------------------------------------------------------------------------
;
;   2/4/25
;
;   Pinta los dos scanlines y char. de atributos del disparo de Amadeus.

Pinta_disparos_Amadeus:

    ld b,2                                                        ; 2 Albumes, (borrado y pintado).

    ld c,%01000111                                                 ; Attr del disparo Blanco.                    

    ld (Stack),sp 
    ld sp,(Album_de_borrado_disparos_Amadeus)

3 pop de

    inc d
    dec d
    jr z,1F                                                       ; Álbum vacío salta a 1F.

; Existen disparos en alguno de los 2 albumes.

    pop hl                                                      ; (Puntero de impresion) del disparo en HL.
    push hl

; Atributos.

    ld a,h                                  
    and $18
    sra a
    sra a
    sra a
    add $58
    ld h,a

    dec l
    ld (hl),c                                           
    inc l
    ld (hl),c
    inc l
    ld (hl),c

Imprime_scanlines_en_pantalla

; (Puntero_objeto) del disparo en DE.
; (Puntero_de_impresion) en HL.

; 1er scanline

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a

    inc e
    inc l

    ld a,(de)
    xor (hl)
    ld (hl),a

    dec e
    pop hl

; 2º scanline

    ld a,(de)
    xor (hl)
    ld (hl),a

    inc e
    inc l

    ld a,(de)
    xor (hl)
    ld (hl),a

    dec e

    jr 1F

2 ld sp,(Album_de_pintado_disparos_Amadeus) 
    jr 3B

1 djnz 2B

    ld sp,(Stack)

    ret    

; -----------------------------------------------------------------------------
;
;   1/4/25
;
;   INPUT: A contiene (Columnas).
;          C contiene (Attr).

Pinta_Sprites:

    ld (Stack),sp
 
    ex de,hl                            ; HL se encuentra en el álbum de líneas.
;                                       ; DE se encuentra en los datos del sprite.
    inc l
    inc l

    ld b,(hl)                           ; B contiene el nº de scanlines a imprimir.

    inc l
    ld sp,hl                            ; El SP irá extrayendo scanlines en HL.

;   Seleccionamos rutina de impresión:

    ex af,af                            ; (Columnas) en AF´.

    ld a,16
    cp b
    jp nz,Pinta_lento                   ; Si el sprite no se imprime completo utilizamos la 2ª rutina de pintado.
 
;   Rutinas:

Pinta_rapido                            ;   1520 t/states.

    ld a,(Columnas)
    dec a
    jp z,Pinta_rapido_1_Columna
    dec a
    jp z,Pinta_rapido_2_Columnas

Pinta_rapido_3_Columnas

; Attr. 3 (Columnas).

    pop hl
    push hl

; Comprobamos si necesitamos 3 o 2 (Filas) de Attrs.

    ld a,h
    cp $48
    jr z,4F              ; Si H = "$48" sólo se aplican 2 Filas de Attrs. 

    and $0f    
    jr z,4F              ; Si H = "$40" o "$50" sólo se aplican 2 Filas de Attrs. 

; Indica 3 Filas de attr.

    ld a,(Ctrl_4)
    set 4,a
    ld (Ctrl_4),a

4 ld a,h                                  
    and $18
    sra a
    sra a
    sra a
    add $58
    ld h,a

    ld (hl),c
    inc l
    ld (hl),c
    inc l
    ld (hl),c

; ----- ----- -----

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e

; Attr. 3 (Columnas).

    pop hl
    push hl

    ld a,h                                  
    and $18
    sra a
    sra a
    sra a
    add $58
    ld h,a

6 ld (hl),c
    inc l
    ld (hl),c
    inc l
    ld (hl),c

    ld a,(Ctrl_4)
    bit 4,a
    jr z,5F

; 3ª Fila de Atributos.

    res 4,a
    ld (Ctrl_4),a           ; Inicializa FLAG, (indica 3 Filas de attrs.).

    dec l
    dec l

    ld a,l
    add 32
    ld l,a

    jr nc,6B

    inc h
    jr 6B

; ----- ----- -----
 
5 pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e

    ld (Scanlines_album_SP),sp
    ld sp,(Stack)

    ret

Pinta_rapido_2_Columnas

; Attr. 2 (Columnas).

    pop hl
    push hl

; Comprobamos si necesitamos 3 o 2 (Filas) de Attrs.

    ld a,h
    cp $48
    jr z,7F              ; Si H = "$48" sólo se aplican 2 Filas de Attrs. 

    and $0f    
    jr z,7F              ; Si H = "$40" o "$50" sólo se aplican 2 Filas de Attrs. 

; Indica 3 Filas de attr.

    ld a,(Ctrl_4)
    set 4,a
    ld (Ctrl_4),a

7 ld a,h                                  
    and $18
    sra a
    sra a
    sra a
    add $58
    ld h,a

    ld (hl),c
    inc l
    ld (hl),c

; ----- ----- -----

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e
    inc e

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e
    inc e

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e
    inc e

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e
    inc e

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e
    inc e

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e
    inc e

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e
    inc e

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e
    inc e

; Attr. 2 (Columnas).

    pop hl
    push hl

    ld a,h                                  
    and $18
    sra a
    sra a
    sra a
    add $58
    ld h,a

8 ld (hl),c
    inc l
    ld (hl),c

    ld a,(Ctrl_4)
    bit 4,a
    jr z,9F

; 3ª Fila de Atributos.

    res 4,a
    ld (Ctrl_4),a           ; Inicializa FLAG, (indica 3 Filas de attrs.).

    dec l

    ld a,l
    add 32
    ld l,a

    jr nc,8B

    inc h
    jr 8B

; ----- ----- -----

9 pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e
    inc e

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e
    inc e

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e
    inc e

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e
    inc e

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e
    inc e

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e
    inc e

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e
    inc e

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e
    inc e

    ld (Scanlines_album_SP),sp
    ld sp,(Stack)

    ret

Pinta_rapido_1_Columna

; Attr. 1 (Columnas).

    pop hl
    push hl

; Comprobamos si necesitamos 3 o 2 (Filas) de Attrs.

    ld a,h
    cp $48
    jr z,10F              ; Si H = "$48" sólo se aplican 2 Filas de Attrs. 

    and $0f    
    jr z,10F              ; Si H = "$40" o "$50" sólo se aplican 2 Filas de Attrs. 

; Indica 3 Filas de attr.

    ld a,(Ctrl_4)
    set 4,a
    ld (Ctrl_4),a

10 ld a,h                                  
    and $18
    sra a
    sra a
    sra a
    add $58
    ld h,a

    ld (hl),c

; ----- ----- -----

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e
    inc e
    inc e

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e
    inc e
    inc e

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e
    inc e
    inc e

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e
    inc e
    inc e

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e
    inc e
    inc e

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e
    inc e
    inc e

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e
    inc e
    inc e

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e
    inc e
    inc e

; Attr. 1 (Columnas).

    pop hl
    push hl

    ld a,h                                  
    and $18
    sra a
    sra a
    sra a
    add $58
    ld h,a

11 ld (hl),c

    ld a,(Ctrl_4)
    bit 4,a
    jr z,12F

; 3ª Fila de Atributos.

    res 4,a
    ld (Ctrl_4),a           ; Inicializa FLAG, (indica 3 Filas de attrs.).

    ld a,l
    add 32
    ld l,a

    jr nc,11B
    inc h

    jr 11B

; ----- ----- -----

12 pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e
    inc e
    inc e

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e
    inc e
    inc e

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e
    inc e
    inc e

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e
    inc e
    inc e

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e
    inc e
    inc e
    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e
    inc e
    inc e

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e
    inc e
    inc e

    pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e
    inc e
    inc e

    ld (Scanlines_album_SP),sp
    ld sp,(Stack)

    ret

Pinta_lento

    ld a,(Columnas)
    dec a
    jr z,Pinta_lento_1_Columna
    dec a
    jr z,Pinta_lento_2_Columnas

Pinta_lento_3_Columnas

; La entidad está desapareciendo por la parte baja de la pantalla. 1 o 2 Filas de Attrs.
; Attr. 3 (Columnas).

    pop hl
    push hl

    ld a,h                                  
    and $18
    sra a
    sra a
    sra a
    add $58
    ld h,a

    ld (hl),c
    inc l
    ld (hl),c
    inc l
    ld (hl),c

    dec l
    dec l

; Averiguamos si la entidad ocupa 1 o 2 Filas en pantalla.

    ld a,l
    cp $e0
    jr nc,1F

    add 32
    ld l,a

    ld (hl),c
    inc l
    ld (hl),c
    inc l
    ld (hl),c

; ----- ----- -----

1 pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc de

    djnz 1B

    ld (Scanlines_album_SP),sp
    ld sp,(Stack)
    ret

Pinta_lento_2_Columnas

; La entidad está desapareciendo por la parte baja de la pantalla. Sólo 1 Fila de Attr.
; Attr. 2 (Columnas).

    pop hl
    push hl

    ld a,h                                  
    and $18
    sra a
    sra a
    sra a
    add $58
    ld h,a

    ld (hl),c
    inc l
    ld (hl),c

    dec l
 
; Averiguamos si la entidad ocupa 1 o 2 Filas en pantalla.

    ld a,l
    cp $e0
    jr nc,2F

    add 32
    ld l,a

    ld (hl),c
    inc l
    ld (hl),c

2 pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc l
    inc e
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e
    inc e

    djnz 2B

    ld (Scanlines_album_SP),sp
    ld sp,(Stack)
    ret

Pinta_lento_1_Columna


; La entidad está desapareciendo por la parte baja de la pantalla. Sólo 1 Fila de Attr.
; Attr. 1 (Columnas).

    pop hl
    push hl

    ld a,h                                  
    and $18
    sra a
    sra a
    sra a
    add $58
    ld h,a

    ld (hl),c

 ; Averiguamos si la entidad ocupa 1 o 2 Filas en pantalla.

    ld a,l
    cp $e0
    jr nc,3F

    add 32
    ld l,a

    ld (hl),c

3 pop hl

    ld a,(de)
    xor (hl)
    ld (hl),a
    inc e
    inc e
    inc e

    djnz 3B

    ld (Scanlines_album_SP),sp
    ld sp,(Stack)
    ret
