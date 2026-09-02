draw_self();
draw_set_font(caioFont);
draw_set_colour(c_white);
draw_set_alpha(image_alpha);

if(meuItem != noone){
    var nome     = draw_text(x + 10, y, $"{meuItem.nome}\n${meuItem.preco}");
    var padding = 21;
    
    var nomeLarg = string_width(nome);
    
    image_xscale = nomeLarg / padding;
}

draw_set_alpha(1);