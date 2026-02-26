direita		= keyboard_check(ord("D")) or keyboard_check(vk_right)
esquerda	= keyboard_check(ord("A")) or keyboard_check(vk_left)
baixo		= keyboard_check(ord("S")) or keyboard_check(vk_down)
cima		= keyboard_check(ord("W")) or keyboard_check(vk_up)
ataque		= mouse_check_button_pressed(mb_left)
avanco		= keyboard_check_pressed(vk_space)


troca_sentimento();
state_machine();

if (estado == "movendo" or estado == "parado")
{
    controla_player();
    move_com_colisao(velh, velv);
}

if (!place_meeting(x, y, obj_abismo))
{
	ponto_seguro_x = x
	ponto_seguro_y = y 
}

if (place_meeting(x, y, obj_abismo) && estado != "avancando" && estado != "caindo")
{
    tempo_no_abismo += 1;

    if (tempo_no_abismo >= limite_abismo)
    {
        estado = "caindo";
    }
}
else
{
        tempo_no_abismo = 0;
}

show_debug_message(timer_invencivel)
timer_invencivel --