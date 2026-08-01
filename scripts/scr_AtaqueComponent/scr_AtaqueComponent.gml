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
    comecei_atacar = function()
    {
        ataquei = true
        instancia = instance_create_layer(owner.x,owner.y,"instances", obj_dano)
        instancia.meu_pai = owner
        instancia.dano = dano
        instancia.image_xscale = 1.5
        instancia.image_yscale = 1.5
        instancia.minha_dir = owner.inpts.move_dir
        timer_atk = 0
    }
    global.Event_bus.subscribe("ataquei", comecei_atacar)
    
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