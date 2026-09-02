depth = -9999
alpha = 0
caios = 0;
cps = 0;
function getCurrency(_currency){
    caios = _currency.caios;
    cps = _currency.cps;
}

global.eventos.addListener(EVENT.currencyCalc, method(id, getCurrency));