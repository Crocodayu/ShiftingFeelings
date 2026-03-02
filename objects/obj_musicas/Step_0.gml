if (global.musica = false)
{
audio_stop_sound(snd_musica_menu)
audio_stop_sound(snd_musica_boss)
}

if (global.musica = true and !audio_is_playing(snd_musica_menu) and room = rm_menu)
{
audio_play_sound(snd_musica_menu, 0, 1)	
}