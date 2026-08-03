// Os recursos de script mudaram para a v2.3.0; veja
// https://help.yoyogames.com/hc/en-us/articles/360005277377 para obter mais informações
function AttackCrystalCircleComponent(_owner){
    owner = _owner
    instance_create_layer(owner.x, owner.y, "Boss", obj_cristal_circulo)
}