// Room Start (aquí ya existen todas las instancias de la sala)
// Si se viene de otra sala, aparece junto a la entrada que regresa a ella en vez de en el inicio de la sala
var sala_anterior = global.sala_anterior;

// Escalera: aparece agarrado a ella, abajo de donde se cambia de sala
var escalera = noone;
with (obj_escalera) if (sala_destino == sala_anterior) escalera = id;
if (escalera != noone)
{
    x = (escalera.bbox_left + escalera.bbox_right) / 2;
    y = escalera.bbox_top + 2400;
    en_escalera = true;
}

// Tabla: aparece a un lado, hacia el centro de la sala (sin tocarla para que no se suba otra vez)
var tabla = noone;
with (obj_tabla) if (sala_destino == sala_anterior) tabla = id;
if (tabla != noone)
{
    direccion_visual = (tabla.x < room_width / 2) ? 1 : -1;
    x = tabla.x + direccion_visual * 900;
    y = tabla.bbox_bottom - 200; // Cae al suelo con la gravedad
}

ultimo_suelo_x = x;
ultimo_suelo_y = y;
with (obj_guia) colocar_junto_al_jugador();
