global.sentimento = "neutro"
global.destino = noone
global.bloqueado_porta1 = true
global.bloqueado_porta2 = true
global.bloqueado_porta3 = true
global.bloqueado_porta4 = true
global.bloqueado_porta5 = true
global.bloqueado_porta6 = true

global.transicao = false

global.musica = true
global.efeitos_sonoros = true


global.inimigos_mortos = ds_map_create();
global.portoes_abertos = ds_map_create();

global.save_inimigos_mortos = ds_map_create();
global.save_portoes_abertos = ds_map_create();

function muda_room_transicao_checkpoint()
{
	room_goto(global.checkpoint_room)	
	
	audio_stop_all()
}

function muda_room_transicao_destino()
{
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
	global.checkpoint_room = room
	global.checkpoint_x = obj_player.x
	global.checkpoint_y = obj_player.y
	obj_player.vidas = 5

	ds_map_clear(global.save_inimigos_mortos);
	ds_map_clear(global.save_portoes_abertos);

	ds_map_copy(global.save_inimigos_mortos, global.inimigos_mortos);
	ds_map_copy(global.save_portoes_abertos, global.portoes_abertos);	
}