// Cajas de colisión (F11): suelo/paredes en azul, jugador en verde, enemigos en rojo, golpes del jugador en amarillo
if (!ver_hitboxes) exit;

// Las líneas de 1 píxel casi no se ven con la cámara alejada, así que el contorno es grueso
var contorno = function(_inst, _color)
{
    var g = 10;
    draw_set_color(_color);
    with (_inst)
    {
        draw_rectangle(bbox_left, bbox_top, bbox_right, bbox_top + g, false);
        draw_rectangle(bbox_left, bbox_bottom - g, bbox_right, bbox_bottom, false);
        draw_rectangle(bbox_left, bbox_top, bbox_left + g, bbox_bottom, false);
        draw_rectangle(bbox_right - g, bbox_top, bbox_right, bbox_bottom, false);
    }
}

draw_set_alpha(0.25);
draw_set_color(c_aqua);
with (obj_colision) draw_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, false);
draw_set_color(c_yellow);
with (obj_hitbox_ataque) draw_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, false);
draw_set_alpha(1);

contorno(obj_colision, c_aqua);
contorno(obj_player, c_lime);
contorno(obj_enemigo_padre, c_red);
contorno(obj_hitbox_ataque, c_yellow);
contorno(obj_tabla, c_fuchsia);
contorno(obj_escalera, c_fuchsia);
