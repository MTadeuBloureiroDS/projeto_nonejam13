
limite = 3
ds_list_add(global.cristais, id)
global.Event_bus.emit("Atacou?",{})
pode_refletir = true

hp = new HearthComponent(self,20)

reflete_laser = function(_nivel)
{
    var _nivel_novo = _nivel + 1
    if (pode_refletir) {
        
        //pegando a distancia para outro cristal
        var _menor_dist = 999999;
        var _mais_proximo = noone;
        
        for(var i = 0; i < ds_list_size(global.cristais); i++)
        {
            var c = global.cristais[| i];
            
            if(c == id) continue;
            
            var d = point_distance(x, y, c.x, c.y);
            
            if(d < _menor_dist)
            {
                _menor_dist = d;
                _mais_proximo = c;
            }
        }
        
        
    if (_menor_dist < 150 && _mais_proximo != noone) {
        var _novo_cristal = instance_create_layer(id.x,id.y,"Boss",obj_ataque_laser)
           var destino = _mais_proximo;
           show_message("PLAY")
           with (_novo_cristal)
           {
            lock_in_player = false
               nivel = _nivel_novo;
           
            cristal_de_origem = other.id
           alvo = destino
            alvo_x = destino.x
            alvo_y = destino.y
           }
        pode_refletir = false
        }else {
            
            var _novo_cristal = instance_create_layer(id.x,id.y,"Boss",obj_ataque_laser)
            var destino = _mais_proximo;
           with (_novo_cristal)
           {
            lock_in_player = false
               nivel = _nivel_novo;
           
               image_angle = point_direction(
                   x, y,
                   Obj_Boss.x,
                   Obj_Boss.y
               );
            alvo = Obj_Boss
           }
        pode_refletir = false
        }
    }
}
