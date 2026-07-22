for (var i = 0; i < global.nivel; i++) {
    show_debug_message($"criando item {i}")
	instance_create_depth(x, y + 66 * i, depth+1, oBotaoItem, {meuItem: global.listaItens[i]});
}