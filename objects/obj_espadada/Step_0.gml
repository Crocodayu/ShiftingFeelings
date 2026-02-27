direcao = obj_player.direcao

var _sprite = spr_ataque_baixo_hb
var _mask = spr_ataque_baixo_hb

switch (direcao)
{
    case 0: _sprite = spr_ataque_direita_hb; 
			_mask = spr_ataque_direita_hb; break;
    case 1: _sprite = spr_ataque_cima_hb; 
			_mask = spr_ataque_cima_hb; break;
    case 2: _sprite = spr_ataque_esquerda_hb; 
			_mask = spr_ataque_esquerda_hb; break;
    case 3: _sprite = spr_ataque_baixo_hb;
			_mask = spr_ataque_baixo_hb; break;
}

sprite_index = _sprite
mask_index = _mask

var _alvo = instance_place(x, y, obj_papai_inimigos);

if (_alvo != noone)
{
    var _dir = point_direction(x, y, _alvo.x, _alvo.y);
    _alvo.perde_vida( _dir);
}