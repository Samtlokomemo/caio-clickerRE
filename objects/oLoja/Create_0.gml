nivel = 0; 
instance_create_depth(x, y + 66 * nivel, depth+1, oBotaoItem, {meuItem: global.listaItens[nivel]});

function onLevelUp(){
    nivel += 1;
    instance_create_depth(x, y + 66 * nivel, depth+1, oBotaoItem, {meuItem: global.listaItens[nivel]});
    show_debug_message(nivel)
}

global.eventos.addListener(EVENT.levelUP, method(id, onLevelUp));
