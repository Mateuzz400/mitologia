#region variaveis globais
//verifica se o jogo ta pausado
global.pausado = false
//verifica se tá jogando ou não
global.jogando = false
//verifica o level
global.level = 0
//troca de mundos, 0 = mundo fisico,  1 = mundo fantasma
global.mundo_ativo = 0
global.xp = 0
global.xp_max = 5
global.ganhou = false
global.inimigo = noone
global.game_over = false
global.empurrou = true

#endregion

#region atributos
//atributos do player
global.vel= 1
global.cura = 0

#endregion

#region funções

mostrar_cartas = function()
{
    subindo_level = true;
    global.pausado = true;

    cartas[0] = irandom(2);
    cartas[1] = irandom(2);
    cartas[2] = irandom(2);
}

//função de screenshake
function screenshake(_treme = 1)
{
	//só roda se a instancia screenshake existe
	if instance_exists(obj_screenshake)
	{
		//fazendo o codigo rodar dentro do obj_treme
		with(obj_screenshake)
		{
			if _treme > treme 
			{
				treme = _treme
			}
		}
	}
}


#endregion