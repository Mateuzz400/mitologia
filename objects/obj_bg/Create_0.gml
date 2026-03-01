bg_atual = 0;
bg_proximo = 1;
sprites_bg = []

sprites_bg[0] = spr_menu;
sprites_bg[1] = spr_menu2;

tempo_troca = game_get_speed(gamespeed_fps) * 5;
timer = 0;

alpha_fade = 0;   // começa já visível
trocando = false; // controla quando está fazendo fade