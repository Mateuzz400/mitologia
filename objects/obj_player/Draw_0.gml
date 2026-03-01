// Se o flash estiver ativo (maior que zero)
if (flash > 0) {
    flash--; // Diminui o contador
    
    // 1. Liga a neblina (FOG) e define a cor dela para BRANCO
    // true = ligado, c_white = cor, 0, 0 = distância (ignora isso, só deixa 0)
    gpu_set_fog(true, c_white, 0, 0);
    
    // 2. Desenha o player (agora ele vai sair branco sólido)
    draw_self();
    
    // 3. Desliga a neblina imediatamente para não pintar o resto do jogo de branco
    gpu_set_fog(false, c_white, 0, 0);
    
} else {
    // Se não estiver em flash, desenha normal
    draw_self();
}



// 2. Só desenha a barra se o player estiver vivo
if (global.vida > 0 and global.vida < global.vida_max) {
    
    // --- CONFIGURAÇÕES VISUAIS ---
    var _largura = 20; // Largura da barra em pixels
    var _altura = 2;   // Altura da barra
    var _offset_y = 20; // Distância abaixo do centro do player (ajuste conforme seu sprite)
    
    // Calcula a posição centralizada
    var _x1 = x - (_largura / 2);
    var _y1 = y + _offset_y;
    var _x2 = x + (_largura / 2);
    var _y2 = y + _offset_y + _altura;
    
    // Calcula a porcentagem de vida (0.0 a 1.0)
    var _pct = global.vida / global.vida_max;
    // Garante que não fique negativo nem maior que 1
    _pct = clamp(_pct, 0, 1); 
    
    // --- DESENHO ---
    
    // 1. Fundo da Barra (Preto/Cinza escuro)
    draw_set_color(c_black);
    draw_rectangle(_x1 - 1, _y1 - 1, _x2 + 1, _y2 + 1, false); // Borda preta
    
    // 2. A Vida Atual (Colorida)
        draw_set_color(c_red);
   
    // Desenha o retângulo preenchido baseado na porcentagem
    draw_rectangle(_x1, _y1, _x1 + (_largura * _pct), _y2, false);
    
    // 3. Reseta a cor para branco (para não pintar o resto do jogo)
    draw_set_color(c_white);
}