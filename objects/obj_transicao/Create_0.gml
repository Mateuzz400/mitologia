// Configuração do Feixe
largura_feixe = 0;
max_largura = display_get_gui_width();
estado = 0; // 0=Descendo, 1=Troca, 2=Subindo, 3=Texto Sozinho
timer = 0;
alpha = 1;
// Configuração do Texto
alpha_texto = 0;      // Começa invisível
escala_texto = 1;   // Tamanho

if (global.mundo_ativo)
{
	texto_para_exibir ="MUNDO GREGO";

	// Cores
	cor_bifrost = c_green // Verde
}
else
{
	texto_para_exibir = "MUNDO NÓRDICO";

	// Cores
	cor_bifrost = c_aqua; // Ciano
}