event_inherited()

direita		= keyboard_check(ord("D")) or keyboard_check(vk_right)
esquerda	= keyboard_check(ord("A")) or keyboard_check(vk_left)
baixo		= keyboard_check(ord("S")) or keyboard_check(vk_down)
cima		= keyboard_check(ord("W")) or keyboard_check(vk_up)
ataque		= mouse_check_button_pressed(mb_left)
avanco		= keyboard_check_pressed(vk_space)
interagir	= keyboard_check_pressed(ord("E"))


troca_sentimento();
state_machine();



if (estado == "movendo" or estado == "parado")
{
    controla_player();
	if (estado != "avancando")
	{
		if (place_meeting(x + velh, y, obj_mago)) velh= 0

		if (place_meeting(x, y + velv, obj_mago)) velv = 0
	}
    move_com_colisao(velh, velv);
}

if (!place_meeting(x, y, obj_abismo) and estado != "caindo")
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

if (timer_invencivel > 0)
{
	timer_invencivel --	
}

if (interagir)
{
	var _dist = point_distance(x, y, obj_pilha_de_feno.x, obj_pilha_de_feno.y);

	if (_dist <= 24) 
    {
        obj_pilha_de_feno.salva_jogo(); 
	}
}

desgrudar_do_mapa()

