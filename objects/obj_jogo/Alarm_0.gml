// Pega as coordenadas e tamanho da câmera atual
var _cam = view_camera[0];
var _cx = camera_get_view_x(_cam);
var _cy = camera_get_view_y(_cam);
var _cw = camera_get_view_width(_cam);
var _ch = camera_get_view_height(_cam);

var _pad = 64; // Distância extra para fora da tela
var _xx, _yy;

// Decide aleatoriamente: 0 = Lados (Esq/Dir), 1 = Vertical (Cima/Baixo)
if (choose(0, 1) == 0) {
    // --- LADOS (Horizontal) ---
    // X: Esquerda da Câmera (_cx - _pad) OU Direita (_cx + _cw + _pad)
    _xx = choose(_cx - _pad, _cx + _cw + _pad);
    
    // Y: Aleatório na altura da Câmera (com margem _pad extra pra garantir)
    _yy = irandom_range(_cy - _pad, _cy + _ch + _pad); 
} else {
    // --- VERTICAL (Cima/Baixo) ---
    // X: Aleatório na largura da Câmera
    _xx = irandom_range(_cx - _pad, _cx + _cw + _pad);
    
    // Y: Acima da Câmera (_cy - _pad) OU Abaixo (_cy + _ch + _pad)
    _yy = choose(_cy - _pad, _cy + _ch + _pad);
}

if (global.jogando)
{
	// Cria o inimigo definido no Step Event
	instance_create_layer(_xx, _yy, "inimigos", global.inimigo);
}

// Reinicia o alarme 
var _progresso = 1 - (tempo_restante / tempo_total);
var _delay = lerp(game_get_speed(gamespeed_fps) * 0.8, game_get_speed(gamespeed_fps) * 0.1, _progresso);


// Reinicia o alarme
alarm[0] = _delay;