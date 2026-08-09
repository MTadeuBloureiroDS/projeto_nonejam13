// Os recursos de script mudaram para a v2.3.0; veja
// https://help.yoyogames.com/hc/en-us/articles/360005277377 para obter mais informações
function InputsPlayerComponent(_owner, _max_speed) constructor {
    
   //create
    
    max_speed_base = _max_speed
    max_speed = max_speed_base
    owner = _owner
    keyboard_set_map(vk_up, ord("W"))
    keyboard_set_map(vk_down, ord("S"))
    keyboard_set_map(vk_left, ord("A"))
    keyboard_set_map(vk_right, ord("D")) 
    keyboard_set_map(vk_enter, vk_space)
    tempo = game_get_speed(gamespeed_fps)/2
    timer = 0
    pode_atacar_var = true
    move_dir = [0,0]
    
    pode_atacar = function()
    { 
        pode_atacar_var = true
    }
    global.Event_bus.subscribe("acabou_ataque", pode_atacar)
    
    set_inputs = function()
    {
        //setando os inputs e  mapas
        var _up = keyboard_check(ord("W"));
        var _down = keyboard_check(ord("S"));
        var _left = keyboard_check(ord("A"));
        var _right = keyboard_check(ord("D"));
        
        
         if ((_up xor _down) || (_left xor _right)) {
            var _dir = point_direction(0,0,(_right-_left),(_down - _up));
            move_dir = [(_right-_left), (_down - _up)];
            if ((_right-_left) == 1) {
            	owner.face = 0
            }else if ((_right-_left) == -1) {
            	owner.face = 2
            }else if ((_down - _up) == 1) {
            	owner.face = 3
            }else if ((_down - _up) == -1) {
            	owner.face = 1
            }
            owner.estado = 1
            
            return [lengthdir_x(max_speed,_dir), lengthdir_y(max_speed,_dir)]
        }
    }
    
    
    step = function()
    {
        if (keyboard_check_pressed(vk_space) && max_speed == max_speed_base && timer <=0) {
        	global.Event_bus.emit("ativa_dash",{})
            timer = tempo
        }
        timer--;
        if (timer <= 0) {
        	timer = 0
        }
        if (mouse_check_button_pressed(mb_left) && pode_atacar_var && max_speed == max_speed_base) {
        	global.Event_bus.emit("ataquei", {})
            owner.estado = 2
            pode_atacar_var = false
        }
    } 
}