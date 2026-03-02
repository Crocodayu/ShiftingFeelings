event_inherited()

velh = 0
velv = 0
boss_perdeu = false
tipo_cutscene = "nenhuma"
estado = "parado"
vel = 1
direcao = 0
vidas = 5
destino = rm_tristeza1

tocou = false

dashou = false
atacou = false

pode_trocar = false
tempo_caindo = 0
terminou_de_cair = 120

inicia_morte = false

pode_avancar = true
avancar = true
forca_avanco = 4
delay_avanco = 30
dist_avanco = 10
tempo_avanco = 0

tempo_no_abismo = 0
limite_abismo = 20

timer_invencivel = 0
tempo_invencivel = 30

ponto_seguro_x = x
ponto_seguro_y = y

em_cutscene = false;
cutscene_alvo_x = x;
cutscene_alvo_y = y;
vel_cutscene = 0.1;

dialogo_inicial = global.ja_salvou

if (!global.ja_salvou)
{
    tipo_cutscene = "levantando";
    image_index = 0;
}

iniciar_queda_final = function()
{
				image_angle += 3
			image_xscale = lerp(image_xscale, 0, 0.01)
			image_yscale = lerp(image_yscale, 0, 0.01)
			image_alpha = lerp(image_alpha, 0, 0.03)
			
			alarm[2] = 120
}

#region Troca Sentimento
troca_sentimento = function()
{
	if (pode_trocar == true)
	{
		if (global.transicao = false)
		{
		    if (keyboard_check_pressed(ord("F")))
		    {
					if global.efeitos_sonoros == true audio_play_sound(snd_sfx_troca_sentimento, 1, 0, , , random_range(0.8,1.2))
		        if (global.sentimento == "neutro")
		        {
					layer_sequence_create("Sequence", camera_get_view_x(view_camera[0]), camera_get_view_y(view_camera[0]), sq_inicia_neutro)
		
					global.transicao = true
		        }
		        if (global.sentimento == "raiva")
		        {
		            layer_sequence_create("Sequence", camera_get_view_x(view_camera[0]), camera_get_view_y(view_camera[0]), sq_inicia_raiva)
		
					global.transicao = true
		        }
				if (global.sentimento == "tristeza")
				{
					layer_sequence_create("Sequence", camera_get_view_x(view_camera[0]), camera_get_view_y(view_camera[0]), sq_inicia_tristeza)	
		
					global.transicao = true
				}
		    }
		}
	}
}
#endregion

#region Movimentação
controla_player = function()
{

	
    var _tecla = direita - esquerda != 0 || baixo - cima != 0

    dir = point_direction(0, 0, direita - esquerda, baixo - cima)

    velh = lengthdir_x(vel * _tecla, dir)
    velv = lengthdir_y(vel * _tecla, dir)

    var _col = instance_place(x + velh, y, obj_colidenoanao);

    if (_col != noone && _col.bloqueado)
    {
        while (true)
        {
            var _stepCol = instance_place(x + sign(velh), y, obj_colidenoanao);

            if (_stepCol == noone || !_stepCol.bloqueado)
            {
                x += sign(velh);
            }
            else
            {
                break;
            }
        }

        velh = 0;
    }

 

    var _col = instance_place(x, y + velv, obj_colidenoanao);

    if (_col != noone && _col.bloqueado)
    {
        while (true)
        {
            var _stepCol = instance_place(x, y + sign(velv), obj_colidenoanao);

            if (_stepCol == noone || !_stepCol.bloqueado)
            {
                y += sign(velv);
            }
            else
            {
                break;
            }
        }

        velv = 0;
    }


}


#endregion

#region Colisão do Avanço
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
		_velh = 0

    }
    x += _velh;

    var _col = instance_place(x, y + _velv, obj_colidenoanao);
	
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
	var _abismo = instance_place(x, y + _velv, obj_abismo);
	
	if (_abismo != noone && estado != "avancando")
	{
	    tempo_no_abismo += 1;
	
	    if (tempo_no_abismo >= limite_abismo)
	    {
	        estado = "caindo";
	    }
	
	    _velv = 0;
	}
	else
	{
	    tempo_no_abismo = 0;
	}
    y += _velv;
}


#endregion

#region Desenha HP

desenha_icone = function(_sprite = spr_gota, _quantidade, y, _x_scale, _y_scale)
{
    var _gui_height = display_get_gui_height()
    var _x_sprite = 50

    repeat(_quantidade)
    {
        draw_sprite_ext(_sprite, 0, _x_sprite, y, _x_scale, _y_scale, 0, c_white, 1)
        _x_sprite += 40
    }
}

#endregion

#region State Machine
state_machine = function()
{
    switch (estado)
    {
        case "movendo":
        {
            var _movx = direita - esquerda;
            var _movy = baixo - cima;

            if (_movx != 0 || _movy != 0)
            {
                direcao = point_direction(0, 0, _movx, _movy) div 90;
            }

            var _sprite = spr_player_baixo

            switch (direcao)
            {
                case 0: _sprite = spr_player_correndo_direita; break;
                case 1: _sprite = spr_player_correndo_cima; break;
                case 2: _sprite = spr_player_correndo_esquerda; break;
                case 3: _sprite = spr_player_correndo_baixo; break;
            }

            sprite_index = _sprite

            // image_index = 0

            if (!esquerda and !direita and !cima and !baixo && estado != "atacando")
            {
                estado = "parado"
            }

            if (ataque)
            {
                instance_create_layer(x, y, layer, obj_espadada)
                estado = "atacando"
                image_index = 0
            }

            if (avanco and pode_avancar and avancar)
			{
				alarm[0] = delay_avanco
				pode_avancar = false
                velv = 0
                velh = 0
				avanco_dir = point_direction(x, y, mouse_x, mouse_y)
                estado = "avancando"
				image_index = 1
			
            }
        }
        break


        case "parado":
        {
            var _sprite = spr_player_baixo

            switch (direcao)
            {
                case 0: _sprite = spr_player_direita; break;
                case 1: _sprite = spr_player_cima; break;
                case 2: _sprite = spr_player_esquerda; break;
                case 3: _sprite = spr_player_baixo; break;
            }

            sprite_index = _sprite

            // image_index = 0

            if (esquerda or direita or cima or baixo && estado != "atacando")
            {
                estado = "movendo"
            }

            if (ataque)
            {
                estado = "atacando"
				instance_create_layer(x, y, layer, obj_espadada)
                image_index = 0
				
            }

            if (avanco and pode_avancar and avancar)
			{
				alarm[0] = delay_avanco
				pode_avancar = false
                velv = 0
                velh = 0
                estado = "avancando"
				avanco_dir = point_direction(x, y, mouse_x, mouse_y)
				image_index = 1
				
            }
        }
        break


        case "atacando":
        {
            velv = 0
            velh = 0
			if atacou = false
			{
			if global.efeitos_sonoros == true 	audio_play_sound(snd_sfx_corte, 1, 0, , , random_range(0.7,1.3))
				atacou = true
			}

            var _sprite = spr_ataque_baixo

            switch (direcao)
            {
                case 0: _sprite = spr_ataque_direita; break;
                case 1: _sprite = spr_ataque_cima; break;
                case 2: _sprite = spr_ataque_esquerda; break;
                case 3: _sprite = spr_ataque_baixo; break;
            }

            sprite_index = _sprite

            if (image_index >= image_number - 2)
            {
                estado = "parado"
				atacou  = false
            }
        }
        break;


        case "avancando":
        {
            velh = lengthdir_x(forca_avanco, avanco_dir)
            velv = lengthdir_y(forca_avanco, avanco_dir)
			if dashou == false
			{
			if global.efeitos_sonoros == true audio_play_sound(snd_sfx_dash, 1, 0, , , random_range(0.9,1.1))
			dashou = true
			}
			var _sprite = spr_player_avancando_baixo

            switch (avanco_dir div 90)
            {
                case 0: _sprite = spr_player_avancando_direita; break;
                case 1: _sprite = spr_player_avancando_cima; break;
                case 2: _sprite = spr_player_avancando_esquerda; break;
                case 3: _sprite = spr_player_avancando_baixo; break;
            }

            sprite_index = _sprite
			tempo_avanco ++
			if (tempo_avanco >= dist_avanco)
			{
				dashou = false
				tempo_avanco = 0
				estado = "parado"
				desgrudar_de_inimigo()
			}
			if (forca_avanco <= 0)
			{
			    if (place_meeting(x, y, obj_abismo))
			    {
			        estado = "caindo"
					dashou = false
			    }
			    else
			    {
					dashou = false
			        estado = "parado"
			    }
			}

			move_com_colisao(velh, velv)
        }
		break;
		
		case "caindo":
		{
			velh = 0
			velv = 0
			if (vidas > 0)
			{
			
				tempo_caindo ++
			}
			image_angle += 3
			image_xscale = lerp(image_xscale, 0, 0.01)
			image_yscale = lerp(image_yscale, 0, 0.01)
			image_alpha = lerp(image_alpha, 0, 0.03)
			
		    if (tempo_caindo >= terminou_de_cair)
		    {
		        perde_vida()
				screenshake(20)
				if (vidas > 0)
				{
					x = ponto_seguro_x
					y = ponto_seguro_y
				}
		        estado = "parado"
				tempo_caindo = 0
				image_angle = 0
				image_xscale = 1
				image_yscale = 1
				if (vidas > 0)
				{
					image_alpha = 1
				}
		    }
		}
		break;
				
		case "morrendo":
		{
			global.pausado = true
			velh = 0
			velv = 0
			switch (direcao)
            {
                case 0: _sprite = spr_player_morrendo_direita; break;
                case 1: _sprite = spr_player_morrendo_cima; break;
                case 2: _sprite = spr_player_morrendo_esquerda; break;
                case 3: _sprite = spr_player_morrendo_baixo; break;
            }


            sprite_index = _sprite
			if (image_index >= image_number-1)
			{
				image_speed = 0	
			}
			if (inicia_morte == false)
			{
				inicia_morte = true
				
				alarm[1] = 80		
			}
		}
		break;
			}
		}
	

#endregion

#region Desgruda do Inimigo

desgrudar_de_inimigo = function()
{
    var _alvo = instance_place(x, y, obj_papai_inimigos);

    if (_alvo != noone)
    {
        var _dir = point_direction(_alvo.x, _alvo.y, x, y);

        var _empurra_x = lengthdir_x(1, _dir);
        var _empurra_y = lengthdir_y(1, _dir);

        // Empurra até sair da colisão
        while (place_meeting(x, y, obj_papai_inimigos))
        {
            x += _empurra_x;
            y += _empurra_y;
        }
    }
}

#endregion

#region Desgruda do Mapa
desgrudar_do_mapa = function()
{
    var _col = instance_place(x, y, obj_colidenoanao);

    if (_col == noone)
        return;

    // se for portão aberto, ignora
    if (_col.object_index == obj_portao and obj_portao.image_index = 1)
        return;

    var _raio = 1;

    while (_raio < 64)
    {
        for (var _ang = 0; _ang < 360; _ang += 15)
        {
            var _testx = x + lengthdir_x(_raio, _ang);
            var _testy = y + lengthdir_y(_raio, _ang);

            if (!place_meeting(_testx, _testy, obj_colidenoanao))
            {
                x = _testx;
                y = _testy;
                return;
            }
        }
        _raio++;
    }
}


#endregion