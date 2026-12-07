// Se ejecuta una vez al abrir el juego
global.sala_anterior = -1;       // Sala de la que se viene (la guarda obj_transicion). El jugador aparece junto a la entrada que lleva a ella
global.tutoriales_vistos = {};   // Avisos de tutorial que ya se mostraron (ver mostrar_tutorial)
global.tutoriales_cola = [];     // Avisos esperando su turno para salir en pantalla (los dibuja obj_hud)
global.tabla_usada = false;      // La guía solo explica la tabla la primera vez
global.comerciante_presentado = false; // El comerciante solo se presenta la primera vez

// Sacude la cámara. La intensidad es en píxeles y se va apagando sola (ver End Step de obj_player)
function sacudir_camara(_intensidad)
{
    if (!variable_global_exists("sacudida")) global.sacudida = 0;
    global.sacudida = max(global.sacudida, _intensidad);
}

// Lanza partículas (jugo, polvo, tierra) que salen disparadas hacia arriba y caen con gravedad
function crear_particulas(_x, _y, _cantidad, _color, _fuerza)
{
    repeat (_cantidad)
    {
        var particula = instance_create_depth(_x, _y, -900, obj_particula);
        var angulo = random_range(20, 160);
        var velocidad = random_range(0.4, 1) * _fuerza;
        particula.hsp = lengthdir_x(velocidad, angulo);
        particula.vsp = lengthdir_y(velocidad, angulo);
        particula.color = _color;
    }
}

// Reinicia la sala como si se entrara de nuevo (al morir o desde la pausa)
// Las monedas regresan a las que se tenían al entrar (las guarda obj_player al crearse)
function reiniciar_nivel()
{
    global.monedas = global.monedas_al_entrar;
    audio_stop_all(); // obj_sonido_fondo vuelve a poner la música al reiniciar
    room_restart();
}

// Cambia de sala con fundido a negro, esperando a que carguen sus fondos (ver obj_transicion)
function ir_a_sala(_sala)
{
    if (instance_exists(obj_transicion)) return;
    var _transicion = instance_create_depth(0, 0, -20000, obj_transicion);
    _transicion.destino = _sala;
    cargar_fondos(_sala); // Que empiece a cargar desde ya
}

// Los fondos de cada sala están en su propio grupo de texturas dinámico ("" si la sala no tiene)
// Si agregan otra sala con fondo, pónganla aquí
function grupo_fondos(_sala)
{
    if (_sala == rm_01) return "tg_fondo1";
    if (_sala == rm_02) return "tg_fondo2";
    if (_sala == rm_cinematica_1 || _sala == rm_cinematica_2) return "tg_cinematica";
    return "";
}

// Empieza a cargar en segundo plano los fondos de una sala. Devuelve true cuando ya se pueden dibujar
function cargar_fondos(_sala)
{
    var _grupo = grupo_fondos(_sala);
    if (_grupo == "") return true;

    var _estado = texturegroup_get_status(_grupo);
    if (_estado == texturegroup_status_unloaded) texturegroup_load(_grupo);
    return _estado == texturegroup_status_loaded || _estado == texturegroup_status_fetched;
}

// Saca de la memoria los fondos de todas las salas menos la indicada (son muy pesados para tener dos a la vez)
function liberar_fondos_excepto(_sala)
{
    var _grupos = ["tg_fondo1", "tg_fondo2", "tg_cinematica"];
    for (var i = 0; i < array_length(_grupos); i++)
    {
        if (_grupos[i] != grupo_fondos(_sala) && texturegroup_get_status(_grupos[i]) != texturegroup_status_unloaded)
            texturegroup_unload(_grupos[i]);
    }
}

// Avisa que los enemigos están atacando al jugador. Mientras dure (en fotogramas) el guía se esconde (ver obj_guia)
function avisar_combate(_duracion)
{
    if (!variable_global_exists("combate")) global.combate = 0;
    global.combate = max(global.combate, _duracion);
}

// Muestra un aviso de tutorial arriba de la pantalla, solo la primera vez en todo el juego
// _clave: nombre corto para recordar que ya salió. Si ya hay otro aviso en pantalla, espera su turno
function mostrar_tutorial(_clave, _texto_teclado, _texto_celular)
{
    if (variable_struct_exists(global.tutoriales_vistos, _clave)) return;
    global.tutoriales_vistos[$ _clave] = true;
    array_push(global.tutoriales_cola, es_movil() ? _texto_celular : _texto_teclado);
}

// Partes del jefe (pie y manos): reciben los golpes del jugador como los enemigos, pero el daño se le pasa a obj_jefe
// Se usa como su recibir_golpe: recibir_golpe = method(id, golpe_a_parte_del_jefe);
function golpe_a_parte_del_jefe(_cantidad, _direccion)
{
    destello = 8;
    escala_x = 1.15;
    escala_y = 0.9;
    var _centro_y = (bbox_top + bbox_bottom) / 2;
    crear_particulas(x, _centro_y, 6, color_jugo, 22);
    sacudir_camara(10);

    var _marca = instance_create_depth(x + random_range(-150, 150), _centro_y, -1000, obj_texto_flotante);
    _marca.texto = string(_cantidad);
    _marca.color = make_color_rgb(255, 70, 70);
    _marca.escala = 1.8;
    _marca.vel_x = random_range(-2, 2);
    _marca.duracion = 40;

    with (obj_jefe) recibir_danio(_cantidad);
}

// Dibuja un "!" grande de aviso (en el mundo, no en la GUI)
function dibujar_exclamacion(_x, _y, _escala, _color)
{
    draw_set_font(fnt_debug);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    dibujar_texto_contorno(_x, _y, "!", _escala, _color, 8);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}
