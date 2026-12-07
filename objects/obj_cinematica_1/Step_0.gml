revisar_saltar_cinematica();

// Ya terminó y está esperando el fundido a la siguiente sala
if (indice_actual >= array_length(secuencia)) exit;

tiempo_actual += 1;

if (tiempo_actual >= secuencia[indice_actual].duracion) {
    indice_actual += 1;
    tiempo_actual = 0;

    // Con fundido para que se carguen las imágenes de la sala nueva con la pantalla en negro
    if (indice_actual >= array_length(secuencia)) {
        ir_a_sala(rm_cinematica_2);
    }
}
