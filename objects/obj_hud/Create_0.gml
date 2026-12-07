// HUD: barra de vida y contador de monedas. obj_player lo crea al iniciar cada sala
// La vida la lee de obj_player; las monedas de global.monedas
monedas_hud = global.monedas;
escala_monedas = 1;
temporizador_monedas = 0;

// Aviso de tutorial en pantalla (salen de global.tutoriales_cola, ver mostrar_tutorial)
tutorial_texto = "";
tutorial_tiempo = 0;
tutorial_duracion = 240; // 4 segundos cada uno
