vidas = 3;

timer_invencivel = 0;
tempo_invencivel = 20;

knockback_forca = 2;
knockback_x = 0;
knockback_y = 0;

hit_flash = 0;

tomei_dano = 0

eu = object_index

if (!variable_instance_exists(self, "id_inimigo"))
{
    id_inimigo = string(room) + "_" + string(x) + "_" + string(y);
}

if (ds_map_exists(global.inimigos_mortos, id_inimigo))
{
    instance_destroy();
}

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
	
    if (vidas <= 0)
    {
		global.inimigos_mortos[? id_inimigo] = true;
        instance_destroy();
    }
}
#endregion