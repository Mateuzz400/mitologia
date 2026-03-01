muda_chao()
// Quando entra na pausa




if (global.pausado and !pausa_ativa)
{
    alarme = alarm[0]
    alarm[0] = -1
    pausa_ativa = true
}

// Quando sai da pausa
if (!global.pausado and pausa_ativa)
{
    if (alarme > 0)
        alarm[0] = alarme

    alarme = -1
    pausa_ativa = false
}
// Só conta se o jogo não estiver pausado e não tiver acabado
if (!global.pausado and global.jogando) {
    
    // Diminui o tempo usando delta_time (converte microssegundos para segundos)
    tempo_restante -= delta_time / 1000000;

    // --- VERIFICA SE O TEMPO ACABOU (VITÓRIA) ---
    if (tempo_restante <= 0) {
        tempo_restante = 0;
        global.ganhou = true;
        
        // AQUI ACONTECE A VITÓRIA!
        instance_destroy(obj_pai_inimigo); // Mata todos os inimigos
        
        global.ganhou = true
		
        // audio_play_sound(snd_vitoria, 10, false);
    }
}


if global.mundo_ativo and global.furia > 0 and !ativou_furia
{
	ativa_furia()
}

// Verifica se a quantidade de escudos na tela está errada
if (instance_number(obj_escudo) != global.escudos) {
    
    // Destrói os antigos para reorganizar
    instance_destroy(obj_escudo);
    
    // Cria os novos e dá o número da fila para eles
    for (var i = 0; i < global.escudos; i++) {
        var _inst = instance_create_layer(x, y, "tiros", obj_escudo);
        
        // AQUI ESTÁ O SEGREDO: Dizemos qual é o número dele (0, 1, 2...)
        _inst.meu_numero = i; 
        
        // Sincroniza o ângulo para eles não começarem girando torto
        _inst.angulo_base = 0; 
    }
}

//definindo inimigo

// Pega o tempo atual do sistema (em segundos)
var _tempo = tempo_restante; 

if global.mundo_ativo{
// --- LÓGICA DE FASES ---

	// Fase 1: Do início até faltar 5 minutos (300 segundos)
	if (_tempo > 300) {
	    global.inimigo = obj_troll;
	}
	// Fase 2: De 5 min até faltar 2 minutos (120 segundos)
	else if (_tempo > 120) {
	    global.inimigo = obj_esqueleto;
	}
	// Fase 3: Reta final (últimos 2 minutos)
	else {
	    global.inimigo = obj_dragao;
	}
}
else
{
	if (_tempo > 300) {
	    global.inimigo = obj_minotauro;
	}
	// Fase 2: De 5 min até faltar 2 minutos (120 segundos)
	else if (_tempo > 120) {
	    global.inimigo = obj_centauro;
	}
	// Fase 3: Reta final (últimos 2 minutos)
	else {
	    global.inimigo = obj_medusa;
	}
}


// O Player gira a "roda invisível" onde os escudos ficam
if (!global.pausado) {
    angulo_global_escudos += global.vel_escudo;
    if (angulo_global_escudos >= 360) angulo_global_escudos -= 360;
}

// Lógica de Criar/Recriar os escudos (Gerenciador)
if (instance_number(obj_escudo) != global.escudos) {
    instance_destroy(obj_escudo);
    
    for (var i = 0; i < global.escudos; i++) {
        var _inst = instance_create_layer(x, y, "tiros", obj_escudo);
        _inst.meu_numero = i; 
        // NÃO definimos angulo_base aqui, porque vamos ler do player!
    }
}


