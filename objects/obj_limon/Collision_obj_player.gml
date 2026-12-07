// Resta 25 de vida al jugador (other hace referencia a obj_player)
// 60 fotogramas de inmunidad (1 segundo a 60FPS). Si llega a 0 de vida, obj_player reinicia la sala
if (esta_escondido()) exit; // Escondido en el árbol todavía no hace daño (cayendo encima sí)
other.recibir_danio(25, 60);
