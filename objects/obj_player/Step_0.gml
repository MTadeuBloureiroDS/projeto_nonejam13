/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
//chamando o step do componente



if (!ta_cutscene) {
	mv.step()
    inpts.step()
    dash.step()
    atk.step()
    hp.step()
    
    mv.set_speed(inpts.set_inputs())
    
    
    
    if ((mv.velh ==0 && mv.velv == 0)) {
	estado = 0
    }
    if (mouse_check_button_pressed(mb_left) && inpts.pode_atacar_var && inpts.max_speed == inpts.max_speed_base) {
    	estado = 2 
    }
    if (inpts.max_speed != inpts.max_speed_base) {
    	estado = 3
    }
    sprite_index = sprites[estado][face]
    
}else {
    estado = 0
    sprite_index = sprites[estado][face]
    mv.velh = 0
    mv.velv = 0
}

if (instance_exists(obj_cristal_final)) {
	if (point_distance(x,y,obj_cristal_final.x, obj_cristal_final.y)<= 64) {
    	obj_cristal_final.image_index = 1
    	obj_cristal_final.image_xscale = lerp(obj_cristal_final.image_xscale, 1.15, .2)
    	obj_cristal_final.image_yscale = lerp(obj_cristal_final.image_yscale, 1.15, .2)
        
        if (keyboard_check_released(ord("E"))) {
            instance_destroy(obj_cristal_final.id)
        }
        
    }else {
    	obj_cristal_final.image_index = 0
        obj_cristal_final.image_xscale = lerp(obj_cristal_final.image_xscale, 1, .2)
    	obj_cristal_final.image_yscale = lerp(obj_cristal_final.image_yscale, 1, .2)
    }
}

if (hp.vida_atual <= 0) {
	layer_sequence_create("Assets_1",0,0,sq_transicao_morreu)
}

