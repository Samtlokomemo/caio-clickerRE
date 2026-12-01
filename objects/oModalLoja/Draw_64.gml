// Inherit the parent event
event_inherited();

// Posição do mouse

var _px = device_mouse_x_to_gui(0);
var _py = device_mouse_y_to_gui(0);

// Margens da janela
var _paddingModal = 40;

// Card dos itens

var _cardW = (modalW - (_paddingModal * 2));
var _cardH = 100;
var _spacing = 15;

for(var i = 0; i < array_length(global.listaItens); i++){
    var _item = global.listaItens[i];
    
    // Posição do card
    var _itemX = currentX;
    
    var _offsetY = (i * (_cardH + _spacing)) - 170;
    var _itemY = currentY + (_offsetY * scale);
    
    var _halfW = (_cardW * scale) / 2;
    var _halfH = (_cardH * scale) / 2;
    
    // Ajustando o tamanho do card
    var _x1 = _itemX - _halfW;
    var _x2 = _itemX + _halfW;
    var _y1 = _itemY - _halfH;
    var _y2 = _itemY + _halfH;
    
    // Checando a colisão com o mouse
    var _hover = point_in_rectangle(_px, _py, _x1, _y1, _x2, _y2);
    var _itemColor = _hover ? c_yellow : c_white;
    
    // Desenhando o card
    var _sprW = sprite_get_width(sBotaoUI);
    var _sprH = sprite_get_height(sBotaoUI);
    
    var _xScale = (_cardW / _sprW) * scale; 
    var _yScale = (_cardH / _sprH) * scale; 
    
    draw_sprite_ext(sBotaoUI, 3, _itemX, _itemY, _xScale, _yScale, 0, _itemColor, alpha);
    
    // Texto
    var _paddingInternal = 15 * scale;
    draw_set_font(caioFont);
    
    // Nome
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_color(c_white);
    draw_text_transformed(_x1 + _paddingInternal, _y1 + (10 * scale), _item.nome, scale, scale, 0);

    // Preço
    draw_set_halign(fa_right);
    draw_set_valign(fa_middle);
    draw_set_color(c_orange);
    draw_text_transformed(_x2 - _paddingInternal, _itemY, $"${_item.preco}", scale, scale, 0);
    
    // Descrição
    draw_set_font(caioFontDescricao);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    
    var _descX = _x1 + _paddingInternal;
    
    var _descY = _y1 + (45 * scale);
    var _maxDescW = (_cardW - 120) * scale;
    
    draw_text_ext_transformed(_descX, _descY, _item.desc, 32, _maxDescW, scale, scale, 0);
    
    if(_hover and mouse_check_button_pressed(mb_left)){
        scale += 1
        global.eventos.updateListener(EVENT.itemBuy, _item);
    }
}
