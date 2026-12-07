if (!presionado)
{
    presionado = true; // Solo se activa una vez
    sprite_index = spr_boton_activado;
    audio_play_sound(snd_boton, 5, false);

    // Aparece la escalera y se empiezan a cargar los fondos de la sala a la que lleva
    with (obj_escalera)
    {
        visible = true;
        cargar_fondos(sala_destino);
    }
}
