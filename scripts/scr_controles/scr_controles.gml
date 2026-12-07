// Controles táctiles para celular. obj_controles_tactiles llena estas variables cada fotograma
// y obj_player / obj_pausa las leen junto con el teclado

// Ponlo en true para ver y probar los controles táctiles en PC con el mouse
#macro PROBAR_CONTROLES_TACTILES false

// true en Android e iOS (o en PC si PROBAR_CONTROLES_TACTILES está activado)
function es_movil()
{
    return os_type == os_android || os_type == os_ios || PROBAR_CONTROLES_TACTILES;
}

// Pone todos los toques en "sin presionar"
function reiniciar_toques()
{
    global.toque_izquierda = false; // Se mantiene mientras el dedo está encima
    global.toque_derecha = false;
    global.toque_arriba = false;    // Botón de salto mantenido: sube escaleras
    global.toque_abajo = false;     // En una escalera, el botón de ataque bajo sirve para bajar
    global.toque_salto = false;     // Solo es true el fotograma en que se toca (como keyboard_check_pressed)
    global.toque_ataque = false;
    global.toque_ataque_bajo = false;
    global.toque_pausa = false;
    global.toque_inventario = false;
}

// Botón "Saltar" de la cinemática del principio (arriba a la derecha). Lo usan obj_cinematica_1 y obj_cinematica_2
// Se salta con un clic o toque en el botón, o con Esc (o el botón de atrás en Android)
function rect_boton_saltar()
{
    var e = display_get_gui_width() / 3840;
    var cx = display_get_gui_width() - 360 * e;
    var cy = 190 * e;
    return [cx - 260 * e, cy - 80 * e, cx + 260 * e, cy + 80 * e];
}

function revisar_saltar_cinematica()
{
    var r = rect_boton_saltar();
    var tocado = mouse_check_button_pressed(mb_left) && point_in_rectangle(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), r[0], r[1], r[2], r[3]);
    if (tocado || keyboard_check_pressed(vk_escape) || keyboard_check_pressed(vk_backspace)) ir_a_sala(rm_01);
}

function dibujar_boton_saltar()
{
    var r = rect_boton_saltar();
    var e = display_get_gui_width() / 3840;
    draw_set_font(fnt_debug);
    draw_set_alpha(0.8);
    dibujar_boton((r[0] + r[2]) / 2, (r[1] + r[3]) / 2, (r[2] - r[0]) / 2, (r[3] - r[1]) / 2, es_movil() ? "SALTAR >>" : "SALTAR (Esc)", false, 1, e, 0.8);
    draw_set_alpha(1);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}

// Toques que empezaron en este fotograma, como [x, y] en la GUI. Cuenta todos los dedos (en PC, el clic del mouse es el dedo 0),
// así un toque funciona aunque haya otro dedo en las flechas
function toques_nuevos()
{
    var lista = [];
    for (var dedo = 0; dedo < 5; dedo++)
    {
        if (device_mouse_check_button_pressed(dedo, mb_left)) array_push(lista, [device_mouse_x_to_gui(dedo), device_mouse_y_to_gui(dedo)]);
    }
    return lista;
}
