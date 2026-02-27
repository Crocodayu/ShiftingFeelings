event_inherited();

id_porta = ""

if (ds_map_exists(global.portoes_abertos, id_porta))
{
    bloqueado = false;
}
else
{
    bloqueado = true;
}