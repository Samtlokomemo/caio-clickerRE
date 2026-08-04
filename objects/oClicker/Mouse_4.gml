image_xscale = lerp(image_xscale, tamanhoMax, tamanhoCrescimento);
image_yscale = lerp(image_yscale, tamanhoMax, tamanhoCrescimento);

global.eventos.updateListener(EVENT.buttonClick, clickPower);
