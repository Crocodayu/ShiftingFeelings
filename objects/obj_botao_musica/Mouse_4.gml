
event_inherited();

if (global.musica)
{
	global.musica = false
}
else
{
	global.musica = true	
}


if global.efeitos_sonoros == true
{
	audio_play_sound(snd_sfx_click_menu, 1, 0)	
}