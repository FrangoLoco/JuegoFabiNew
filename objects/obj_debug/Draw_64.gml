var e = escala();
draw_set_font(fnt_debug);
draw_set_valign(fa_middle);

// Aviso de la última acción (arriba al centro, debajo del tutorial)
if (tiempo_mensaje > 0)
{
    draw_set_halign(fa_center);
    draw_set_alpha(min(1, tiempo_mensaje / 20));
    dibujar_texto_contorno(display_get_gui_width() / 2, 480 * e, mensaje, 0.8 * e, make_color_rgb(255, 230, 60), 4 * e);
    draw_set_alpha(1);
}

draw_set_halign(fa_left);
if (!panel_visible)
{
    var re = rect_encabezado();
    dibujar_texto_contorno(re[0] + 10 * e, panel_y * e, es_movil() ? "DEBUG (toca aqui)" : "F1: debug", 0.5 * e, c_white, 3 * e);
    draw_set_valign(fa_top);
    exit;
}

// Fondo del panel
var r0 = rect_accion(0);
var r_ultimo = rect_accion(array_length(acciones) - 1);
var panel_x1 = r0[0] - 20 * e;
var panel_y1 = panel_y * e - 20 * e;
draw_set_alpha(0.65);
draw_set_color(c_black);
draw_rectangle(panel_x1, panel_y1, r0[2] + 20 * e, r_ultimo[3] + 20 * e, false);
draw_set_alpha(1);

// Información
var info_x = r0[0];
var renglon = alto_renglon() * e;
var info_y = panel_y * e + renglon / 2;
var texto_jugador = "Jugador: no hay";
if (instance_exists(obj_player))
    texto_jugador = "Jugador: " + string(round(obj_player.x)) + ", " + string(round(obj_player.y)) + "  vida " + string(obj_player.vida) + "  " + obj_player.estado;

dibujar_texto_contorno(info_x, info_y, es_movil() ? "DEBUG  (toca para ocultar)" : "DEBUG  (F1 ocultar)", 0.55 * e, make_color_rgb(255, 230, 60), 3 * e);
dibujar_texto_contorno(info_x, info_y + renglon, "Sala: " + room_get_name(room) + "   FPS: " + string(fps) + " (" + string(round(fps_real)) + ")", 0.42 * e, c_white, 3 * e);
dibujar_texto_contorno(info_x, info_y + renglon * 2, texto_jugador, 0.42 * e, c_white, 3 * e);
dibujar_texto_contorno(info_x, info_y + renglon * 3, "Instancias: " + string(instance_count) + "   Enemigos: " + string(instance_number(obj_enemigo_padre)), 0.42 * e, c_white, 3 * e);

// Acciones (las que se prenden y apagan muestran su estado)
for (var i = 0; i < array_length(acciones); i++)
{
    var a = acciones[i];
    var r = rect_accion(i);
    var tecla = "";
    if (a.tecla != -1 && !es_movil()) tecla = "F" + string(a.tecla - vk_f1 + 1); // En celular no hay teclas
    var estado = "";
    if (a.id == "dios") estado = modo_dios ? "  [SI]" : "  [NO]";
    if (a.id == "hitboxes") estado = ver_hitboxes ? "  [SI]" : "  [NO]";

    var sobre = point_in_rectangle(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), r[0], r[1], r[2], r[3]);
    if (sobre)
    {
        draw_set_alpha(0.3);
        draw_set_color(c_white);
        draw_rectangle(r[0], r[1], r[2], r[3], false);
        draw_set_alpha(1);
    }
    var centro_y = (r[1] + r[3]) / 2;
    dibujar_texto_contorno(r[0] + 10 * e, centro_y, tecla, 0.45 * e, make_color_rgb(150, 200, 255), 3 * e);
    dibujar_texto_contorno(r[0] + 130 * e, centro_y, a.nombre + estado, 0.45 * e, c_white, 3 * e);
}

draw_set_valign(fa_top);
