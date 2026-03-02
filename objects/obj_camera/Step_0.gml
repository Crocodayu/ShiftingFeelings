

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

