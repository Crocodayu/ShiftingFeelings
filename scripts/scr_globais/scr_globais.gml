global.sentimento = "neutro"
global.destino = noone
global.bloqueado_porta1 = true
global.bloqueado_porta2 = true
global.bloqueado_porta3 = true
global.bloqueado_porta4 = true
global.bloqueado_porta5 = true
global.bloqueado_porta6 = true

global.checkpoint_room = rm_neutro1;
global.checkpoint_x = 280;
global.checkpoint_y = 380;

global.falou_sentimentos = false
global.falou_dash = false
global.falou_feno = false
global.falou_magia = false

global.transicao = false
global.pausado = false
global.musica = true
global.efeitos_sonoros = true

global.destino_avanca_fase = noone

global.acabou = false

global.ja_salvou = false;

global.inimigos_mortos = ds_map_create();
global.portoes_abertos = ds_map_create();

global.save_inimigos_mortos = ds_map_create();
global.save_portoes_abertos = ds_map_create();

function muda_room_transicao_checkpoint()
{
	room_goto(global.checkpoint_room)
	instance_create_layer(global.checkpoint_x, global.checkpoint_y, "Player", obj_player)
	
	
	audio_stop_all()
}

function muda_room_transicao_destino()
{
	room_goto(global.destino)
	audio_stop_all()

}
function muda_room_endgame()
{
	room_goto(global.destino)
}

function avanca_fase()
{
	room_goto(global.destino_avanca_fase)	
	obj_player.x = obj_muda_room.x_proxima_fase
	obj_player.y = obj_muda_room.y_proxima_fase
}

function muda_room_transicao_game_over()
{	
	instance_destroy(obj_camera)
	instance_destroy(obj_player)	
	room_goto(global.destino)

	audio_stop_all()
}
function termina_transicao()
{
	global.transicao = false
}

function vai_dormi()
{
	obj_player.image_alpha = 0
	obj_pilha_de_feno.image_index = 1
}

function acorde_acorde()
{
	obj_player.image_alpha = 1
	obj_pilha_de_feno.image_index = 0
}

function salvar_jogo()
{
	global.ja_salvou = true
	global.checkpoint_room = room
	global.checkpoint_x = obj_player.x
	global.checkpoint_y = obj_player.y
	obj_player.vidas = 5

	ds_map_clear(global.save_inimigos_mortos);
	ds_map_clear(global.save_portoes_abertos);

	ds_map_copy(global.save_inimigos_mortos, global.inimigos_mortos);
	ds_map_copy(global.save_portoes_abertos, global.portoes_abertos);	
}


function screenshake(_treme = 1)
{
	if (instance_exists(obj_screenshake))	
	{
		with(obj_screenshake)
		{
			if (_treme > treme)
			{
				treme = _treme	
			}

		}
	}

}

function iniciar_dialogo(_falas_array)
{
    if (!instance_exists(obj_dialogo))
    {
        var _d = instance_create_layer(0, 0, "Texto", obj_dialogo);
        
		obj_player.tipo_cutscene = "dialogo"
        _d.falas = _falas_array;
        _d.fala_atual = 0;
        _d.texto = _d.falas[0];
        _d.texto_mostrado = "";
        _d.indice = 0;
        _d.ativo = true;
    }
}

function trasicao_queda_final()
{
	room_goto(rm_abismo_dentro)
		audio_play_sound(snd_sfx_dano, 0, 0)
		screenshake(100)
		obj_player.dialogo_inicial = true
	obj_player.tipo_cutscene = "levantando"
}

function menu()
{
room_goto(rm_menu)	
	}