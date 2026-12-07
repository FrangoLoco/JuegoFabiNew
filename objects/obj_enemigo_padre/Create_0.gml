// Valores por defecto de todos los enemigos. Cada hijo los sobrescribe en su Create después de event_inherited()
nivel = 0;      // Dificultad del enemigo: 1 = limón, 2 = gnomo, 3 = naranja
monedas = 0;    // Monedas que suelta al ser eliminado
vida_max = 1;   // El cuchillo del jugador hace 20 de daño por golpe
vida = vida_max;
fuerza_empuje = 25;    // Qué tan lejos sale volando al recibir un golpe (0 = no se mueve)
color_jugo = c_white;  // Color de las partículas que suelta al ser golpeado

// Efectos visuales (los usa el Draw del padre)
destello = 0;      // Fotogramas que el enemigo se ve blanco después de recibir un golpe
escala_x = 1;      // Estirar y aplastar: vuelven solos a 1 en el Step del padre
escala_y = 1;
temblor = 0;       // Píxeles que tiembla al dibujarse (para avisar que va a atacar)
mirar = 1;         // Hacia dónde mira el dibujo (1 o -1) sin voltear la máscara de colisión
empuje = 0;        // Velocidad del retroceso al recibir un golpe
tiempo_barra = 0;  // Fotogramas que se ve la barra de vida después de un golpe
vida_mostrada = 0; // La barra blanca baja poco a poco para que se note cuánto daño hiciste
furia = false;     // Se activa al bajar de la mitad de vida. Cada enemigo decide qué hace con ella

// Colores según el nivel: 1 = amarillo, 2 = naranja, 3 = rosa
colores_nivel = [c_white, make_color_rgb(255, 230, 60), make_color_rgb(255, 150, 30), make_color_rgb(255, 60, 200)];

// Emboscada: el enemigo espera escondido en los árboles (donde lo pusieron en la sala) y cae cuando el jugador
// pasa por debajo. Un hijo la activa poniendo emboscada = "esperando" en su Create (limón y naranja)
// "esperando" -> "aviso" (caen hojas y sale la sombra) -> "cayendo" -> "lista" (ya se comporta normal)
emboscada = "lista";
distancia_emboscada = 1500; // Qué tan cerca (en horizontal) tiene que pasar el jugador
tiempo_aviso = 50;
temporizador_emboscada = 0;
vel_caida = 0;
y_suelo_emboscada = 0;
color_hojas = make_color_rgb(70, 150, 60);

// Mientras está escondido no se ve, no hace daño ni recibe golpes
esta_escondido = function()
{
    return emboscada == "esperando" || emboscada == "aviso";
}

// Los hijos lo llaman al inicio de su Step: if (actualizar_emboscada()) exit;
// Devuelve true mientras la emboscada no termina (el hijo no debe moverse ni atacar)
actualizar_emboscada = function()
{
    switch (emboscada)
    {
        case "lista":
            return false;

        case "esperando":
            if (!instance_exists(obj_player)) return true;
            if (abs(obj_player.x - x) > distancia_emboscada || obj_player.y < y) return true;

            // Cae desde justo arriba de la cámara para que se vea toda la caída. Si lo pusieron más abajo,
            // sube hasta ahí, a menos que choque antes con un techo (por ejemplo el piso de arriba)
            var arriba = camera_get_view_y(view_camera[0]) - abs(sprite_height);
            if (y < arriba) y = arriba;
            else while (y - 16 > arriba && !place_meeting(x, y - 16, obj_colision)) y -= 16;
            var suelo = collision_line(x, y, x, room_height, obj_colision, false, true);
            y_suelo_emboscada = (suelo != noone) ? suelo.bbox_top : room_height;
            emboscada = "aviso";
            temporizador_emboscada = tiempo_aviso;

            // "!" en la orilla de arriba de la pantalla, justo encima de donde va a caer
            var aviso = instance_create_depth(x, camera_get_view_y(view_camera[0]) + 250, -1000, obj_texto_flotante);
            aviso.texto = "!";
            aviso.color = make_color_rgb(255, 230, 60);
            aviso.escala = 3;
            aviso.vel_y = 0;
            aviso.duracion = tiempo_aviso;
            return true;

        case "aviso":
            // Se mueven las hojas: caen algunas desde arriba de la pantalla
            temporizador_emboscada -= 1;
            if (temporizador_emboscada mod 3 == 0)
            {
                var arriba = max(y, camera_get_view_y(view_camera[0]));
                crear_particulas(x + random_range(-300, 300), arriba, 2, color_hojas, 6);
            }
            if (temporizador_emboscada <= 0)
            {
                emboscada = "cayendo";
                vel_caida = 10;
                avisar_combate(150);
            }
            return true;

        case "cayendo":
            // Cae rápido pero sin llegar a verse borroso
            vel_caida = min(vel_caida + 2.2, 60);
            escala_x = 0.8; // Estirado por la velocidad
            escala_y = 1.25;

            if (place_meeting(x, y + vel_caida, obj_colision))
            {
                while (!place_meeting(x, y + 1, obj_colision)) y += 1;

                // Aterrizaje: se aplasta, levanta tierra y tiembla la pantalla
                emboscada = "lista";
                escala_x = 1.6;
                escala_y = 0.5;
                crear_particulas(x, y_suelo_emboscada, 12, make_color_rgb(150, 120, 90), 28);
                crear_particulas(x, y_suelo_emboscada, 6, color_hojas, 20);
                sacudir_camara(25);
                mostrar_tutorial("atacar", "Ataca con Z", "Toca el boton de ataque");
                mostrar_tutorial("ataque_bajo", "Ataque bajo con X (o abajo + Z)", "Toca el boton de ataque bajo");
            }
            else
            {
                y += vel_caida;
            }
            return true;
    }
    return false;
}

// Cuánto daño extra recibe según el ataque del jugador ("alto" o "bajo"). Los hijos lo sobrescriben
multiplicador_golpe = function(_tipo)
{
    return 1;
}

// Recibe un golpe del jugador: resta vida, muestra el daño y si muere suelta sus monedas
// direccion: 1 o -1, hacia dónde sale empujado
recibir_golpe = function(cantidad, direccion)
{
    if (tiempo_barra <= 0) vida_mostrada = vida;
    vida -= cantidad;

    destello = 8;
    tiempo_barra = 180;
    escala_x = 1.3;
    escala_y = 0.75;
    empuje = direccion * fuerza_empuje;

    var centro_y = (bbox_top + bbox_bottom) / 2;
    crear_particulas(x, centro_y, 5, color_jugo, 20);
    sacudir_camara(8);

    // Hitmarker con el daño, sale hacia un lado al azar para no taparse con otros
    var marca = instance_create_depth(x + random_range(-60, 60), bbox_top + 80, -1000, obj_texto_flotante);
    marca.texto = string(cantidad);
    marca.color = make_color_rgb(255, 70, 70);
    marca.escala = 1.5;
    marca.vel_x = random_range(-2, 2);
    marca.duracion = 40;

    if (vida <= 0)
    {
        if (monedas > 0)
        {
            global.monedas += monedas;

            // Mientras más difícil el enemigo, más grande y llamativo el aviso de monedas
            var aviso = instance_create_depth(x, bbox_top, -1000, obj_texto_flotante);
            aviso.texto = "+" + string(monedas);
            aviso.color = colores_nivel[clamp(nivel, 0, array_length(colores_nivel) - 1)];
            aviso.escala = 1 + nivel * 0.5;
        }

        // Explosión de jugo más grande mientras más difícil el enemigo
        crear_particulas(x, centro_y, 14 + nivel * 6, color_jugo, 30 + nivel * 5);
        sacudir_camara(15 + nivel * 8);
        instance_destroy();
    }
    else if (!furia && vida <= vida_max / 2)
    {
        furia = true;
    }
}
