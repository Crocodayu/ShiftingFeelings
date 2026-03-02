if global.pausado == true exit
if (tomei_dano > 0) tomei_dano --
if (knockback_x != 0 || knockback_y != 0)
{
    move_com_colisao(knockback_x, knockback_y);

    knockback_x *= 0.8;
    knockback_y *= 0.8;

    if (abs(knockback_x) < 0.1) knockback_x = 0;
    if (abs(knockback_y) < 0.1) knockback_y = 0;
}

state_machine()

if (velh != 0 || velv != 0)
{
    direcao = floor(point_direction(0, 0, velh, velv) / 90) mod 4;
}

if (timer_invencivel > 0)
{
    timer_invencivel--;
}
if (tempo_fugindo >= 75)
{
	image_xscale = lerp(image_xscale, 0.1, 0.2)
	image_yscale = lerp(image_yscale, 0.1, 0.2)
}

if (tempo_fugindo <= 0)
{
	image_xscale = lerp(image_xscale, 1, 0.2)
	image_yscale = lerp(image_yscale, 1, 0.2)	
}

if (derrotado == true)
{
	if (image_index >= image_number - 1)
	{
		image_index = image_number - 1
		image_speed = 0
	}
	sprite_index = spr_boss_ajoelhando
}


show_debug_message(mask_index)