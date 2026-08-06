/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
timer = 0
tempo = game_get_speed(gamespeed_fps)*2
pode_contar = false

pode_comecar = function()
{
    timer = tempo
    pode_contar = true
}
global.Event_bus.subscribe("Bateu Parede", pode_comecar)

escala = 1
incremento = 0