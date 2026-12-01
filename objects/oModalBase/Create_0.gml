// Posicionamento do modal

targetX = display_get_gui_width() / 2;
targetY = display_get_gui_height() / 2;

offset = 10;

currentX = targetX;
currentY = targetY;

// Animação

scale = 0;
alpha = 0;

animProgress = 0;
animSpeed = .03;
curveAsset = acModalBouce;
scaleChannel = animcurve_get_channel(curveAsset, "scale");
alphaChannel = animcurve_get_channel(curveAsset, "alpha");

// Visual

sprite = sBotaoUI;
imageIndex = 0;
bgColor = c_white;
text = "TITULO";
textColor = c_white;

// Largura e altura do modal

xOffset = 19;
yOffset = 10;

modalW = sprite_get_width(sBotaoUI) * xOffset;
modalH = sprite_get_height(sBotaoUI) * yOffset;
