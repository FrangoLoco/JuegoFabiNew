// Título "Jefe del Bosque" arriba y su barra de vida debajo
// Van entre la vida del jugador (izquierda) y las monedas (derecha) para no taparlos
var e = display_get_gui_width() / 3840;
var alfa = aparicion;
if (estado == "muerte") alfa = clamp((temporizador - 150) / 60, 0, 1); // Se desvanece al morir

var x1 = 1480 * e;
var x2 = 3280 * e;
var y1 = 175 * e;
var y2 = 240 * e;
var cx = (x1 + x2) / 2;

draw_set_font(fnt_debug);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

if (alfa > 0.01)
{
    draw_set_alpha(alfa);
    dibujar_texto_contorno(cx, 100 * e, "JEFE DEL BOSQUE", 0.75 * e, furia ? make_color_rgb(255, 120, 120) : c_white, 4 * e);

    // Marco, la vida que se acaba de perder en blanco y la vida actual en rosa (roja en furia)
    var borde = 14 * e;
    dibujar_marco(x1 - borde, y1 - borde, x2 + borde, y2 + borde, borde, COLOR_FONDO_BARRA);
    var ancho = x2 - x1;
    draw_set_color(c_white);
    draw_rectangle(x1, y1, x1 + ancho * clamp(vida_mostrada / vida_max, 0, 1), y2, false);
    var color_vida = furia ? make_color_rgb(230, 30, 50) : COLOR_ROSA;
    if (destello_barra > 0) color_vida = merge_color(color_vida, c_white, destello_barra / 12);
    draw_set_color(color_vida);
    draw_rectangle(x1, y1, x1 + ancho * clamp(vida / vida_max, 0, 1), y2, false);
}

// Avisos grandes en medio de la pantalla
var cy = display_get_gui_height() * 0.35;
if (tiempo_aviso_furia > 0)
{
    draw_set_alpha(min(1, tiempo_aviso_furia / 30));
    dibujar_texto_contorno(display_get_gui_width() / 2, cy, "EL JEFE SE ENFURECE!", 1.2 * e, make_color_rgb(255, 60, 60), 6 * e);
}
if (estado == "muerte")
{
    draw_set_alpha(min(1, (240 - temporizador) / 30));
    dibujar_texto_contorno(display_get_gui_width() / 2, cy, "JEFE DERROTADO", 1.6 * e, make_color_rgb(255, 230, 60), 8 * e);
}

draw_set_alpha(1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
