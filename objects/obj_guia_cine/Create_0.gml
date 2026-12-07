image_speed = 0; 
image_index = 0;
animacion_terminada = false;

// Su animación de sorpresa es solo para la primera cinemática (rm_cinematica_2)
// En las demás está quieta y voltea a la derecha (el sprite mira a la izquierda)
solo_quieta = (room != rm_cinematica_2);
if (solo_quieta) image_xscale = -abs(image_xscale);
