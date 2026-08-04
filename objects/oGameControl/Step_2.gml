if(isDirty){
    global.eventos.updateListener(EVENT.currencyCalc, {caios: caios, cps: cps});
    isDirty = false;
    
    // Aumentando o nível de acordo com quantos caios já foram pegos
    if totalCaios >= meta{
        nivel += 1;
        meta *= 3.5; // Sujeito a balanceamento
        global.eventos.updateListener(EVENT.levelUP)
    }
}