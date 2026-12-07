var ancho_gui = display_get_gui_width();
var alto_gui = display_get_gui_height();
var e = ancho_gui / 3840;

if (array_length(secuencia) == 0)
{
    draw_set_font(fnt_debug);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_alpha(min(1, tiempo_texto / 40));
    dibujar_texto_contorno(ancho_gui / 2, alto_gui / 2 - 80 * e, "GRACIAS POR JUGAR", 1.4 * e, make_color_rgb(255, 230, 60), 6 * e);
    dibujar_texto_contorno(ancho_gui / 2, alto_gui / 2 + 120 * e, "(Aqui va la cinematica final)", 0.6 * e, make_color_rgb(150, 155, 170), 3 * e);
    draw_set_alpha(1);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    exit;
}

if (indice_actual >= array_length(secuencia)) exit;

// Cada imagen aparece y se desvanece en 30 fotogramas (como en obj_cinematica_1)
var duracion = secuencia[indice_actual].duracion;
var alpha = 1;
if (tiempo_actual < 30) alpha = tiempo_actual / 30;
else if (tiempo_actual > duracion - 30) alpha = (duracion - tiempo_actual) / 30;
draw_sprite_stretched_ext(secuencia[indice_actual].spr, 0, 0, 0, ancho_gui, alto_gui, c_white, clamp(alpha, 0, 1));
