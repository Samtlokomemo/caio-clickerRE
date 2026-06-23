draw_self();
if(meuItem != noone){
    draw_set_font(caioFont);
    draw_set_colour(c_white);
    
    draw_text(x + 10, y + 10, meuItem.nome + "(x" + string(meuItem.count) + ")")
    
    draw_text(x + sprite_width - 100, y + 10, "$" + string(floor(meuItem.preco)));
}