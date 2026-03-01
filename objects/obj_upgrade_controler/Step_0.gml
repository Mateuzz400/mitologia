if (global.xp >= global.xp_max) {

    global.level += 1;         
	global.xp_max *= 1.1
	global.xp -= global.xp_max
   audio_play_sound(snd_level_up,10,0)
    mostrar_cartas();
}

if (subindo_level) {

    if (mouse_check_button_pressed(mb_left)) {

        var largura = 200;
        var altura = 250;
        var espacamento = 40;

        var total_largura = (largura * array_length(cartas_na_tela)) 
                            + (espacamento * (array_length(cartas_na_tela) - 1));

        var start_x = (display_get_gui_width() - total_largura) / 2;
        var _y = display_get_gui_height() / 2 - altura / 2;

        for (var i = 0; i < array_length(cartas_na_tela); i++) {

            var x1 = start_x + i * (largura + espacamento);
            var x2 = x1 + largura;
            var y2 = _y + altura;

            if (point_in_rectangle(device_mouse_x_to_gui(0),
                                   device_mouse_y_to_gui(0),
                                   x1, _y, x2, y2))
            {
                aplicar_carta(i);
                break;
            }
        }
    }
}