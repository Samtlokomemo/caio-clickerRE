if global.cps > 0 {
    global.caios += global.cps / game_get_speed(gamespeed_fps);
}

// Aumentando o nível de acordo com quantos caios já foram pegos
if global.totalCaios >= meta{
    global.nivel += 1;
    meta *= 3.5; // Sujeito a balanceamento
}

var textoId = layer_text_get_id("UI", "Infos");
layer_text_text(textoId, $"Você tem {round(global.caios)} caios\nvocê ganha {global.cps} caios por segundo")