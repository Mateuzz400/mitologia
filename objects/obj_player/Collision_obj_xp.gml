
if other.mundo != global.mundo_ativo exit

global.xp+= global.experiencia
if audio_is_playing(snd_coleta)
{
	audio_sound_gain(snd_coleta, 1, 100)	
}
else audio_play_sound(snd_coleta, 1,0)

instance_destroy(other)