// Cámara centrada (horizontal) y con el jugador en la parte baja (vertical)
// Es la única que mueve la vista: el "seguir objeto" de la sala está apagado para que no se peleen
var _cam = view_camera[0];

if (_cam != -1)
{
    var _ancho = camera_get_view_width(_cam);
    var _alto = camera_get_view_height(_cam);

    // Sacudida de cámara (golpes, impactos y muertes de enemigos). Se va apagando sola
    var _sacudida_x = 0;
    var _sacudida_y = 0;

    if (global.sacudida > 0)
    {
        global.sacudida = min(global.sacudida, 60); // techo para que no se acumule sin límite
        _sacudida_x = random_range(-global.sacudida, global.sacudida);
        _sacudida_y = random_range(-global.sacudida, global.sacudida);
        global.sacudida = max(global.sacudida * 0.85 - 0.5, 0);
    }

    // Los pies del jugador quedan 32 px arriba del borde de abajo. Nunca se ve fuera de la sala.
    // Se redondea para que los sprites no tiemblen entre píxeles
    var _vista_x = clamp(x - _ancho / 2 + _sacudida_x, 0, room_width - _ancho);
    var _vista_y = clamp(y - _alto + 32 + _sacudida_y, 0, room_height - _alto);
    camera_set_view_pos(_cam, round(_vista_x), round(_vista_y));
}
