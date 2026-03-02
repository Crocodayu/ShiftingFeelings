event_inherited();

layer_sequence_create("Sequence", 0, 0, sq_muda_room_checkpoint)
global.transicao = true

if global.efeitos_sonoros == true
{
	audio_play_sound(snd_sfx_jogar, 1, 0)	
}