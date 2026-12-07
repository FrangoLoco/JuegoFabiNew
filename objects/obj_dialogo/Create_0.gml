// Quien crea el diálogo llena estas dos justo después de crearlo (ver obj_cinematica_2 y obj_tabla)
// Cada línea: { texto, cara (sprite), voz (sonido, opcional) }
lineas = [];
sala_al_terminar = -1; // Si no es -1, al cerrar la última línea se va a esa sala con fundido

// Una línea puede ser una pregunta: { texto, cara, opciones: ["SI", "NO"] }. Al elegir se cierra el diálogo
// y se llama al_elegir(indice de la opción). Usen method(id, function(_opcion) {...}) para que la función
// se ejecute en el objeto que hizo la pregunta
al_elegir = undefined;
opcion_elegida = 0;
mouse_anterior_x = device_mouse_x_to_gui(0);
mouse_anterior_y = device_mouse_y_to_gui(0);

// Botones de las opciones: en un renglón, abajo del texto dentro de la burbuja
rect_opcion = function(_i, _total)
{
    var e = display_get_gui_width() / 3840;
    var cx = texto_x + (380 + _i * 720) * e;
    var cy = burbuja_y + 260 * e;
    return [cx - 300 * e, cy - 80 * e, cx + 300 * e, cy + 80 * e];
}

indice_linea = 0;
caracteres_mostrados = 0;
velocidad_texto = 1.5;
tiempo_letra = 0;

var e = display_get_gui_width() / 3840; 
var alto_gui = display_get_gui_height();

burbuja_x = 1900 * e; // Mismo centro que la cara, así no cambia con el tamaño de la GUI
burbuja_y = alto_gui - 600 * e; 
cara_x = 1900 * e; 
cara_y = alto_gui - 600 * e;

texto_x = burbuja_x - 1500 * e;   
texto_y = burbuja_y - 100 * e;   
ancho_maximo_texto = 1500; // En píxeles de la fuente (sin escalar), igual que el interlineado

vel_anim_burbuja = 0.2; 
vel_anim_cara = 0.15;
tiempo_anim_burbuja = 0;
tiempo_anim_cara = 0;

frame_burbuja = 0;
frame_cara = 0;

pausa_letra = 0; // Fotogramas que se detiene el texto después de un signo de puntuación
// Voz: se toca por sílabas sueltas (ver Step)
voz_actual = -1;     // Sílaba que está sonando
voz_fin = 0;         // current_time (en ms) en que termina esa sílaba
ultima_silaba = -1;  // Para no repetir la misma dos veces seguidas

// Dónde está cada sílaba dentro del audio: [inicio, fin] en segundos, medidos del archivo
// Si cambian el audio de la voz hay que volver a medirlas (con Audacity, por ejemplo)
silabas_voz_guia = [
    [0.15, 0.27], [0.30, 0.41], [0.54, 0.66], [0.76, 0.88],
    [1.12, 1.25], [1.33, 1.45], [1.47, 1.59], [1.65, 1.79],
    [1.81, 1.92], [1.94, 2.08], [2.14, 2.25], [2.35, 2.46],
];

// Toca una sílaba al azar de la voz, con el volumen de efectos de las opciones y un tono un poco distinto cada vez
tocar_silaba = function(_voz)
{
    // Una voz sin sílabas medidas se toca completa, como una sola sílaba
    var silabas = (_voz == snd_voz_guia) ? silabas_voz_guia : [[0, audio_sound_length(_voz)]];

    var indice = irandom(array_length(silabas) - 1);
    if (indice == ultima_silaba && array_length(silabas) > 1) indice = (indice + 1) mod array_length(silabas);
    ultima_silaba = indice;

    var inicio = silabas[indice][0];
    var duracion = silabas[indice][1] - inicio;
    var tono = random_range(0.95, 1.08);
    voz_actual = audio_play_sound(_voz, 1, false, audio_sound_get_gain(_voz), inicio, tono);
    voz_fin = current_time + duracion * 1000 / tono; // Con el tono más alto el sonido va más rápido
}
