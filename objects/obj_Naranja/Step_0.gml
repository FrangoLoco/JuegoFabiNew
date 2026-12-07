event_inherited();
if (actualizar_emboscada()) exit; // Escondida en el árbol o cayendo

// --- GRAVEDAD Y COLISIÓN CON EL SUELO ---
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

// En furia (menos de la mitad de vida) se pone roja y ataca más rápido y con más semillas
if (furia) image_blend = make_color_rgb(255, 160, 160);

var jugador_cerca = instance_exists(obj_player) && point_distance(x, y, obj_player.x, obj_player.y) <= distancia_deteccion;

switch (estado)
{
    case "idle":
        sprite_index = spr_naranja_ojo;
        temblor = 0;
        if (jugador_cerca) {
            estado = "carga";
            temporizador = furia ? 35 : tiempo_carga;
            sprite_index = spr_naranja_enojada;
            escala_x = 0.85;
            escala_y = 1.15;
        }
        break;

    case "carga":
        // Se infla y tiembla cada vez más: avisa que va a disparar
        temporizador -= 1;
        var progreso = 1 - temporizador / (furia ? 35 : tiempo_carga);
        temblor = lerp(2, furia ? 14 : 10, progreso);
        escala_x = 1 + 0.2 * progreso;
        escala_y = 1 + 0.2 * progreso;
        if (temporizador <= 0) {
            estado = "rafaga";
            disparos_restantes = furia ? 3 : disparos_rafaga;
            temporizador = 0;
            temblor = 0;
        }
        break;

    case "rafaga":
        sprite_index = spr_naranja_ataque;
        temporizador -= 1;
        if (temporizador <= 0) {
            // Cada semilla apunta a donde está el jugador en ese momento
            var objetivo_x = x;
            var objetivo_y = y;
            if (instance_exists(obj_player)) {
                objetivo_x = obj_player.x;
                objetivo_y = (obj_player.bbox_top + obj_player.bbox_bottom) / 2;
            }
            var angulo = point_direction(x, y, objetivo_x, objetivo_y);
            disparar_semilla(angulo);
            if (furia) {
                disparar_semilla(angulo - apertura_abanico);
                disparar_semilla(angulo + apertura_abanico);
            }

            // Retroceso: se aplasta, brinca un poquito y suelta jugo
            escala_x = 1.35;
            escala_y = 0.7;
            vel_v = -10;
            crear_particulas(x, y, 3, color_jugo, 12);
            sacudir_camara(6);

            disparos_restantes -= 1;
            temporizador = tiempo_entre_disparos;
            if (disparos_restantes <= 0) {
                estado = "descanso";
                temporizador = furia ? 80 : cooldown_ataque;
            }
        }
        break;

    case "descanso":
        sprite_index = spr_naranja_ojo;
        temporizador -= 1;
        if (temporizador <= 0) estado = "idle";
        break;
}

// Mientras ataca el guía se esconde
if (estado == "carga" || estado == "rafaga") avisar_combate(150);
