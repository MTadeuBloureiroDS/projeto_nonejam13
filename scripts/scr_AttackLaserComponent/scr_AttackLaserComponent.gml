function AttackLaserComponent(_owner){
    owner = _owner
    instance_create_depth(owner.x,owner.y-36,1,obj_ataque_laser)
    if (Obj_Boss.sprite_index != spr_boss_ataque) {
	
        Obj_Boss.image_index = 0
    
    }
    Obj_Boss.sprite_index = spr_boss_ataque
    
    
}