// Auto-generated stubs for each available event.

function camera_vai_para_o_boss()
{
    global.Event_bus.emit("camera_para_boss", {
        valor : "camera_boss"
    })
}



function tremendo_a_tela()
{
     global.Event_bus.emit("tremendo_tela", {
        valor : "tremendo"
    })
}



function invocando_particulas()
{
    global.Event_bus.emit("Invoca_particula", {
        valor : "particula"
    })
}


function muda_de_room()
{
    global.Event_bus.emit("muda_room", {
        valor : "muda_room"
    })
}

function dando_movimento_pro_player()
{
    global.Event_bus.emit("dando_movimento_player", {
        valor : "inputs_back"
    })
}

function abrindo_porta()
{
    global.Event_bus.emit("abrindo_porta", {
        valor : "porta"
    })
}

function camera_vai_pro_player()
{
    global.Event_bus.emit("camera_pro_player", {
        valor : "camera_player"
    })
}

function boss_morrendo()
{
    global.Event_bus.emit("boss_morre", {
        valor : "boss_morre"
    })
}



function tirando_movimento_de_ambos()
{
    global.Event_bus.emit("tirando_movimento", {
        valor : "tirando_move"
    })
}



function movendo_player_para_centro()
{
    global.Event_bus.emit("player_pro_centro", {
        valor : "player_centro"
    })
}


function transformacao()
{
    global.Event_bus.emit("transformando", {
        valor : "transformacao"
    })
}



function player_vira_pedra()
{
    global.Event_bus.emit("vira_pedra", {
        valor : "vira_pedra"
    })
}



function indo_pro_menu()
{
    instance_destroy(obj_gerenciador_finais)
    instance_destroy(obj_gerenciador_final_pilastra)
    instance_destroy(obj_transicoes)
    instance_destroy(obj_saida)
    instance_destroy(obj_camera)
    instance_destroy(obj_player)
    layer_sequence_destroy(sq_final_corrupcao_1)
    layer_sequence_destroy(sq_final_pacifista)
    layer_sequence_destroy(sq_final_soterrado)
    layer_sequence_destroy(sq_final_soterrado_pt2)
    layer_sequence_destroy(sq_final_transformacao)
    layer_sequence_destroy(sq_final_transformacao_FAIL)
    
    game_restart()
}