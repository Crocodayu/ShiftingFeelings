if (place_meeting(x, y, obj_colidenoanao))
{
    instance_destroy();
}

if (place_meeting(x, y, obj_player))
{
    obj_player.perde_vida(direction);
    instance_destroy();
}