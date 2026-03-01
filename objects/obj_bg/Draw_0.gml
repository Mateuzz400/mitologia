
draw_sprite_tiled(sprites_bg[bg_atual], 0, 0, 0);

// Se estiver no momento de transição, desenha o próximo por cima com transparência
if (trocando)
{
    draw_set_alpha(alpha_fade);
    
    draw_sprite_tiled(sprites_bg[bg_proximo], 0, 0, 0);
    
    // Reseta o alpha para não deixar os outros objetos do jogo transparentes
    draw_set_alpha(1);
}