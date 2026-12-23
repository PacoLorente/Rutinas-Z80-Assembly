Notas:

- (Puntero_de_mensajes_de_niveles) se actualiza al siguiente msg de nivel cada vez que ejecutamos: [Print_level_msg].
    No hay que actualizarlo cuando avanzamos de nivel. !!!

- Cambiar la rutina de impresión de Amadeus, NO IMPLEMENTAR FUNCIÓN XOR !!!

- La próxima vex que aparezca el BUG y se quede en FLIES sin comenzar el juego revisar si los movimientos masticados han pisado algo.

; ------------------------------------------------------------------------------------------------------- ;

;> call Prepara_Cajas_Master (Main.asm) > Prepara_Cajas_Master (Rutinas_de_inicio_y_niveles.asm) >
;> call Situa_Puntero_indice_mov (Rutinas_de_inicio_y_niveles.asm) > Situa_Puntero_indice_mov (Rutinas_de_inicio_y_niveles.asm)

Rutinas v2. Ok. :   ; v2. Ok.

Definicion_segun_tipo:
Definicion_de_entidad_a_Variables:
Calcula_salto_en_BC:
DELAY:
calcula_tercio:
make_stars:
Main_menu_key:
Define_menu:
Asigna_B_Attr:
Define_key:
Active_sinclair_joystick:
Active_kempstom_joystick:
Dec_START_counter:
Show_controls_keys:
Press_START:
Press_START_SINCLAIR:
Press_START_KEMPSTON:
Clean_main_menu:
Calcula_direccion_atributos:
Clean_file:
Print_text_msg:
Corrige_inicio_de_linea:
BEEP:
Imprime_imagen:
Pinta_imagen:
Pinta_Escudo:
Print_SCORE_Logo:
Print_Moon:
Borra_vida:
Pinta_Vida:
NextScan:
PreviousScan:
Imprime_Logo_principal:
Down_File:
Up_File:
Derivando_RND:
Extrae_numero_aleatorio_y_avanza:
Num_de_entidades_a_decimal:
Inicializa_Nivel:
Print_enemy_counter:
Actualiza_Score:
Score_to_decimal:
Actualiza_Punteros_Score:
Print_Score_Counter:
Print_level_msg:
Situa_en_Caja_Master:
No_zeros:

;>>> Variables o cajas que NO SE REINICIAN NUNCA !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!

(Semilla) ..... db $00 [Derivando_RND] ----- NO REINICIA !!!

(Stack) ..... defw $0000 [Define_menu] ----- NO REINICIA !!!
(Sound) ..... defw $0000 [BEEP], [Sound_Generator] ----- NO REINICIA !!!

; ------------------------------------------------------------------------------------------------------------------

Estas 2 variables sólo se utilizan en las pantallas de menú. Se pueden utilizar para otra cosa IN GAME.

(Start_counter) ..... defw $0000 [Press_START], [Press_START_KEMPSTON], [Press_START_SINCLAIR] ----- NO REINICIA !!!
(Start_counter_2) ..... db $05 [Press_START_KEMPSTON], [Press_START_SINCLAIR] ----- NO REINICIA !!!

; ------------------------------------------------------------------------------------------------------------------

(Keyboard_db_box) ..... db $24, $1c, $04, $20 [Active_sinclair_joystick] ----- NO REINICIA !!!

(Move_LEFT) ..... db $24 [Active_sinclair_joystick] ----- NO REINICIA !!!
(Move_RIGHT) ..... db $1c [Active_sinclair_joystick] ----- NO REINICIA !!!
(Move_FIRE) ..... db $04 [Active_sinclair_joystick] ----- NO REINICIA !!!
(Move_SHIELD) ..... db $20 [Active_sinclair_joystick] ----- NO REINICIA !!!

(Move_LEFT_ASCII_CODE) ..... db $31, $00, $00, $00, $00, $00 ----- NO REINICIA !!!
(Move_RIGHT_ASCII_CODE) ..... db $32, $00, $00, $00, $00, $00 ----- NO REINICIA !!!
(Move_FIRE_ASCII_CODE) ..... db $35, $00, $00, $00, $00, $00 ----- NO REINICIA !!!
(Move_SHIELD_ASCII_CODE) ..... db $53, $50, $41, $43, $45, $00 ----- NO REINICIA !!!

(Numero_de_teclas_definidas) ..... db $00 ----- NO REINICIA !!!

(Max_time_to_appear_entities) ..... db 0 [Inicializa_Nivel] ----- NO REINICIA !!!
(Decrease_top_time_entities) ..... db 0 [Inicializa_Nivel] ----- NO REINICIA !!!
(Min_time_to_appear_entities) ..... db 0 [Inicializa_Nivel] ----- NO REINICIA !!!				 
(CLOCK_disparos_de_entidades) ..... db 0 [Inicializa_Nivel] ----- NO REINICIA !!!
(Repone_CLOCK_disparos) ..... db 0 [Inicializa_Nivel] ----- NO REINICIA !!!
(Numero_de_entidades) ..... db 0 [Inicializa_Nivel] ----- NO REINICIA !!!	

(Puntero_unidades_grandes) ..... defw 0	[Num_de_entidades_a_decimal] ----- NO REINICIA !!!	
(Puntero_decenas_grandes) ..... defw 0 [Num_de_entidades_a_decimal] ----- NO REINICIA !!!	

(Unidades_marcador_SCORE) ..... db 0 [Score_to_decimal] ----- NO REINICIA !!!
(Decenas_marcador_SCORE) ..... db 0 [Score_to_decimal] ----- NO REINICIA !!!
(Centenas_marcador_SCORE) ..... db 0 [Score_to_decimal] ----- NO REINICIA !!!
(Unidades_de_millar_marcador_SCORE) ..... db 0 [Score_to_decimal] ----- NO REINICIA !!!
(Decenas_de_millar_marcador_SCORE) ..... db 0 [Score_to_decimal] ----- NO REINICIA !!!

(Score_Ctrl) ..... db 0 [Score_to_decimal] ----- NO REINICIA !!!
(Datos_level_msg) ..... defw 0 [Print_level_msg] ----- NO REINICIA !!!

(Puntero_indice_master) defw 0 [Situa_en_Caja_Master] ----- NO REINICIA !!!

(Clase) db 0 ..... [Prepara_Cajas_Master] ----- NO REINICIA !!!
(Entity_definition_data_pointer) defw 0 [Prepara_Cajas_Master] ----- NO REINICIA !!!

(Tipo) db 0	..... [Prepara_Cajas_Master] ----- NO REINICIA !!!			
(Filas) db 0 ..... [Prepara_Cajas_Master] ----- NO REINICIA !!!												   
(Columns) db 0 ..... [Prepara_Cajas_Master] ----- NO REINICIA !!!												
(Contador_de_vueltas) db 0 ..... [Prepara_Cajas_Master] ----- NO REINICIA !!!									
(Indice_Sprite_der) defw 0 ..... [Prepara_Cajas_Master] ----- NO REINICIA !!!
(Indice_Sprite_izq) defw 0 ..... [Prepara_Cajas_Master] ----- NO REINICIA !!!
(Posicion_inicio) defw 0 ..... [Prepara_Cajas_Master] ----- NO REINICIA !!!										
(Attr) db 0 ..... [Prepara_Cajas_Master] ----- NO REINICIA !!! 													
(Posicion_inicio) defw 0 ..... [Prepara_Cajas_Master] ----- NO REINICIA !!!












;>>> Variables o cajas que SE REINICIAN con GAME OVER !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!

(Puntero_indice_NIVELES) ..... defw Indice_de_niveles [Inicializa_Nivel] ----- REINICIA GAME OVER !!!
(Puntero_de_vidas) ..... defw Tabla_marcador_de_vidas [Pinta_Vida], [Borra_vida] ----- REINICIA GAME OVER !!!
(Puntero_de_escudos) .....defw Tabla_marcador_de_escudos [Pinta_Escudo] ----- REINICIA GAME OVER !!!

(Score_hex) ..... defw $0000 Actualiza_Score [Main_routines] ----- REINICIA GAME OVER !!!

(Puntero_de_unidades_Score) ..... defw Cero_Score [Actualiza_Punteros_Score] ----- REINICIA GAME OVER !!!
(Puntero_de_decenas_Score) ..... defw Cero_Score [Actualiza_Punteros_Score] ----- REINICIA GAME OVER !!!
(Puntero_de_centenas_Score) ..... defw Cero_Score [Actualiza_Punteros_Score] ----- REINICIA GAME OVER !!!
(Puntero_de_um_Score) ..... defw Cero_Score [Actualiza_Punteros_Score] ----- REINICIA GAME OVER !!!
(Puntero_de_dm_Score) ..... defw Cero_Score [Actualiza_Punteros_Score] ----- REINICIA GAME OVER !!!

Puntero_de_mensajes_de_niveles defw Msg_level_index [Print_text_msg] ----- REINICIA GAME OVER !!!










;>>> Variables o cajas que SE REINICIAN SIEMPRE, CADA VEZ QUE INICIAMOS NUEVO NIVEL !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!

(Puntero_de_almacen_de_mov_masticados) ..... defw Line_0 [make_stars] ----- REINICIA !!!

(Album_de_pintado) ..... defw Scanlines_album                   ----- REINICIA !!!
(Album_de_borrado) ..... defw Scanlines_album_2                 ----- REINICIA !!!
(Scanlines_album_SP) ..... defw Scanlines_album                   ----- REINICIA !!!

(Album_de_pintado_Amadeus) ..... defw Amadeus_scanlines_album             ----- REINICIA !!!
(Album_de_borrado_Amadeus) ..... defw Amadeus_scanlines_album_2           ----- REINICIA !!!

(Album_de_borrado_disparos_Amadeus) ..... defw Amadeus_disparos_scanlines_album_2         ----- REINICIA !!!

(Album_de_pintado_disparos_Entidades) ..... defw Entidades_disparos_scanlines_album           ----- REINICIA !!!
(Nivel_scan_disparos_album_de_pintado) ..... defw Entidades_disparos_scanlines_album          ----- REINICIA !!!
(Album_de_borrado_disparos_Entidades) ..... defw Entidades_disparos_scanlines_album_2         ----- REINICIA !!!

(RND_SP) ..... defw Numeros_aleatorios [Extrae_numero_aleatorio_y_avanza] ----- REINICIA !!!

(UNIDADES_Marcador_decimal_de_entidades) ..... db 0 [Num_de_entidades_a_decimal] ----- REINICIA !!!			
(DECENAS_Marcador_decimal_de_entidades) ..... db 0 [Num_de_entidades_a_decimal] ----- REINICIA !!! 					



















