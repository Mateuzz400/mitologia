
if (global.ganhou == false)
{
	var _spawn = random(10)

	if _spawn < 9.9
	instance_create_layer(x,y,"pontos",obj_xp)
	else
	instance_create_layer(x,y,"pontos",obj_cura)
}

instance_create_layer(x,y,"inimigos",obj_exp)