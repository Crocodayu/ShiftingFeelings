
draw_set_halign(fa_center)
draw_set_valign(fa_middle)
draw_set_font(fnt_game_over)
draw_set_colour(c_grey)

draw_text_transformed(x, y, "VOCÊ", 1.5, 1.5, 0)
draw_text_transformed(x, y+22, "PERDEU", 1.5, 1.5, 0)

draw_set_colour(-1)
draw_set_font(-1)
draw_set_halign(-1)
draw_set_valign(-1)