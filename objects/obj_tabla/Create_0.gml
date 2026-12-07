// Tabla para ir y venir entre rm_02 y rm_03. Al tocarla el jugador se sube y aparece en la otra sala, junto a la otra tabla
sala_destino = (room == rm_02) ? rm_03 : rm_02;
lista = false; // Solo se sube después de que el jugador deje de tocarla (por si aparece encima de ella)
