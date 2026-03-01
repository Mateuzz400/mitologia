tempo_total = 10 * 60 ; 
tempo_restante = tempo_total;
alarme = -1
pausa_ativa = false
// Controle para saber se o jogo já acabou
jogo_finalizado = false;

// O Player controla o giro global dos escudos
angulo_global_escudos = 0;


alarm[0] = 10

#region atributos passados

ativou_furia = false;

vel_base = global.veln;
xp_base = global.experiencia;
area_base = global.area;
dano_base = global.dano_extra;

#endregion

ativa_furia = function()
{
    ativou_furia = true;
    
    // salva os valores atuais
    vel_guardada = global.veln;
    xp_guardado = global.experiencia;
    area_guardada = global.area;
    dano_guardado = global.dano_extra;
    
    // aplica buff
    global.veln *= 2;
    global.experiencia *= 2;
    global.area *= 2;
    global.dano_extra *= 2;
    
    alarm[1] = game_get_speed(gamespeed_fps) * 30;
}



muda_chao = function()
{
	//pegando o id do background
	var _lay_id = layer_get_id("Background");
	var _back_id = layer_background_get_id(_lay_id);
	
	if global.mundo_ativo
	{
		layer_background_sprite(_back_id, spr_chao_morto);
	}
	else 
	{
		layer_background_sprite(_back_id, spr_chao_vivo);
	}
	
	
}