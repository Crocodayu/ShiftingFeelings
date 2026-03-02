event_inherited()

if (poupou == true and criou_cutscene = false)
{
	criou_cutscene = true
	instance_create_layer(obj_boss.x, obj_boss.y, "Cutscene", obj_abraco)	
}
if poupou = true
{
global.acabou = true	
}