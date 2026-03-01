if !global.jogando or !instance_exists(obj_player) exit;

move();


// 1. Aplica o empurrão na posição atual
x += empurrao_x;
y += empurrao_y;

// 2. Diminui o empurrão suavemente (Atrito)
// 0.1 significa que ele perde 10% da velocidade por frame
empurrao_x = lerp(empurrao_x, 0, 0.1);
empurrao_y = lerp(empurrao_y, 0, 0.1);

// Opcional: Se o valor for muito pequeno, zera logo pra poupar processamento
if (abs(empurrao_x) < 0.1) empurrao_x = 0;
if (abs(empurrao_y) < 0.1) empurrao_y = 0;

if (tempo_invencivel > 0)
{
	image_blend = c_red
    tempo_invencivel--;
}
else image_blend = c_white