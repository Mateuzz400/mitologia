#region variaveis
mask_padrao = mask_index //pegando a mascara padrão
//Força do empurrão atual
empurrao_x = 0;
empurrao_y = 0;
tempo_invencivel = 0;   // contador
duracao_iframe = game_get_speed(gamespeed_fps) * 0.25;   

#endregion

#region metodos


move = function()
{
	if hspeed > 0 
	{
		image_xscale = -1
	}
	else if hspeed < 0image_xscale = 1
	
	if (global.pausado)
	{
	    speed = 0;
	    hspeed = 0;
	    vspeed = 0;
		image_speed = 0
	    exit;
	}
	else image_speed = 3
	if instance_exists(obj_player) and global.mundo_ativo == mundo_pertencente
	{
		//segue o player
		direction = point_direction(x, y, obj_player.x, obj_player.y);
		speed = vel;
		//fica visivel
		visible = true
		//reseta a colisão
		mask_index = mask_padrao
	}
	else 
	{
		//desliga a colisão
		mask_index = -1
		//para de se mover
		speed = 0
		//fica invisivel
		visible = false
		
	}
}

sofre_dano = function(_dano)
{
	if tempo_invencivel <= 0
	{
		vida -= _dano
		tempo_invencivel = duracao_iframe
		if (!audio_is_playing(snd_hit))
		{
			som_hit_id = audio_play_sound(snd_hit, 1, false);
		}
		
	}
	if vida < 1{
		instance_destroy()
		
	}
	
}

#endregion
