var _estado = true;

switch(id_porta)
{
    case "porta1": _estado = global.bloqueado_porta1; break;
    case "porta2": _estado = global.bloqueado_porta2; break;
    case "porta3": _estado = global.bloqueado_porta3; break;
    case "porta4": _estado = global.bloqueado_porta4; break;
}

bloqueado = _estado;
if (bloqueado)
{
	image_index = 0	
}
else
{
	image_index = 1	
}

if (global.sentimento = "tristeza")
{
	sprite_index = spr_portao_tristeza
}
else
{
	sprite_index = spr_portao_raiva	
}

show_debug_message(global.bloqueado_porta1)