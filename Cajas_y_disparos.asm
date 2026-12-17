; ---------------------------------------------------------------------
; Cajas de entidades, Amadeus y disparos. Índices de disparos y cajas. 
; Índice de Patrón de movimiento para tipo de entidad.
; ---------------------------------------------------------------------

; 	14/06/26
;
;	En esta tabla iremos almacenando:
;
;	(Columna_Y),(Dirección de memoria donde se encuentran almacenados los scanlines masticados de cada entidad, (Scanlines_album)).
;	
;	Los 6 últimos bytes contienen el borrado/pintado de Amadeus, (Amadeus_scanlines_album).

;	Free mem. $8cc6 - $8cff .....$39 / 57d Bytes.

;	org $9000

Numeros_aleatorios_baile ds 7

Tabla_de_pintado ds 30								; PUEDE HABER CAMBIO DE BYTE ALTO EN LA TABLA DE PINTADO.
Tabla_de_borrado ds 24

;	db 0, defw 0, db 0
;	.....

Almacen_de_movimientos_masticados_1 defw $c9e6													
Almacen_de_movimientos_masticados_2 defw 0
Almacen_de_movimientos_masticados_3 defw 0

	defw 0

Contador_general_de_mov_masticados_1 defw 0  	
Contador_general_de_mov_masticados_2 defw 0
Contador_general_de_mov_masticados_3 defw 0

; -------------------------------------------------------------------------------------------------------

Indice_de_mov_segun_tipo_de_entidad defw Indice_mov_Baile_de_BadSat			;	(Tipo)="$81"
	defw Indice_mov_Baile_de_Badplate 										;	(Tipo)="$82"
; 	defw ...
	defw 0

;* Caja del disparo de Amadeus y cajas de disparos de entidades.

Disparo_Amad defw 0									; Puntero objeto.
	defw 0											; Puntero de impresión.

Indice_de_disparos_entidades defw Disparo_1
	defw Disparo_2
	defw Disparo_3
	defw Disparo_4
	defw Disparo_5
	defw Disparo_6
	defw Disparo_7

	db 0,0,0										; Puntero objeto.
	defw 0											; Puntero de impresión.
Disparo_7 db 0	     								; Control.
						
	db 0,0,0										; Puntero objeto.
	defw 0											; Puntero de impresión.
Disparo_6 db 0		    							; Control.

	db 0,0,0										; Puntero objeto.
	defw 0											; Puntero de impresión.
Disparo_5 db 0			    						; Control.
						
	db 0,0,0										; Puntero objeto.
	defw 0											; Puntero de impresión.
Disparo_4 db 0				     					; Control.

	db 0,0,0										; Puntero objeto.
	defw 0											; Puntero de impresión.
Disparo_3 db 0					    				; Control.
						
	db 0,0,0										; Puntero objeto.
	defw 0											; Puntero de impresión.
Disparo_2 db 0						    			; Control.

	db 0,0,0										; Puntero objeto.
	defw 0											; Puntero de impresión.
Disparo_1 db 0										; Control.
		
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
	
; ---------- ---------- ---------- ---------- ----------
;
;	17/4/25
;

Amadeus_BOX db 0,0									; (Clase), (Tipo).
	db 0											; (Contador_de_vueltas).
Impacto_Amadeus	db 0								; (Impacto).
p.imp.amadeus defw 0								; (Puntero_de_impresion).
Pamm_Amadeus defw 0									; (Puntero_de_almacen_de_mov_masticados).
Comm_Amadeus defw 0 								; (Contador_de_mov_masticados).
	db 0											; (Velocidad).
Attr_Amadeus db 0 									; (Attr).

CX_Amadeus db 0,$15                            		; (Coordenada_X), (Coordenada_Y).

; ---------- ---------- ---------- ---------- ----------
;
;	12/4/25
;
; 	(Cada caja tiene 14 bytes).
;

Caja_1 

	db 0 											; (Clase).
	db 0 											; (Tipo).
	db 0											; (Contador_de_vueltas).
	db 0											; (Impacto).
	defw 0											; (Puntero_de_impresion).
	defw 0											; (Puntero_de_almacen_de_mov_masticados).
	defw 0 											; (Contador_de_mov_masticados).
	db 0											; (Velocidad).
	db 0 											; Atributos.

	db 0 											; (Coordenada_X).
	db 0 											; (Coordenada_Y).

; ---------- ---------- ---------- ---------- ----------	

Caja_2 

	db 0 											; (Clase).
	db 0 											; (Tipo).
	db 0											; (Contador_de_vueltas).
	db 0											; (Impacto).
	defw 0											; (Puntero_de_impresion).
	defw 0											; (Puntero_de_almacen_de_mov_masticados).
	defw 0 											; (Contador_de_mov_masticados).
	db 0											; (Velocidad).
	db 0 											; Atributos.

	db 0 											; (Coordenada_X).
	db 0 											; (Coordenada_Y).

; --------------------------------------------------------------------------
; FREE SPACE $04, 04d ------------------------------------------------------
; --------------------------------------------------------------------------

;	org $9100

Caja_3

	db 0 											; (Clase).
	db 0 											; (Tipo).
	db 0											; (Contador_de_vueltas).
	db 0											; (Impacto).
	defw 0											; (Puntero_de_impresion).
	defw 0											; (Puntero_de_almacen_de_mov_masticados).
	defw 0 											; (Contador_de_mov_masticados).
	db 0											; (Velocidad).
	db 0 											; Atributos.

	db 0 											; (Coordenada_X).
	db 0 											; (Coordenada_Y).

; ---------- ---------- ---------- ---------- ----------

Caja_4 

	db 0 											; (Clase).
	db 0 											; (Tipo).
	db 0											; (Contador_de_vueltas).
	db 0											; (Impacto).
	defw 0											; (Puntero_de_impresion).
	defw 0											; (Puntero_de_almacen_de_mov_masticados).
	defw 0 											; (Contador_de_mov_masticados).
	db 0											; (Velocidad).
	db 0 											; Atributos.

	db 0 											; (Coordenada_X).
	db 0 											; (Coordenada_Y).

; ---------- ---------- ---------- ---------- ----------

Caja_5 

	db 0 											; (Clase).
	db 0 											; (Tipo).
	db 0											; (Contador_de_vueltas).
	db 0											; (Impacto).
	defw 0											; (Puntero_de_impresion).
	defw 0											; (Puntero_de_almacen_de_mov_masticados).
	defw 0 											; (Contador_de_mov_masticados).
	db 0											; (Velocidad).
	db 0 											; Atributos.

	db 0 											; (Coordenada_X).
	db 0 											; (Coordenada_Y).










