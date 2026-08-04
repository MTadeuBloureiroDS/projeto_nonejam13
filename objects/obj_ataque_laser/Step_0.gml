//setando onde o player ta
timer--;
if (lock_in_player) {
	alvo_x = obj_player.x - obj_player.mv.velh * 6; 
    alvo_y = obj_player.y - obj_player.mv.velv * 6;
    
    var _dist = point_distance(x,y,alvo_x,alvo_y)
    var _dir = point_direction(x,y,alvo_x,alvo_y)
    
    image_xscale += .5;
    image_angle = _dir
    
}else {
    image_angle = point_direction(
    x, y,
    alvo_x,
    alvo_y
);
	image_xscale += nivel
    
}
var lista = ds_list_create()
var _linha_colisao = collision_line_list(x,y,alvo_x,alvo_y,obj_cristal_Perma,false,true,lista,false)

if (_linha_colisao != noone)
{
    for (var i = 0; i < _linha_colisao; i++)
    {
        var cristal = lista[| i];
    
        if (cristal == cristal_de_origem)
            continue;
    
        cristal.reflete_laser(nivel);
        break;
    }
}

if (timer <= 0) {
    image_xscale -= 5;
    if (image_xscale<= 0) {
        show_message("PLAU")
        global.Event_bus.emit("Atacou?",{})
        instance_destroy(id)
    }
}
