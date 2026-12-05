if (global.sorpresa_player && !animacion_terminada) {
    image_xscale = -1; 
    sprite_index = spr_guia_revelacion; 
    image_speed = 0.2; 
    image_index = 0;   
    animacion_terminada = true; 
}

if (animacion_terminada) {
    if (image_index >= sprite_get_number(sprite_index) - 1) {
        image_speed = 0; 
        image_index = sprite_get_number(sprite_index) - 1; 
    }
}