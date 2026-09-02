nivel = 0; 
instance_create_depth(x + 66 * nivel, y, depth+1, oBotaoUpg, {meuItem: global.listaUpgrades[nivel]});

function onLevelUp(){
    nivel += 1;
    instance_create_depth(x + 66 * nivel, y, depth+1, oBotaoItem, {meuItem: global.listaUpgrades[nivel]});
    show_debug_message(nivel)
}

global.eventos.addListener(EVENT.levelUP, method(id, onLevelUp));
