if (!ativado && place_meeting(x, y, obj_espadada))
{
	audio_stop_sound(snd_sfx_corte)
	if global.efeitos_sonoros == true audio_play_sound(snd_sfx_pedestal, 1, 0)
    ativado = true;
    global.pedestais_ativados[? id_porta_alvo] = true;
}

if (ativado)
{
	switch(id_porta_alvo)
	{
		case "porta1": global.bloqueado_porta1 = false; break;
		case "porta2": global.bloqueado_porta2 = false; break;
		case "porta3": global.bloqueado_porta3 = false; break;
		case "porta4": global.bloqueado_porta4 = false; break;
	}
}

if (global.sentimento == "tristeza")
{
	sprite_index = spr_pedestal_tristeza
}
if global.sentimento == "raiva"
{
	sprite_index = spr_pedestal_raiva	
}
if (ativado == true)
{
	image_index = 1	
}
else
{
	image_index = 0
}

show_debug_message(ativado)

