/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
if (global.pause) {
	exit;
}
if (pode_contar) {
	timer--;
    if (timer <= 0) {
        global.Event_bus.emit("devolucao_introducao",{})
        global.criou_especial = false
    	instance_destroy(obj_cristal_especial)
        instance_destroy(obj_ataque_linha_cristal)
    }
}