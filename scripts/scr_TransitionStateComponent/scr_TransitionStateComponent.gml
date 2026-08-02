function TransitionStateComponent(_owner, _tempo_trancisao) constructor {
    //create
    //Create
   Owner = _owner
   Tempo_transicao = _tempo_trancisao
   Timer_transicao = 0
   Pode_rodar = false
   
   //Setando a função do subscribe
   Ativa_timer = function(_dados)
   {
        Timer_transicao = Tempo_transicao
        Pode_rodar = true
   }
   
   //Fazendo o subscribe
   global.Event_bus.subscribe("mensagem_transicao", Ativa_timer)
   
   Step = function()
   {
       if(Pode_rodar)
        
          Timer_transicao--;
          if(Timer_transicao <= 0){
                Pode_rodar = false
                Timer_transicao = Tempo_transicao
                global.Event_bus.emit("devolucao_transicao", {})
            }
       }
   }

