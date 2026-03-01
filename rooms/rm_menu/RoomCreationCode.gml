if global.jogando
{
	// Cria a transição
	var _t = instance_create_depth(0, 0, -9999, obj_transicao2)
	_t.destino = noone
	_t.velocidade = - 0.05
	_t.alpha = 1
	reiniciar_jogo()
	global.game_over = false
	global.jogando = false
	global.ganhou = false
		
}

if (audio_is_playing(snd_ts))
{
	audio_stop_sound(snd_ts)	
}