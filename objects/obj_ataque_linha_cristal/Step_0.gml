//primeiramente
//setando o estado de seguir o player
if (pode_atacar = false) {
	//mirando para o player
    alvo_x = obj_player.x + obj_player.mv.velh * 8;
    alvo_y = obj_player.y + obj_player.mv.velv * 8;
    var _dir = point_direction(x,y,alvo_x,alvo_y)
    image_angle = _dir
    show_debug_message(timer_mira)
    timer_mira--;
    if (timer_mira <= 0) {
    	pode_atacar = true
        timer_mira = tempo_mira
        show_message("ACABOU")
    }
}else {
    
    velocidade += 3
    alcance += velocidade
    fim_x = x + lengthdir_x(alcance,image_angle)
    fim_y = y + lengthdir_y(alcance,image_angle)
    

    
    if (alcance - ultimo_espinho >= 16) {
    	ultimo_espinho += 16
        var px = x + lengthdir_x(ultimo_espinho, image_angle)
        var py = y+ lengthdir_y(ultimo_espinho, image_angle)
        escala += incremento
        
        var _espinho = instance_create_layer(px,py,"Boss",obj_cristal_especial)
        _espinho.image_xscale = escala
        _espinho.image_yscale = escala
        
        incremento+=.001
    }
    with (obj_cristal_especial) {
        if (place_meeting(x,y, obj_chao)) {
            if (pode_contar = false) {
                timer = tempo
                pode_contar = true;
            }
            
        }
    } 

}