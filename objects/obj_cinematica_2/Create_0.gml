duracion_cine = 180; 
alarm[0] = duracion_cine;

// Si quieres que la cámara se centre en el jugador al inicio
if (instance_exists(obj_player_cine)) {
    var cam = view_camera[0];
    camera_set_view_pos(cam, obj_player_cine.x - camera_get_view_width(cam)/2, obj_player_cine.y - camera_get_view_height(cam)/2);
}