if (!ativado && place_meeting(x, y, obj_espadada))
{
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
	}
}

if (global.sentimento == "tristeza")
{
	sprite_index = spr_pedestal_tristeza
}
else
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

