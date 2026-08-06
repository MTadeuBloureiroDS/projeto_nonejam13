/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
show_message("PLAYER DESTRUIDO: " + string(id) + " ROOM: " + string(room))
show_message("PLAYER DESTRUIDO: " + string(dash))
global.Event_bus.unsubscribe("ataquei", comecei_atacar)