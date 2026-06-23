var _totalItens = array_length(global.listaItens);

var _painelItens = layer_get_flexpanel_node("LojaItens");

if (_painelItens != undefined){
    for (var i = 0; i < _totalItens; i++) {
    	
        var _dadosNode = {
            width: "100%",     
            height: 80,        
            marginBottom: 10,  
            layerElements: [
                {
                    type: "Instance",
                    instanceObjectIndex: oBotaoItem,
                    instanceColour: c_white 
                }
            ]
        };
        
        var _novoNode = flexpanel_create_node(_dadosNode);
        flexpanel_node_insert_child(_painelItens, _novoNode, i);
        
        var _nodeFilho = flexpanel_node_get_child(_painelItens, i);
        var _structFilho = flexpanel_node_get_struct(_nodeFilho);
        var _instanciaCriada = _structFilho.LayerElements[0].instanceId;
        
        _instanciaCriada.meuItem = global.listaItens[i];
    }
}else{
    show_debug_message("PAINEL NÃO ENCONTRADO");
}