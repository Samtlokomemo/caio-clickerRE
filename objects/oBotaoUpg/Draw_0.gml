draw_self();
draw_set_font(caioFont);
draw_set_valign(fa_middle);
draw_set_halign(fa_center);
draw_set_alpha(image_alpha);

switch (tipoItem) {
	case "Item":
        texto = $"{item.nome} ({item.count}) | Preço: {item.preco}";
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

tooltip = $"{item.nome}\n{item.desc}"
if position_meeting(mouse_x, mouse_y, id){
    draw_set_colour(c_green);
    draw_rectangle(mouse_x, mouse_y, mouse_x + string_width(tooltip) + 40, mouse_y + string_height(tooltip) + 20, false);
    draw_set_colour(c_white);
    draw_text(mouse_x + (string_width(tooltip) / 2) + 20, mouse_y + (string_height(tooltip) / 2) + 10, tooltip)
}