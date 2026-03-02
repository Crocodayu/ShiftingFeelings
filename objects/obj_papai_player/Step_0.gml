

if (tomei_dano > 0) tomei_dano --
if (knockback_x != 0 || knockback_y != 0)
{
    move_com_colisao(knockback_x, knockback_y);

    knockback_x *= 0.8;
    knockback_y *= 0.8;

    if (abs(knockback_x) < 0.1) knockback_x = 0;
    if (abs(knockback_y) < 0.1) knockback_y = 0;
}