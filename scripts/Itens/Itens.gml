function Item(_nome, _aditivo, _preco, _desc) constructor {
    nome = _nome;
    aditivo = _aditivo;
    preco = _preco;
    desc = _desc;
    count = 0;
    costMultiplier = 1.15;

    static Compra = function(){
        if(global.caios >= preco){
            global.caios -= preco;
            count += 1;
            preco *= costMultiplier;
            global.cps += aditivo;
        }
    }
}

global.listaItens = [
    new Item("Professora de Química", 0.1, 10, "Descrição legal"),
    new Item("Beijo do bubulane", 0.3, 30, "Descrição legal"),
    new Item("Cama de casal", 0.5, 50, "Descrição legal"),
    new Item("Pão", 1, 100, "Descrição legal")
];