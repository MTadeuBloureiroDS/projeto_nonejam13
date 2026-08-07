if (shake_ativo)
{
    // Progresso de 1 até 0
    var intensidade = shake_timer / shake_duracao;

    // Shake vai ficando mais fraco
    shake_forca = shake_forca_inicial * intensidade;

    // Offset aleatório
    var shake_x = random_range(-shake_forca, shake_forca);
    var shake_y = random_range(-shake_forca, shake_forca);

    // Posição atual da câmera
    var cam = view_camera[0];

    var cam_x = camera_get_view_x(cam);
    var cam_y = camera_get_view_y(cam);

    // Aplica o shake
    camera_set_view_pos(
        cam,
        cam_x + shake_x,
        cam_y + shake_y
    );

    shake_timer--;

    if (shake_timer <= 0)
    {
        shake_ativo = false;
        shake_forca = 0;
    }
}

if (pode_mover) {
	obj_player.x = lerp(obj_player.x,obj_player.destino_x,.2)
	obj_player.y = lerp(obj_player.y,obj_player.destino_y,.2)
    if (point_distance(obj_player.x, obj_player.y, obj_player.destino_x,obj_player.destino_y) <=8) {
        obj_player.x = obj_player.destino_x
        obj_player.y = obj_player.destino_y
    	pode_mover = false
    }
}