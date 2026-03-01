dano = 4 + global.dano_extra

image_alpha  =  lerp(image_alpha, 0,0.1)

// 1. Gruda no Player
if (instance_exists(obj_player)) {
    x = obj_player.x;
    y = obj_player.y;
} else {
    instance_destroy(); // Se o player morrer, a aura some
}