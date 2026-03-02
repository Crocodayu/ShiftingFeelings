if (!ativo) exit;

if (indice < string_length(texto))
{
    timer += vel_texto;

    if (timer >= 1)
    {
        timer = 0;
        indice++;
        texto_mostrado = string_copy(texto, 1, indice);
    }

    if (keyboard_check_pressed(vk_space))
    {
        indice = string_length(texto);
        texto_mostrado = texto;
    }
}
else
{
    if (keyboard_check_pressed(vk_space))
    {
        fala_atual++;

        if (fala_atual < array_length(falas))
        {
            texto = falas[fala_atual];
            texto_mostrado = "";
            indice = 0;
        }
        else
        {
			obj_player.tipo_cutscene = "nenhuma"
			obj_player.image_speed = 1
            instance_destroy();
        }
    }
}

