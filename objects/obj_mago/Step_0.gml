state_machine()

if (place_meeting(x, y, obj_abismo)and estado != "caindo")
{
		tempo_no_abismo ++	
}

if (place_meeting(x, y, obj_espadada))
{
	morrendo()	
}

show_debug_message(vidas)

timer_invencivel --