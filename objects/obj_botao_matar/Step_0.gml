event_inherited();

if (matou == true and criou_cutscene = false)
{
	criou_cutscene = true
	instance_create_layer(obj_boss.x, obj_boss.y, "Cutscene", obj_morte)	
}
if matou = true
{
global.acabou = true	
}