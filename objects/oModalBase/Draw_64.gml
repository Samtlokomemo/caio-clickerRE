// Desenhar o fundo

draw_set_alpha(alpha * .5);
draw_set_colour(c_black);
draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), false);

draw_sprite_ext(sprite, imageIndex, currentX, currentY, scale * xOffset, scale * yOffset, 0, bgColor, alpha);

// Descobrindo a metade do modal

var _halfModalW = (modalW * scale) / 2;
var _halfModalH = (modalH * scale) / 2;

// Título

draw_set_halign(fa_center);
draw_set_font(caioFont);
var _titleX = currentX;
var _titleY = currentY - _halfModalH + (30 * scale);
draw_text_transformed_colour(_titleX, _titleY, text, scale, scale, 0, textColor, textColor, textColor, textColor, alpha);

// Botão de fechar

var _topRightX = currentX + _halfModalW;
var _topRightY = currentY - _halfModalH;

var _btnSpriteW = sprite_get_width(sBotaoUI) * scale;
var _btnSpriteH = sprite_get_height(sBotaoUI) * scale;

var _buttonX = _topRightX - (_btnSpriteW * .25);
var _buttonY = _topRightY + (_btnSpriteH * .25);

draw_sprite_ext(sBotaoUI, 1, _buttonX, _buttonY, scale, scale, 0, c_white, alpha);

var _halfW = _btnSpriteW / 2;
var _halfH = _btnSpriteH / 2;

var _x1 = _buttonX - _halfW;
var _y1 = _buttonY - _halfH;
var _x2 = _buttonX + _halfW;
var _y2 = _buttonY + _halfH;

var _mouseX = device_mouse_x_to_gui(0);
var _mouseY = device_mouse_y_to_gui(0);

if(point_in_rectangle(_mouseX, _mouseY, _x1, _y1, _x2, _y2) and mouse_check_button_pressed(mb_left)){
    instance_destroy(id);
}
// Reset do draw

draw_set_alpha(1);
draw_set_colour(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_font(-1);