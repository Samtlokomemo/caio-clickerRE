// Executa a ação do botão dependendo do tipo dele
if(!instance_exists(oModalBase)){
    image_xscale = choose(sin(1), cos(1))
    image_yscale = choose(sin(1), cos(1))
   switch (idd) {
	case "loja":
        instance_create_layer(display_get_gui_width() / 2, display_get_gui_height() / 2, "Modais", oModalLoja);
        break;
    case "achievements":
        instance_create_layer(display_get_gui_width() / 2, display_get_gui_height() / 2, "Modais", oModalAchievements);
        break;
    case "menu":
        instance_create_layer(display_get_gui_width() / 2, display_get_gui_height() / 2, "Modais", oModalMenu);
        break;
} 
}
