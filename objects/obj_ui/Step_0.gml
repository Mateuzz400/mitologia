if (global.jogando == false)
{
    blink_timer++;

    // Pisca a cada 30 frames
    if (blink_timer >= 30)
    {
        blink_timer = 0;
        blink_alpha = 1 - blink_alpha; // alterna 1 e 0
    }

}

if (global.game_over and gameover_id == noone)
{
	audio_stop_sound(snd_ts)
	
	
	var cam = view_camera[0];

	var cam_x = camera_get_view_x(cam);
	var cam_y = camera_get_view_y(cam);

	gameover_id = layer_sequence_create("ui", cam_x, cam_y, sq_game_over);
}

if (global.ganhou and vitoria_id == noone and global.game_over == false)
{
	audio_stop_sound(snd_ts)

	
	var cam = view_camera[0];

	var cam_x = camera_get_view_x(cam);
	var cam_y = camera_get_view_y(cam);

	vitoria_id = layer_sequence_create("ui", cam_x, cam_y, sq_ganhou);
}

if (global.jogando == false and titulo_id == noone and global.game_over == false)
{
	
    var cam = view_camera[0];
    var cam_x = camera_get_view_x(cam);
    var cam_y = camera_get_view_y(cam);


    titulo_id = layer_sequence_create("ui", cam_x, cam_y, sq_titulo);
}

if (titulo_id != noone) {
    if (layer_sequence_exists("ui", titulo_id)) { // Ou o nome da layer que você usou
        var cam = view_camera[0];
        
        // Atualiza a posição da sequence para ela sempre estar onde a câmera está
        layer_sequence_x(titulo_id, camera_get_view_x(cam));
        layer_sequence_y(titulo_id, camera_get_view_y(cam));
    }
}

show_debug_message(global.jogando)