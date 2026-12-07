if (keyboard_check_pressed(vk_f1)) panel_visible = !panel_visible;
if (tiempo_mensaje > 0) tiempo_mensaje -= 1;

if (modo_dios) with (obj_player) vida = vida_max;

// Teclas
for (var i = 0; i < array_length(acciones); i++)
{
    if (acciones[i].tecla != -1 && keyboard_check_pressed(acciones[i].tecla)) ejecutar(acciones[i].id);
}

// Clic o toque en el panel
if (!panel_visible) exit;
var toques = toques_nuevos();
for (var t = 0; t < array_length(toques); t++)
{
    for (var i = 0; i < array_length(acciones); i++)
    {
        var r = rect_accion(i);
        if (point_in_rectangle(toques[t][0], toques[t][1], r[0], r[1], r[2], r[3])) ejecutar(acciones[i].id);
    }
}
