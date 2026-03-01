pausa = false
blink_timer = 0;
blink_alpha = 1;
gameover_id = noone;
vitoria_id = noone
titulo_id = noone

pausar = function()
{
	global.pausado = !global.pausado
	pausa = !pausa
}

desenha_pausa = function()
{
	if (pausa)
	{
	    var w = display_get_gui_width();
	    var h = display_get_gui_height();
    
	    draw_set_color(c_black);
	    draw_set_alpha(0.6);
	    draw_rectangle(0, 0, w, h, false);
	    draw_set_alpha(1);
    
	    draw_set_color(c_white);
	    draw_set_halign(fa_center);
	    draw_text(w/2, h/2 - 40, "PAUSADO");
	    draw_text(w/2, h/2, "Pressione ESC para continuar ou Q para sair");
	}
}

desenha_game_over = function()
{
	if (global.game_over)
	{
	    var w = display_get_gui_width();
	    var h = display_get_gui_height();

	    draw_set_alpha(1);
    
	    // Texto
	    draw_set_color(c_white);
	    draw_set_halign(fa_center);
	    draw_set_valign(fa_middle);

	    // Frase abaixo
	    draw_text(w/2, h/2, "Pressione  Q para sair");
	}
}

desenha_inicio = function()
{
	if (global.jogando == false and global.game_over == false) 
	{
		
	    var w = display_get_gui_width();
	    var h = display_get_gui_height();

	    draw_set_halign(fa_center);
	    draw_set_valign(fa_middle);


	    draw_set_color(c_white);
	  

	    // Texto piscando
	    draw_set_alpha(blink_alpha);
	    draw_text(w/2, h/2 + 80, "Pressione Enter para jogar");
	    draw_set_alpha(1);
	}
	
}

desenha_vitoria = function()
{
	if (global.ganhou and global.game_over == false)
	{
		var w = display_get_gui_width();
	    var h = display_get_gui_height();

	    draw_set_alpha(1);
    
	    // Texto
	    draw_set_color(c_white);
	    draw_set_halign(fa_center);
	    draw_set_valign(fa_middle);

	    // Frase abaixo
	    draw_text(w/2, h/2, "Pressione  Q para sair");
	}
}