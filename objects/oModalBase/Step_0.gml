if(animProgress < 1){
    animProgress += animSpeed;
    
    scale = animcurve_channel_evaluate(scaleChannel, animProgress);
    alpha = animcurve_channel_evaluate(alphaChannel, animProgress);
}else{
    scale = 1;
    alpha = 1;
}

