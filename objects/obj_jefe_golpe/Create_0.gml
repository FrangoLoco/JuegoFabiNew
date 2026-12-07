// Pisotón del jefe: su pie o su mano baja desde arriba de la pantalla y aplasta donde estaba el jugador
// Lo crea obj_jefe. "aviso" (sigue al jugador y luego se queda fijo, con "!" y sombra) -> "cayendo" -> "en_suelo" -> "subiendo"
// En el suelo es cuando se le puede pegar: el daño se le pasa al jefe
event_inherited();
vida_max = 1; // La vida es la del jefe
vida = 1;
fuerza_empuje = 0;
color_jugo = make_color_rgb(255, 170, 90);
recibir_golpe = method(id, golpe_a_parte_del_jefe);

sprite_index = spr_boss_pie; // obj_jefe lo cambia a spr_boss_mano_aplastar para la mano
image_speed = 0;
danio = 25;

estado = "aviso";
tiempo_aviso = 50;    // Fotogramas desde que aparece el "!" hasta que cae
tiempo_rastreo = 20;  // Los primeros fotogramas del aviso sigue al jugador; después ya no se mueve
tiempo_en_suelo = 80; // Lo que se queda en el suelo (aquí se le puede pegar)
temporizador = tiempo_aviso;
vel = 0;
impacto = 0;          // Fotogramas después de caer en los que todavía aplasta
objetivo_x = x;
y_suelo = room_height;

// Distancia del origen a la parte de abajo del sprite (para esconderlo justo arriba de la cámara)
abajo = function()
{
    return (sprite_get_bbox_bottom(sprite_index) + 1 - sprite_get_yoffset(sprite_index)) * image_yscale;
}

aplastar = function()
{
    if (instance_exists(obj_player) && place_meeting(x, y, obj_player)) obj_player.recibir_danio(danio, 60);
}
