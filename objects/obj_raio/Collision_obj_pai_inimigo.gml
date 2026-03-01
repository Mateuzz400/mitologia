// Verifica se esse inimigo JÁ está na lista de quem tomou choque
if (ds_list_find_index(lista_atingidos, other.id) == -1) {
    
    // 1. Aplica o Dano
    // Se você usa o script de dano, use ele:
    if (variable_instance_exists(other, "sofre_dano")) {
        other.sofre_dano(dano); 
    } else {
        other.vida -= dano;
    }

    // 2. Adiciona na lista para não tomar dano de novo deste mesmo raio
    ds_list_add(lista_atingidos, other.id);
}