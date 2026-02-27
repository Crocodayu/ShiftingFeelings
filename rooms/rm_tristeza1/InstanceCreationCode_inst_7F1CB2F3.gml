if (!variable_instance_exists(self, "id_porta_alvo"))
{
    id_porta_alvo = "porta2";
}
if (ds_map_exists(global.pedestais_ativados, id_porta_alvo))
{
    ativado = true;
}
else
{
    ativado = false;
}