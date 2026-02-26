var _chance = random(100)

if (place_meeting(x, y, obj_espadada))
{
	instance_destroy()	
	
	if (_chance > 90)
	{
		instance_create_layer(x, y, "Obstaculos", obj_gota)
	}
}

if (global.sentimento = "raiva")
{
	sprite_index = spr_barril_raiva	
}
else
{
	sprite_index = spr_barril_tristeza	
}