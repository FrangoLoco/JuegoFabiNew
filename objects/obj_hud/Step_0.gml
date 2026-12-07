// Las monedas del contador suben de una en una con un pequeño rebote
if (monedas_hud < global.monedas)
{
    temporizador_monedas -= 1;
    if (temporizador_monedas <= 0)
    {
        monedas_hud += 1;
        escala_monedas = 1.4;
        temporizador_monedas = 8;
    }
}
else { monedas_hud = global.monedas; }
escala_monedas = lerp(escala_monedas, 1, 0.15);

// Avisos de tutorial: uno a la vez, en orden
if (tutorial_tiempo > 0) tutorial_tiempo -= 1;
else if (array_length(global.tutoriales_cola) > 0)
{
    tutorial_texto = global.tutoriales_cola[0];
    array_delete(global.tutoriales_cola, 0, 1);
    tutorial_tiempo = tutorial_duracion;
}
