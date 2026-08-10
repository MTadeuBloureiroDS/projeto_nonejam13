function HearthComponent(_owner, _max_health) constructor {
    //create
    owner = _owner
    max_health = _max_health
    vida_atual = max_health
    invuneravel_flag = false
    invuneravel_tempo = 0
    invuneravel_timer = 0
    
    
        invuneravel = function(_tempo_inv)
    {
        invuneravel_tempo = _tempo_inv
        invuneravel_timer = invuneravel_tempo
        invuneravel_flag = true
    }
    
    dano = function(_amount)
    {
        if (invuneravel_flag) exit;
        vida_atual -= _amount
        owner.timer_pisca = owner.tempo_pisca 
    }

    step = function()
    {
         owner.timer_pisca--;
        if ( owner.timer_pisca <= 0) {
        	 owner.timer_pisca = 0
        }
        if (invuneravel_flag) {
        	invuneravel_timer--;
            owner.image_alpha = sin(get_timer() / 100000)
            owner.image_alpha = clamp(owner.image_alpha, 0.2,1)
            if (invuneravel_timer <= 0) {
            	invuneravel_timer = 0
                invuneravel_flag = false
                owner.image_alpha = 1
            }
        }
    }
    
    draw_gui = function()
    {
        
    }
}