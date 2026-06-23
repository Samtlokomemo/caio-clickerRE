enum upgradeType {
    Click,
    Item
};

function Upgrade(_nome, _custo, _tipo, _multi, _desc) constructor {
    nome = _nome;
    tipo = _tipo;
    multi = _multi;
    preco = _custo;
    desc = _desc
    count = 0;

    static Compra = function(){
        if(global.caios >= preco){
            global.caios -= preco;
            switch (tipo) {
            	case upgradeType.Click:
                    global.clickPower += multi;
                    break;
                case ItemUpgrade:
                    break;
            }
        }
    }
}

global.listaUpgrades = [ 
    new Upgrade("Trufa de Brigadeiro", 100, upgradeType.Click, 2.5, "Adciona +2 de click power"),
    new Upgrade("Trufa de Beijinho", 100, upgradeType.Click, 2.5, "Adciona +2 de click power"),
    new Upgrade("Brownie de Maracujá", 650, upgradeType.Click, 3, "Adciona +2.5 de click power"),
    new Upgrade("Brownie de Meio Amargo", 650, upgradeType.Click, 3, "Adciona +2.5 de click power"),
    new Upgrade("Brownie de Ninho", 650, upgradeType.Click, 3, "Adciona +2.5 de click power"),
    new Upgrade("Brownie de Doce De Leite", 650, upgradeType.Click, 3, "Adciona +2.5 de click power"),
    new Upgrade("Brownie de Limão", 650, upgradeType.Click, 3, "Adciona +2.5 de click power"),
    new Upgrade("Brownie de Cookie", 650, upgradeType.Click, 3, "Adciona +2.5 de click power"),
    new Upgrade("Brownie de Beijinho", 650, upgradeType.Click, 3, "Adciona +2.5 de click power")
]