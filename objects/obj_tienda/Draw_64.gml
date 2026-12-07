var e = escala();
var a = aparicion;
var desliz = (1 - a) * 120 * e; // Entra deslizándose desde abajo, como el inventario
draw_set_font(fnt_debug);
draw_set_alpha(a);

// Ventana
var v = rect_ventana();
dibujar_marco(v[0], v[1] + desliz, v[2], v[3] + desliz, 24 * e, make_color_rgb(25, 28, 48));
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
var cx = (v[0] + v[2]) / 2;
dibujar_texto_contorno(cx, v[1] + 120 * e + desliz, "TIENDA", 0.9 * e, c_white, 4 * e);

// Objetos a la venta: un parche cosido con el objeto y su precio abajo
var colores = [make_color_rgb(150, 100, 110), make_color_rgb(95, 115, 145)];
for (var k = 0; k < array_length(catalogo); k++)
{
    var c = centro_slot(k);
    var elegido = (k == seleccion && confirmacion == undefined);
    var s = escala_slots[k] * (elegido ? 1.1 : 1);
    var m = medio_slot * e * s;
    var esquinas = [0.3, -0.5, -0.4, 0.2, 0.5, 0.4, -0.3, -0.2];
    dibujar_parche(c[0], c[1] + desliz, m, m, k == 0 ? 3 : -3, esquinas, colores[k mod 2], 5 * e, a);
    dibujar_sprite_centrado(catalogo[k].spr, 0, c[0], c[1] + desliz, 2 * m * 0.75, 0, a);

    draw_set_halign(fa_center);
    dibujar_texto_contorno(c[0], c[1] + m + 70 * e + desliz, catalogo[k].nombre, 0.5 * e, elegido ? c_white : make_color_rgb(190, 200, 220), 3 * e);
    dibujar_moneda(c[0] - 60 * e, c[1] + m + 160 * e + desliz, 32 * e);
    draw_set_halign(fa_left);
    dibujar_texto_contorno(c[0] - 10 * e, c[1] + m + 160 * e + desliz, string(catalogo[k].precio), 0.6 * e, make_color_rgb(255, 220, 60), 3 * e);
}

// Botón SALIR
var rs = rect_salir();
dibujar_boton((rs[0] + rs[2]) / 2, (rs[1] + rs[3]) / 2 + desliz, (rs[2] - rs[0]) / 2, (rs[3] - rs[1]) / 2, "SALIR",
    seleccion == array_length(catalogo) && confirmacion == undefined, 1, e, a);

// Ayuda (o el último aviso: compraste, no te alcanza...)
draw_set_halign(fa_center);
// En celular el texto es más corto y más grande, para que se lea en pantallas chicas
var ayuda = es_movil() ? "Toca para comprar. Para vender, toca tu inventario"
                       : "Z: comprar   1-9: vender del inventario   Esc: salir";
if (tiempo_mensaje > 0) dibujar_texto_contorno(cx, v[3] - 70 * e + desliz, mensaje, 0.5 * e, make_color_rgb(255, 230, 60), 3 * e);
else dibujar_texto_contorno(cx, v[3] - 70 * e + desliz, ayuda, (es_movil() ? 0.45 : 0.36) * e, make_color_rgb(150, 155, 170), 3 * e);

// Confirmación encima de todo
if (confirmacion != undefined)
{
    draw_set_alpha(0.5 * a);
    draw_set_color(c_black);
    draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), false);
    draw_set_alpha(a);

    var rc = rect_confirmacion();
    dibujar_marco(rc[0], rc[1], rc[2], rc[3], 24 * e, make_color_rgb(25, 28, 48));
    draw_set_halign(fa_center);
    dibujar_texto_contorno((rc[0] + rc[2]) / 2, rc[1] + 190 * e, confirmacion.texto, 0.65 * e, c_white, 3 * e);
    var textos = ["SI", "NO"];
    for (var i = 0; i < 2; i++)
    {
        var r = rect_opcion_confirmacion(i);
        dibujar_boton((r[0] + r[2]) / 2, (r[1] + r[3]) / 2, (r[2] - r[0]) / 2, (r[3] - r[1]) / 2, textos[i], i == confirmacion.opcion, 1, e, a);
    }
}

draw_set_alpha(1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
