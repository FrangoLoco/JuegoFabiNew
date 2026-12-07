hsp = 0;
vsp = 0;
grv = 1;
walksp = 25;
jumpsp = -40;
vida_max = 100;
vida = vida_max;
invulnerable = false;
direccion_visual = 1;
estado = "libre";
mask_index = spr_player_idle;

// Ataques. Las posiciones del hitbox son desde los pies del jugador, mirando a la derecha
// Alto: corte en arco hacia arriba. Rápido, poco alcance, cubre por encima de la cabeza
// y se puede usar caminando o saltando. Sirve contra lo que viene por el aire (gnomo saltando, naranja, semillas)
ataque_alto = {
    tipo: "alto",
    sprite: spr_player_cuchillo,
    danio: 20,
    empuje: 1,          // Multiplica qué tan lejos sale volando el enemigo
    duracion: 22,       // Fotogramas que dura todo el ataque
    golpe_inicio: 3,    // Fotograma en el que aparece el hitbox
    golpe_duracion: 10, // Fotogramas que el hitbox puede dañar
    hitbox_x: 60,       // Borde trasero del hitbox
    hitbox_y: -925,     // Centro vertical (cubre de -1600 a -250)
    hitbox_ancho: 650,
    hitbox_alto: 1350,
    impulso: 0,
    moverse: true,      // Se puede caminar mientras ataca
    tono: 1.15,         // Tono del sonido del cuchillo
};

// Bajo: estocada con embestida a ras de suelo. Más alcance, daño y empuje, pero tarda en salir,
// no se puede usar en el aire y deja al jugador quieto un rato. Sirve para alejar enemigos del suelo
// y castigar al gnomo cuando se queda clavado (hace el doble de daño)
ataque_bajo = {
    tipo: "bajo",
    sprite: spr_player_ataque_bajo,
    danio: 30,
    empuje: 1.8,
    duracion: 40,
    golpe_inicio: 7,
    golpe_duracion: 9,
    hitbox_x: 150,
    hitbox_y: -400,     // Cubre de -800 al suelo
    hitbox_ancho: 1000,
    hitbox_alto: 800,
    impulso: 35,        // Velocidad de la embestida hacia adelante (se va frenando)
    moverse: false,
    tono: 0.8,
};

ataque_actual = ataque_alto;
tiempo_ataque = 0;
impulso_ataque = 0;

iniciar_ataque = function(_ataque)
{
    estado = "atacando";
    ataque_actual = _ataque;
    tiempo_ataque = 0;
    impulso_ataque = 0;
    image_index = 0;
    audio_play_sound(snd_cuchillo, 1, false, 1, 0, _ataque.tono);
}

// El hitbox sigue al jugador mientras dura (ver Step de obj_hitbox_ataque)
crear_hitbox = function(_ataque)
{
    var hitbox = instance_create_depth(x, y, depth, obj_hitbox_ataque);
    hitbox.dueno = id;
    hitbox.desfase_x = _ataque.hitbox_x;
    hitbox.desfase_y = _ataque.hitbox_y;
    hitbox.direccion = direccion_visual;
    hitbox.image_xscale = direccion_visual * _ataque.hitbox_ancho / sprite_get_width(spr_hitbox);
    hitbox.image_yscale = _ataque.hitbox_alto / sprite_get_height(spr_hitbox);
    hitbox.danio = _ataque.danio;
    hitbox.empuje = _ataque.empuje;
    hitbox.tipo = _ataque.tipo;
    hitbox.alarm[0] = _ataque.golpe_duracion;
    with (hitbox) seguir_dueno();
}

// Monedas globales (las muestra obj_hud)
if (!variable_global_exists("monedas")) global.monedas = 0;
global.monedas_al_entrar = global.monedas; // Al reiniciar la sala se regresa a estas (ver reiniciar_nivel)

liberar_fondos_excepto(room); // Los fondos de la sala anterior ya no se usan

global.sacudida = 0;
global.combate = 0;

// Controles táctiles: los toques se reinician antes de crear lo que los lee (ver scr_controles)
reiniciar_toques();

// Instancias que acompañan al jugador en cada sala
if (!instance_exists(obj_pausa)) instance_create_depth(0, 0, -10000, obj_pausa);           // Menú de pausa
if (!instance_exists(obj_hud)) instance_create_depth(0, 0, -9000, obj_hud);                // Vida y monedas
if (!instance_exists(obj_inventario)) instance_create_depth(0, 0, -9500, obj_inventario);  // Inventario (se dibuja encima del HUD)
if (!instance_exists(obj_guia) && !instance_exists(obj_guia_cine)) instance_create_depth(x - 750, y, depth + 1, obj_guia); // Guía que sigue al jugador (no en las cinemáticas, que tienen la suya)
if (es_movil() && !instance_exists(obj_controles_tactiles)) instance_create_depth(0, 0, -9800, obj_controles_tactiles); // Botones en pantalla (solo celular o con PROBAR_CONTROLES_TACTILES)

// Frame del HUD de salud
obtener_frame_salud = function()
{
    var frames_hud = sprite_get_number(spr_hud_salud);
    return clamp(floor((vida_max - vida) / (vida_max / frames_hud)), 0, frames_hud - 1);
}

// Recibir daño
recibir_danio = function(cantidad, tiempo_inmunidad)
{
    if (invulnerable || muerto) return;

    vida = max(vida - cantidad, 0);
    avisar_combate(180);

    if (vida <= 0)
    {
        morir();
    }
    else
    {
        invulnerable = true;
        alarm[0] = tiempo_inmunidad;
        sacudir_camara(30);
    }
}

// Al llegar a 0 de vida: se queda tirado y obj_game_over congela el juego y pregunta si reintentar
muerto = false;
morir = function()
{
    muerto = true;
    invulnerable = false; // Que no parpadee
    sprite_index = spr_player_dead;
    image_index = 0;
    image_speed = 0;
    audio_stop_sound(snd_pasos);
    sacudir_camara(30);
    if (!instance_exists(obj_game_over)) instance_create_depth(0, 0, -9900, obj_game_over);
}

// Cura al jugador. Devuelve false si ya tenía la vida llena (la usa obj_inventario)
curar = function(cantidad)
{
    if (vida >= vida_max) return false;
    vida = min(vida + cantidad, vida_max);
    return true;
}

// Indica si el jugador está actualmente en una escalera
en_escalera = false;
en_suelo = false;

// Último lugar donde pisó suelo (ver la red de seguridad en el Step)
ultimo_suelo_x = x;
ultimo_suelo_y = y;