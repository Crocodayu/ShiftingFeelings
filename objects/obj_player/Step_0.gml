event_inherited()

if (tipo_cutscene != "nenhuma")
{
    switch (tipo_cutscene)
    {
        case "levantando":

            sprite_index = spr_player_levantando;
            image_speed = 0.2;

            if (image_index >= image_number - 1)
            {
				image_speed = 1
                tipo_cutscene = "nenhuma";
				if (dialogo_inicial == false)
				{
				iniciar_dialogo(["Ai que dor...", "Onde eu estou? Esse lugar...", "Acho melhor dar uma olhada em volta(Use WASD ou Setinhas para de mover)"])
				}
			}

        break;


        case "andar_ate_boss":

	    var _dist = point_distance(x, y, cutscene_alvo_x, cutscene_alvo_y);
	
	    if (_dist > 2)
	    {
	        var _dir = point_direction(x, y, cutscene_alvo_x, cutscene_alvo_y);
	
	        var _felipe_neto = lengthdir_x(vel_cutscene, _dir);
	        var _luccas_neto = lengthdir_y(vel_cutscene, _dir);
	
	        x += _felipe_neto;
	        y += _luccas_neto;
	
	        var _dir4 = floor((_dir + 45) / 90) mod 4;
	
	        switch (_dir4)
	        {
	            case 0: sprite_index = spr_player_correndo_direita; break;
	            case 1: sprite_index = spr_player_correndo_cima; break;
	            case 2: sprite_index = spr_player_correndo_esquerda; break;
	            case 3: sprite_index = spr_player_correndo_baixo; break;
	        }
	
	        image_speed = 0.3;
	    }
	    else
	    {
	        x = cutscene_alvo_x;
	        y = cutscene_alvo_y;
			sprite_index = spr_player_direita
	        image_speed = 0; // para animação
	
	    }
	
	        break;
			case "dialogo":
			image_speed = 0
			
			break;
			case "boss_surgindo":
			
		}
		
			

    exit; 
}

direita		= keyboard_check(ord("D")) or keyboard_check(vk_right)
esquerda	= keyboard_check(ord("A")) or keyboard_check(vk_left)
baixo		= keyboard_check(ord("S")) or keyboard_check(vk_down)
cima		= keyboard_check(ord("W")) or keyboard_check(vk_up)
ataque		= mouse_check_button_pressed(mb_left)
avanco		= mouse_check_button_pressed(mb_right)
interagir	= keyboard_check_pressed(ord("E"))


troca_sentimento();
state_machine();

if (place_meeting(x, y, obj_abismo_final))
{
    iniciar_queda_final();
}

if (estado == "movendo" or estado == "parado")
{
    controla_player();
	if (estado != "avancando")
	{
		if (place_meeting(x + velh, y, obj_mago)) velh= 0

		if (place_meeting(x, y + velv, obj_mago)) velv = 0
	}
    move_com_colisao(velh, velv);
}

if (!place_meeting(x, y, obj_abismo) and estado != "caindo")
{
	ponto_seguro_x = x
	ponto_seguro_y = y 
}

if (place_meeting(x, y, obj_abismo) && estado != "avancando" && estado != "caindo")
{
    tempo_no_abismo += 1;

    if (tempo_no_abismo >= limite_abismo)
    {
        estado = "caindo";
    }
}
else
{
        tempo_no_abismo = 0;
}

if (timer_invencivel > 0)
{
	timer_invencivel --	
}

if (interagir)
{
	var _dist = point_distance(x, y, obj_pilha_de_feno.x, obj_pilha_de_feno.y);

	if (_dist <= 24) 
    {
        obj_pilha_de_feno.salva_jogo(); 
	}
}

desgrudar_do_mapa()

if (room = rm_neutro1 and x < 180 and global.falou_sentimentos == false)
{
	global.falou_sentimentos = true
	iniciar_dialogo(["Nao sei explicar, mas algo em mim arde como se quisesse me dizer alguma coisa", "(Aperte F para trocar de sentimento)"])
	pode_trocar = true	
}
if (room = rm_neutro1 and y < 316 and global.falou_dash == false)
{
	global.falou_dash = true
iniciar_dialogo(["Uma fenda no solo, isso nao me e estranho", "Devo conseguir pular por cima dela", "(Use o botao direito do mouse para dar um dash na direcao em que ele estiver apontado)"])	
}
if (room = rm_tristeza1 and global.falou_magia == false)
{
	global.falou_magia = true
	iniciar_dialogo(["Por que aquele pedestal e tao alto? Talvez eu consiga acertar o botao no topo com minha magia", "(Use o botão esquerdo do mouse para atacar)"])
}
if (room = rm_raiva2 and global.falou_feno == false)
{
	global.falou_feno = true
	iniciar_dialogo(["Aquilo e uma pilha de feno? Eu bem que poderia descansar um pouco", "(Aperte E perto do feno para descansar, salvando seu progresso e recuperando suas vidas)"])
}
if (global.musica == true and tocou = false)
{
	tocou = true
audio_play_sound(snd_musica_tranquila, 0, 1)
}

