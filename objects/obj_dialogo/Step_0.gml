if (indice_linea >= array_length(lineas)) exit; 

tiempo_anim_burbuja += vel_anim_burbuja;
tiempo_anim_cara += vel_anim_cara;

frame_burbuja = floor(tiempo_anim_burbuja) mod sprite_get_number(spr_dialogo_burbuja);
frame_cara = floor(tiempo_anim_cara) mod sprite_get_number(lineas[indice_linea].cara);

var linea_actual = lineas[indice_linea];

if (caracteres_mostrados < string_length(linea_actual.texto)) {
    tiempo_letra += velocidad_texto;
    
    if (tiempo_letra >= 1) {
        caracteres_mostrados += 1;
        tiempo_letra = 0;
        
        var tiene_voz = variable_struct_exists(linea_actual, "voz");
        
        if (tiene_voz) {
            var letra_actual = string_char_at(linea_actual.texto, caracteres_mostrados);
            
            if (letra_actual != " " && letra_actual != letra_anterior) {
                contador_sonido_letra += 1;
                
                if (contador_sonido_letra >= 2) {
                    if (!audio_is_playing(linea_actual.voz)) {
                        audio_play_sound(linea_actual.voz, 1, false, 1, random_range(0.9, 1.1));
                    }
                    contador_sonido_letra = 0; 
                }
            }
            letra_anterior = letra_actual;
        }
    }
}

if (keyboard_check_pressed(vk_space) || keyboard_check_pressed(ord("Z")) || keyboard_check_pressed(vk_enter)) {
    if (caracteres_mostrados < string_length(linea_actual.texto)) {
        caracteres_mostrados = string_length(linea_actual.texto);
    } 
    else {
        indice_linea += 1;
        caracteres_mostrados = 0;
        tiempo_letra = 0;
        tiempo_anim_cara = 0; 
        letra_anterior = ""; 
        contador_sonido_letra = 0; 

        if (indice_linea >= array_length(lineas)) {
            if (variable_struct_exists(linea_actual, "voz")) {
                audio_stop_sound(linea_actual.voz); 
            }
            room_goto(rm_01); 
            instance_destroy();
            exit;
        }
    }
}