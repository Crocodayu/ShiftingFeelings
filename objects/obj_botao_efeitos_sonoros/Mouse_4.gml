event_inherited();

if (global.efeitos_sonoros)
{
	global.efeitos_sonoros = false
}
else
{
	global.efeitos_sonoros = true	
}

if global.efeitos_sonoros == true
{
	audio_play_sound(snd_sfx_click_menu, 1, 0)	
}