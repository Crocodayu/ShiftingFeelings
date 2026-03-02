var margem = 32;
var largura = display_get_gui_width() - margem * 2;
var altura = 200;

var x1 = margem;
var y1 = display_get_gui_height() - altura - margem;
draw_set_font(fnt_dialogo)
draw_set_color(c_black);
draw_rectangle(x1, y1, x1 + largura, y1 + altura, false);

draw_set_color(c_white);
draw_rectangle(x1, y1, x1 + largura, y1 + altura, true);

draw_set_color(c_white);

draw_text_ext(x1 + 16, y1 + 16, texto_mostrado, -1, largura - 32);
draw_set_font(-1)