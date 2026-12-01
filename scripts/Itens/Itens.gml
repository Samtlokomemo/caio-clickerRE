function Item(_nome, _aditivo, _preco, _desc) constructor {
    nome = _nome;
    aditivo = _aditivo;
    preco = _preco;
    precoBase = _preco;
    desc = _desc;
    descScroll = 0;
    count = 0;
    costMultiplier = 1.15;
    width = string_width(nome + desc);
    height = string_height(nome + desc);

    static Compra = function(){
        count += 1;
        preco = precoBase * (power(costMultiplier, count));
    }
}

global.listaItens = [
    new Item("Professora de Química", 0.1, 10, "Voluptuosa professora de química"),
    new Item("Beijo do bubulane", 0.3, 30, "Não sabia que precisava até provar"),
    new Item("Cama de casal", 0.5, 50, "Frágil"),
    new Item("Pão", 1, 100, "Um troféu de muito suor")
];