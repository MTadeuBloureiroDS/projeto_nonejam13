function HearthComponent(_owner, _max_health) constructor {
    //create
    owner = _owner
    max_health = _max_health
    vida_atual = max_health
    
    dano = function(_amount)
    {
        vida_atual -= _amount
    }
    
    step = function()
    {
        
    }
    
    draw_gui = function()
    {
        
    }
}