tiempo += 1;
if (!congelado && tiempo == tiempo_congelar) pedir_congelar = true; // La captura se toma en el Draw GUI
if (congelado) oscuro = lerp(oscuro, 1, 0.08);
