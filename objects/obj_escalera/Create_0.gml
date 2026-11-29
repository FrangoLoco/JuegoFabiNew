// Aparece al pisar obj_boton. Mientras está invisible no se puede usar (ver Step de obj_player)
visible = false;
depth += 1; // Detrás del jugador, que se ve agarrado a ella
sala_destino = room_next(room); // Subir hasta arriba lleva a la siguiente sala (-1 si es la última)
