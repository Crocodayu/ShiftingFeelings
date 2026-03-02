
	var _cam = view_camera[0];

	var _secao_altura = 160;
	var _secao_largura = 192;

	var _secao_y = obj_player.y div _secao_altura;
	var _secao_x = obj_player.x div _secao_largura;
	
	var _alvo_y = _secao_y * _secao_altura;
	var _alvo_x = _secao_x * _secao_largura;

	camera_set_view_pos(_cam, _alvo_x, _alvo_y);
