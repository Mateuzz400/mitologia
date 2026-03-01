dano = 1 + global.dano_extra;

// Tamanho
image_xscale = global.area;
image_yscale = global.area;

if !instance_exists(obj_player) instance_destroy()