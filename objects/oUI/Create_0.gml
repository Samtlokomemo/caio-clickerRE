function updateCurrencyUI(_currency){
    var textoId = layer_text_get_id("UI", "Infos");
    layer_text_text(textoId, $"Você tem {round(_currency.caios)} caios\nvocê ganha {_currency.cps} caios por segundo")
}

global.eventos.addListener(EVENT.currencyCalc, method(id, updateCurrencyUI));