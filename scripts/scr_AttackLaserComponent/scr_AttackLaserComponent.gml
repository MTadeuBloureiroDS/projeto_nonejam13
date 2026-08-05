function AttackLaserComponent(_owner){
    owner = _owner
    instance_create_depth(owner.x,owner.y,1,obj_ataque_laser)
    
}