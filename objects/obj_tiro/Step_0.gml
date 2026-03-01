if global.pausado speed = 0
else if global.mundo_ativo = mundo_pertencente
{
	image_alpha = 1
	speed = 6
}
else
{
	instance_destroy();
}

if (perfurou >= global.perfuracao) 
{
	instance_destroy();
	instance_create_layer(x,y,"tiros", obj_tiro_exp);
}