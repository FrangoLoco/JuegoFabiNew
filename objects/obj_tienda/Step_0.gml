fotograma += 1;
aparicion = lerp(aparicion, 1, 0.2);
if (tiempo_mensaje > 0) tiempo_mensaje -= 1;
for (var k = 0; k < array_length(escala_slots); k++) escala_slots[k] = lerp(escala_slots[k], 1, 0.2);

var izquierda = keyboard_check_pressed(vk_left) || keyboard_check_pressed(ord("A")) || keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W"));
var derecha = keyboard_check_pressed(vk_right) || keyboard_check_pressed(ord("D")) || keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"));
var aceptar = keyboard_check_pressed(ord("Z")) || keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space);
var cancelar = keyboard_check_pressed(vk_escape) || keyboard_check_pressed(vk_backspace) || keyboard_check_pressed(ord("C"));
var toques = toques_nuevos();
var mx = device_mouse_x_to_gui(0);
var my = device_mouse_y_to_gui(0);
var mouse_se_movio = (mx != mouse_anterior_x || my != mouse_anterior_y);
mouse_anterior_x = mx;
mouse_anterior_y = my;

// 1. Confirmación abierta: SI / NO
if (confirmacion != undefined)
{
    if (izquierda || derecha) confirmacion.opcion = 1 - confirmacion.opcion;
    var elegida = aceptar ? confirmacion.opcion : -1;
    if (cancelar) elegida = 1;

    for (var i = 0; i < 2; i++)
    {
        var r = rect_opcion_confirmacion(i);
        if (mouse_se_movio && point_in_rectangle(mx, my, r[0], r[1], r[2], r[3])) confirmacion.opcion = i;
        for (var t = 0; t < array_length(toques); t++)
            if (point_in_rectangle(toques[t][0], toques[t][1], r[0], r[1], r[2], r[3])) elegida = i;
    }

    if (elegida != -1) fotograma_confirmacion = fotograma;
    if (elegida == 0) confirmar();
    else if (elegida == 1) confirmacion = undefined;
    exit;
}

// 2. Ventana de la tienda: objetos a la venta y botón SALIR
var total = array_length(catalogo) + 1;
if (izquierda) seleccion = (seleccion - 1 + total) mod total;
if (derecha) seleccion = (seleccion + 1) mod total;

if (cancelar)
{
    cerrar();
    exit;
}

var e = escala();
var elegido = aceptar ? seleccion : -1;
for (var k = 0; k < total; k++)
{
    var r;
    if (k < array_length(catalogo))
    {
        var c = centro_slot(k);
        var m = medio_slot * e;
        r = [c[0] - m, c[1] - m, c[0] + m, c[1] + m];
    }
    else r = rect_salir();

    if (mouse_se_movio && point_in_rectangle(mx, my, r[0], r[1], r[2], r[3])) seleccion = k;
    for (var t = 0; t < array_length(toques); t++)
        if (point_in_rectangle(toques[t][0], toques[t][1], r[0], r[1], r[2], r[3])) elegido = k;
}

if (elegido == array_length(catalogo)) cerrar();
else if (elegido != -1) pedir_compra(elegido);
