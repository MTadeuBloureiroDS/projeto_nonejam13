if (global.pause) {
	exit;
}
alvo = obj_player
//função de seguir alvo padrão
seguir_alvo = function ()
{
    //pegando o tamanho da camera
    var _cam_W = camera_get_view_width(view_camera[0])
    var _cam_H = camera_get_view_height(view_camera[0])
    
    x = lerp(x,alvo.x,.08);
    y = lerp(y,alvo.y,.08);
    
    //setei variaveis para pegar o x e y da camera
    var _cam_x = x - _cam_W/2
    var _cam_y = y - _cam_H/2
    
    //impedindo que a camera mostre fora da room
    _cam_x = clamp(_cam_x, -64, room_width - _cam_W + 64)
    _cam_y = clamp(_cam_y, -64, room_height - _cam_H + 64)
    
     //definindo a posiç ão da camera
    camera_set_view_pos(view_camera[0],_cam_x,_cam_y)
}

alvo_pro_boss = function()
{
    alvo = Obj_Boss
}
global.Event_bus.subscribe("PODE TACAR PEDRA", alvo_pro_boss)
global.Event_bus.subscribe("PODE TACAR PEDRA2",alvo_pro_boss)