if (indice_linea >= array_length(lineas)) exit; 

var linea_actual = lineas[indice_linea];
var e = display_get_gui_width() / 3840;

draw_sprite_ext(spr_dialogo_burbuja, frame_burbuja, burbuja_x, burbuja_y, e, e, 0, c_white, 1);
draw_sprite_ext(linea_actual.cara, frame_cara, cara_x, cara_y, e, e, 0, c_white, 1);

draw_set_font(fnt_dialogo); // Aquí y no en el Create: otros objetos cambian la fuente (por ejemplo el "!" flotante)
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_black);

var texto_recortado = string_copy(linea_actual.texto, 1, caracteres_mostrados);
var interlineado = 125; // En píxeles de la fuente (sin escalar): la letra mide 101 de alto

draw_text_ext_transformed(
    texto_x, texto_y, texto_recortado, interlineado, ancho_maximo_texto, 1.5 * e, 1.5 * e, 0
);

// Opciones de la pregunta (cuando ya terminó de escribirse)
if (caracteres_mostrados >= string_length(linea_actual.texto) && variable_struct_exists(linea_actual, "opciones")) {
    draw_set_font(fnt_debug);
    var total = array_length(linea_actual.opciones);
    for (var i = 0; i < total; i++) {
        var r = rect_opcion(i, total);
        dibujar_boton((r[0] + r[2]) / 2, (r[1] + r[3]) / 2, (r[2] - r[0]) / 2, (r[3] - r[1]) / 2, linea_actual.opciones[i], i == opcion_elegida, 1, e, 1);
    }
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}
