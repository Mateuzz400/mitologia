// 1. Pega as dimensões da tela
var _w = display_get_gui_width();
var _h = display_get_gui_height();
var _centro_x = _w / 2;
var _centro_y = _h / 2;

// =================================================
// PARTE 1: DESENHAR O FEIXE DE LUZ (BIFROST)
// =================================================

// Só desenha o feixe se ele estiver visível (alpha > 0)
// E se tiver largura suficiente para ser visto
if (alpha > 0 && largura_feixe > 1) {
    
    draw_set_alpha(alpha);
    draw_set_color(cor_bifrost);

    // Opcional: Modo Add deixa brilhante (tipo neon/laser)
    // Se quiser uma cor sólida, pode apagar ou comentar a linha abaixo
    gpu_set_blendmode(bm_add);

    // Calcula as coordenadas do retângulo
    var _x1 = _centro_x - (largura_feixe / 2);
    var _x2 = _centro_x + (largura_feixe / 2);

    // Desenha o Feixe Colorido Principal
    draw_rectangle(_x1, 0, _x2, _h, false);

    // Desenha o Núcleo Branco (Energia pura no meio)
    // Só desenha se o feixe for grosso o suficiente (> 20 pixels)
    if (largura_feixe > 20) {
        draw_set_color(c_white);
        // O núcleo é um pouco mais fino (-20 pixels de cada lado)
        draw_rectangle(_x1 + 20, 0, _x2 - 20, _h, false);
    }

    // IMPORTANTE: Reseta o Blend Mode para não estragar o texto
    gpu_set_blendmode(bm_normal);
}

// =================================================
// PARTE 2: DESENHAR O TEXTO (MUNDO NÓRDICO)
// =================================================

// Só desenha o texto se a opacidade dele for maior que 0
if (alpha_texto > 0) {

    // Configura Alinhamento
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);

    // Se você tiver uma fonte específica, descomente e use aqui:
    // draw_set_font(fnt_titulo_grande);

    // --- Sombra do Texto (Para contraste) ---
    // Usamos alpha_texto aqui para ele sumir junto com o texto principal
    draw_set_alpha(alpha_texto); 
    draw_set_color(c_black);

    // Desenha a sombra um pouco deslocada (+4 pixels) e um pouco maior

    draw_text_transformed(_centro_x + 4, _centro_y - 46, texto_para_exibir, escala_texto, escala_texto, 0);

    // --- Texto Principal ---
    draw_set_color(cor_bifrost);
    draw_text_transformed(_centro_x, _centro_y - 50, texto_para_exibir, escala_texto, escala_texto, 0);
}

// =================================================
// PARTE 3: LIMPEZA (RESET)
// =================================================
// Sempre resete tudo para não afetar outros objetos que desenham na GUI
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
draw_set_alpha(1);