
nivel = 1;

timer = game_get_speed(gamespeed_fps) * 5;

lock_in_player = true;

alvo = obj_player;

alvo_x = 0;
alvo_y = 0;

cristal_de_origem = noone;

image_xscale = 0;
pode_crescer = true

ataque_cooldown = 8

ataque_timer = 0
pode_rodar = false
 Obj_Boss.image_speed = 1

destroi_laser = function()
{
    if (instance_exists(Obj_Boss)) {
    	 if (Obj_Boss.maestro.Estado_atual == "ataque") {
    	   global.Event_bus.emit("Atacou?",{})
        }
    }
    with (obj_cristal_Perma) {
    	usado = false
    }
    instance_destroy(obj_ataque_laser)
}
global.Event_bus.subscribe("acabou_laser",destroi_laser)