function AtaqueComponent(_owner, _duration_atk, _dano ) constructor
{
    //create
    owner = _owner
    duration_atk = _duration_atk
    timer_atk = duration_atk
    dano = _dano
    ataquei = false
    instancia = noone
    //fazendo as funções de quando acabar e começar a atacar

    
    step = function()
    {
        
        //verificando se ele esta atacando
        if (ataquei) {
        	//se eu ataquei
            timer_atk++;
            if (timer_atk >= duration_atk) {
            	//se o timer do ataque acabou, ele vai emitir que acabou, e matar o ataque
                global.Event_bus.emit("acabou_ataque",{})
                instancia = noone
                ataquei = false
            } 
        }
    }
    
}
global.ataque_existe = false
global.pause = false