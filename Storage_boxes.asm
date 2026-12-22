; Storage_boxes

Keyboard_db_box db $24, $1c, $04, $20													; Almacén donde almacenaremos los KEYCODES fijados para los KEYBOARD CONTROLS.
; 																						; _ Cuando seleccionemos SINCLAIR JOYSTICK. Inicialmente las TECLAS: "1","2","5" y "SPACE".

Move_LEFT_ASCII_CODE db "1"
	ds 5
Move_RIGHT_ASCII_CODE db "2"
	ds 5
Move_FIRE_ASCII_CODE db "5"
	ds 5
Move_SHIELD_ASCII_CODE db "SPACE"
	ds 1

; 14 bytes para almacenar nº pseudo aleatorios.

Numeros_aleatorios ds 7 																
Numeros_aleatorios_baile ds 7

; Cajas_master.-------------------------------------------------------------------------------------------------------------

Caja_master_1:

	db 0 											; (Clase). (1,2,3,...).
	db 0 											; (Tipo). (BadSat), (BadPlate), ...
	db 0											; (Contador_de_vueltas).
	db 0											; (Impacto).
	defw 0											; (Puntero_de_impresion).
	defw 0											; (Puntero_de_almacen_de_mov_masticados).
	defw 0 											; (Contador_de_mov_masticados).
	db 0											; (Velocidad).
	db 0 											; Atributos.

; ---------- ---------- ---------- ---------- ----------

Caja_master_2:

	db 0 											; (Clase).
	db 0 											; (Tipo).
	db 0											; (Contador_de_vueltas).
	db 0											; (Impacto).
	defw 0											; (Puntero_de_impresion).
	defw 0											; (Puntero_de_almacen_de_mov_masticados).
	defw 0 											; (Contador_de_mov_masticados).
	db 0											; (Velocidad).
	db 0 											; Atributos.

; ---------- ---------- ---------- ---------- ----------

Caja_master_3:

	db 0 											; (Clase).
	db 0 											; (Tipo).
	db 0											; (Contador_de_vueltas).
	db 0											; (Impacto).
	defw 0											; (Puntero_de_impresion).
	defw 0											; (Puntero_de_almacen_de_mov_masticados).
	defw 0 											; (Contador_de_mov_masticados).
	db 0											; (Velocidad).
	db 0 											; Atributos.
