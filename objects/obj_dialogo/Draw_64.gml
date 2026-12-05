if (indice_linea >= array_length(lineas)) exit; 

var linea_actual = lineas[indice_linea];
var e = display_get_gui_width() / 3840;

draw_sprite_ext(spr_dialogo_burbuja, frame_burbuja, burbuja_x, burbuja_y, e, e, 0, c_white, 1);
draw_sprite_ext(linea_actual.cara, frame_cara, cara_x, cara_y, e, e, 0, c_white, 1);

draw_set_halign(fa_left); 
draw_set_valign(fa_top);
draw_set_color(c_black);

var texto_recortado = string_copy(linea_actual.texto, 1, caracteres_mostrados);
var interlineado = 100 * e; 

draw_text_ext_transformed(
    texto_x, texto_y, texto_recortado, interlineado, ancho_maximo_texto, 1.5 * e, 1.5 * e, 0
);