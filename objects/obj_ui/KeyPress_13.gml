if (global.jogando == false and global.game_over == false)
{
	audio_play_sound(snd_ts,10,1)
	global.jogando = true

	// Cria a transição
	var _t = instance_create_depth(0, 0, -9999, obj_transicao2);

	// Define para onde vai
	_t.destino = rm_jogo;
}