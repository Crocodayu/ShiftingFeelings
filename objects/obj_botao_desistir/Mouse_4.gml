event_inherited();
if (global.transicao == false)
{
	layer_sequence_create("Sequence", 0, 0, sq_muda_room_destino)
	global.destino = rm_menu
	global.transicao = true
}