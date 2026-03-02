if (!instance_exists(dono))
{
    instance_destroy();
    exit;
}

x = dono.x;
y = dono.y;

var _sprite = spr_boss_corte_baixo_hb
var _mask = spr_boss_corte_baixo_hb

switch (direcao_travada)
{
    case 0: _sprite = spr_boss_corte_direita_hb; 
			_mask = spr_boss_corte_direita_hb; break;
    case 1: _sprite = spr_boss_corte_cima_hb; 
			_mask = spr_boss_corte_cima_hb; break;
    case 2: _sprite = spr_boss_corte_esquerda_hb; 
			_mask = spr_boss_corte_esquerda_hb; break;
    case 3: _sprite = spr_boss_corte_baixo_hb;
			_mask = spr_boss_corte_baixo_hb; break;
}

sprite_index = _sprite;
mask_index   = _sprite;

image_index = 0;
image_speed = 0;

var _alvo = instance_place(x, y, obj_player);

if (_alvo != noone)
{
    var _dir = point_direction(x, y, _alvo.x, _alvo.y);
    _alvo.perde_vida( _dir);
}

if (dono.estado != "golpe_proximidade")
{
    instance_destroy();
}