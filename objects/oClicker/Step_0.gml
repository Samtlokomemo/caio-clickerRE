if image_xscale != tamanhoBase{
    image_xscale = lerp(image_xscale, tamanhoBase, tamanhoCrescimento);
    image_yscale = lerp(image_yscale, tamanhoBase, tamanhoCrescimento);
}
if position_meeting(mouse_x, mouse_y, id) and mouse_check_button_pressed(mb_left){
    global.caios += global.clickPower;
    global.totalCaios += global.caios;
    checkAchievement();
    instance_create_layer(mouse_x, mouse_y, layer, oTextoFlutuante);
    image_xscale = lerp(image_xscale, tamanhoMax, tamanhoCrescimento);
    image_yscale = lerp(image_yscale, tamanhoMax, tamanhoCrescimento); 
}