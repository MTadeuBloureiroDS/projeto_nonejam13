tempo = game_get_speed(gamespeed_fps)*3
timer = 0;
posso_rodar = false

ativa_timer = function()
{
    timer = tempo
    posso_rodar = true
}

global.Event_bus.subscribe("PODE TACAR PEDRA2", ativa_timer)

y_desenho = 0

