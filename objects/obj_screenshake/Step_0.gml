//tremendo a tela
//alterando o valor x e y do viewporte com base no valor de treme
if treme > 0.1
{
	var _tremex = random_range(-treme, treme)
	var _tremey = random_range(-treme, treme)
	view_set_xport(view_current,_tremex)
	view_set_yport(view_current,_tremey)
}
else
{
	treme = 0
	view_set_xport(view_current,0)
	view_set_yport(view_current,0)
}

//parando o treme de pouquinho em pouquinho
treme = lerp(treme,0,.1)