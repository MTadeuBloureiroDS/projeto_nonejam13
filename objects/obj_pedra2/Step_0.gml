if (posso_rodar) {
	timer--;
    if (timer % 60 == 0) {
    	instance_create_layer(x + sin(get_timer() / 10000) * 60,y,"Boss",obj_particula)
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
    posso_rodar = false
}