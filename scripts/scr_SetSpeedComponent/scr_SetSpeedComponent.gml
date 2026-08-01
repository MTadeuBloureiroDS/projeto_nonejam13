// Os recursos de script mudaram para a v2.3.0; veja
// https://help.yoyogames.com/hc/en-us/articles/360005277377 para obter mais informações
function SetSpeedComponent(_owner = obj_player, _acel, _colisor) constructor {

    //criando meu componente que controla o movimento
    owner = _owner
    velh = 0
    velv = 0
    acel = _acel
    colisor = _colisor
    
    set_speed = function(_move_dir = [0,0])
    {
        var _velh = _move_dir[0]
        //usando lerp pra suavizar
        velh = lerp( velh, _velh ,acel);
        var _velv = _move_dir[1]
        velv = lerp(velv, _velv ,acel);
    }
    
    step = function()
    {
        //função que vai ficar responsavel de colocar a velocidade
        //se não estou apertando nada, a velocidade zera
    	velv = lerp(velv,0,acel);
        velh = lerp(velh,0,acel);
    
    }
    endStep = function()
    {
        
    }
    
}