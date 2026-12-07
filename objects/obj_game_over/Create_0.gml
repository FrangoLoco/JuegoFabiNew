// Game over. Lo crea obj_player al llegar a 0 de vida (ver morir)
// Primero se ve al jugador tirado un momento, luego se congela todo (como la pausa), sale la guía y pregunta si reintentar
tiempo = 0;
tiempo_congelar = 45; // Fotogramas que se ve caer al jugador antes de congelar todo
pedir_congelar = false;
congelado = false;
captura = -1;
oscuro = 0;

// SI: vuelve a empezar la sala (con las monedas e inventario con que se entró). NO: al menú
responder = function(_opcion)
{
    if (_opcion == 0) reiniciar_nivel();
    else ir_a_sala(rm_menu);
}
