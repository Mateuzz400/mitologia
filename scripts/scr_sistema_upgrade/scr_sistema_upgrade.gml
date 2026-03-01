#region variavei
global.vel = 2
global.subindo_level = false
global.quantidade = 1
global.recarga_tiro = game_get_speed(gamespeed_fps) * 1.7      
global.vida = 100
global.vida_max = 100
global.dano_extra = 0
global.escudos = 0
global.lanca_atena = false
global.coleta = 60
global.veln = 0
global.velg = 0
global.area = 1
global.experiencia = 1
global.armadura = 0
global.furia = 0
global.colheita = false
global.coletando = false
global.coleta_tempo = 20
global.raio_zeus = false
global.raio_aura = 50
global.congela = 5
global.tempo_congela = 1
global.vel_escudo = 3
global.perfuracao = 1

#endregion

global.lista_upgrades = [

    // ===============================
    // UPGRADES DE STATUS
    // ===============================
	
	new Upgrade(
		"Armadura",
		"Reduz dano sofrido em 1",
		8,
		function(){
			global.armadura ++
		}
	), 
	
	new Upgrade(
		"Sabedoria",
		"ganha 15% a mais de experiência",
		7,
		function(){
			global.experiencia *= 1.15	
		}
	), 
	
	new Upgrade(
		"Presença Bélica",
		"aumenta a área dos ataques",
		8,
		function(){
			global.area *= 1.20		
		}
	), 
		
		
	new Upgrade(
		"Reflexo Rápido",
		"diminui a recarga em 15%",
		5,
		function(){
			global.recarga_tiro *= 0.85	
		}
	),

	new Upgrade(
		"Coração de Aço",
		"aumenta a vida máxima em 10%",
		16,
		function(){
			global.vida_max *= 1.1
		}
	), 


	new Upgrade(
		"+1 projetil",
		"adiciona 1 projetil extra",
		8,
		function(){
			global.quantidade++;
		}
		
	),
	
	new Upgrade(
		"imã",
		"aumenta a distância de coleta em 30%",
		8,
		function(){
			global.coleta *= 1.3
		}
	), 

    new Upgrade(
        "Asas",
        "Aumenta a velocidade de movimento em 20%",
        5,
        function() {
           global.vel *= 1.2;
        }
    ),

    new Upgrade(
        "Força Bruta",
        "Aumenta o dano de todas as armas",
        10,
        function() {
            global.dano_extra += 3;
        }
    ),
	new Upgrade(
			"tiro perfurante",
			"atravessa +1 inimigo",
			8,
			function(){
				global.perfuracao++
			}
	),
	
	
    // ===============================
    // ARMAS
    // ===============================
	new Upgrade(
		"Svalinn",
		["adiciona um Escudo que orbita o personagem no mundo nórdico", "adiciona +1 escudo", 
		"adiciona +1 escudo","adiciona +1 escudo","adiciona +1 escudo","aumenta a velocidade"],
		8,
		function(){
			if global.escudos < 5
			global.escudos++;
			else global.vel_escudo++;

			
		}
	),

	new Upgrade(
	    "Aura de Ares", 
	   [ "Causa dano a inimigos próximos no mundo grego", "aumenta a área em 20%"], 
	    8, 
	    function() {
			if !instance_exists(obj_aura){ 
				// Cria a aura (ela vai se grudar no player sozinha)
				instance_create_layer(0, 0, "tiros", obj_aura);
			}
			else global.raio_aura *= 1.20
		}
	),

	


  
];

// Construtor do Upgrade
function Upgrade(_nomes, _descricoes, _max_level, _funcao_aplicar) constructor {
    
    // Verifica se passaram uma lista ou um texto só
    // Se for texto só, transforma numa lista de 1 item para o código não quebrar
    if (is_array(_nomes)) {
        lista_nomes = _nomes;
    } else {
        lista_nomes = [_nomes]; 
    }
    
    if (is_array(_descricoes)) {
        lista_descricoes = _descricoes;
    } else {
        lista_descricoes = [_descricoes];
    }
    
    level_maximo = _max_level;
    level_atual = 0;
    aplicar = _funcao_aplicar;
    
    // --- FUNÇÕES PARA PEGAR O TEXTO CERTO ---
    
    get_nome_atual = function() {
        // Pega o índice. Se o nível for maior que a quantidade de textos, repete o último.
        var _idx = min(level_atual, array_length(lista_nomes) - 1);
        return lista_nomes[_idx];
    }
    
    get_desc_atual = function() {
        var _idx = min(level_atual, array_length(lista_descricoes) - 1);
        return lista_descricoes[_idx];
    }
    
    pode_aparecer = function() {
        return (level_atual < level_maximo);
    }
}

function reiniciar_jogo() {
    
    // ====================================================
    //  RESET DAS VARIÁVEIS GLOBAIS (Sua Lista Completa)
    // ====================================================
    
    // Estados do Jogo (Ajustei para iniciar uma NOVA partida)
       // Não é mais Game Over
    global.pausado = false;     // Garante que não começa pausado

    // Player e Status Básicos
    global.vel = 2;
    global.vida = 100;
    global.vida_max = 100;
    global.xp = 0;
    global.xp_max = 5;          
    global.level = 0;          
    global.subindo_level = false;

    // Combate e Armas
    global.quantidade = 1;      // Projéteis
    global.recarga_tiro = game_get_speed(gamespeed_fps) * 1.7;      
    global.dano_extra = 0;
    global.area = 1;
    global.perfuracao = 1;
    
    // Escudo (Svalinn)
    global.escudos = 0;
    global.vel_escudo = 3;

    // Lança / Atena
    global.lanca_atena = false; // (Se for upgrade booleano)
    
    // Coleta e Ímã
    global.coleta = 60;
    global.colheita = false;
    global.coletando = false;
    global.coleta_tempo = 20;

    // Velocidades Específicas 
    global.veln = 0;
    global.velg = 0;

    // Status RPG
    global.experiencia = 1;     // Multiplicador de XP
    global.armadura = 0;
    global.furia = 0;

    // Habilidades Especiais
    global.raio_zeus = false;
    global.raio_aura = 50;      // Tamanho inicial da aura
    global.congela = 5;         // Chance de congelar
    global.tempo_congela = 1;
    global.empurrou = true;     // Reset do estado de empurrão

    // Controle de Mundo e Inimigos
    global.mundo_ativo = 0;     // Volta para o mundo físico/inicial
    global.inimigo = noone;
	global.game_over = false

    // ====================================================
    //  RESET DOS UPGRADES (As Cartas)
    // ====================================================
    
    
    var _total = array_length(global.lista_upgrades);
    
    for (var i = 0; i < _total; i++) {
        // Zera o nível de cada carta para ela poder aparecer de novo
        global.lista_upgrades[i].level_atual = 0;
    }
}