tamanhoBase = 1;
tamanhoMax = 3;
tamanhoCrescimento = .1;

clickPower = 1;

function onBuyUpgrade(_currency){
    if(_currency.tipo == upgradeType.Click){
        clickPower += _currency.aditivo;
        show_debug_message("XD");

    }
}
global.eventos.addListener(EVENT.upgradeBuy, method(id, onBuyUpgrade));