if (global.pause) {
	exit;
}
if (posso_rodar) {
	timer--;
    if (timer % 60 == 0) {
    	instance_create_depth(x + sin(get_timer() / 10000) * 60,y,100,obj_particula)
    }
    if (timer <= 0) {
        gravity = .1
        timer = 0
    }
    
}

if (y >= obj_pilastra2.y) {
    sprite_index = spr_particulas_pedra
    y = obj_pilastra2.y
    gravity = 0
    instance_destroy(id)
    posso_rodar = false
}