timer = 0;
depth = -999999;
clickPower = 1;

function getClicks(_clickPower){
    clickPower = _clickPower;
}

global.eventos.addListener(EVENT.buttonClick, method(id, getClicks));