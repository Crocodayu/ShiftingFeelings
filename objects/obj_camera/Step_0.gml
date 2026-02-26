

var _cam = view_camera[0]

var _camx = camera_get_view_x(_cam)
var _camy = camera_get_view_y(_cam)

var _secao_altura = 160
var _secao_largura = 192

var _secao_y = obj_player.y div _secao_altura
var _secao_x = obj_player.x div _secao_largura

var _alvo_y = _secao_y * _secao_altura
var _alvo_x = _secao_x * _secao_largura

var _novo_x = lerp(_camx, _alvo_x, 0.1)
var _novo_y = lerp(_camy, _alvo_y, 0.1)

camera_set_view_pos(_cam, _novo_x, _novo_y)


/*var _camx = camera_get_view_x(view_camera[0])
var _camy = camera_get_view_y(view_camera[0])

if (obj_player.y >= 0 and obj_player.y <= 160)
{
	camera_set_view_pos(view_camera[0],_camx, lerp(_camy, 0, 0.1))
}

if (obj_player.y >= 160 and obj_player.y <= 320)
{
	camera_set_view_pos(view_camera[0],_camx, lerp(_camy, 160, 0.1))
}

if (obj_player.y >= 320 and obj_player.y <= 480)
{
	camera_set_view_pos(view_camera[0],_camx, lerp(_camy, 320, 0.1))
}
*/