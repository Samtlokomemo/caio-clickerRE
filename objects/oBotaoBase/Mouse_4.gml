switch (idd) {
	case "loja":
        if(!layer_get_visible("Loja")){
            layer_set_visible("Loja", true);
        }
        break;
    case "fechar":
        layer_set_visible(layer, false);
        show_debug_message("FECHEI");
        break;
}