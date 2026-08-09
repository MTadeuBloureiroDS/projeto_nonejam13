//========================================
// Atualização do laser
//========================================
if (Obj_Boss.image_index >= Obj_Boss.image_number-2) {
    Obj_Boss.image_index = Obj_Boss.image_number - 1
    pode_rodar = true
}
if (pode_rodar) {
		timer--;

if (Obj_Boss.maestro.Estado_atual == "especial" || !instance_exists(Obj_Boss)) {
    instance_destroy(id)
}

if (!instance_exists(Obj_Boss)) {
	instance_destroy()
}
if (instance_exists(Obj_Boss)) {
	if (Obj_Boss.hp.vida_atual <= 0) {
    	instance_destroy()
    }
}
if (lock_in_player)
{
    alvo_x = obj_player.x - obj_player.mv.velh * 8;
    alvo_y = obj_player.y - obj_player.mv.velv * 8;
    if (pode_crescer) {
        image_angle = point_direction(x, y, alvo_x, alvo_y);
        image_xscale += 1;
    } 
    var comprimento = sprite_get_width(sprite_index) * image_xscale;

    // +8 pixels igual fizemos anteriormente
    var fim_x = x + lengthdir_x(comprimento, image_angle);
    var fim_y = y + lengthdir_y(comprimento, image_angle);
    var _player = collision_line(x,y,fim_x,fim_y,obj_player,false,true)
    if (_player) {
        _player.hp.dano(1);
        if (_player.inpts.max_speed == _player.inpts.max_speed_base && _player.hp.invuneravel_flag = false) {
            _player.hp.invuneravel(game_get_speed(gamespeed_fps)*1.5)
       }
    }
   

}
else
{
    image_angle = point_direction(x, y, alvo_x, alvo_y);
    var ang = point_direction(x, y, alvo_x, alvo_y);
    
    image_angle = ang;
    if (pode_crescer) {
    image_xscale += nivel;
    }
}

//========================================
// Comprimento atual do laser
//========================================

var comprimento = sprite_get_width(sprite_index) * image_xscale;

// +8 pixels igual fizemos anteriormente
var fim_x = x + lengthdir_x(comprimento + 8, image_angle);
var fim_y = y + lengthdir_y(comprimento + 8, image_angle);

//========================================
// Procurando cristais
//========================================

var lista = ds_list_create();

collision_line_list(
    x,
    y,
    fim_x,
    fim_y,
    obj_cristal_Perma,
    false,
    true,
    lista,
    false
);

//========================================
// Escolhe o primeiro cristal válido
//========================================

for (var i = 0; i < ds_list_size(lista); i++)
{
    var cristal = lista[| i];

    if (cristal == cristal_de_origem)
        continue;

    if (cristal.usado)
        continue;

    cristal.reflete_laser(nivel);
    var _dist = point_distance(x,y,cristal.x,cristal.y)
    image_xscale = _dist div sprite_get_width(sprite_index)
    pode_crescer = false
    ds_list_destroy(lista);
    
    
    exit;
}

ds_list_destroy(lista);

//========================================
// Boss
//========================================

if (alvo == Obj_Boss)
{
    if (collision_line(
        x,
        y,
        fim_x,
        fim_y,
        Obj_Boss,
        false,
        true
    ))
    {
        if (ataque_timer == 0) {
        	Obj_Boss.hp.dano(0.5 * nivel);
            ataque_timer = ataque_cooldown
        }
        ataque_timer--;
        var _dist = point_distance(x,y,Obj_Boss.x,Obj_Boss.y)
        image_xscale = _dist / sprite_get_width(sprite_index)
    }
}

//========================================
// Final da vida
//========================================

if (timer <= 0)
{
    image_xscale -= 8;

    if (image_xscale <= 0)
    {
        global.Event_bus.emit("acabou_laser",{})
        Obj_Boss.image_speed = 1
    }
}
}
