// Tienda del comerciante. La abre obj_comerciante y abre también el inventario (a la izquierda) para vender
// Comprar: tocar un objeto de la tienda (o flechas + Z). Vender: tocar un objeto del inventario (o su tecla 1-9)
// Cada compra o venta pide confirmación. Mientras está abierta el jugador no se mueve
comerciante = noone; // Quien la abrió: al cerrar, se despide

catalogo = [
    { spr: spr_hongo,  nombre: "Hongo Curativo", precio: 10 },
    { spr: spr_pocion, nombre: "Pocion",         precio: 20 },
];

// Lo que paga el comerciante por cada cosa (si no está aquí, paga 1)
precio_venta = function(_spr)
{
    switch (_spr)
    {
        case spr_hongo:         return 5;
        case spr_pocion:        return 10;
        case spr_pedazo_papel:  return 3;
        case spr_rama:          return 2;
        case spr_piedra_inutil: return 1;
    }
    return 1;
}

fotograma = 0;
fotograma_confirmacion = -10; // Cuándo se cerró la última confirmación (ver pedir_venta)
seleccion = 0;          // 0 .. número de objetos - 1, y el último es el botón SALIR
confirmacion = undefined; // { tipo: "comprar" o "vender", indice, texto, opcion (0 = SI, 1 = NO) }
mensaje = "";
tiempo_mensaje = 0;
aparicion = 0;
escala_slots = array_create(array_length(catalogo), 1);
mouse_anterior_x = device_mouse_x_to_gui(0);
mouse_anterior_y = device_mouse_y_to_gui(0);

with (obj_inventario) inventario_abierto = true;

avisar = function(_texto)
{
    mensaje = _texto;
    tiempo_mensaje = 150;
}

pedir_compra = function(_k)
{
    var _obj = catalogo[_k];
    confirmacion = { tipo: "comprar", indice: _k, opcion: 0,
        texto: "Comprar " + _obj.nombre + " por " + string(_obj.precio) + " monedas?" };
}

// La llama obj_inventario al elegir uno de sus espacios con la tienda abierta
pedir_venta = function(_indice)
{
    if (confirmacion != undefined || !instance_exists(obj_inventario)) return;
    // El mismo toque que cerró la confirmación puede caer encima de un espacio del inventario: se ignora
    if (fotograma - fotograma_confirmacion < 2) return;
    var _item = obj_inventario.inventario_items[_indice];
    if (_item == undefined)
    {
        avisar("Ese espacio esta vacio");
        return;
    }
    confirmacion = { tipo: "vender", indice: _indice, opcion: 0,
        texto: "Vender " + _item.nombre + " por " + string(precio_venta(_item.spr)) + " monedas?" };
}

// Se eligió SI en la confirmación
confirmar = function()
{
    var _c = confirmacion;
    confirmacion = undefined;

    if (_c.tipo == "comprar")
    {
        var _obj = catalogo[_c.indice];
        if (global.monedas < _obj.precio)
        {
            avisar("No te alcanza: te faltan " + string(_obj.precio - global.monedas) + " monedas");
            return;
        }
        if (!obj_inventario.agregar_item(_obj.spr, _obj.nombre))
        {
            avisar("Tu inventario esta lleno");
            return;
        }
        global.monedas -= _obj.precio;
        escala_slots[_c.indice] = 1.35;
        avisar("Compraste " + _obj.nombre);
    }
    else
    {
        var _item = obj_inventario.inventario_items[_c.indice];
        if (_item == undefined) return;
        var _nombre = _item.nombre;
        global.monedas += precio_venta(_item.spr);
        obj_inventario.quitar_uno(_c.indice);
        avisar("Vendiste " + _nombre);
    }
}

cerrar = function()
{
    with (obj_inventario) inventario_abierto = false;
    io_clear(); // Que el Esc o la Z con que se cerró no la lea también la pausa o el jugador
    if (instance_exists(comerciante)) with (comerciante) despedirse();
    instance_destroy();
}

// --- Posiciones en la GUI (en el lienzo de 3840x2160, se multiplican por la escala) ---
escala = function() { return display_get_gui_width() / 3840; }

// Arriba de la ventana. En celulares muy anchos (la pantalla es más baja que 16:9) sube para que quepa completa
alto_ventana = 1270;
arriba = function()
{
    var alto_lienzo = display_get_gui_height() / escala();
    return clamp(alto_lienzo - alto_ventana - 30, 300, 430);
}

rect_ventana = function()
{
    var e = escala();
    var y1 = arriba();
    return [2050 * e, y1 * e, 3720 * e, (y1 + alto_ventana) * e];
}

centro_slot = function(_k)
{
    var e = escala();
    return [(2470 + _k * 830) * e, (arriba() + 470) * e];
}
medio_slot = 220; // Medio tamaño de cada parche (en el lienzo)

rect_salir = function()
{
    var e = escala();
    var cy = arriba() + 1050;
    return [(2885 - 260) * e, (cy - 80) * e, (2885 + 260) * e, (cy + 80) * e];
}

rect_confirmacion = function()
{
    var e = escala();
    var cx = display_get_gui_width() / 2;
    var cy = display_get_gui_height() / 2;
    return [cx - 1150 * e, cy - 330 * e, cx + 1150 * e, cy + 330 * e];
}

rect_opcion_confirmacion = function(_i)
{
    var e = escala();
    var cx = display_get_gui_width() / 2 + (_i == 0 ? -330 : 330) * e;
    var cy = display_get_gui_height() / 2 + 150 * e;
    return [cx - 240 * e, cy - 80 * e, cx + 240 * e, cy + 80 * e];
}
