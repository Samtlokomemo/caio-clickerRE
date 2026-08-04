var _caios = 0;

global.achievements =  [
    {
        id: "clicador",
        descricao: "clique no botão do caio 5 vezes",
        condicao: function() { return global.totalCaios >= 5 },
        ganho: false,
        bonus: function() { global.cps += .1 }
    }  
];

function checkAchievement(){
    var _tamanho = array_length(global.achievements);
    
    for (var i = 0; i < _tamanho; i++) {
    	var _ach = global.achievements[i];
        
        if(!_ach.ganho && _ach.condicao()){
            _ach.ganho = true;
            // Roda o bônus do achievement
            _ach.bonus();
            
            show_debug_message("Desbloqueou: " + _ach.id);
        }
    }
}