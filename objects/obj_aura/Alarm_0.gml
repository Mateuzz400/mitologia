
if( global.mundo_ativo == false and global.pausado == false)
{
	// Pergunta para TODOS os inimigos do jogo
	with (obj_pai_inimigo) {
	    if global.mundo_ativo == mundo_pertencente{
		    // "Você está visível? E está a menos de 80 pixels da aura?"
		    if ( distance_to_object(other) < global.raio_aura+global.area) {
		        // 1. Calcula a direção PARA LONGE da ura
				var _dir = point_direction(other.x, other.y, x, y);

				// 2. Define a força do empurrão
				var _forca = 10;

				// 3. Aplica o empurrão
				x += lengthdir_x(_forca, _dir);
				y += lengthdir_y(_forca, _dir);
		        // Tira vida
		        sofre_dano(other.dano);
		
		       image_alpha =1
		    }
		}
	}
}

// Reinicia o timer para dar dano de novo daqui a pouco
alarm[0] =  game_get_speed(gamespeed_fps) * 2;