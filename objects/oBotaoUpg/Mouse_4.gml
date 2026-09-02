if(meuItem != noone and caios >= meuItem.preco){
    global.eventos.updateListener(EVENT.upgradeBuy, {tipo: meuItem.tipo, aditivo: meuItem.multi});
    instance_destroy(id);
}