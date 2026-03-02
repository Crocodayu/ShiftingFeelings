if global.acabou = false
{
draw_self()

draw_set_halign(fa_center)
draw_set_valign(fa_middle)
draw_set_font(fnt_menu2)

draw_text_transformed(x, y+1.5, texto, 0.7, 0.7, 0)

draw_set_font(-1)
draw_set_halign(-1)
draw_set_valign(-1)	
}
