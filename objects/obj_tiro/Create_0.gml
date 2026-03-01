randomise()
perfurou = 0
mundo_pertencente = global.mundo_ativo
speed = 6
dano = 6 + global.dano_extra
timer = 0
recarga = game_get_speed(gamespeed_fps) * 3

alarm[0] = game_get_speed(gamespeed_fps) * 1.5

perfurou = 0

congela = irandom(global.congela)


image_xscale = global.area
image_yscale = global.area