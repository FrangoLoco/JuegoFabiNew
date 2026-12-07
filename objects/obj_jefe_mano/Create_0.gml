// Mano del jefe apuntando. Entra por un lado de la pantalla, apunta y llama a un enemigo:
// por la izquierda o la derecha te salta un gnomo; por arriba te cae un limón. Luego se va
// obj_jefe elige el lado (lado = "izquierda", "derecha" o "arriba") justo después de crearla
event_inherited();
vida_max = 1; // La vida es la del jefe
vida = 1;
fuerza_empuje = 0;
color_jugo = make_color_rgb(255, 170, 90);
recibir_golpe = method(id, golpe_a_parte_del_jefe);

sprite_index = spr_boss_mano_apuntar; // Sale de la derecha y apunta a la izquierda
image_speed = 0;

lado = "derecha";
estado = "entrando"; // "entrando" -> "apuntando" -> "saliendo"
iniciado = false;
temporizador = 0;
tiempo_apuntando = 70;
momento_llamar = 30;  // Fotograma de "apuntando" en el que aparece el enemigo
fuera_x = x;
fuera_y = y;
dentro_x = x;
dentro_y = y;
direccion_dedo = 180; // Hacia dónde apunta (para dibujar el "!" en la punta del dedo)
largo_dedo = 894;     // Distancia del origen a la punta del dedo en el sprite

// Llama al enemigo, sin pasarse de unos cuantos a la vez
llamar_enemigo = function()
{
    if (!layer_exists("Instances")) return;
    var cam = view_camera[0];
    var punta_x = x + lengthdir_x(largo_dedo, direccion_dedo);
    var punta_y = y + lengthdir_y(largo_dedo, direccion_dedo);
    crear_particulas(punta_x, punta_y, 10, color_hojas, 25);

    if (lado == "arriba")
    {
        if (instance_number(obj_limon) >= 3) return;
        instance_create_layer(x, camera_get_view_y(cam) - 800, "Instances", obj_limon); // Hace su emboscada y cae
    }
    else
    {
        if (instance_number(obj_gnomo) >= 2) return;
        var gnomo = instance_create_layer(punta_x, punta_y, "Instances", obj_gnomo);
        gnomo.vsp = -30; // Sale brincando
    }
}
