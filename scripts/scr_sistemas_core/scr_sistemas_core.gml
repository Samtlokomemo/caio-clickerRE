global.EventBus = {
	inscritos: {},
	
	// Função para um objeto dizer "Quero ser avisado quando X acontecer"
	inscrever: function(_nomeDoEvento, _funcaoCallback) {
		// Tarefa: Como você verifica se "_nomeDoEvento" já existe na struct "inscritos"?
        // Se não existir, você precisa criar um array vazio para ele.
        // Depois, adicione a "_funcaoCallback" dentro desse array.	
	},
	
	// Função para o sistema avisar "O evento X acabou de acontecer!"
	publicar: function(_nomeDoEvento, _dados){
		// Tarefa: Verifique se alguém se inscreveu nesse "_nomeDoEvento".
        // Se sim, faça um loop "for" pelo array e execute cada função guardada.	
	}
};