function IdleStateComponent(_owner, _tempo_mudar,_chance_ataque) constructor {
    owner = _owner
    
    //randomizando
    randomise();
    
    //fazendo as variaveis de timer, chance, e random
    tempo_mudar = _tempo_mudar
    timer_mudar = 1
    chance_base = _chance_ataque
    chance_ataque = chance_base
    pode_rodar = false
    
    //fazendo o método do subscribe
    ativar_estado = function()
    {
        pode_rodar = true
        timer_mudar = tempo_mudar
    }
    
    //dando o subscribe
    global.Event_bus.subscribe("mensagem_idle", ativar_estado)
    
    //step
    step = function()
    {
        if (pode_rodar) {
        	var _random_num = irandom(100)
            timer_mudar--;
            show_debug_message("timer_idle: "+string(timer_mudar))
            if (timer_mudar <= 0) {
            	if (_random_num <= chance_ataque) {
                	global.Event_bus.emit("devolucao_idle",{})
                    show_message("JACKPOT!!!")
                    chance_ataque = chance_base
                    pode_rodar = false
                }else {
                	timer_mudar = tempo_mudar
                    chance_ataque+=15;
                    show_message("Infelizmente n foi, chance em:" + string(chance_ataque))
                }
            }
        }
    }
}