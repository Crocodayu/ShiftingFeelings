global.bloqueado_porta1 = true
global.bloqueado_porta2 = true
global.bloqueado_porta3 = true
global.bloqueado_porta4 = true
global.bloqueado_porta5 = true
global.bloqueado_porta6 = true

if (!variable_global_exists("pedestais_ativados"))
{
    global.pedestais_ativados = ds_map_create();
}

global.checkpoint_room = rm_neutro1;
global.checkpoint_x = 280;
global.checkpoint_y = 380;