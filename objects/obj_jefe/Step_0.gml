aparicion = lerp(aparicion, 1, 0.04);
vida_mostrada = lerp(vida_mostrada, vida, 0.06);
if (destello_barra > 0) destello_barra -= 1;
if (tiempo_aviso_furia > 0) tiempo_aviso_furia -= 1;

switch (estado)
{
    case "intro":
        temporizador -= 1;
        if (temporizador <= 0)
        {
            estado = "pelea";
            temporizador = 30;
            audio_stop_sound(snd_fondo);
            musica = audio_play_sound(snd_combate, 7, true);
        }
        break;

    case "pelea":
        avisar_combate(30); // El guía se esconde toda la pelea
        // Espera a que se vaya el ataque anterior y descansa un poco
        if (instance_exists(obj_jefe_golpe) || instance_exists(obj_jefe_mano)) break;
        temporizador -= 1;
        if (temporizador <= 0)
        {
            lanzar(patron[paso mod array_length(patron)]);
            paso += 1;
            temporizador = furia ? 25 : 55;
        }
        break;

    case "muerte":
        temporizador -= 1;
        if (temporizador mod 15 == 0 && instance_exists(obj_player))
        {
            // Explosiones de jugo por toda la pantalla
            var cam = view_camera[0];
            crear_particulas(camera_get_view_x(cam) + random(camera_get_view_width(cam)), camera_get_view_y(cam) + random(camera_get_view_height(cam) * 0.6), 12, make_color_rgb(255, 170, 90), 35);
            sacudir_camara(15);
        }
        if (temporizador <= 0)
        {
            if (musica != -1) audio_stop_sound(musica);
            ir_a_sala(rm_cinematica_final);
        }
        break;
}
