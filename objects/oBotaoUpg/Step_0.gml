if(global.caios >= item.preco){
    image_alpha = 1;
    if position_meeting(mouse_x, mouse_y, id){
    image_xscale = 1.1;
    image_yscale = 1.1;
    if mouse_check_button_pressed(mb_left){
        image_xscale = lerp(image_xscale, .8, .1);
        image_yscale = lerp(image_yscale, .8, .1);
        item.Compra();
        if tipoItem == "Upgrade" {instance_destroy(id)};
    }
    }else{
        image_xscale = 1;
        image_yscale = 1;
    }
}else {
	image_alpha = .5
}