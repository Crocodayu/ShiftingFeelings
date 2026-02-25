direita		= keyboard_check(ord("D")) or keyboard_check(vk_right)
esquerda	= keyboard_check(ord("A")) or keyboard_check(vk_left)
baixo		= keyboard_check(ord("S")) or keyboard_check(vk_down)
cima		= keyboard_check(ord("W")) or keyboard_check(vk_up)
ataque		= mouse_check_button_pressed(mb_left)
avanco		= keyboard_check_pressed(vk_space)

troca_sentimento();
state_machine();

if (estado == "movendo")
{
    controla_player();
}

show_debug_message(estado)