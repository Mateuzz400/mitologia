if mundo == global.mundo_ativo {
	image_alpha = 1
}
else 
{
	image_alpha = 0
	exit
}


if (instance_exists(obj_player)) {
    
    // 1. Define o Raio de Coleta (pode vir de um upgrade global)
    // Se você tiver upgrade de ímã, use: var _raio = global.raio_coleta;
    
    // 2. Verifica a distância
    var _dist = point_distance(x, y, obj_player.x, obj_player.y);
    
    // Se estiver perto OU se já começou a ser puxado antes
    if _dist < global.coleta or sendo_puxado == true {
      
		
        sendo_puxado = true; // Trava o estado (agora ele te segue pra sempre)
        
        // 3. Aceleração (efeito magnético)
        if (velocidade < velocidade_max) {
            velocidade += aceleracao;
        }
        
        // 4. Move em direção ao player
        move_towards_point(obj_player.x, obj_player.y, velocidade);
    }
}