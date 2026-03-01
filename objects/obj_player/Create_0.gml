// 0 = Normal, Maior que 0 = Está piscando branco
flash = 0;
tempo_invencivel = game_get_speed(gamespeed_fps ) * 0.4
timer_invencivel = 0
timer_tiro = 0
tempo_lanca = 0
vel = 2
tempo_ataque = game_get_speed(gamespeed_fps) * 9; // atira a cada 2 segundos
alarm[0] = tempo_ataque;
pode_congelar = true;
cooldown_congelar = 0;
tempo_congelamento = 3; // duração do gelo
// Variável para girar a roda de escudos
angulo_roda = 0;

empurra_tempo = game_get_speed(gamespeed_fps) /2
empurra_timer = 0







empurra = function()
{
	empurra_timer ++
	if (empurra_timer >= empurra_tempo) 
	{	
		empurra_timer = 0
		global.empurrou = true
	}
	
	// --- SISTEMA De empurrão ---
	var _raio = 200;      // alcance da onda
	var _forca = 45;      // força do empurrão

	with (obj_pai_inimigo)
	{
	    var _dist = point_distance(other.x, other.y, x, y);
    
	    if (_dist < _raio)
	    {
	        var _dir = point_direction(other.x, other.y, x, y);
        
	        hspeed = lengthdir_x(_forca, _dir);
	        vspeed = lengthdir_y(_forca, _dir);
	    }
	}
	
}


escudo = function()
{
	// 1. Atualiza o ângulo da roda (Gira sozinha)
	if (!global.pausado) {
    angulo_roda += 2; // Velocidade do giro
}

// 2. Garante que a quantidade de escudos está certa
// Se tiver errado, destroi tudo e cria de novo
if (instance_number(obj_escudo) != global.escudos) {
    instance_destroy(obj_escudo);
    
    // Cria os escudos "burros"
    repeat(global.escudos) {
        instance_create_layer(x, y, "tiros", obj_escudo);
    }
}

// 3. POSICIONAMENTO FORÇADO (Aqui resolve o empilhamento)
if (instance_exists(obj_escudo)) {
    
    // Calcula o espaço entre cada escudo (Ex: 3 escudos = 120 graus)
    var _separacao = 360 / max(1, global.escudos);
    var _raio = 60; // Distância do player

    // Loop para pegar cada escudo individualmente
    for (var i = 0; i < instance_number(obj_escudo); i++) {
        
        // Pega o escudo número "i" da lista do jogo
        var _escudo = instance_find(obj_escudo, i);
        
        // Calcula o ângulo ÚNICO dele
        // Ângulo da Roda + (Número dele * Separação)
        var _angulo_final = angulo_roda + (i * _separacao);
        
        // Move o escudo para o lugar certo
        _escudo.x = x + lengthdir_x(_raio, _angulo_final);
        _escudo.y = y + lengthdir_y(_raio, _angulo_final);
        
        // Gira o sprite (opcional)
        _escudo.image_angle = _angulo_final;
        
        // Define o tamanho (se usar a variável global.area)
        if (variable_global_exists("area")) {
            _escudo.image_xscale = global.area;
            _escudo.image_yscale = global.area;
        }
        
        // Mecânica dos Mundos (Visibilidade)
        if (global.mundo_ativo) {
            _escudo.visible = true;
            // Se tiver colisão no escudo, ative aqui
             // _escudo.mask_index = spr_escudo;
        } else {
            _escudo.x = -9999; // Joga pra longe
            _escudo.visible = false;
        }
    }
}
}

//movimentação do player
movimento = function()
{
	
	if global.pausado or global.ganhou exit
	//variaveis de input
	var _cima = keyboard_check(ord("W")) or keyboard_check(vk_up);
	var _baixo = keyboard_check(ord("S")) or keyboard_check(vk_down);
	var _esq = keyboard_check(ord("A")) or keyboard_check(vk_left);
	var _dire = keyboard_check(ord("D")) or keyboard_check(vk_right);
	var _espaco = keyboard_check_pressed(vk_space);

	//Define a direção dos eixos
	var _input_x = _dire - _esq;
	var _input_y = _baixo - _cima;

	//Inicializa as velocidades como 0
	var _velh = 0;
	var _velv = 0;

	

	
	//Só calcula se estiver apertando alguma tecla
	if (_input_x != 0 or _input_y != 0)
	{
	    // Descobre o ângulo exato para onde o jogador quer ir 
	    var _dir = point_direction(0, 0, _input_x, _input_y);
    
	    //Calcula o quanto mover em X e Y baseada na velocidade global
	    _velh = lengthdir_x(global.vel, _dir);
	    _velv = lengthdir_y(global.vel, _dir);
    
	    //Animação de andar
	    image_speed = 3;
    
	    //Espelhamento do Sprite
	    if (_velh != 0) {
	        if (_velh < 0) image_xscale = 1; 
	        else image_xscale = -1;
	    }
	}
	else
	{
	    // Se não apertar nada, para a animação
	    image_speed = 0;
	}


	move_and_collide(_velh, _velv, obj_parede);
}

//metodo de perder vida
perde_vida = function(_dano = 10)
{
	

	//se tiver o timer invencivel for mairo que zero então timer invencivel é true
	if timer_invencivel
	{
		timer_invencivel--
	}
	else 
	{
		audio_play_sound(snd_dano, 2, 0)
		screenshake(10)
		flash = 15
		global.vida -= _dano
		timer_invencivel = tempo_invencivel
	}
	if global.vida < 1
	{
		screenshake(50)
		instance_destroy()
	}

}

atira = function()
{
    timer_tiro--;
    if (timer_tiro > 0) return;

    var _alcance = 150;

    // Cria lista temporária
    var _lista = ds_list_create();

    collision_circle_list(
        x, y,
        _alcance,
        obj_pai_inimigo,
        false,   // precise
        false,   // notme
        _lista,
        true     // ordered (mais próximo primeiro)
    );

    var _alvo = noone;

    // Procura o primeiro inimigo válido do mundo ativo
    for (var i = 0; i < ds_list_size(_lista); i++)
    {
        var _inst = _lista[| i];

        if (_inst.mundo_pertencente == global.mundo_ativo and _inst.visible)
        {
            _alvo = _inst;
            break; // já está ordenado por proximidade
        }
    }

    ds_list_destroy(_lista);

    if (_alvo == noone) return;

    var _angulo_base = point_direction(x, y, _alvo.x, _alvo.y);
    var _espalhamento = 8;

    for (var i = 0; i < global.quantidade; i++)
    {
        var _tiro = instance_create_layer(x, y, "tiros", obj_tiro);

        var _meio = (global.quantidade - 1) / 2;
        var _desvio = (i - _meio) * _espalhamento;

        _tiro.direction = _angulo_base + _desvio;
    }

    timer_tiro = global.recarga_tiro;
}









