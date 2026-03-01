if (global.jogando == false or global.game_over or global.ganhou) exit

var margem = 20;
var largura = display_get_gui_width() - margem * 2;
var altura = 20;

var progresso = global.xp / global.xp_max;
progresso = clamp(progresso, 0, 1);

//Fundo
draw_set_color(c_black);
draw_rectangle(margem, margem, margem + largura, margem + altura, false);
draw_set_halign(fa_center);
draw_set_valign(fa_top);
var cor = c_green

if global.mundo_ativo cor = c_blue
//Barra preenchida
draw_set_color(cor);
draw_rectangle(
    margem,
    margem,
    margem + (largura * progresso),
    margem + altura,
    false
);

//Texto
draw_set_color(c_white);
draw_text(
    display_get_gui_width() / 2,
    margem - 2,
    "Level " + string(global.level)
);


// Centraliza o texto no topo
var _w = display_get_gui_width();


// 1. Matemática para separar Minutos e Segundos
// floor() arredonda para baixo
var _minutos = floor(tempo_restante / 60);
var _segundos = floor(tempo_restante % 60);

// 2. Formatação de String (Adiciona o "0" na frente se for menor que 10)
var _str_min = string(_minutos);
var _str_seg = string(_segundos);

if (_minutos < 10) _str_min = "0" + _str_min;
if (_segundos < 10) _str_seg = "0" + _str_seg;

var _texto_final = _str_min + ":" + _str_seg;

// 3. Desenha o Relógio
draw_set_color(c_white);
draw_set_font(fnt_upgrade); // Use sua fonte aqui
draw_text(_w / 2, 50, _texto_final);

// Opcional: Mudar a cor para vermelho quando faltar 10 segundos
if (tempo_restante < 10) {
    draw_set_color(c_red);
    draw_text(_w / 2, 50, _texto_final);
}

// Reseta alinhamento
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);