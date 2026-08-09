
x = meu_pai.x + offset_x
y = meu_pai.y + offset_y 

var _qtd = instance_place_list(x,y,itens_que_pode_dar_dano, lista_colisoes, 0)


//checar se quem eu colidi não esta na lista
for (var i = 0; i < _qtd; i++) {
	//salvando o cara atual
    var _outro = lista_colisoes[| i]
    //checando se esse caba não ta na lista de expurgados
    if (ds_list_find_index(lista_atacados, _outro) == -1) {
        ///adicionei na lista
        if (_outro != meu_pai) {
        	ds_list_add(lista_atacados,_outro)
            _outro.hp.dano(dano)
            if (instance_exists(Obj_Boss)) {
            	if (Obj_Boss.maestro.Estado_atual == "introducao") {
                    global.Event_bus.emit("devolucao_idle",{})
                }
            }
            
        }
    }
}


global.Event_bus.subscribe("acabou_ataque", destroi)
ds_list_clear(lista_colisoes)