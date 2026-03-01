dano = 10; // Quanto de vida tira
image_speed = 1; // Velocidade da animação

// Lista para garantir que o raio só acerte cada inimigo uma vez
// (Senão ele tira 10 de vida por frame e mata instantâneo)
lista_atingidos = ds_list_create();

// Opcional: Tocar som
// audio_play_sound(snd_trovao, 5, false);