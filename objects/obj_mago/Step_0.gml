event_inherited()
if (global.pausado) 
{
	image_speed = 0
	exit;
	
}


state_machine()

if (place_meeting(x, y, obj_abismo)and estado != "caindo")
{
		tempo_no_abismo ++	
}


if (timer_invencivel >= 0)
{
timer_invencivel --
}