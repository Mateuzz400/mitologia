if global.mundo_ativo != mundo exit

// 1. Desenha o XP normal (sólido)
draw_self();

// 2. Configura o efeito de "Respiração" (Pulsar)
// dsin faz o valor ir e voltar suavemente. Dividir o tempo controla a velocidade.
var _pulso = 0.5 + dsin(current_time / 2) * 0.2; 

var _cor

// 3. Ativa o Modo Aditivo (Luz)
gpu_set_blendmode(bm_add);

// 4. Desenha o "Brilho" por cima
// Usamos o mesmo sprite, mas um pouco maior (escala 1.2) e com a cor do próprio sprite
draw_sprite_ext(sprite_index, image_index, x, y, 1.3, 1.3, image_angle, c_aqua, _pulso);

// 5. IMPORTANTE: Volta ao normal para não estragar o resto do jogo
gpu_set_blendmode(bm_normal);