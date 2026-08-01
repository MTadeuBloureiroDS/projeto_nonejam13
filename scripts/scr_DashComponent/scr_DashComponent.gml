function DashComponent(_owner, _movement_actual) constructor{
      //create 
      owner = _owner 
      vel_dash = _movement_actual * 5 
      tempo_dash = game_get_speed(gamespeed_fps)/6 
      timer = 0 
      incrementa_speed = function() 
      { 
         owner.inpts.max_speed = vel_dash
         timer = tempo_dash 
      } 
      global.Event_bus.subscribe("ativa_dash", incrementa_speed) 
          
      step = function() 
      { 
        show_debug_message(timer)
        timer--; 
        if (timer <= 0) {
        	timer = 0
        }
        if (timer <= 0) { 
            show_debug_message(owner.inpts.max_speed_base) 
            owner.inpts.max_speed = owner.inpts.max_speed_base 
        }
      } 
}