if (place_meeting(x, y, obj_espadada))
{
	id_porta_alvo = false
	image_index = 1
}

switch(id_porta_alvo)
{
    case "porta1": global.bloqueado_porta1 = false; break;
    case "porta2": global.bloqueado_porta2 = false; break;
    case "porta3": global.bloqueado_porta3 = false; break;
}


if (global.sentimento = "tristeza")
{
	sprite_index = spr_pedestal_tristeza
}
else
{
	sprite_index = spr_pedestal_raiva	
}