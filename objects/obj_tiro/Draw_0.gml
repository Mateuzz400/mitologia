
// 1. Brilho Externo (Sutil e pequeno)
draw_set_alpha(0.8);
// Raio de 6 pixels para o brilho
draw_circle_color(x, y, 7, c_blue, c_black, false); 

// 2. Núcleo (O ponto de luz que o jogador enxerga)
draw_set_alpha(1);
// Raio de 2 pixels para o centro (totalizando 4 pixels de diâmetro)
draw_circle_color(x, y, 3, c_white, c_blue, false); 

draw_set_alpha(1); // Reseta o alpha para não afetar outros draws
