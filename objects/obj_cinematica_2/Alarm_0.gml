if (!instance_exists(obj_dialogo)) {
    var dialogo = instance_create_depth(0, 0, -10000, obj_dialogo);
    dialogo.lineas = [
        { texto: "...", cara: spr_dialogo_guia_normal },
        { texto: "¡Oh! Te asusté ¿Verdad?", cara: spr_dialogo_guia_feliz, voz: snd_voz_guia },
        { texto: "¿Estás perdid@?", cara: spr_dialogo_guia_feliz, voz: snd_voz_guia },
        { texto: "¡No te preocupes, yo se como salir del bosque!", cara: spr_dialogo_guia_feliz, voz: snd_voz_guia },
        { texto: "Recuerdo que había una escalera por aquí, encuentrala, yo te sigo...", cara: spr_dialogo_guia_feliz, voz: snd_voz_guia },
        { texto: "Pero, de los enemigos te encargas tú...", cara: spr_dialogo_guia_feliz, voz: snd_voz_guia },
        { texto: "...", cara: spr_dialogo_guia_normal },
        { texto: "Yo...emmmm...me lastime la rodilla...?", cara: spr_dialogo_guia_feliz, voz: snd_voz_guia },
    ];
    // Con fundido: así se cargan los fondos de rm_01 con la pantalla en negro y no se ve el pantallazo
    dialogo.sala_al_terminar = rm_01;
}
// Ya no se destruye: se queda para el botón de saltar (ver Step y Draw GUI)
