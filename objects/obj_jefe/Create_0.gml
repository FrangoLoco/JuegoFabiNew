// Jefe del Bosque (rm_04). No tiene cuerpo: ataca con su pie y sus manos (obj_jefe_golpe y obj_jefe_mano),
// que vienen desde fuera de la pantalla. Pegarle a esas partes le baja la vida a él
// Ataques en orden: pisotón con el pie, mano apuntando, aplastón con la mano, mano apuntando... (ver patron)
// A media vida se enfurece: descansa menos y los aplastones vienen de dos en dos
vida_max = 500;
vida = vida_max;
vida_mostrada = vida_max; // La barra blanca baja poco a poco para que se note el daño
destello_barra = 0;

estado = "intro"; // "intro" -> "pelea" -> "muerte"
temporizador = 120; // Antes de empezar, el título y la barra aparecen
aparicion = 0;
furia = false;
tiempo_aviso_furia = 0;

patron = ["pie", "apuntar", "mano", "apuntar"];
paso = 0;
ultimo_lado = "";
musica = -1;

lanzar = function(_tipo)
{
    if (!instance_exists(obj_player) || !layer_exists("Instances")) return;

    if (_tipo == "apuntar")
    {
        // Un lado distinto al de la vez anterior
        var lados = ["izquierda", "derecha", "arriba"];
        var lado = lados[irandom(2)];
        while (lado == ultimo_lado) lado = lados[irandom(2)];
        ultimo_lado = lado;
        var mano = instance_create_layer(obj_player.x, obj_player.y, "Instances", obj_jefe_mano);
        mano.lado = lado;
        return;
    }

    // Pisotón (pie) o aplastón (mano). En furia viene otro detrás, con la otra parte
    var golpe = instance_create_layer(obj_player.x, obj_player.y, "Instances", obj_jefe_golpe);
    golpe.sprite_index = (_tipo == "pie") ? spr_boss_pie : spr_boss_mano_aplastar;
    if (furia)
    {
        golpe.tiempo_aviso = 40;
        golpe.temporizador = 40;
        golpe.tiempo_en_suelo = 60;
        var segundo = instance_create_layer(obj_player.x, obj_player.y, "Instances", obj_jefe_golpe);
        segundo.sprite_index = (_tipo == "pie") ? spr_boss_mano_aplastar : spr_boss_pie;
        segundo.tiempo_aviso = 75; // Cae un poco después, donde te moviste
        segundo.temporizador = 75;
        segundo.tiempo_rastreo = 50;
        segundo.tiempo_en_suelo = 60;
    }
}

recibir_danio = function(_cantidad)
{
    if (estado != "pelea") return;
    vida = max(vida - _cantidad, 0);
    destello_barra = 10;

    if (!furia && vida <= vida_max / 2)
    {
        furia = true;
        tiempo_aviso_furia = 150;
        sacudir_camara(35);
    }
    if (vida <= 0) morir();
}

morir = function()
{
    estado = "muerte";
    temporizador = 240; // Lo que dura la celebración antes de la cinemática final

    // Se van sus partes y desaparecen sus enemigos
    with (obj_jefe_golpe) estado = "subiendo";
    with (obj_jefe_mano) estado = "saliendo";
    with (obj_semilla) instance_destroy();
    with (obj_gnomo) recibir_golpe(vida, 1);
    with (obj_limon) recibir_golpe(vida, 1);

    // Sonido de muerte: cuando exista snd_boss_muerte en el proyecto se toca solo
    var sonido = asset_get_index("snd_boss_muerte");
    if (sonido != -1) audio_play_sound(sonido, 10, false);
    if (musica != -1) audio_sound_gain(musica, 0, 1500);

    sacudir_camara(60);
    global.monedas += 30;
    with (obj_player)
    {
        var aviso = instance_create_depth(x, bbox_top - 100, -1000, obj_texto_flotante);
        aviso.texto = "+30";
        aviso.color = make_color_rgb(255, 60, 200);
        aviso.escala = 3;
        aviso.duracion = 120;
    }
}
