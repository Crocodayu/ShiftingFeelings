#region Variáveis
velh = 0
velv = 0
inicia_morte = false

vidas = 1

derrotado = false

tempo_travado = 0


tempo_fugindo = 0;
tempo_max_fuga = 90;

golpeou = false
especialzou = false

timer_invencivel = 0;
tempo_invencivel = 20;


image_alpha = 0
knockback_forca = 2;
knockback_x = 0;
knockback_y = 0;

hit_flash = 0;

tomei_dano = 0

estado = "surgindo";
vel = 1.2;

tempo_cooldown = 60;
timer_cooldown = 0;

direcao = 0;
direcao_travada = 0;

tempo_transicao = 12; 
timer_transicao = 0;

proximo_estado = "";

// controle de distância
dist_ideal = 120;
dist_minima = 64;

// rajadas
rajadas_feitas = 0;
randomise()
rajadas_para_especial = irandom_range(2,4);

projeteis_por_rajada = choose(2,3);
timer_entre_projeteis = 0;
tempo_entre_projeteis = 8;

// controle geral
executando_especial = false
#endregion



#region Move Com Colisão
move_com_colisao = function(_velh, _velv)
{
    var _col = instance_place(x + _velh, y, obj_colidenoanao);

    if (_col != noone && _col.bloqueado)
    {
        while (true)
        {
            var _stepCol = instance_place(x + sign(_velh), y, obj_colidenoanao);

            if (_stepCol == noone || !_stepCol.bloqueado)
                x += sign(_velh);
            else
                break;
        }

        _velh = 0;
    }

    x += _velh;

    _col = instance_place(x, y + _velv, obj_colidenoanao);

    if (_col != noone && _col.bloqueado)
    {
        while (true)
        {
            var _stepCol = instance_place(x, y + sign(_velv), obj_colidenoanao);

            if (_stepCol == noone || !_stepCol.bloqueado)
                y += sign(_velv);
            else
                break;
        }

        _velv = 0;
    }

    y += _velv;
}
#endregion

#region Perde Vida
perde_vida = function(_dir_origem)
{
    if (timer_invencivel > 0) return;

	tomei_dano = 5

    vidas --
     
    timer_invencivel = tempo_invencivel
	
	if (estado != "caindo")
	{
		var _dir = _dir_origem;
		knockback_x = lengthdir_x(knockback_forca, _dir);
		knockback_y = lengthdir_y(knockback_forca, _dir);
	}
	
    if (vidas < 1)
    {
		estado = "derrotado"
		vel = 0
		image_index = 0
		sprite_index = spr_boss_ajoelhando
		screenshake(50, 0)
		derrotado = true
		alarm[1] = 30
    }
}
#endregion

#region Teleporte
teleportar_oposto = function()
{
    // ponto oposto
    var _novo_x = room_width - x;
    var _novo_y = room_height - y;

    // variação para não ficar mecânico
    _novo_x += random_range(-64, 64);
    _novo_y += random_range(-64, 64);

    // clamp para não sair da room
    _novo_x = clamp(_novo_x, 32, room_width - 32);
    _novo_y = clamp(_novo_y, 32, room_height - 32);

    // tentar encontrar posição válida
    var _tentativas = 0;

	while (instance_place(_novo_x, _novo_y, obj_colidenoanao) != noone && _tentativas < 20)
    {
        _novo_x += random_range(-32, 32);
        _novo_y += random_range(-32, 32);

        _novo_x = clamp(_novo_x, 32, room_width - 32);
        _novo_y = clamp(_novo_y, 32, room_height - 32);

        _tentativas++;
    }

    x = _novo_x;
    y = _novo_y;
}
#endregion

#region State Machine
state_machine = function()
{
	
	var _dist = point_distance(x,y,obj_player.x,obj_player.y);
/*
	if (_dist < 40 && !golpeou && estado != "golpe_proximidade")
	{
	    direcao_travada = point_direction(x,y,obj_player.x,obj_player.y);
		atacou = true
		var _hb = instance_create_layer(x, y, layer, obj_investida);
		_hb.dono = id; 			
		_hb.direcao_travada = direcao_travada;
		golpeou = true;
	    image_index = 0;
	    estado = "golpe_proximidade";
	}
	*/
	if (_dist > 70)
	{
	 golpeou = false;
	}
	switch(estado)
	{
		case "surgindo":
		{
			obj_player.tipo_cutscene = "boss_chegando"
			image_alpha = lerp(image_alpha, 1, 0.05)
			vel = 0
			if (image_alpha = 1)
			{
				obj_player.tipo_cutscene = "nenhuma"
				estado = "manter_distancia"
				vel = 1.2
				audio_stop_all()
				audio_play_sound(snd_musica_boss, 0, 1)
				instance_create_layer(96, 152, "Instances", obj_barra_de_vida)
			}
		}
		break;
		case "manter_distancia":
		{
		    var _dist = point_distance(x,y,obj_player.x,obj_player.y);
		    var _dir  = point_direction(x,y,obj_player.x,obj_player.y);
		
		    velh = 0;
		    velv = 0;
		
			switch (direcao)
			{
				case 0: sprite_index = spr_boss_andando_direita; break;
				case 1: sprite_index = spr_boss_andando_cima; break;
				case 2: sprite_index = spr_boss_andando_esquerda; break;
				case 3: sprite_index = spr_boss_andando_baixo; break;
			}
		
		    if (_dist < dist_minima)
			{
			    // está fugindo
			    var _fuga = point_direction(obj_player.x,obj_player.y,x,y);
			    velh = lengthdir_x(vel, _fuga);
			    velv = lengthdir_y(vel, _fuga);
			
			    tempo_fugindo++;
			}
			else
			{
			    tempo_fugindo = 0;
			}
		     
			if (_dist > dist_ideal)
		    {
		        // aproxima levemente
		        velh = lengthdir_x(vel, _dir);
		        velv = lengthdir_y(vel, _dir);
		    }
		
		    move_com_colisao(velh,velv);
			if (tempo_fugindo >= tempo_max_fuga)
			{
			    teleportar_oposto();
			    tempo_fugindo = 0;
			}

		    // se estiver numa boa distância → começa rajada
		    if (_dist >= dist_minima && _dist <= dist_ideal)
		    {
		        projeteis_por_rajada = choose(2,3);
		        timer_entre_projeteis = 0;
		
		        proximo_estado = "atirando_rajada";
		        timer_transicao = 12;
		        estado = "transicao";
		    }
		}
		break;
		case "transicao":
		{
			velh = 0;
			velv = 0;

			timer_transicao--;
			 var _centro_x = x;
		     var _centro_y = y - sprite_height * 0.5;
		     var _dir = point_direction(_centro_x, _centro_y, obj_player.x, obj_player.y)
			switch (_dir)
			{
				case 0: sprite_index = spr_boss_direita; break;
				case 1: sprite_index = spr_boss_cima; break;
				case 2: sprite_index = spr_boss_esquerda; break;
				case 3: sprite_index = spr_boss_baixo; break;
			}

			if (timer_transicao <= 0)
			{
			    estado = proximo_estado;
				image_index = 0
		    }
		}
		break;
		case "atirando_rajada":
		{
		    velh = 0;
		    velv = 0;
		
		    timer_entre_projeteis--;
		
		    if (timer_entre_projeteis <= 0 && projeteis_por_rajada > 0)
		    {
		        var _centro_x = x;
		        var _centro_y = y - sprite_height * 0.5;
		        var _dir = point_direction(_centro_x, _centro_y, obj_player.x, obj_player.y);
		
		        var _raio = max(sprite_width, sprite_height) * 0.5 + 6;
		
		        var _spawn_x = _centro_x + lengthdir_x(_raio, _dir);
		        var _spawn_y = _centro_y + lengthdir_y(_raio, _dir);
			if global.efeitos_sonoros == true audio_play_sound(snd_sfx_disparo, 1, 0, , , random_range(0.7,1.3))
		         var _parnabas = instance_create_layer(_spawn_x, _spawn_y, layer, obj_projetil_boss);
		        _parnabas.direction = _dir;
		        _parnabas.speed = 1.5;
				_parnabas.image_angle = _dir +	90
		
		        projeteis_por_rajada--;
		        timer_entre_projeteis = tempo_entre_projeteis;
		    }
			  
			       var _centro_x = x;
			       var _centro_y = y - sprite_height * 0.5;
			       var _dir = point_direction(_centro_x, _centro_y, obj_player.x, obj_player.y);
			
			       switch (_dir div 90)
			       {
			           case 0: sprite_index = spr_boss_disparo_direita; break;
			           case 1: sprite_index = spr_boss_disparo_cima; break;
			           case 2: sprite_index = spr_boss_disparo_esquerda; break;
			           case 3: sprite_index = spr_boss_disparo_baixo; break;
			       }
			
		    if (projeteis_por_rajada <= 0)
		    {
		        rajadas_feitas++;
			image_speed = 1
		        proximo_estado = "decidindo_especial";
		        timer_transicao = random_range(30, 50);
		        estado = "transicao";
		    }
		}
		break;
		case "decidindo_especial":
		{
		    if (rajadas_feitas >= rajadas_para_especial)
		    {
		        rajadas_feitas = 0;
		        rajadas_para_especial = irandom_range(2,4);
		
		        if (irandom(1) == 0)
		            proximo_estado = "atirando_rajada";
		        else
		            proximo_estado = "especial_projetil_formando";
		    }
		    else 
		    {
		        proximo_estado = "manter_distancia";
		    }
		
		    timer_transicao = random_range(20, 30);
		    estado = "transicao";
		}
		break;
		case "especial_projetil_formando":
		{
		    velh = 0;
		    velv = 0;
		
		    if (!especialzou)
		    {
		        var _centro_x = x;
		        var _centro_y = y - sprite_height * 0.5;
		        var _dir = point_direction(_centro_x, _centro_y, obj_player.x, obj_player.y);
		
		        var _raio = max(sprite_width, sprite_height) * 0.5 + 6;
		
		        var _spawn_x = _centro_x + lengthdir_x(_raio, _dir);
		        var _spawn_y = _centro_y + lengthdir_y(_raio, _dir);
		
		        proj_especial = instance_create_layer(_spawn_x, _spawn_y, layer, obj_corte_devastador);
		        proj_especial.direction = _dir;
		        proj_especial.image_angle = _dir;
		        proj_especial.speed = 0;
		
		        especialzou = true;
		    }
					 var _centro_x = x;
		     var _centro_y = y - sprite_height * 0.5;
		     var _dir = point_direction(_centro_x, _centro_y, obj_player.x, obj_player.y);
			switch (_dir div 90)
			{
				case 0: sprite_index = spr_boss_especial_direita; break;
				case 1:	sprite_index = spr_boss_especial_cima; break;
				case 2: sprite_index = spr_boss_especial_esquerda; break;
				case 3: sprite_index = spr_boss_especial_baixo; break;
			}
			if (image_index >= image_number - 2)
			{
				image_speed = 0	
			}

		    if (proj_especial != noone)
		    {
		        if (proj_especial.image_index >= proj_especial.image_number - 1)
		        {
					proj_especial.image_speed = 0
		            proj_especial.speed = 3;
		            proj_especial = noone;
					
					image_speed = 1
		            proximo_estado = "cooldown";
		            timer_transicao = 20;
		            timer_cooldown = tempo_cooldown;
		            estado = "transicao";
		        }
		    }
		}
		break;
		case "cooldown":
		{
			especialzou = false
		    switch (direcao)
			{
				case 0: sprite_index = spr_boss_direita; break;
				case 1: sprite_index = spr_boss_cima; break;
				case 2: sprite_index = spr_boss_esquerda; break;
				case 3: sprite_index = spr_boss_baixo; break;
			}
			timer_cooldown--;

			if (timer_cooldown <= 0)
			{
				estado = "manter_distancia";
			}
		}
		break;
		case "derrotado":
		audio_stop_all()
image_xscale = 1
image_yscale = 1
obj_player.cutscene_alvo_x = x - 17;
obj_player.cutscene_alvo_y = y ;
			}
						
		}

#endregion


player_desloca_ate_boss = function()
{

obj_player.tipo_cutscene = "andar_ate_boss";
}