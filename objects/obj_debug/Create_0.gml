// Panel de pruebas. Está en rm_debug (en el menú principal, F12 lleva ahí) y es persistente: sigue en las demás salas
// F1 muestra u oculta el panel. Cada acción se usa con su tecla o tocándola en el panel (también en celular)

// Si se vuelve a entrar a rm_debug ya existe uno (es persistente): no se duplica
if (instance_number(obj_debug) > 1)
{
    instance_destroy();
    exit;
}

depth = -15000; // Las cajas de colisión se dibujan encima de todo
panel_visible = true;
ver_hitboxes = false;
modo_dios = false;
mensaje = "";
tiempo_mensaje = 0;

// tecla: -1 si solo se usa tocándola
acciones = [
    { tecla: vk_f2,  nombre: "Soltar limon",          id: "limon" },
    { tecla: vk_f3,  nombre: "Soltar naranja",        id: "naranja" },
    { tecla: vk_f4,  nombre: "Poner gnomo",           id: "gnomo" },
    { tecla: vk_f5,  nombre: "Dialogo de la guia",    id: "dialogo_guia" },
    { tecla: vk_f6,  nombre: "Dialogo comerciante",   id: "dialogo_comerciante" },
    { tecla: vk_f7,  nombre: "Modo dios",             id: "dios" },
    { tecla: vk_f8,  nombre: "Recibir 25 de dano",    id: "danio" },
    { tecla: vk_f9,  nombre: "Curar todo",            id: "curar" },
    { tecla: vk_f10, nombre: "Dar objetos",           id: "objetos" },
    { tecla: vk_f11, nombre: "Ver colisiones",        id: "hitboxes" },
    { tecla: vk_f12, nombre: "Matar enemigos",        id: "matar" },
    { tecla: -1,     nombre: "+10 monedas",           id: "monedas" },
    { tecla: -1,     nombre: "Reiniciar tutoriales",  id: "tutoriales" },
    { tecla: -1,     nombre: "Reiniciar sala",        id: "reiniciar" },
    { tecla: -1,     nombre: "Ir a sala debug",       id: "ir_debug" },
    { tecla: -1,     nombre: "Ir a rm_01",            id: "ir_01" },
    { tecla: -1,     nombre: "Ir a rm_02",            id: "ir_02" },
    { tecla: -1,     nombre: "Ir a rm_03",            id: "ir_03" },
    { tecla: -1,     nombre: "Ir a la cinematica",    id: "ir_cinematica" },
    { tecla: -1,     nombre: "Ir al menu",            id: "ir_menu" },
];

avisar = function(_texto)
{
    mensaje = _texto;
    tiempo_mensaje = 120;
}

// Crea un enemigo frente al jugador. Los que caen de los árboles se ponen arriba para que hagan su emboscada
crear_enemigo = function(_objeto, _distancia, _arriba)
{
    if (!instance_exists(obj_player) || !layer_exists("Instances")) return;
    var _x = obj_player.x + obj_player.direccion_visual * _distancia;
    var _y = _arriba ? obj_player.y - 4000 : obj_player.y - 200;
    instance_create_layer(_x, _y, "Instances", _objeto);
}

crear_dialogo = function(_lineas)
{
    if (instance_exists(obj_dialogo)) return;
    var _dialogo = instance_create_depth(0, 0, -10000, obj_dialogo);
    _dialogo.lineas = _lineas;
}

ejecutar = function(_id)
{
    switch (_id)
    {
        case "limon":   crear_enemigo(obj_limon, 900, true); break;
        case "naranja": crear_enemigo(obj_Naranja, 1200, true); break;
        case "gnomo":   crear_enemigo(obj_gnomo, 1500, false); break;

        case "dialogo_guia":
            crear_dialogo([
                { texto: "Esto es una prueba del sistema de dialogos.", cara: spr_dialogo_guia_feliz, voz: snd_voz_guia },
                { texto: "Las comas, los puntos... y los signos, ¿se pausan bien? ¡Si!", cara: spr_dialogo_guia_feliz, voz: snd_voz_guia },
                { texto: "Esta es una linea larga para revisar que el texto se acomode en varios renglones sin encimarse ni salirse de la burbuja.", cara: spr_dialogo_guia_feliz, voz: snd_voz_guia },
                { texto: "...", cara: spr_dialogo_guia_normal },
                { texto: "Linea sin voz y con la cara normal.", cara: spr_dialogo_guia_normal },
            ]);
            break;

        case "dialogo_comerciante":
            crear_dialogo([
                { texto: "¡Bienvenido! Esta es la cara del comerciante.", cara: spr_dialogo_comerciante },
                { texto: "Dialogo oficial:", cara: spr_dialogo_comerciante },
				{ texto: "¡Saludos! Amables viajeros ¿gustan dar un vistazo a mis productos?", cara: spr_dialogo_comerciante },
				{ texto: "¡Es para pagar mis colegiaturas!", cara: spr_dialogo_comerciante },
				{ texto: "Tambien les puedo comprar algunas de sus pertenencias...", cara: spr_dialogo_comerciante },
				{ texto: "Lo que sea que venga de este bosque me servira para fines educativos", cara: spr_dialogo_comerciante },
				//Al salir de la tienda
				{ texto: "¡Un placer hacer negocios contigo!", cara: spr_dialogo_comerciante },
				
            ]);
            break;

        case "dios":
            modo_dios = !modo_dios;
            avisar(modo_dios ? "Modo dios activado" : "Modo dios desactivado");
            break;

        case "danio":   with (obj_player) recibir_danio(25, 60); break;
        case "curar":   with (obj_player) vida = vida_max; break;

        case "objetos":
            with (obj_inventario)
            {
                repeat (3) agregar_item(spr_hongo, "Hongo Curativo");
                agregar_item(spr_rama, "Rama");
                agregar_item(spr_piedra_inutil, "Piedra inutil");
                agregar_item(spr_pedazo_papel, "Pedazo de papel");
            }
            break;

        case "hitboxes": ver_hitboxes = !ver_hitboxes; break;

        case "matar":
            with (obj_semilla) instance_destroy();
            with (obj_enemigo_padre) recibir_golpe(vida, 1);
            break;

        case "monedas": global.monedas += 10; break;

        case "tutoriales":
            global.tutoriales_vistos = {};
            global.tutoriales_cola = [];
            global.tabla_usada = false;
            avisar("Tutoriales y tabla reiniciados");
            break;

        case "reiniciar":     reiniciar_nivel(); break;
        case "ir_debug":      ir_a_sala(rm_debug); break;
        case "ir_01":         ir_a_sala(rm_01); break;
        case "ir_02":         ir_a_sala(rm_02); break;
        case "ir_03":         ir_a_sala(rm_03); break;
        case "ir_cinematica": ir_a_sala(rm_cinematica_1); break;
        case "ir_menu":       ir_a_sala(rm_menu); break;
    }
}

// Posición del panel en la GUI: a la derecha, debajo de las monedas
escala = function() { return display_get_gui_width() / 3840; }
alto_renglon = 58;
panel_ancho = 820;
panel_y = 520;   // Arriba del panel (los primeros renglones son de información)
renglones_info = 4;

rect_accion = function(_i)
{
    var e = escala();
    var x2 = display_get_gui_width() - 60 * e;
    var y1 = (panel_y + (renglones_info + 1 + _i) * alto_renglon) * e;
    return [x2 - panel_ancho * e, y1, x2, y1 + alto_renglon * e];
}
