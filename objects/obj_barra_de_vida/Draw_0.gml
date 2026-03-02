if (obj_player.tipo_cutscene != "andar_ate_boss" or obj_player.tipo_cutscene != "boss_chegando")
{
draw_self()
var _x_sprite = x -57
repeat(obj_boss.vidas)
{
	draw_sprite(spr_vida, 0, _x_sprite, y)
    _x_sprite += 6
}
}