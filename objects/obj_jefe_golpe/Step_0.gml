event_inherited(); // Destello, estirar/aplastar

var cam_y = camera_get_view_y(view_camera[0]);

switch (estado)
{
    case "aviso":
        temporizador -= 1;
        if (temporizador > tiempo_aviso - tiempo_rastreo && instance_exists(obj_player))
            objetivo_x = lerp(objetivo_x, obj_player.x, 0.3);
        objetivo_x = clamp(objetivo_x, 700, room_width - 700); // Lejos de las paredes de las orillas
        x = objetivo_x;
        y = cam_y - abajo() - 100; // Escondido justo arriba de la pantalla

        var suelo = collision_line(x, cam_y, x, room_height, obj_colision, false, true);
        y_suelo = (suelo != noone) ? suelo.bbox_top : room_height;

        if (temporizador <= 0)
        {
            estado = "cayendo";
            vel = 30;
        }
        break;

    case "cayendo":
        vel = min(vel + 5, 100);
        escala_x = 0.9;
        escala_y = 1.15;
        aplastar();
        // Aterriza en el suelo que hay debajo de su centro (así no se atora en una pared al caer)
        if (bbox_bottom + vel >= y_suelo)
        {
            y += y_suelo - bbox_bottom - 1;
            estado = "en_suelo";
            temporizador = tiempo_en_suelo;
            impacto = 6;
            escala_x = 1.25;
            escala_y = 0.8;
            sacudir_camara(45);
            crear_particulas(x, y_suelo, 18, make_color_rgb(150, 120, 90), 35);
        }
        else y += vel;
        break;

    case "en_suelo":
        temporizador -= 1;
        if (impacto > 0)
        {
            impacto -= 1;
            aplastar();
        }
        temblor = (temporizador < 20) ? 6 : 0; // Avisa que ya se va a levantar
        if (temporizador <= 0)
        {
            estado = "subiendo";
            temblor = 0;
        }
        break;

    case "subiendo":
        y -= 45;
        if (bbox_bottom < cam_y - 100) instance_destroy();
        break;
}
