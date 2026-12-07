if (indice_linea >= array_length(lineas)) exit;

var linea_actual = lineas[indice_linea];
var escribiendo = caracteres_mostrados < string_length(linea_actual.texto);

// 1. Ir mostrando el texto letra por letra
if (escribiendo) {
    if (pausa_letra > 0) {
        pausa_letra -= 1;
    } else {
        tiempo_letra += velocidad_texto;

        if (tiempo_letra >= 1) {
            caracteres_mostrados += 1;
            tiempo_letra = 0;

            // Después de un signo de puntuación se detiene un momento, como cuando alguien habla
            var letra_actual = string_char_at(linea_actual.texto, caracteres_mostrados);
            if (string_pos(letra_actual, ".,!?;:") > 0) pausa_letra = 10;
        }
    }
}

// Habla mientras salen letras; se calla en las pausas y al terminar la línea (o al saltarla)
var hablando = escribiendo && pausa_letra <= 0;

// 2. Animaciones. La cara solo mueve la boca mientras habla; callada se queda con la boca cerrada,
// que en los sprites de caras es el último frame (el 0 es con la boca abierta)
tiempo_anim_burbuja += vel_anim_burbuja;
frame_burbuja = floor(tiempo_anim_burbuja) mod sprite_get_number(spr_dialogo_burbuja);

var frames_cara = sprite_get_number(linea_actual.cara);
if (hablando) {
    tiempo_anim_cara += vel_anim_cara;
    frame_cara = floor(tiempo_anim_cara) mod frames_cara;
} else {
    frame_cara = frames_cara - 1;
}

// 3. Voz: mientras salen letras suenan sílabas sueltas del audio de la voz, una detrás de otra.
// Cada sílaba se toca completa (nunca se corta a la mitad) y la siguiente empieza cuando termina la anterior.
// En las pausas de puntuación y al terminar la línea ya no empiezan más, y la última termina sola
if (voz_actual != -1 && current_time >= voz_fin) {
    audio_stop_sound(voz_actual);
    voz_actual = -1;
}
if (voz_actual == -1 && hablando && variable_struct_exists(linea_actual, "voz")) {
    tocar_silaba(linea_actual.voz);
}

// 4. Pregunta con opciones (por ejemplo "¿Comerciar?"): al terminar de escribirse se elige una con
// flechas/A/D + Z/Enter, o tocándola. No se avanza tocando en otro lado
var toques = toques_nuevos();
if (!escribiendo && variable_struct_exists(linea_actual, "opciones")) {
    var total = array_length(linea_actual.opciones);
    if (keyboard_check_pressed(vk_left) || keyboard_check_pressed(ord("A")) || keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W")))
        opcion_elegida = (opcion_elegida - 1 + total) mod total;
    if (keyboard_check_pressed(vk_right) || keyboard_check_pressed(ord("D")) || keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S")))
        opcion_elegida = (opcion_elegida + 1) mod total;

    var elegida = -1;
    if (keyboard_check_pressed(vk_space) || keyboard_check_pressed(ord("Z")) || keyboard_check_pressed(vk_enter)) elegida = opcion_elegida;

    var mx = device_mouse_x_to_gui(0);
    var my = device_mouse_y_to_gui(0);
    for (var i = 0; i < total; i++) {
        var r = rect_opcion(i, total);
        if (point_in_rectangle(mx, my, r[0], r[1], r[2], r[3]) && (mx != mouse_anterior_x || my != mouse_anterior_y)) opcion_elegida = i;
        for (var t = 0; t < array_length(toques); t++) {
            if (point_in_rectangle(toques[t][0], toques[t][1], r[0], r[1], r[2], r[3])) elegida = i;
        }
    }
    mouse_anterior_x = mx;
    mouse_anterior_y = my;

    if (elegida != -1) {
        // Primero se cierra el diálogo, así quien responde puede abrir otro (o la tienda) sin que choquen
        var responder = al_elegir;
        instance_destroy();
        if (is_callable(responder)) responder(elegida);
    }
    exit;
}

// 5. Avanzar: teclado, clic o toque en cualquier parte de la pantalla
var avanzar = keyboard_check_pressed(vk_space) || keyboard_check_pressed(ord("Z")) || keyboard_check_pressed(vk_enter)
    || array_length(toques) > 0;

if (avanzar) {
    if (escribiendo) {
        // Muestra toda la línea de golpe (la voz se corta en el siguiente fotograma)
        caracteres_mostrados = string_length(linea_actual.texto);
        pausa_letra = 0;
    }
    else {
        indice_linea += 1;
        caracteres_mostrados = 0;
        tiempo_letra = 0;
        tiempo_anim_cara = 0;
        pausa_letra = 0;
        opcion_elegida = 0;

        if (indice_linea >= array_length(lineas)) {
            if (sala_al_terminar != -1) ir_a_sala(sala_al_terminar);
            instance_destroy();
            exit;
        }
    }
}
