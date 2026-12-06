lineas = [
    { texto: "...", cara: spr_dialogo_guia_normal },
    { texto: "¡Oh! Te asusté ¿Verdad?", cara: spr_dialogo_guia_feliz, voz: snd_voz_guia },
    { texto: "¿Estás perdid@?", cara: spr_dialogo_guia_feliz, voz: snd_voz_guia },
    { texto: "¡No te preocupes, yo se como salir del bosque!", cara: spr_dialogo_guia_feliz, voz: snd_voz_guia },
    { texto: "Recuerdo que había una escalera por aquí, yo te guio...", cara: spr_dialogo_guia_feliz, voz: snd_voz_guia },
    { texto: "Pero, de los enemigos te encargas tú..", cara: spr_dialogo_guia_feliz, voz: snd_voz_guia },
    { texto: "...", cara: spr_dialogo_guia_normal },
    { texto: "Yo...emmmm...me lastime la rodilla...?", cara: spr_dialogo_guia_feliz, voz: snd_voz_guia },
];

indice_linea = 0;
caracteres_mostrados = 0;
velocidad_texto = 1.5;
tiempo_letra = 0;

var e = display_get_gui_width() / 3840; 
var alto_gui = display_get_gui_height();

burbuja_x = 950; 
burbuja_y = alto_gui - 600 * e; 
cara_x = 1900 * e; 
cara_y = alto_gui - 600 * e;

texto_x = burbuja_x - 1500 * e;   
texto_y = burbuja_y - 100 * e;   
ancho_maximo_texto = 3000 * e; 

vel_anim_burbuja = 0.2; 
vel_anim_cara = 0.15;
tiempo_anim_burbuja = 0;
tiempo_anim_cara = 0;

frame_burbuja = 0;
frame_cara = 0;

contador_sonido_letra = 0; 
letra_anterior = ""; 

draw_set_font(fnt_dialogo);