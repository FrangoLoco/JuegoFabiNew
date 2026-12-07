var ocupado = instance_exists(obj_dialogo) || instance_exists(obj_tienda) || instance_exists(obj_transicion);
cerca = !ocupado && instance_exists(obj_player) && !obj_player.muerto
    && abs(obj_player.x - x) < distancia_hablar && abs(obj_player.bbox_bottom - bbox_bottom) < 600;
alfa_aviso = lerp(alfa_aviso, cerca ? 1 : 0, 0.15);
if (!cerca) exit;

// Hablar: tecla E, o tocarlo en la pantalla
var hablar_ahora = keyboard_check_pressed(ord("E"));
var r = rect_toque();
var toques = toques_nuevos();
for (var t = 0; t < array_length(toques); t++)
{
    if (point_in_rectangle(toques[t][0], toques[t][1], r[0], r[1], r[2], r[3])) hablar_ahora = true;
}

if (hablar_ahora)
{
    cerca = false;
    hablar();
}
