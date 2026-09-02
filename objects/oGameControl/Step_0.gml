if cps > 0 {
    var _caiosAntes = floor(caios);
    caios += cps / game_get_speed(gamespeed_fps);
    totalCaios += cps / game_get_speed(gamespeed_fps);
    var _caiosDepois = floor(caios)
    if(_caiosAntes != _caiosDepois){
        isDirty = true;
    }
}