if (!instance_exists(obj_player) || instance_exists(obj_dialogo) || instance_exists(obj_transicion)) exit;

if (!place_meeting(x, y, obj_player))
{
    lista = true;
    exit;
}
if (!lista) exit;
lista = false;

// La primera vez la guía explica que caben los dos; después se sube directo
if (!global.tabla_usada)
{
    global.tabla_usada = true;
    var dialogo = instance_create_depth(0, 0, -10000, obj_dialogo);
    dialogo.lineas = [
        { texto: "¡Mira, una tabla!", cara: spr_dialogo_guia_feliz, voz: snd_voz_guia },
        { texto: "...", cara: spr_dialogo_guia_normal },
        { texto: "¡Sí cabemos los dos! Súbete, yo me agarro de atrás.", cara: spr_dialogo_guia_feliz, voz: snd_voz_guia },
        { texto: "¡Agárrate fuerte!", cara: spr_dialogo_guia_feliz, voz: snd_voz_guia },
    ];
    dialogo.sala_al_terminar = sala_destino;
}
else
{
    ir_a_sala(sala_destino);
}
