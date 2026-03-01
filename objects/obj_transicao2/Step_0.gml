// --- ESTADO 0: ESCURECENDO (Entrando no preto) ---
if (estado == 0) {
    alpha += velocidade;
    
    // Quando ficar totalmente preto
    if (alpha >= 1) {
        alpha = 1;
        
        // Se tiver uma sala de destino, troca agora
        if (destino != noone) {
            room_goto(destino);
        }
        
        // Começa a clarear
        estado = 1; 
    }
}
// --- ESTADO 1: CLAREANDO (Saindo do preto) ---
else if (estado == 1) {
    alpha -= velocidade;
    
    // Quando ficar transparente de novo
    if (alpha <= 0) {
        instance_destroy(); // Transição acabou, destrói o objeto
    }
}