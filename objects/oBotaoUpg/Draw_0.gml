draw_self();
draw_set_font(caioFont);
draw_set_colour(c_white);
draw_set_alpha(image_alpha);

if(meuItem != noone){
    var nome     = draw_text(x + 10, y, $"{string_char_at(meuItem.nome, 1)}");
    var padding = 21;
    
    var nomeLarg = string_width(nome);
    
    image_xscale = .5;
    image_yscale = .5;
}

tooltip = $"{meuItem.nome} | ${meuItem.preco}\n{meuItem.desc}"
if position_meeting(mouse_x, mouse_y, id){
    draw_set_colour(c_green);
    draw_rectangle(mouse_x, mouse_y, mouse_x + string_width(tooltip) + 40, mouse_y + string_height(tooltip) + 20, false);
    draw_set_colour(c_white);
    draw_text(mouse_x + 5, mouse_y, tooltip)
}

/*
switch (tipoItem) {
	case "Item":
        texto = $"upgradelegal1";
        break;
    case "Upgrade":
        texto = string_char_at(item.nome, 0);
        break;
    default:
        texto = "ITEM 67";
        break;
}

draw_text(x, y, texto);
draw_set_alpha(1);


*/