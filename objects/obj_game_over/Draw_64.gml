var ancho_gui = display_get_gui_width();
var alto_gui = display_get_gui_height();
var e = ancho_gui / 3840;

// Congelar: se toma una foto del juego (aquí ya está dibujado) y se desactiva todo menos este objeto
if (pedir_congelar)
{
    pedir_congelar = false;
    congelado = true;
    captura = sprite_create_from_surface(application_surface, 0, 0, surface_get_width(application_surface), surface_get_height(application_surface), false, false, 0, 0);
    instance_deactivate_all(true);
    instance_activate_object(obj_debug); // El panel de pruebas es persistente: que no se pierda al cambiar de sala
    reiniciar_toques();
    audio_stop_sound(snd_pasos);

    var dialogo = instance_create_depth(0, 0, -10000, obj_dialogo);
    dialogo.lineas = [
        { texto: "...", cara: spr_dialogo_guia_normal },
        { texto: "nmms, sí se murió...", cara: spr_dialogo_guia_normal, voz: snd_voz_guia },
        { texto: "¿Reintentar?", cara: spr_dialogo_guia_normal, voz: snd_voz_guia, opciones: ["SI", "NO"] },
    ];
    dialogo.al_elegir = method(id, responder);
}

if (!congelado) exit;

// Juego congelado de fondo, oscurecido y un poco rojo
if (sprite_exists(captura)) draw_sprite_stretched(captura, 0, 0, 0, ancho_gui, alto_gui);
draw_set_alpha(0.55 * oscuro);
draw_set_color(make_color_rgb(40, 0, 10));
draw_rectangle(0, 0, ancho_gui, alto_gui, false);
draw_set_alpha(oscuro);

draw_set_font(fnt_debug);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
dibujar_texto_contorno(ancho_gui / 2, 420 * e, "GAME OVER", 2 * e * (0.8 + 0.2 * oscuro), make_color_rgb(246, 0, 127), 8 * e);
draw_set_alpha(1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
