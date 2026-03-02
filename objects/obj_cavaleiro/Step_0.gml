/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

// Inherit the parent event
event_inherited();

state_machine()

if (place_meeting(x, y, obj_abismo)and estado != "caindo")
{
		tempo_no_abismo ++	
}

if (estado == "reposicionando" && (velh != 0 || velv != 0))
{
    direcao = floor(point_direction(0, 0, velh, velv) / 90) mod 4;
}

if (timer_invencivel >= 0)
{
timer_invencivel --
}