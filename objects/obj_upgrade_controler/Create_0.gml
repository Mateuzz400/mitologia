// Variáveis de controle
cartas_na_tela = []; 
subindo_level = false;

mostrar_cartas = function() {
    var _pool = [];
    
    // 1. Filtra: Pega só o que ainda não está no nível máximo
    for (var i = 0; i < array_length(global.lista_upgrades); i++) {
        var _up = global.lista_upgrades[i];
        if (_up.pode_aparecer()) {
            array_push(_pool, _up);
        }
    }
    
    // Se não tem mais upgrades, sai
    if (array_length(_pool) == 0) return;
    
    subindo_level = true;
    global.pausado = true;
    cartas_na_tela = []; // Limpa a mão anterior
    
    // 2. NOVA LÓGICA: Sorteia e Remove
    var _qtd = min(3, array_length(_pool)); // Garante que não quebre se tiver menos de 3
    
    repeat(_qtd) {
        // Escolhe um índice aleatório baseado no tamanho ATUAL do pool
        var _index_sorteado = irandom(array_length(_pool) - 1);
        
        // Adiciona esse upgrade na tela
        array_push(cartas_na_tela, _pool[_index_sorteado]);
        
        // REMOVE do pool para garantir que não será sorteado de novo na próxima volta
        array_delete(_pool, _index_sorteado, 1);
    }
}

aplicar_carta = function(_index_da_carta) {
    // Pega a struct do upgrade clicado
    var _upgrade_escolhido = cartas_na_tela[_index_da_carta];
    
    // Executa a função específica dele
    _upgrade_escolhido.aplicar();
    
    // Aumenta o nível dele (para controle do limite)
    _upgrade_escolhido.level_atual++;
    
    // Fecha o menu
    subindo_level = false;
	global.empurrou = false
	instance_create_layer(0,0,"transicao",obj_transicao)
}


	
