
//movimentando até o player
if (Obj_Boss.image_index >= Obj_Boss.image_number-2) {
    Obj_Boss.image_index = Obj_Boss.image_number-1
    pode_rodar = true
}
if (pode_rodar) {
	var _dir = point_direction(x,y,alvo_x,alvo_y)
   x += lengthdir_x(velocidade, _dir)
   y += lengthdir_y(velocidade,_dir)
   
   if (point_distance(x,y,alvo_x,alvo_y) <= 4) {
       instance_create_layer(x,y, "Boss",obj_cristal_Perma)
       instance_destroy(id)
   }else {
   	if (place_meeting(x,y,obj_player)) {
           instance_create_layer(x,y, "Boss",obj_cristal_Perma)
           instance_destroy(id)
       }
   }
}
