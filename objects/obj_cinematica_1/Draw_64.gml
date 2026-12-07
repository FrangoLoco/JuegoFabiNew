if (indice_actual < array_length(secuencia))
{

    var spr_actual = secuencia[indice_actual].spr;
    var duracion = secuencia[indice_actual].duracion;
    var ancho_gui = display_get_gui_width();
    var alto_gui = display_get_gui_height();

    var alpha = 1;
    if (tiempo_actual < 30) {
        alpha = tiempo_actual / 30; 
    } else if (tiempo_actual > duracion - 30) {
        alpha = (duracion - tiempo_actual) / 30; 
    }
    alpha = clamp(alpha, 0, 1);

    draw_sprite_stretched_ext(spr_actual, 0, 0, 0, ancho_gui, alto_gui, c_white, alpha);
}

dibujar_boton_saltar();
