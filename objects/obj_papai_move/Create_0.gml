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