draw_self();

// Botón con la tecla para hablar: flota arriba y abajo y parpadea
if (alfa_aviso > 0.01)
{
    var flotar = sin(current_time / 250) * 30;
    var parpadeo = 0.55 + 0.45 * abs(sin(current_time / 300));
    var bx = x;
    var by = bbox_top - 220 + flotar;
    draw_set_font(fnt_debug);
    if (es_movil()) dibujar_boton_cosido(bx, by, 120, "Toca", 0.55, alfa_aviso * parpadeo);
    else dibujar_boton_cosido(bx, by, 110, "E", 1.2, alfa_aviso * parpadeo);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}
