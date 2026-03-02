				ds_map_clear(global.inimigos_mortos);
				ds_map_clear(global.portoes_abertos);

				ds_map_copy(global.inimigos_mortos, global.save_inimigos_mortos);
				ds_map_copy(global.portoes_abertos, global.save_portoes_abertos) 
				layer_sequence_create("Sequence", camera_get_view_x(view_camera[0]), camera_get_view_y(view_camera[0]), sq_muda_room_game_over)
				global.destino = rm_game_over
				global.transicao = true
