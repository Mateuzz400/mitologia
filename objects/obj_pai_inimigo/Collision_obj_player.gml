// 1. Calcula a direção PARA LONGE do player
// "other" aqui é o Player. "x,y" sou eu (Inimigo).
var _dir = point_direction(other.x, other.y, x, y);

// 2. Define a força do empurrão
var _forca = 3; // Força padrão

// 3. Aplica o empurrão (Movimento simples)
x += lengthdir_x(_forca, _dir);
y += lengthdir_y(_forca, _dir);


