if global.cps > 0 {
    global.caios += global.cps / game_get_speed(gamespeed_fps);
}

var textoId = layer_text_get_id("UI", "Infos");
layer_text_text(textoId, $"você tem {round(global.caios)} caios\nvocê ganha {global.cps} caios por segundo")