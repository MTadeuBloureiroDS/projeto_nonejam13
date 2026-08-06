if (global.pause) {
	exit;
}
x = lerp(x,valor_rand , .2)

if (y  >= limite) {
    y = limite
	gravity = 0
    vspeed = 0
}

if (point_distance(x,y,obj_player.x, obj_player.y)<= 32) {
    	image_index = 1
    	image_xscale = lerp(image_xscale, 1.15, .2)
    	image_yscale = lerp(image_yscale, 1.15, .2)
        
        if (keyboard_check_released(ord("E"))) {
            instance_destroy(id)
        }
        
    }else {
    	image_index = 0
        image_xscale = lerp(image_xscale, 1, .2)
    	image_yscale = lerp(image_yscale, 1, .2)
    }