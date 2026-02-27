vidas = 3;

timer_invencivel = 0;
tempo_invencivel = 20;



knockback_forca = 2;
knockback_x = 0;
knockback_y = 0;

hit_flash = 0;

tomei_dano = 0



#region Move Com Colisão
move_com_colisao = function(_velh, _velv)
{
    var _col = instance_place(x + _velh, y, obj_colidenoanao);

    if (_col != noone && _col.bloqueado)
    {
        while (true)
        {
            var _stepCol = instance_place(x + sign(_velh), y, obj_colidenoanao);

            if (_stepCol == noone || !_stepCol.bloqueado)
                x += sign(_velh);
            else
                break;
        }

        _velh = 0;
    }

    x += _velh;

    _col = instance_place(x, y + _velv, obj_colidenoanao);

    if (_col != noone && _col.bloqueado)
    {
        while (true)
        {
            var _stepCol = instance_place(x, y + sign(_velv), obj_colidenoanao);

            if (_stepCol == noone || !_stepCol.bloqueado)
                y += sign(_velv);
            else
                break;
        }

        _velv = 0;
    }

    y += _velv;
}
#endregion

#region Perde Vida
perde_vida = function(_dir_origem)
{
    if (timer_invencivel > 0) return;

	tomei_dano = 5

    vidas --
     
    timer_invencivel = tempo_invencivel
	
	if (estado != "caindo")
	{
		var _dir = _dir_origem;
		knockback_x = lengthdir_x(knockback_forca, _dir);
		knockback_y = lengthdir_y(knockback_forca, _dir);
	}
	
    if (vidas < 1)
    {
		if (estado != "caindo")
		{
			estado = "morrendo"
		}
		else
		{
			ds_map_clear(global.inimigos_mortos);
			ds_map_clear(global.portoes_abertos);

			ds_map_copy(global.inimigos_mortos, global.save_inimigos_mortos);
			ds_map_copy(global.portoes_abertos, global.save_portoes_abertos) 
			instance_destroy(obj_camera)
			instance_destroy()
			layer_sequence_create("Sequence", camera_get_view_x(view_camera[0]), camera_get_view_y(view_camera[0]), sq_muda_room_destino)
			global.destino = rm_game_over
		}
	}
}
#endregion