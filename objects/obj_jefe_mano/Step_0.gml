event_inherited(); // Destello, estirar/aplastar

var cam = view_camera[0];
var cam_x = camera_get_view_x(cam);
var cam_y = camera_get_view_y(cam);
var cam_w = camera_get_view_width(cam);

// Se acomoda según el lado (obj_jefe lo elige después de crearla)
if (!iniciado)
{
    iniciado = true;
    var suelo = collision_line(cam_x + cam_w / 2, cam_y, cam_x + cam_w / 2, room_height, obj_colision, false, true);
    var y_suelo = (suelo != noone) ? suelo.bbox_top : room_height;

    switch (lado)
    {
        case "izquierda": // Apunta a la derecha
            mirar = -1;
            direccion_dedo = 0;
            dentro_x = cam_x + 250;   fuera_x = cam_x - 1100;
            dentro_y = y_suelo - 900; fuera_y = dentro_y;
            break;
        case "derecha": // Apunta a la izquierda (como el sprite)
            mirar = 1;
            direccion_dedo = 180;
            dentro_x = cam_x + cam_w - 250; fuera_x = cam_x + cam_w + 1100;
            dentro_y = y_suelo - 900;       fuera_y = dentro_y;
            break;
        case "arriba": // Girada para apuntar hacia abajo, cerca del jugador
            image_angle = 90;
            direccion_dedo = 270;
            var objetivo = instance_exists(obj_player) ? obj_player.x : cam_x + cam_w / 2;
            dentro_x = clamp(objetivo + random_range(-600, 600), cam_x + 500, cam_x + cam_w - 500);
            fuera_x = dentro_x;
            dentro_y = cam_y + 250; fuera_y = cam_y - 1100;
            break;
    }
    x = fuera_x;
    y = fuera_y;
}

switch (estado)
{
    case "entrando":
        x = lerp(x, dentro_x, 0.15);
        y = lerp(y, dentro_y, 0.15);
        if (point_distance(x, y, dentro_x, dentro_y) < 10)
        {
            estado = "apuntando";
            temporizador = 0;
        }
        break;

    case "apuntando":
        temporizador += 1;
        temblor = (temporizador < momento_llamar) ? 5 : 0;
        if (temporizador == momento_llamar)
        {
            llamar_enemigo();
            escala_x = 1.2; // Sacudida al señalar
            escala_y = 0.85;
            sacudir_camara(12);
        }
        if (temporizador >= tiempo_apuntando) estado = "saliendo";
        break;

    case "saliendo":
        x = lerp(x, fuera_x, 0.12);
        y = lerp(y, fuera_y, 0.12);
        if (point_distance(x, y, fuera_x, fuera_y) < 30) instance_destroy();
        break;
}
