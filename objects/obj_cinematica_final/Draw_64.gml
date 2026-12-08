var ancho_gui = display_get_gui_width();
var alto_gui = display_get_gui_height();
var e = ancho_gui / 3840;

// --- CASO 1: CINEMÁTICA FINAL ---
if (array_length(secuencia) == 0)
{
    var duracion_animacion = 300;

    // Fase 1: Sprite animado
    if (tiempo_texto <= duracion_animacion) 
    {
        var num_frames = sprite_get_number(spr_cinematica_final);
        var frame_actual = floor(tiempo_texto / 30) mod num_frames; // 2 frames por segundo
        
        var spr_w = sprite_get_width(spr_cinematica_final);
        var spr_h = sprite_get_height(spr_cinematica_final);
        var esc_final = max(ancho_gui / spr_w, alto_gui / spr_h); // Cubrir pantalla
        
        draw_sprite_ext(
            spr_cinematica_final, 
            frame_actual, 
            ancho_gui / 2, 
            alto_gui / 2, 
            esc_final, 
            esc_final, 
            0, 
            c_white, 
            1
        );
    }
    // Fase 2: Pantalla negra y texto
    else 
    {
        // 1. Fondo negro (cubre toda la pantalla)
        draw_set_color(c_black);
        draw_set_alpha(1);
        draw_rectangle(0, 0, ancho_gui, alto_gui, false);
        
        // 2. Texto "GRACIAS POR JUGAR" con fade-in
        var alpha_texto = min(1, (tiempo_texto - duracion_animacion) / 40);
        
        draw_set_font(fnt_debug); // O la fuente que uses
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);
        draw_set_alpha(alpha_texto);
        
        // El texto está centrado exactamente en el medio de la pantalla
        dibujar_texto_contorno(
            ancho_gui / 2, 
            alto_gui / 2, 
            "GRACIAS POR JUGAR", 
            1.4 * e, 
            make_color_rgb(255, 230, 60), 
            6 * e
        );
        
        // Restaurar valores
        draw_set_alpha(1);
        draw_set_halign(fa_left);
        draw_set_valign(fa_top);
        draw_set_color(c_white);
    }
    
    exit;
}

// --- CASO 2: SECUENCIA DE IMÁGENES NORMALES ---
if (indice_actual >= array_length(secuencia)) exit;

var duracion = secuencia[indice_actual].duracion;
var alpha = 1;
if (tiempo_actual < 30) alpha = tiempo_actual / 30;
else if (tiempo_actual > duracion - 30) alpha = (duracion - tiempo_actual) / 30;

draw_sprite_stretched_ext(secuencia[indice_actual].spr, 0, 0, 0, ancho_gui, alto_gui, c_white, clamp(alpha, 0, 1));