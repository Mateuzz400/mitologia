if !instance_exists(obj_player) or global.pausado exit;

if (global.mundo_ativo == mundo_pertencente and global.pausado == false)
{
	sofre_dano(other.dano)

	// 1. Calcula a direção PARA LONGE do player
	// "other" aqui é o Player. "x,y" sou eu (Inimigo).
	var _dir = point_direction(obj_player.x, obj_player.y, x, y);

	// 2. Define a força do empurrão
	var _forca = 3; // Força padrão (só pra eles não ficarem grudados)

	// 3. Aplica o empurrão (Movimento simples)
	// Se quiser evitar entrar em paredes, pode adicionar um "if place_free" aqui
	x += lengthdir_x(_forca, _dir);
	y += lengthdir_y(_forca, _dir);
}