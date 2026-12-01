// Inherit the parent event
event_inherited();

text = "LOJA DO CAIO";
bgColor = c_green;

caios = 0;
function updateCurrency(_currency){
    caios = _currency;
}
global.eventos.addListener(EVENT.currencyCalc, method(id, updateCurrency));