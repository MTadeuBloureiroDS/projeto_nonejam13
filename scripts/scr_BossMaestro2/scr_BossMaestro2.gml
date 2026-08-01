function BossMaestro2(_owner) constructor {
    //setando o dono
    owner = _owner
    
    //variavel do estado atual
    Estado_atual = "introducao"
    flag = false
    
    trocar_estado = function(_novo_estado)
    {
        Estado_atual = _novo_estado
        flag = false
        show_message(Estado_atual)
    }
    
    
    //campo dos subscribes:
    global.Event_bus.subscribe("devolucao_introducao", 
    function()
    {
        trocar_estado("idle")
    })
    global.Event_bus.subscribe("devolucao_idle", 
    function()
    {
        trocar_estado("introducao")
    })
    

    
    
    step = function ()
    {
        //aqui a coisa fica boa, vamos criar a estrutura do switch de estados
        switch (Estado_atual) {
        	case "introducao":
                    if (!flag) {
                        flag = true
                        global.Event_bus.emit("mensagem_introducao",{})
                    }
                break;
            case "idle":
                    if (!flag) {
                    	flag = true
                        global.Event_bus.emit("mensagem_idle",{})
                    }
                break;
            default:
                    Estado_atual = "introducao"
                break;
        }
    }
    
}