function inicia_cutscene_fim()
{
	obj_boss.player_desloca_ate_boss()
}
function cria_botoes_fim()
{
	obj_cria_botoes_fim.cria_botoes_fim()	
}

function vai_para_libertacao()
{
room_goto(rm_final_poupou)	
}

function vai_para_looping()
{
room_goto(rm_final_matou)	
}