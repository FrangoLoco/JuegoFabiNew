// Durante el fundido entre salas el jugador se queda quieto. Muerto, también (ver morir)
if (instance_exists(obj_transicion) || muerto) exit;

// Durante un diálogo o con la tienda abierta también (Z, espacio y el clic avanzan el texto o compran)
if (instance_exists(obj_dialogo) || instance_exists(obj_tienda))
{
    audio_stop_sound(snd_pasos);
    sprite_index = spr_player_idle;
    exit;
}

// 1. Entradas de Control (teclado o botones táctiles en celular)
var key_left = keyboard_check(vk_left) || keyboard_check(ord("A")) || global.toque_izquierda;
var key_right = keyboard_check(vk_right) || keyboard_check(ord("D")) || global.toque_derecha;
var key_jump = keyboard_check_pressed(vk_space) || keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W")) || global.toque_salto;
var key_abajo = keyboard_check(vk_down) || keyboard_check(ord("S")) || global.toque_abajo;
var key_ataque = keyboard_check_pressed(ord("Z")) || global.toque_ataque;
var key_ataque_bajo = keyboard_check_pressed(ord("X")) || (key_ataque && key_abajo) || global.toque_ataque_bajo; 

en_suelo = place_meeting(x, y + 1, obj_colision); // Variable de instancia: la lee obj_guia

// 2. Físicas y Escaleras
var move = key_right - key_left;
hsp = move * walksp;
vsp = vsp + grv;

// --- ESCALERA ---
// Solo cuenta si ya está activada (aparece al pisar obj_boton; mientras tanto está invisible)
var obj_esc = instance_place(x, y, obj_escalera);
if (obj_esc != noone && !obj_esc.visible) obj_esc = noone;

// Arriba/abajo con W/S o las flechas. En celular, mantener el botón de salto sube
var key_arriba = keyboard_check(vk_up) || keyboard_check(ord("W")) || global.toque_arriba;

if (obj_esc == noone) en_escalera = false;
else if ((key_arriba || key_abajo) && estado == "libre") en_escalera = true;

if (en_escalera)
{
    hsp = 0;
    vsp = 0; // Sin gravedad
    var vel_escalera = walksp * 0.7;
    if (key_arriba) vsp = -vel_escalera;
    else if (key_abajo) vsp = vel_escalera;

    // El sprite de escalar está de lado: las manos y las botas van hacia donde mira,
    // así que se pone a un lado del palo de la escalera (el sprite de la escalera tiene mucho espacio vacío)
    var desfase_escalera = 300; // Ajústenlo si las manos no quedan sobre la escalera
    var centro_escalera = (obj_esc.bbox_left + obj_esc.bbox_right) / 2;
    var objetivo_x = centro_escalera - direccion_visual * desfase_escalera;
    if (place_meeting(objetivo_x, y, obj_colision)) objetivo_x = centro_escalera; // Que no se meta en una pared
    x = lerp(x, objetivo_x, 0.2);

    // Subiendo atraviesa los techos y plataformas. Bajando, al llegar al suelo se suelta
    if (vsp > 0 && place_meeting(x, y + vsp, obj_colision))
    {
        while (!place_meeting(x, y + 1, obj_colision)) y += 1;
        vsp = 0;
        en_escalera = false;
    }
    y += vsp;

    // Caminar hacia un lado lo suelta (si no está metido dentro de una plataforma)
    if (move != 0 && !place_meeting(x, y, obj_colision)) en_escalera = false;

    // Llegar hasta arriba lleva a la siguiente sala
    if (bbox_top <= obj_esc.bbox_top && obj_esc.sala_destino != -1) ir_a_sala(obj_esc.sala_destino);
}
else
{
    // --- FÍSICAS NORMALES (suelo, aire, salto) ---
    var bloqueado = (estado == "atacando" && !ataque_actual.moverse);

    if (en_suelo && key_jump && !bloqueado)
    {
        vsp = jumpsp;
        audio_play_sound(snd_salto, 1, false);
    }

    // Colisiones normales
    if (place_meeting(x + hsp, y, obj_colision))
    {
        while (!place_meeting(x + sign(hsp), y, obj_colision)) x += sign(hsp);
        hsp = 0;
    }
    x += hsp;

    // Salidas por las orillas: la izquierda de rm_02 regresa a rm_01 y la derecha de rm_03 lleva a la cinemática del jefe
    // En las demás orillas no se puede salir de la sala
    if (room == rm_02 && x < 0) ir_a_sala(rm_01);
    if (room == rm_03 && x > room_width) ir_a_sala(rm_cinematica_3);
    x = clamp(x, 0, room_width);

    if (place_meeting(x, y + vsp, obj_colision))
    {
        while (!place_meeting(x, y + sign(vsp), obj_colision)) y += sign(vsp);
        vsp = 0;
    }
    y += vsp;
}

// Red de seguridad: si se cae por un hueco de la sala, regresa al último suelo que pisó
if (en_suelo && !en_escalera)
{
    ultimo_suelo_x = x;
    ultimo_suelo_y = y;
}
if (y > room_height + 300)
{
    x = ultimo_suelo_x;
    y = ultimo_suelo_y;
    vsp = 0;
    sacudir_camara(20);
}

// 3. Ataque
if (estado == "libre" && !en_escalera) // No puede atacar mientras escala
{
    if (key_ataque_bajo && en_suelo) iniciar_ataque(ataque_bajo);
    else if (key_ataque || key_ataque_bajo) iniciar_ataque(ataque_alto);
}

if (estado == "atacando")
{
    tiempo_ataque += 1;

    if (!ataque_actual.moverse)
    {
        hsp = impulso_ataque * direccion_visual;
        impulso_ataque *= 0.85;
    }

    if (tiempo_ataque == ataque_actual.golpe_inicio)
    {
        crear_hitbox(ataque_actual);
        impulso_ataque = ataque_actual.impulso;
        if (ataque_actual.impulso > 0) crear_particulas(x, y, 6, make_color_rgb(150, 120, 90), 15);
    }

    if (tiempo_ataque >= ataque_actual.duracion) estado = "libre";
}

// 4. Renderizado jerárquico
if (estado == "atacando")
{
    sprite_index = ataque_actual.sprite;
}
else if (en_escalera) // Sprite de escalera
{
    sprite_index = spr_player_escalera;
}
else
{
    if (!place_meeting(x, y + 1, obj_colision)) 
    {
        sprite_index = spr_player_salto;
    }
    else
    {
        if (hsp == 0) { sprite_index = spr_player_idle; }
        else { sprite_index = spr_player_caminar; }
    }
}

image_speed = (en_escalera && vsp == 0) ? 0 : 1; // Quieto en la escalera no mueve brazos ni piernas

// 5b. Sonido de pasos (no suena en la escalera)
var caminando = (estado == "libre") && !en_escalera && place_meeting(x, y + 1, obj_colision) && (hsp != 0);
if (caminando && !audio_is_playing(snd_pasos)) 
{ 
    audio_play_sound(snd_pasos, 1, true); 
}
else if (!caminando && audio_is_playing(snd_pasos)) 
{ 
    audio_stop_sound(snd_pasos); 
}

// 6. Orientación visual
if (hsp != 0 && estado == "libre" && !en_escalera) direccion_visual = sign(hsp);