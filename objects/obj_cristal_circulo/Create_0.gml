/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
if (Obj_Boss.maestro.Estado_atual == "ataque") {
	global.Event_bus.emit("Atacou?",{})
}


raio = 0;
velocidade = 3;
espessura = 8
espessura_max = 32
crescimento_espessura = .3

raio_max = room_width

