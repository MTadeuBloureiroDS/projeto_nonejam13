
Final_soterramento = function()
{
    show_message("SOTERRADO, OTARIO!!!!")
    layer_sequence_create("Assets_1",0,0,sq_final_soterrado)
}
global.Event_bus.subscribe("Final_Soterramento", Final_soterramento)

final_monstro = function()
{
    show_message("VOCE MATOU O BOSS")
    layer_sequence_create("Assets_1",0,0,sq_final_corrupcao_1)
}
global.Event_bus.subscribe("VIDA ACABOU", final_monstro)

final_transformacao = function()
{
    show_message("SE TRANSFORMOU")
    layer_sequence_create("Assets_1",0,0,sq_final_transformacao)
}
global.Event_bus.subscribe("SE TRANSFORME", final_transformacao)

final_morto = function()
{
    show_message("VOCE MORREU")
    layer_sequence_create("Assets_1",0,0,sq_final_transformacao_FAIL)
}
global.Event_bus.subscribe("MORRA", final_morto)

final_pacifista = function()
{
    show_message("VOCE É INCRIVEL")
    layer_sequence_create("Assets_1",0,0,sq_final_pacifista)
}
global.Event_bus.subscribe("PACIFISTA", final_pacifista)