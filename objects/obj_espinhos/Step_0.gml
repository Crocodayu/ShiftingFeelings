if (place_meeting(x, y, obj_player) && espinhada)
{
    alarm[0] = 30;
    espinhada = false;
}

if (global.sentimento == "raiva")
{
    sprite_index = spr_espinhos_raiva;
}
else
{
    sprite_index = spr_espinhos_tristeza;	
}

if (floor(image_index) >= 2 && image_speed > 0)
{
    image_speed = 0;
    alarm[1] = 30;
}

if (image_speed < 0 && floor(image_index) <= 0)
{
    image_speed = 0;
    image_index = 0;
    espinhada = true;
}