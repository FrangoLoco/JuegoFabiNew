
vsp = 0;           
grv = 2.5; 
hsp = 0;

estado = "cayendo"; 
tiempo_estado = 0;

sprite_index = spr_player_salto; 
image_speed = 0;                 
image_index = 0;

escala_visual_x = 1;
escala_visual_y = 1;

sonido_reproducido = false; 

mask_index = spr_player_idle; 

if (!variable_global_exists("sorpresa_player")) {
    global.sorpresa_player = false;
}