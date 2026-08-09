function AttackCrystalRelexComponent(_owner) {
    owner = _owner
    instancia = instance_create_layer(owner.x,owner.y,"Boss",obj_crystal);
    limite = 3
    if (Obj_Boss.sprite_index != spr_boss_ataque_invoca_cristal) {
	
        Obj_Boss.image_index = 0
    
    }
    Obj_Boss.sprite_index = spr_boss_ataque_invoca_cristal
    
}
global.cristais = ds_list_create()