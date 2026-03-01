timer++;

if (timer >= tempo_troca and !trocando)
{
    timer = 0;
    alpha_fade = 0;   // começa invisível
    trocando = true;  // inicia fade
}

// Se estiver trocando, faz fade suave
if (trocando)
{
    alpha_fade = lerp(alpha_fade, 1, 0.05);

    // Quando estiver praticamente 100%, finaliza troca
    if (alpha_fade > 0.99)
    {
        alpha_fade = 1;
        trocando = false;

        bg_atual = bg_proximo;
        bg_proximo = (bg_proximo + 1) mod array_length(sprites_bg);
    }
}