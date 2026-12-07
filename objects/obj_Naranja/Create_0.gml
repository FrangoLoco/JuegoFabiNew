event_inherited();
nivel = 3;   // Enemigo más difícil
monedas = 3;
vida_max = 60; // 3 golpes
vida = vida_max;
fuerza_empuje = 0; // Es pesada, no se mueve al recibir golpes
color_jugo = make_color_rgb(255, 140, 30);
color_hojas = make_color_rgb(60, 130, 50);

// Sprite inicial
sprite_index = spr_naranja_ojo;
image_speed = 0.2;
image_xscale = 2;
image_yscale = 2;

// Espera escondida en el árbol y cae cuando el jugador pasa cerca (ver obj_enemigo_padre)
emboscada = "esperando";
distancia_emboscada = 1800;

// Gravedad
vel_v = 0;
gravedad = 1;
vel_max = 12;

// Ataque: se infla temblando ("carga") y luego suelta una ráfaga de semillas, brincando con cada disparo
// Estados: "idle" -> "carga" -> "rafaga" -> "descanso" -> "idle"
estado = "idle";
temporizador = 0;
distancia_deteccion = 1700;
tiempo_carga = 50;          // Fotogramas de aviso antes de disparar (en furia, 35)
disparos_rafaga = 2;        // Semillas por ráfaga (en furia, 3 y en abanico)
disparos_restantes = 0;
tiempo_entre_disparos = 18;
cooldown_ataque = 110;      // Descanso entre ráfagas (en furia, 80)
velocidad_semilla = 20;
apertura_abanico = 12;

disparar_semilla = function(angulo)
{
    var bala = instance_create_layer(x, y, "Instances", obj_semilla);
    bala.direction = angulo;
    bala.image_angle = angulo;
    bala.speed = velocidad_semilla;
    bala.image_xscale = 2;
    bala.image_yscale = 2;
}
