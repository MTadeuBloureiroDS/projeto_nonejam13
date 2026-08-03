function AttackBossStateComponent( _owner) constructor {

    owner = _owner
    randomise()
    
    teste2 = function(_owner)
    {
        show_message("RAAARG, ATAQUEEI2!")
        global.Event_bus.emit("Atacou?",{})
    }
    
    
    //variavel que guarda os ataques
    ataques = [
           [
               //array que vai guardar todos os ataques da fase 1
                AttackCrystalRelexComponent,
                teste2
           ],
           [
               //array que vai guardar todos os ataques da fase 2
            
           ]
        ]
    ataque_atual = 0
    pode_atacar = false
    fase_atual = 0
    ultimo_ataque = -1
    rand = 0
    
    //fazendo a função que vai executar no switch
    libera_atacar = function (_data)
    {
        pode_atacar = true
        fase_atual = _data.fase
    }
    global.Event_bus.subscribe("mensagem_ataque", libera_atacar)
    
    sorteia_ataque = function()
    {
        if (pode_atacar) {
        	show_message(array_length(ataques[0]))
            //primeiro, verificando se o array tem coisa
            if (array_length(ataques[0]) != 0) {
                do {
                	//agora vamos pegar um numero aleatorio 
                    rand = irandom(array_length(ataques[0]) - 1)
                } until (rand != ultimo_ataque)
                
                ultimo_ataque = rand
                ataque_atual = ataques[fase_atual][rand]
            }
        }
    }
    
    executa_ataque = function()
    {
        if (pode_atacar) {
            ataque_atual(owner);
            pode_atacar = false
        }
    }
    
    acabou_ataque = function()
    {

        //iniciando um random para ver se ele vai parar de atacar, ou se vai continuar no estado de ataque
        var rand = irandom(100)
        if (rand <= 35) {
        	global.Event_bus.emit("devolucao_ataque", {})
        }else {
        	global.Event_bus.emit("devolucao_idle", {})
        }
        exit;
    }
    global.Event_bus.subscribe("Atacou?",acabou_ataque)
    
    step = function()
    {
        sorteia_ataque()
        executa_ataque()
    }
    
}