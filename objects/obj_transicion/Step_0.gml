switch (estado)
{
    case "oscurecer":
        alfa = min(alfa + 0.06, 1);
        if (alfa >= 1) estado = "cargar";
        break;

    case "cargar":
        // Máximo 10 segundos por si la carga falla: así nunca se queda en negro para siempre
        tiempo_carga += 1;
        if (cargar_fondos(destino) || tiempo_carga > 600)
        {
            // El inventario pasa a la sala nueva (obj_inventario lo lee al crearse)
            with (obj_inventario) global.inventario_al_entrar = variable_clone(inventario_items);
            audio_stop_sound(snd_pasos);
            io_clear(); // Que la tecla que se estaba presionando no haga nada en la sala nueva
            global.sala_anterior = room; // obj_player aparece junto a la entrada que regresa aquí
            room_goto(destino);
            estado = "aclarar";
        }
        break;

    case "aclarar":
        alfa = max(alfa - 0.06, 0);
        if (alfa <= 0) instance_destroy();
        break;
}
