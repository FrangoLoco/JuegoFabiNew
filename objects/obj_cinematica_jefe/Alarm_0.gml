with (obj_player) direccion_visual = -1; // Voltea a ver a la guía

var dialogo = instance_create_depth(0, 0, -10000, obj_dialogo);
dialogo.lineas = [
    { texto: "...", cara: spr_dialogo_guia_normal },
    { texto: "¿Sientes eso? El suelo está temblando...", cara: spr_dialogo_guia_normal, voz: snd_voz_guia },
    { texto: "Es el Jefe del Bosque. Nadie sale de aquí sin pasar por él.", cara: spr_dialogo_guia_normal, voz: snd_voz_guia },
    { texto: "Cuando veas un \"!\" arriba de ti, ¡quítate! Ahí va a caer su pie o su mano.", cara: spr_dialogo_guia_normal, voz: snd_voz_guia },
    { texto: "Pégales cuando estén en el suelo, así le haces daño.", cara: spr_dialogo_guia_normal, voz: snd_voz_guia },
    { texto: "Y cuidado con su otra mano: a veces llama a sus amigos.", cara: spr_dialogo_guia_normal, voz: snd_voz_guia },
    { texto: "Yo... te espero aquí. Por lo de la rodilla, ¿sabes?", cara: spr_dialogo_guia_normal, voz: snd_voz_guia },
];
dialogo.sala_al_terminar = rm_04;
