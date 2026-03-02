event_inherited();
#region Variáveis
estado = "estatua"

vidas = 3

atacou = false

inicia_morte = false

vel = 0.5
vel_investida = 2

tempo_caindo = 0
terminou_de_cair = 120

tempo_no_abismo = 0
limite_abismo = 10

timer_investida = 0
tempo_investida = 15

tempo_preparacao = random_range(50, 60)
timer_preparacao = 0

dist_ativacao = 40
dist_minima = 40
dist_desativar = 100

tempo_cooldown = 60
timer_cooldown = 0

direcao = 0
direcao_investida = 0
#endregion
state_machine = function()
{
	
	switch(estado)
	{
		case "estatua":
		{
		    velh = 0
		    velv = 0
		
			switch (direcao)
			{
			    case 0: sprite_index = spr_cavaleiro_direita; break;
			    case 1: sprite_index = spr_cavaleiro_cima; break;
			    case 2: sprite_index = spr_cavaleiro_esquerda; break;
			    case 3: sprite_index = spr_cavaleiro_baixo; break;
			}
		    var _dist = point_distance(x, y, obj_player.x, obj_player.y)
		
		    if (_dist <= dist_ativacao)
		    {
				direcao_investida = point_direction(x, y, obj_player.x, obj_player.y);
				timer_preparacao = tempo_preparacao;
				estado = "preparando"
		    }
			if (tempo_no_abismo >= limite_abismo and estado != "caindo")
			{
				estado = "caindo"	
			}
		}
		break;
		
		case "preparando":
		{
		    velh = 0;
		    velv = 0;
		
		    var _dist = point_distance(x, y, obj_player.x, obj_player.y);
		    if (_dist > dist_desativar)
		    {
		        estado = "estatua";
		        break;
		    }
		
		    // Atualiza direção visual
		    direcao = floor(direcao_investida / 90) mod 4;
		
		    switch (direcao)
		    {
		        case 0: sprite_index = spr_cavaleiro_preparando_direita; break;
		        case 1: sprite_index = spr_cavaleiro_preparando_cima; break;
		        case 2: sprite_index = spr_cavaleiro_preparando_esquerda; break;
		        case 3: sprite_index = spr_cavaleiro_preparando_baixo; break;
		    }
		
		    timer_preparacao--;
		
		    if (timer_preparacao <= 0)
		    {
		        timer_investida = 0;
				atacou = false
		        estado = "investindo";
		    }
			if (tempo_no_abismo >= limite_abismo and estado != "caindo")
			{
				estado = "caindo"	
			}
		}
		break;
		
		case "investindo":
		{
			var _dist = point_distance(x, y, obj_player.x, obj_player.y)

			if (_dist > dist_desativar)
			{
				estado = "estatua"
				direcao_investida = 0
				velh = 0
				velv = 0
				break;
			}
			if (direcao_investida == 0)
			{
			    direcao_investida = point_direction(x, y, obj_player.x, obj_player.y)
			}
			var _ang = direcao_investida mod 360;

			if (_ang < 0) _ang += 360;
			
			if (_ang >= 315 || _ang < 45)
			    direcao_ataque = 0; 
			else if (_ang < 135)
			    direcao_ataque = 1; 
			else if (_ang < 225)
			    direcao_ataque = 2; 
			else
			    direcao_ataque = 3; 
			switch (direcao_ataque)
			{
			    case 0: sprite_index = spr_cavaleiro_atacando_direita; break;
			    case 1: sprite_index = spr_cavaleiro_atacando_cima; break;
			    case 2: sprite_index = spr_cavaleiro_atacando_esquerda; break;
			    case 3: sprite_index = spr_cavaleiro_atacando_baixo; break;
			}
			if (atacou == false)
			{
					if global.efeitos_sonoros == true audio_play_sound(snd_sfx_investida, 1, 0, , , random_range(0.7,1.3))
				atacou = true
				var _hb = instance_create_layer(x, y, layer, obj_investida);
				_hb.dono = id; 			
				_hb.direcao_travada = direcao_investida;
			}
			
			velh = lengthdir_x(vel_investida, direcao_investida)
			velv = lengthdir_y(vel_investida, direcao_investida)

			move_com_colisao(velh, velv)
			
			timer_investida ++
			if (timer_investida >= tempo_investida)
			{
			    direcao_investida = 0
				timer_investida = 0
			    timer_cooldown = tempo_cooldown
			    estado = "reposicionando"
			}
			if (tempo_no_abismo >= limite_abismo and estado != "caindo")
			{
				estado = "caindo"	
			}
		}
		break;
		
		case "reposicionando":
		{

			switch (direcao)
			{
			    case 0: sprite_index = spr_cavaleiro_andando_direita; break;
			    case 1: sprite_index = spr_cavaleiro_andando_cima; break;
			    case 2: sprite_index = spr_cavaleiro_andando_esquerda; break;
			    case 3: sprite_index = spr_cavaleiro_andando_baixo; break;
			}
			
		    var _dist = point_distance(x, y, obj_player.x, obj_player.y)
			if (_dist > dist_desativar)
			{
				estado = "estatua"
				direcao_investida = 0
				velh = 0
				velv = 0
				break;
			}
		    var _dir = point_direction(x, y, obj_player.x, obj_player.y)
		
		    if (_dist < dist_minima)
		    {
		        velh = lengthdir_x(-vel, _dir)
		        velv = lengthdir_y(-vel, _dir)
		    }
		    else if (_dist > dist_minima + 16)
		    {
		        velh = lengthdir_x(vel, _dir)
		        velv = lengthdir_y(vel, _dir)
		    }
		    else
		    {
		        velh = 0
		        velv = 0
		    }
		
		    move_com_colisao(velh, velv)
		
		    timer_cooldown--
	
		    if (timer_cooldown <= 0)
			{
			    estado = "preparando";
			    timer_preparacao = tempo_preparacao;
			    direcao_investida = point_direction(x, y, obj_player.x, obj_player.y);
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
			image_angle += 3
			image_xscale = lerp(image_xscale, 0, 0.01)
			image_yscale = lerp(image_yscale, 0, 0.01)
			image_alpha = lerp(image_alpha, 0, 0.02)
			
			if (tempo_caindo >= terminou_de_cair)
			{
				global.inimigos_mortos[? id_inimigo] = true
				instance_destroy()	
			}
		}
		break;
	
		
		case "morrendo":
		{
		vel = 0
			switch (direcao)
			{
			    case 0: sprite_index = spr_cavaleiro_morrendo_direita; break;
			    case 1: sprite_index = spr_cavaleiro_morrendo_cima; break;
			    case 2: sprite_index = spr_cavaleiro_morrendo_esquerda; break;
			    case 3: sprite_index = spr_cavaleiro_morrendo_baixo; break;
			}
			
			if (image_index >= image_number-1)
			{
				image_speed = 0	
			}
			if (inicia_morte == false)
			{
				inicia_morte = true
				image_index = 0
				alarm[0] = 80		
			}
		}
	}
}

