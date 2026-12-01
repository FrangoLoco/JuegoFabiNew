event_inherited();

// --- GRAVEDAD Y COLISIÓN CON EL SUELO (NUEVO) ---
if (vel_v < vel_max) {
    vel_v += gravedad;
}

if (place_meeting(x, y + vel_v, obj_colision)) {
    while (!place_meeting(x, y + sign(vel_v), obj_colision)) {
        y += sign(vel_v);
    }
    vel_v = 0;
}

y += vel_v;
// ------------------------------------------------

// En furia (menos de la mitad de vida) se pone roja y ataca más seguido
if (furia) {
    image_blend = make_color_rgb(255, 160, 160);
    cooldown_ataque = 80;
}

// Mientras está enojada o disparando el guía se esconde
if (estado != "idle") avisar_combate(150);

// Tiembla mientras se enoja para avisar que va a disparar
temblor = (estado == "enojada" && image_speed > 0) ? (furia ? 10 : 6) : 0;

if (instance_exists(obj_player)) {
    var dis = point_distance(x, y, obj_player.x, obj_player.y);

    if (estado == "idle" && puedo_atacar) {
        if (dis <= distancia_deteccion) {
            estado = "enojada";
            sprite_index = spr_naranja_enojada;
            image_index = 0;
            image_speed = furia ? 0.25 : 0.15;
            ha_disparado = false;
            escala_x = 0.85;
            escala_y = 1.15;
        }
    }
}