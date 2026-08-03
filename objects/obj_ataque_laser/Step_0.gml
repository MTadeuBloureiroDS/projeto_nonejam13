//========================================
// Atualização do laser
//========================================

timer--;
show_debug_message("--------------------------------");
show_debug_message(string(alvo_x));
show_debug_message(string(alvo_y));
show_debug_message("--------------------------------");
show_debug_message(string(obj_cristal_Perma.y));
show_debug_message(string(obj_cristal_Perma.x));

if (lock_in_player)
{
    alvo_x = obj_player.x - obj_player.mv.velh * 6;
    alvo_y = obj_player.y - obj_player.mv.velv * 6;

    image_angle = point_direction(x, y, alvo_x, alvo_y);

    image_xscale += 0.5;
}
else
{
    show_debug_message("ALVO X: " + string(alvo_x));
    show_debug_message("ALVO Y: " + string(alvo_y));
    show_debug_message("MEU X: " + string(x));
    show_debug_message("MEU Y: " + string(y));
    image_angle = point_direction(x, y, alvo_x, alvo_y);
    var ang = point_direction(x, y, alvo_x, alvo_y);
    
    show_debug_message("ANGULO: " + string(ang));
    
    image_angle = ang;

    image_xscale += nivel/4;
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

    ds_list_destroy(lista);

    instance_destroy();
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
        Obj_Boss.hp.dano(0.5 * nivel);

        instance_destroy();
        exit;
    }
}

//========================================
// Final da vida
//========================================

if (timer <= 0)
{
    image_xscale -= 5;

    if (image_xscale <= 0)
    {
        instance_destroy();
    }
}