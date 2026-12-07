var saltar = keyboard_check_pressed(ord("Z")) || keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_escape) || keyboard_check_pressed(vk_backspace)
    || array_length(toques_nuevos()) > 0;

// Sin imágenes todavía: texto de pendiente unos segundos
if (array_length(secuencia) == 0)
{
    tiempo_texto += 1;
    if (saltar || tiempo_texto > 360) ir_a_sala(rm_menu);
    exit;
}

if (indice_actual >= array_length(secuencia)) exit; // Esperando el fundido al menú

tiempo_actual += 1;
if (saltar || tiempo_actual >= secuencia[indice_actual].duracion)
{
    indice_actual += 1;
    tiempo_actual = 0;
    if (indice_actual >= array_length(secuencia)) ir_a_sala(rm_menu);
}
