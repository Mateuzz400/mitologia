if global.mundo_ativo exit;

// Desenha um círculo vermelho transparente
draw_set_alpha(0.3);
draw_set_color(c_red);
draw_circle(x, y, global.raio_aura + global.area, false); // false = preenchido

// Desenha a borda
draw_set_alpha(1);
draw_circle(x, y, global.raio_aura + global.area, true); // true = só a linha
draw_set_color(c_white); // Reseta a cor