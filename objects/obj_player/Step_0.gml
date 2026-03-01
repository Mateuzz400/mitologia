//chamando o metodo de se mover
movimento();
//eventos de armas
atira();
if !global.empurrou empurra() // se ainda não empurrou, empurra
escudo()

if (global.lanca_atena and !global.pausado)
{
    tempo_lanca++;

    if (tempo_lanca >= game_get_speed(gamespeed_fps) * 5)
    {
        tempo_lanca = 0;

        var alvo = instance_nearest(x, y, global.inimigo);

        if (instance_exists(alvo))
        {
            var ang = point_direction(x, y, alvo.x, alvo.y);

            var tiro = instance_create_layer(x, y - 20, "tiros", obj_lanca_atena);
            tiro.direction = ang;
            tiro.speed = 8;
        }
    }
}




if global.ganhou
{
	image_speed = 0	
}