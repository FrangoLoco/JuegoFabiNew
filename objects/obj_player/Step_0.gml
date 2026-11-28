// 1. Entradas de Control (teclado o botones táctiles en celular)
var key_left = keyboard_check(vk_left) || keyboard_check(ord("A")) || global.toque_izquierda;
var key_right = keyboard_check(vk_right) || keyboard_check(ord("D")) || global.toque_derecha;
var key_jump = keyboard_check_pressed(vk_space) || keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W")) || global.toque_salto;
var key_abajo = keyboard_check(vk_down) || keyboard_check(ord("S")) || global.toque_abajo;
var key_ataque = keyboard_check_pressed(ord("Z")) || global.toque_ataque;
var key_ataque_bajo = keyboard_check_pressed(ord("C")) || (key_ataque && key_abajo) || global.toque_ataque_bajo; 

var en_suelo = place_meeting(x, y + 1, obj_colision);

// 2. Físicas y Escaleras
var move = key_right - key_left;
hsp = move * walksp;
vsp = vsp + grv;

// Buscamos la escalera
var obj_esc = instance_place(x, y, obj_escalera);

// --- DETECCIÓN DE ESCALERA ---
if (obj_esc != noone)
{
    // Si el jugador está tocando la escalera y presiona Arriba o Abajo
    if (key_abajo || keyboard_check(vk_up) || keyboard_check(ord("W"))) 
    {
        en_escalera = true;
    }
}
else
{
    // Si se sale del área de la escalera (por ejemplo, llega al final), se desactiva
    en_escalera = false;
}

// --- LÓGICA MIENTRAS ESTÁ EN LA ESCALERA ---
if (en_escalera)
{
    vsp = 0; // Anula gravedad
    hsp = 0; // Anula movimiento horizontal
    
    // Movimiento vertical
    var vel_escalera = walksp * 0.7;
    if (key_abajo) vsp = vel_escalera;
    if (key_jump || keyboard_check(vk_up) || keyboard_check(ord("W"))) vsp = -vel_escalera;
    
    // Centrar al jugador SOLO si está tocando la escalera (evita que se salga por los lados)
    if (obj_esc != noone) {
        x = lerp(x, obj_esc.x, 0.2); 
    }

    // Colisión al subir/bajar (no atravesar techos)
    if (place_meeting(x, y + vsp, obj_colision))
    {
        while (!place_meeting(x, y + sign(vsp), obj_colision)) y += sign(vsp);
        vsp = 0;
    }
    y += vsp;

    // Salir de la escalera si presiona salto en el borde superior
    if (key_jump && !place_meeting(x, y - 5, obj_escalera)) 
    {
        en_escalera = false;
        vsp = jumpsp; 
    }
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

    if (place_meeting(x, y + vsp, obj_colision))
    {
        while (!place_meeting(x, y + sign(vsp), obj_colision)) y += sign(vsp);
        vsp = 0;
    }
    y += vsp;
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