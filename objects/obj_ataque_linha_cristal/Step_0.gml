//primeiramente
//setando o estado de seguir o player

if (pode_atacar == false) {
	//mirando para o player
    Obj_Boss.sprite_index = spr_boss_ataque_especial
    if (Obj_Boss.image_index == 4) {
    	Obj_Boss.image_index = 4
        Obj_Boss.image_speed = 0
    }
    alvo_x = obj_player.x + obj_player.mv.velh * 8;
    alvo_y = obj_player.y + obj_player.mv.velv * 8;
    var _dir = point_direction(x,y,alvo_x,alvo_y)
    image_angle = _dir
    show_debug_message(timer_mira)
    Obj_Boss.maestro.Estado_atual = "especial1"
    timer_mira--;
    if (timer_mira <= 0) {
    	pode_atacar = true
        timer_mira = tempo_mira
    }
}else {
// Cresce
Obj_Boss.image_speed = 1
if (Obj_Boss.image_index == 7) {
    Obj_Boss.image_index = 7
    pode_rodar = true
}
if (pode_rodar) {
    velocidade += 1;
alcance += velocidade;

ponta_x = x + lengthdir_x(alcance, image_angle);
ponta_y = y + lengthdir_y(alcance, image_angle);

// A cada 32 pixels cria um espinho
if (alcance - ultimo_espinho >= 32)
{
    ultimo_espinho += 24;

    //-----------------------------------------
    // Posição do espinho
    //-----------------------------------------

    var px = x + lengthdir_x(ultimo_espinho, image_angle);
    var py = y + lengthdir_y(ultimo_espinho, image_angle);

    //-----------------------------------------
    // Bateu na parede?
    //-----------------------------------------

    var parede = instance_position(px, py, obj_chao);

    if (parede != noone)
    {
        if (!global.ponto_fraco_existe)
        {
            var margem = 2;

        var fx = px;   
        var fy = py;
        
        var ang = image_angle mod 360;
        
        if (ang >= 315 || ang < 45)
        {
            // Direita
            fx += 25;
        }
        else if (ang >= 45 && ang < 135)
        {
            // cima
            fy -= 25;
        }
        else if (ang >= 135 && ang < 225)
        {
            // Esquerda
            fx -= 15;
        }
        else
        {
            // baixo
            fy += 25;
        }
        
        instance_create_layer(
            fx,
            fy,
            "Boss",
            obj_ponto_fraco
        );
            draw_sprite(spr_rachadura,0,fx,fy)   
            global.ponto_fraco_existe = true;
        }
        global.Event_bus.emit("Bateu Parede",{})
        Obj_Boss.image_speed = 1
        pode_atacar = false;
        exit;
    }

    //-----------------------------------------
    // Cria o espinho
    //-----------------------------------------

    
    var espinho = instance_create_layer(
        px,
        py,
        "Boss",
        obj_cristal_especial
    );
    with (espinho) {
        incremento += other.incremento
    	escala += incremento
        image_xscale = escala
        image_yscale = escala

    }
    incremento+=.15
}
}
velocidade += 1;
alcance += velocidade;

ponta_x = x + lengthdir_x(alcance, image_angle);
ponta_y = y + lengthdir_y(alcance, image_angle);

// A cada 32 pixels cria um espinho
if (alcance - ultimo_espinho >= 32)
{
    ultimo_espinho += 24;

    //-----------------------------------------
    // Posição do espinho
    //-----------------------------------------

    var px = x + lengthdir_x(ultimo_espinho, image_angle);
    var py = y + lengthdir_y(ultimo_espinho, image_angle);

    //-----------------------------------------
    // Bateu na parede?
    //-----------------------------------------

    var parede = instance_position(px, py, obj_chao);

    if (parede != noone)
    {
        if (!global.ponto_fraco_existe)
        {
            var margem = 2;

        var fx = px;   
        var fy = py;
        
        var ang = image_angle mod 360;
        
        if (ang >= 315 || ang < 45)
        {
            // Direita
            fx += 25;
        }
        else if (ang >= 45 && ang < 135)
        {
            // cima
            fy -= 25;
        }
        else if (ang >= 135 && ang < 225)
        {
            // Esquerda
            fx -= 15;
        }
        else
        {
            // baixo
            fy += 25;
        }
        
        instance_create_layer(
            fx,
            fy,
            "Boss",
            obj_ponto_fraco
        );
            draw_sprite(spr_rachadura,0,fx,fy)   
            global.ponto_fraco_existe = true;
        }
        global.Event_bus.emit("Bateu Parede",{})
        Obj_Boss.image_speed = 1
        pode_atacar = false;
        exit;
    }

    //-----------------------------------------
    // Cria o espinho
    //-----------------------------------------

    
    var espinho = instance_create_layer(
        px,
        py,
        "Boss",
        obj_cristal_especial
    );
    with (espinho) {
        incremento += other.incremento
    	escala += incremento
        image_xscale = escala
        image_yscale = escala

    }
    incremento+=.15
}
}