if (!global.pausado and global.jogando)
{
	if global.jogando exit
    var _m = instance_create_layer(x, y, "tiros", obj_machado);
	

	// --- PROCURAR INIMIGO MAIS PRÓXIMO ---
	var menor_dist = 999999;
	var alvo_encontrado = noone;

	for (var i = 0; i < instance_number(obj_pai_inimigo); i++)
	{
	    var inst = instance_find(obj_pai_inimigo, i);
    
	    
    
	    var dist = point_distance(x, y, inst.x, inst.y);
    
	    if (dist < menor_dist)
	    {
	        menor_dist = dist;
	        alvo_encontrado = inst;
	    }
	}

	// Se encontrou inimigo → mira nele
	if (alvo_encontrado != noone)
	{
	    m.dir = point_direction(x, y, alvo_encontrado.x, alvo_encontrado.y);
	}
	else
	{
    // Se não encontrou → usa direção do player
		m.dir = image_angle;
	}
}

// reinicia o timer
alarm[0] = tempo_ataque;