caios       = 0;
cps         = 0;
totalCaios  = 0;
meta   = 50;
nivel  = 1;

function sumClicks(_clickPower){
    caios += _clickPower;
    totalCaios += _clickPower;
    
    isDirty = true;
    instance_create_depth(mouse_x, mouse_y, depth, oTextoFlutuante, {texto: _clickPower});
}
global.eventos.addListener(EVENT.buttonClick, method(id, sumClicks));

function onBuyItem(_currency){
    if(caios >= _currency.preco){
        _currency.Compra();
        caios -= _currency.preco;
        cps += _currency.aditivo;
        isDirty = true;
    }
}
global.eventos.addListener(EVENT.itemBuy, method(id, onBuyItem));

function onBuyUpgrade(_currency){
    if(_currency.tipo == upgradeType.Item){
        // Acontecimento   
    }
    isDirty = true;
}
global.eventos.addListener(EVENT.upgradeBuy, method(id, onBuyUpgrade));

isDirty = true;