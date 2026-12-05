tiempo_actual += 1;

if (tiempo_actual >= secuencia[indice_actual].duracion) {
    indice_actual += 1; 
    tiempo_actual = 0;  
    
    if (indice_actual >= array_length(secuencia)) {
        room_goto(rm_cinematica_2); 
    }
}