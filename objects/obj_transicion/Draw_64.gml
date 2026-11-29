var ancho_gui = display_get_gui_width();
var alto_gui = display_get_gui_height();

draw_set_alpha(alfa);
draw_set_color(c_black);
draw_rectangle(0, 0, ancho_gui, alto_gui, false);
draw_set_alpha(1);

// Si la carga tarda, se avisa para que no parezca que el juego se trabó
if (estado == "cargar" && tiempo_carga > 20)
{
    var e = ancho_gui / 3840;
    draw_set_font(fnt_debug);
    draw_set_halign(fa_right);
    draw_set_valign(fa_bottom);
    var puntos = string_repeat(".", (tiempo_carga div 20) mod 4);
    dibujar_texto_contorno(ancho_gui - 120 * e, alto_gui - 100 * e, "CARGANDO" + puntos, 0.8 * e, c_white, 4 * e);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}
