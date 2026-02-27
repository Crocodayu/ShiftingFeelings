event_inherited()

if (!variable_instance_exists(self, "id_inimigo"))
{
    id_inimigo = string(room) + "_" + string(x) + "_" + string(y);
}

if (ds_map_exists(global.inimigos_mortos, id_inimigo))
{
    instance_destroy();
}
estado = "parado"
vidas = 2
vel = 0

dir_fuga = 0;
timer_fuga = 0;

timer_invencivel = 0
tempo_invencivel = 30

tempo_no_abismo = 0
limite_abismo = 10

tempo_caindo = 0
terminou_de_cair = 30

distancia_ataque = 80
distancia_fuga = 40

tempo_ataque = 60
timer_ataque = 0
tempo_cooldown = 55
timer_cooldown = 0

player = obj_player

#region State Machine
state_machine = function()
{
	var _dist = point_distance(x, y, player.x, player.y)	
switch (estado)
{
	
    case "parado":
    {
		switch (direcao_ataque)
		{
			case 0: sprite_index = spr_mago_direita; break;
			case 1: sprite_index = spr_mago_cima; break;
			case 2: sprite_index = psr_mago_esquerda; break;
			case 3: sprite_index = spr_mago_baixo; break;
		}
        if (_dist <= distancia_fuga)
        {
            estado = "fugindo"
        }
        else if (_dist <= distancia_ataque)
        {
            estado = "atacando"
        }
		if (tempo_no_abismo >= limite_abismo and estado != "caindo")
		{
			estado = "caindo"	
		}

    }
    break;
	
	case "atacando":
	{
	    timer_ataque++;

	    if (timer_ataque >= tempo_ataque)
	    {
	        var _dir = point_direction(x, y, player.x, player.y)
	        var _proj = instance_create_layer(x, y, layer, obj_projetil_mago)
			direcao_ataque = _dir div 90
			switch (direcao_ataque)
			{
				case 0: sprite_index = spr_mago_atacando_direita; break;
				case 1: sprite_index = spr_mago_atacando_cima; break;
				case 2: sprite_index = spr_mago_atacando_esquerda; break;
				case 3: sprite_index = spr_mago_atacando_baixo; break;
			}
	        _proj.direction = _dir
	        _proj.speed = 2
	
	        timer_ataque = 0
	        timer_cooldown = tempo_cooldown
	        estado = "cooldown"
		if (tempo_no_abismo >= limite_abismo and estado != "caindo")
		{
			estado = "caindo"	
		}
	    }
	}
	break;
	case "cooldown":
	{
	    timer_cooldown--
	
	    if (timer_cooldown <= 0)
	    {
	        estado = "parado";
	    }
		if (tempo_no_abismo >= limite_abismo and estado != "caindo")
		{
			estado = "caindo"	
		}
	}
	break;
	
	case "fugindo":
	{
	    var _dist = point_distance(x, y, player.x, player.y);
	
		var _dir_oposto = point_direction(player.x, player.y, x, y);
	
	    if (timer_fuga <= 0)
	    {
	        dir_fuga = _dir_oposto;
	        timer_fuga = 20; 
	    }
	
	    var _testx = x + lengthdir_x(vel, dir_fuga);
	    var _testy = y + lengthdir_y(vel, dir_fuga);
	
	    if (place_meeting(_testx, _testy, obj_colidenoanao))
	    {
	        dir_fuga = _dir_oposto + choose(90, -90);
	        timer_fuga = 20;
	    }
	
	    direcao = floor(dir_fuga / 90) mod 4;
	
	    switch (direcao)
	    {
	        case 0: sprite_index = spr_mago_direita; break;
	        case 1: sprite_index = spr_mago_cima; break;
	        case 2: sprite_index = psr_mago_esquerda; break;
	        case 3: sprite_index = spr_mago_baixo; break;
	    }
	    move_com_colisao(lengthdir_x(vel, dir_fuga), lengthdir_y(vel, dir_fuga))
	
	    timer_fuga--;
	
	    if (_dist > distancia_fuga + 20)
	    {
	        estado = "parado";
	    }
		if (tempo_no_abismo >= limite_abismo and estado != "caindo")
		{
			estado = "caindo"	
		}
	}
	break;
	
	case "caindo":
	{
		vel = 0
		tempo_caindo ++
		image_angle += 2
		image_xscale = lerp(image_xscale, 0, 0.01)
		image_yscale = lerp(image_yscale, 0, 0.01)
		image_alpha = lerp(image_alpha, 0, 0.02)
		if (tempo_caindo >= terminou_de_cair)
		{
			instance_destroy()	
		}
	}
}
}
#endregion

#region	Morrendo
/*
morrendo = function()
{
	
	if (timer_invencivel > 0) return
	

	if (vidas > 1)
	{
		vidas --	
		timer_invencivel = tempo_invencivel
	}
	else
	{
		instance_destroy()	
	}
}
*/
#endregion