function DashComponent(_owner, _movement_actual) constructor{
      //create 
      owner = _owner 
      vel_dash = _movement_actual * 3
      tempo_dash = game_get_speed(gamespeed_fps)/6 
      timer = 0 
      incrementa_speed = function() 
      { 
        owner.inpts.max_speed = vel_dash
        timer = tempo_dash 
        owner.sprite_index = owner.sprites[3][owner.face]
        obj_player.hp.invuneravel(tempo_dash)
      } 
      global.Event_bus.subscribe("ativa_dash", incrementa_speed) 
          
      step = function() 
      { 
        timer--; 
        if (timer <= 0) {
        	timer = 0
        }
        if (timer <= 0) { 
            estado = 0
            owner.inpts.max_speed = owner.inpts.max_speed_base 
        }
      } 
}