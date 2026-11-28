if (!presionado)
{
    // 1. Cambiar el sprite del botón
    sprite_index = spr_boton_activado; 
    
    // 2. Marcar el botón como presionado para que no se vuelva a activar
    presionado = true;
    
    // 3. Reproducir un sonido
    audio_play_sound(snd_boton, 5, false);
    
    // 4. Activar la escalera
with (obj_escalera) 
{
    visible = true;
    mask_index = spr_escalera; // Vuelve a tener colisión
}
}
