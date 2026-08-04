/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
if (pode_contar) {
	timer--;
    if (timer <= 0) {
    	instance_destroy(obj_cristal_especial)
        instance_destroy(obj_ataque_linha_cristal)
        global.Event_bus.emit("atacou?",{})
    }
}