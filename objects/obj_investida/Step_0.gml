if (!instance_exists(dono))
{
    instance_destroy();
    exit;
}

var _ang = direcao_travada mod 360;

if (_ang < 0) _ang += 360;

if (_ang >= 315 || _ang < 45)
    direcao = 0; 
else if (_ang < 135)
    direcao = 1; 
else if (_ang < 225)
    direcao = 2; 
else
    direcao = 3; 

x = dono.x;
y = dono.y;

var _sprite = spr_cavaleiro_atacando_baixo_hb
var _mask = spr_cavaleiro_atacando_baixo_hb

switch (direcao)
{
    case 0: _sprite = spr_cavaleiro_atacando_direita_hb; 
			_mask = spr_cavaleiro_atacando_direita_hb; break;
    case 1: _sprite = spr_cavaleiro_atacando_cima_hb; 
			_mask = spr_cavaleiro_atacando_cima_hb; break;
    case 2: _sprite = spr_cavaleiro_atacando_esquerda_hb; 
			_mask = spr_cavaleiro_atacando_esquerda_hb; break;
    case 3: _sprite = spr_cavaleiro_atacando_baixo_hb;
			_mask = spr_cavaleiro_atacando_baixo_hb; break;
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

if (dono.estado != "investindo")
{
    instance_destroy();
}