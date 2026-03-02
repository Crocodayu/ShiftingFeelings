var _alvo = instance_place(x, y, obj_player);

if (_alvo != noone)
{
    var _dir = point_direction(x, y, _alvo.x, _alvo.y);
    _alvo.perde_vida( _dir);
	instance_destroy()
}
