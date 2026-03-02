if (place_meeting(x, y, obj_player))
{

	if (global.sentimento == "tristeza") layer_sequence_create("Sequence", camera_get_view_x(view_camera[0]), camera_get_view_y(view_camera[0]),sq_avanca_tristeza)
	if (global.sentimento == "raiva") layer_sequence_create("Sequence", camera_get_view_x(view_camera[0]), camera_get_view_y(view_camera[0]),sq_avanca_raiva)
}