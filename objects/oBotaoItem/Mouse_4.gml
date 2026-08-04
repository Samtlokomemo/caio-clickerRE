if(meuItem != noone and caios >= meuItem.preco){
    global.eventos.updateListener(EVENT.itemBuy, {aditivo: meuItem.aditivo, preco: meuItem.preco});
    meuItem.Compra();
}