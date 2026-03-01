timer++;

// =================================================
// FASE 0: O Feixe Desce (Abre)
// =================================================
if (estado == 0) {
    // Abre o feixe rápido
    largura_feixe = lerp(largura_feixe, max_largura, 0.2);
    
    // Quando cobrir a tela quase toda
    if (largura_feixe > max_largura * 0.95) {
        largura_feixe = max_largura; // Garante tela cheia
        estado = 1;
        timer = 0;
    }
}

// =================================================
// FASE 1: Momento da Troca (Tela Branca Cheia)
// =================================================
else if (estado == 1) {
    // Espera só um pouquinho (tipo 5 frames) com a tela branca
    if (timer > 5) { 
        
        // 1. TROCA O MUNDO
        global.mundo_ativo = !global.mundo_ativo; 
        
        // 2. GARANTE QUE O JOGO NÃO ESTÁ PAUSADO
        // O jogo roda normal enquanto o feixe sobe e o texto aparece
        global.pausado = false; 
        
        // Vai para a próxima fase
        estado = 2; 
    }
}

// =================================================
// FASE 2: Feixe Sobe + Texto Aparece
// =================================================
else if (estado == 2) {
    // O Feixe diminui (sobe)
    largura_feixe = lerp(largura_feixe, 0, 0.15);
    
    // O Texto aparece (Fade In)
    if (alpha_texto < 1) alpha_texto += 0.05;

    // Se o feixe sumiu visualmente
    if (largura_feixe < 2) {
        largura_feixe = 0;
        estado = 3; // Vai para a fase só do texto
        timer = 0;  // Reseta timer para contar quanto tempo o texto fica
    }
}

// =================================================
// FASE 3: Texto fica um pouco e Some
// =================================================
else if (estado == 3) {
    
    // O texto fica parado na tela por 1 segundo (60 frames)
    // O JOGO ESTÁ RODANDO NORMALMENTE AQUI ATRÁS DO TEXTO
    if (timer > 60) {
        // Texto começa a sumir (Fade Out)
        alpha_texto -= 0.02;
        
        // Só destroi o objeto quando o texto sumir totalmente
        if (alpha_texto <= 0) {
            instance_destroy(); 
        }
    }
}