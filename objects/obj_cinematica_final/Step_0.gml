var saltar = keyboard_check_pressed(ord("Z")) || keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_escape) || keyboard_check_pressed(vk_backspace)
    || array_length(toques_nuevos()) > 0;

// --- CASO 1: CINEMÁTICA FINAL ---
if (array_length(secuencia) == 0)
{
    tiempo_texto += 1;
    
    var duracion_animacion = 300; // 5 segundos de animación
    var tiempo_extra_texto = 180; // 3 segundos de texto
    
    if (saltar || tiempo_texto > duracion_animacion + tiempo_extra_texto) {
        ir_a_sala(rm_menu);
    }
    exit;
}

// --- CASO 2: SECUENCIA DE IMÁGENES NORMALES ---
if (indice_actual >= array_length(secuencia)) exit; 

tiempo_actual += 1;
if (saltar || tiempo_actual >= secuencia[indice_actual].duracion)
{
    indice_actual += 1;
    tiempo_actual = 0;
    if (indice_actual >= array_length(secuencia)) ir_a_sala(rm_menu);
}