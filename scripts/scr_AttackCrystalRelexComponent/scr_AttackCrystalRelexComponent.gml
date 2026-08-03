function AttackCrystalRelexComponent(_owner) {
    owner = _owner
    instancia = instance_create_layer(owner.x,owner.y,"Boss",obj_crystal);
    limite = 3
    
}
global.cristais = ds_list_create()