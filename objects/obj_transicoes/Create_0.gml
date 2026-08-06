criando_sequence = function()
{
    if (global.pause) {
	exit;
    }
    layer_sequence_create("Assets_1", 0, 0,sq_transicao_entrar)
    if (instance_exists(obj_player)) {
        obj_player.mv.velh = 0
        obj_player.mv.velv = 0
    }
}
global.Event_bus.subscribe("pode mudar de room",criando_sequence)