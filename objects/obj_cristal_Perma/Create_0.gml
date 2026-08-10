
rand = irandom_range(1,3)
if (instance_exists(Obj_Boss)) {
	if (Obj_Boss.maestro.Estado_atual == "ataque") {
	   global.Event_bus.emit("Atacou?",{})
    }
}


limite = 3;
ds_list_add(global.cristais, id);
usado = false;
hp = new HearthComponent(self,20);

reflete_laser = function(_nivel)
{
    usado = true;

    var raio_reflexao = 300;

    var menor_dist = raio_reflexao;
    var proximo = noone;

    // Procurando o cristal mais próximo
    for (var i = 0; i < ds_list_size(global.cristais); i++)
    {
        var c = global.cristais[| i];

        if (!instance_exists(c))
            continue;

        if (c == id)
            continue;

        if (c.usado)
            continue;

        var d = point_distance(x, y, c.x, c.y);

        if (d < menor_dist)
        {
            menor_dist = d;
            proximo = c;
        }
    }

    var novo = instance_create_layer(id.x, id.y, "Boss", obj_ataque_laser);
    var destino = proximo;
    
    var dx;
    var dy;
    var inst;
    
    if (destino != noone)
    {
        inst = destino;
        dx = destino.x;
        dy = destino.y;
    }
    else
        
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    {
        inst = Obj_Boss;
        dx = Obj_Boss.x;
        dy = Obj_Boss.y;
    }
    with (novo)
    {
        lock_in_player = false;
    
        nivel = _nivel + 1;
    
        cristal_de_origem = other.id;
    
        alvo = inst;
    
        alvo_x = dx;
        alvo_y = dy;
    }
}

timer_pisca = 0
tempo_pisca = 8