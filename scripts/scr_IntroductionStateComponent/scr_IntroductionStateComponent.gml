function IntroductionStateComponent(_owner, _tempo_introduc) constructor {
    
    owner = _owner
    //primeiro: setando as variaveis de timer
    tempo_introduc = _tempo_introduc
    timer_introduc = 1
    pode_rodar = false
    
    //agora fazemos a função do subscribe
    ativar_estado = function()
    {
        timer_introduc = tempo_introduc
        pode_rodar = true
    }
    //fazendo o subscribe
    global.Event_bus.subscribe("mensagem_introducao",ativar_estado)
    
    //agora o step
    step = function()
    {
        if (pode_rodar) {
        	timer_introduc--;
            if (timer_introduc <= 0) {
            	//posso dar a devolução
                global.Event_bus.emit("devolucao_introducao", {})
                pode_rodar = false
                timer_introduc = tempo_introduc
                global.pacifista_flag = true;
                global.pacifista = game_get_speed(gamespeed_fps) * 35
            }
        }
    }
    
}
global.pacifista = 0
global.pacifista_flag = false