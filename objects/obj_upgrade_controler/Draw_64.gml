if (subindo_level) {

    // =========================
    // FUNDO ESCURO
    // =========================
    draw_set_color(c_black);
    draw_set_alpha(0.75);
    draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), false);
    draw_set_alpha(1);
	draw_set_font(fnt_upgrade)

    draw_set_color(c_white);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);

    // =========================
    // CONFIG DAS CARTAS
    // =========================
    var largura = 220;
    var altura = 260;
    var espacamento = 40;

    var total_largura = (largura * array_length(cartas_na_tela)) 
                        + (espacamento * (array_length(cartas_na_tela) - 1));

    var start_x = (display_get_gui_width() - total_largura) / 2;
    var y_carta = display_get_gui_height() / 2 - altura / 2;

    // Título
    draw_set_halign(fa_center);
    draw_text(display_get_gui_width() / 2, y_carta - 60, "LEVEL UP!");
    draw_set_halign(fa_left);

    // Pegamos a posição do mouse relativa à GUI (Fora do loop!)
    var _mouse_gui_x = device_mouse_x_to_gui(0);
    var _mouse_gui_y = device_mouse_y_to_gui(0);

    // =========================
    // LOOP DAS CARTAS
    // =========================
    for (var i = 0; i < array_length(cartas_na_tela); i++) {

        var x_carta = start_x + i * (largura + espacamento);

        var hover = point_in_rectangle(_mouse_gui_x, _mouse_gui_y,
                                        x_carta, y_carta,
                                        x_carta + largura, y_carta + altura);

        // Cor diferente se estiver com mouse em cima
        if (hover) {
            draw_set_color(make_color_rgb(80, 80, 80));
        } else {
            draw_set_color(make_color_rgb(40, 40, 40));
        }

        // Carta preenchida
        draw_rectangle(x_carta, y_carta, x_carta + largura, y_carta + altura, false);

        // Borda
        draw_set_color(c_white);
        draw_rectangle(x_carta, y_carta, x_carta + largura, y_carta + altura, true);

        // =========================
        // TEXTO
        // =========================
       // =========================
        // TEXTO (MODIFICADO)
        // =========================
        var _up = cartas_na_tela[i];

        draw_set_color(c_white);

        // --- MUDANÇA 1: Nome Dinâmico ---
        // Usa a função com () no final
        draw_text(x_carta + 10, y_carta + 10, _up.get_nome_atual());

        // --- MUDANÇA 2: Descrição Dinâmica ---
        // Usa a função com () no final
        draw_text_ext(x_carta + 10, y_carta + 40, _up.get_desc_atual(), -1, largura - 20);

        // Level (Isso continua igual)
        // Dica: Some +1 para mostrar "Lvl 1" em vez de "Lvl 0" se preferir
        draw_text(x_carta + 10, y_carta + altura - 25, "Lvl: " + string(_up.level_atual + 1));
   

   }
}