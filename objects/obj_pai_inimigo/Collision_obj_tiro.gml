if mundo_pertencente == global.mundo_ativo
sofre_dano(other.dano)

var _dir = point_direction(other.x, other.y, x, y);

// 2. Define a força do empurrão
var _forca = 6; // Força padrão 
// 3. Aplica o empurrão (Movimento simples)
x += lengthdir_x(_forca, _dir);
y += lengthdir_y(_forca, _dir);
