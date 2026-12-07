event_inherited(); // Dibujo normal de enemigo

// "!" parpadeando en la punta del dedo mientras está por llamar al enemigo
if (estado == "apuntando" && temporizador < momento_llamar && (temporizador div 6) mod 2 == 0)
{
    var punta_x = x + lengthdir_x(largo_dedo + 250, direccion_dedo);
    var punta_y = y + lengthdir_y(largo_dedo + 250, direccion_dedo);
    dibujar_exclamacion(punta_x, punta_y, 4, make_color_rgb(255, 230, 60));
}
