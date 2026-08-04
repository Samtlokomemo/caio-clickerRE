// Lista de eventos
enum EVENT
{
    currencyCalc,
    buttonClick,
    itemBuy,
    upgradeBuy,
    levelUP
}

// Criar a estrutura de dados para lidar com o design pattern
function events() constructor {
    listeners = {};
    
    // Adicionando ouvintes
    // Callback é a funlão que ele deve executar
    static addListener = function (_event, _callback){
        // Checando se esse evento já existe
        if(!variable_struct_exists(listeners, _event)){
            // Se essa variável ainda não foi criada, eu vou criar ela
            listeners[$ _event] = [];
        }
        
        // Me adicionando à array desse evento
        array_push(listeners[$ _event], _callback);
    }
    
    // Atualizando ouvintes
    static updateListener = function (_event, _data = undefined){
        // Checando se tem alguém ouvindo esse evento
        if(!variable_struct_exists(listeners, _event)) return;
           
        // Só chego aqui se o evento existe
        // Pegando a lista de todo mundo que ta ouvindo esse evento
        var _array = listeners[$ _event];
        
        // Rodando pelo array para rodar o callback de cada ouvinte
        var _size = array_length(_array);
        for (var i = 0; i < _size; i++) {
            
            // Pegando o ouvinte atual
        	var _current = _array[i];
            
            // Rodando o callback do ouvinte atual
            try {
            	_current(_data);
            }
            catch (error) {
            	show_debug_message(error);
            }
            
        }
    }
    
    // Removendo ouvintes
    static removeListener = function (_event, _callback){
        // Checando se o evento existe
        if(!variable_struct_exists(listeners, _event)) return;
        
        // Só chego aqui se o evento existe
        var _array = listeners[$ event];
        
        // Me encontrando na lista
        var _ind = array_get_index(_array, _callback)
        
        // Removendo da lista
        array_delete(_array, _ind, 1);
    }
}

global.eventos = new events();