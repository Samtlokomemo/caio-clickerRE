caios       = 0;
cps         = 0;
totalCaios  = 0;
meta   = 30;
nivel  = 1;

function sumClicks(_clickPower){
    caios += _clickPower;
    totalCaios += caios;
    
    isDirty = true;
    instance_create_depth(mouse_x, mouse_y, depth, oTextoFlutuante);
}
global.eventos.addListener(EVENT.buttonClick, method(id, sumClicks));

function onBuyItem(_currency){
    caios -= _currency.preco;
    cps += _currency.aditivo;
    
    isDirty = true;
}
global.eventos.addListener(EVENT.itemBuy, method(id, onBuyItem));
isDirty = true;