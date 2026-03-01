// Calcula a direção OPOSTA ao inimigo que estou tocando
var dir = point_direction(other.x, other.y, x, y);

// Força do empurrão (quanto maior, mais eles se separam)
var force = 1.5; 

// Aplica o empurrão na posição
x += lengthdir_x(force, dir);
y += lengthdir_y(force, dir);


