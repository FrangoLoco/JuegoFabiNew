switch (estado)
{
    case "cayendo":
        vsp = min(vsp + grv, 35); 
        
        if (place_meeting(x, y + vsp, obj_colision)) {
            while (!place_meeting(x, y + sign(vsp), obj_colision)) {
                y += sign(vsp);
            }
            vsp = 0;
            estado = "estirandose";
            tiempo_estado = 0;
            sonido_reproducido = false; 
        } else {
            y += vsp;
        }
        break;
        
    case "estirandose":
        tiempo_estado += 1;
        
        if (tiempo_estado < 15) {
            escala_visual_x = 1.15; 
            escala_visual_y = 0.85; 
        } 
        else {
            if (!sonido_reproducido) {
                audio_play_sound(snd_exclamacion, 1, false); 
                
                var signo = instance_create_depth(x, bbox_top - 60, -1000, obj_texto_flotante);
                signo.texto = "!";
                signo.color = make_color_rgb(255, 230, 60);
                signo.escala = 3;
                signo.vel_y = -2;
                signo.duracion = 30;
                
                global.sorpresa_player = true; 
                sonido_reproducido = true; 
            }
            
            escala_visual_x = 1;
            escala_visual_y = 1;
            
            estado = "sorpresa";
            tiempo_estado = 0;
            sprite_index = spr_player_idle; 
        }
        break;
        
    case "sorpresa":
        tiempo_estado += 1;
        break;
}