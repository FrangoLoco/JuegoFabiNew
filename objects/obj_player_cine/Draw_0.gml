if (estado == "estirandose") {
    var alto_sprite = sprite_get_height(sprite_index);
    var alto_visual = alto_sprite * escala_visual_y;
    var diferencia = alto_sprite - alto_visual;
    
    draw_sprite_ext(sprite_index, image_index, x, y - (diferencia / 2), escala_visual_x, escala_visual_y, 0, c_white, 1);
} else {
    draw_self();
}