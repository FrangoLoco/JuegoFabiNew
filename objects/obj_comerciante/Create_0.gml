// Comerciante: al acercarse aparece encima un botón flotando con la tecla para hablarle (E, o tocarlo en celular)
// Habla y pregunta si quieres comerciar. Si dices que sí abre obj_tienda
distancia_hablar = 900; // Qué tan cerca (en horizontal) tiene que estar el jugador
cerca = false;
alfa_aviso = 0;         // El botón aparece y desaparece suave

// Zona de la pantalla (GUI) que se puede tocar para hablarle en celular: el comerciante y el botón de encima
rect_toque = function()
{
    var cam = view_camera[0];
    var esc = display_get_gui_width() / camera_get_view_width(cam);
    var cx = camera_get_view_x(cam);
    var cy = camera_get_view_y(cam);
    return [(bbox_left - cx) * esc, (bbox_top - 400 - cy) * esc, (bbox_right - cx) * esc, (bbox_bottom - cy) * esc];
}

hablar = function()
{
    var lineas = [];
    // La presentación solo la dice la primera vez
    if (!global.comerciante_presentado)
    {
        global.comerciante_presentado = true;
        lineas = [
            { texto: "¡Saludos! Amables viajeros ¿gustan dar un vistazo a mis productos?", cara: spr_dialogo_comerciante },
            { texto: "¡Es para pagar mis colegiaturas!", cara: spr_dialogo_comerciante },
            { texto: "También les puedo comprar algunas de sus pertenencias...", cara: spr_dialogo_comerciante },
            { texto: "Lo que sea que venga de este bosque me servirá para fines educativos.", cara: spr_dialogo_comerciante },
        ];
    }
    array_push(lineas, { texto: "¿Comerciar?", cara: spr_dialogo_comerciante, opciones: ["SI", "NO"] });

    var dialogo = instance_create_depth(0, 0, -10000, obj_dialogo);
    dialogo.lineas = lineas;
    dialogo.al_elegir = method(id, function(_opcion)
    {
        if (_opcion == 0)
        {
            var tienda = instance_create_depth(0, 0, -9700, obj_tienda);
            tienda.comerciante = id;
        }
        else decir("Bueno, aquí estaré si cambias de opinión.");
    });
}

// La llama obj_tienda al cerrarse
despedirse = function()
{
    decir("¡Un placer hacer negocios contigo!");
}

decir = function(_texto)
{
    var dialogo = instance_create_depth(0, 0, -10000, obj_dialogo);
    dialogo.lineas = [{ texto: _texto, cara: spr_dialogo_comerciante }];
}
