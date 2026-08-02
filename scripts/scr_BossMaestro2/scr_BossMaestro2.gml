function BossMaestro2(_owner) constructor {
    //setando o dono
    owner = _owner
    
    //variavel do estado atual
    Estado_atual = noone
    proximo_estado = noone
    flag = false
    
    trocar_estado = function(_novo_estado, _proximo_estado)
    {
        Estado_atual = _novo_estado
        proximo_estado = _proximo_estado
        flag = false
        show_message(Estado_atual)
    }
    
    
    //campo dos subscribes:
    global.Event_bus.subscribe("devolucao_introducao", 
    function()
    {
        trocar_estado("transicao", "idle")
    })
    global.Event_bus.subscribe("devolucao_idle", 
    function()
    {
        trocar_estado("transicao","introducao")
    })
    global.Event_bus.subscribe("devolucao_transicao", 
    function ()
    {
        Estado_atual = proximo_estado
        flag = false
    })
    

    
    
    step = function ()
    {
        show_debug_message("Estado Atual: " + string(Estado_atual))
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
            case "transicao":
                     if (!flag) {
                        flag = true
                        global.Event_bus.emit("mensagem_transicao",{
                            tempo : 60
                        })
                    }
                break;
            default:
                    Estado_atual = "introducao"
                break;
        }
    }
    
}