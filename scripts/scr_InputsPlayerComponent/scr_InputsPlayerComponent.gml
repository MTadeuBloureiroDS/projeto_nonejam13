// Os recursos de script mudaram para a v2.3.0; veja
// https://help.yoyogames.com/hc/en-us/articles/360005277377 para obter mais informações
function InputsPlayerComponent(_owner, _max_speed) constructor {
    
   //create
    
    max_speed = _max_speed
    owner = _owner
    
    set_inputs = function()
    {
        //setando os inputs e  mapas
        var _up = keyboard_check(ord("W"));
        keyboard_set_map(vk_up, ord("W"))
        
        var _down = keyboard_check(ord("S"));
        keyboard_set_map(vk_down, ord("S"))
        
        var _left = keyboard_check(ord("A"));
        keyboard_set_map(vk_left, ord("A"))
        
        var _right = keyboard_check(ord("D"));
        keyboard_set_map(vk_right, ord("D")) 
        keyboard_set_map(vk_enter, vk_space)
        
         if ((_up xor _down) || (_left xor _right)) {
            var _dir = point_direction(0,0,(_right-_left),(_down - _up));
            
            return [lengthdir_x(max_speed,_dir), lengthdir_y(max_speed,_dir)]
        }
    }
    
    
    step = function()
    {
        
    } 
}