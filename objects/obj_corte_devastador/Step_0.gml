if (instance_place(x, y, obj_player))
{
	if (obj_player.estado != "avancando")
	{
		var _dir = point_direction(x, y, obj_player.x, obj_player.y);
		obj_player.perde_vida( _dir)
	}
}
