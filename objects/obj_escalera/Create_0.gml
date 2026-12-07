sala_destino = room_next(room); // Subir hasta arriba lleva a la siguiente sala (-1 si es la última)
depth += 1; // Detrás del jugador, que se ve agarrado a ella

// Aparece al pisar obj_boton. Mientras está invisible no se puede usar (ver Step de obj_player)
// Si se viene de regreso de la sala a la que lleva, ya está puesta
visible = (sala_destino != -1 && global.sala_anterior == sala_destino);
