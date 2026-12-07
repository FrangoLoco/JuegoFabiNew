// Sombra en el suelo y "!" arriba de la pantalla mientras avisa; la sombra sigue mientras cae
if (estado == "aviso" || estado == "cayendo")
{
    var progreso = (estado == "aviso") ? 1 - temporizador / tiempo_aviso : 1;
    var tam = 0.4 + 0.6 * progreso;
    draw_set_color(c_black);
    draw_set_alpha(0.2 + 0.4 * progreso);
    draw_ellipse(x - 550 * tam, y_suelo - 60 * tam, x + 550 * tam, y_suelo + 60 * tam, false);
    draw_set_alpha(1);
}
if (estado == "aviso")
{
    // Amarillo mientras te sigue, rojo cuando ya se quedó fijo
    var fijo = temporizador <= tiempo_aviso - tiempo_rastreo;
    var pulso = 1 + 0.15 * sin(current_time / 60);
    dibujar_exclamacion(x, camera_get_view_y(view_camera[0]) + 320, 5 * pulso, fijo ? make_color_rgb(255, 60, 60) : make_color_rgb(255, 230, 60));
    exit;
}

event_inherited(); // Dibujo normal de enemigo
