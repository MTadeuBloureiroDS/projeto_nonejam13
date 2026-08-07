Final_soterramento = function()
{
    show_message("SOTERRADO, OTARIO!!!!")
    layer_sequence_create("Assets_1",0,0,sq_final_soterrado)
}
global.Event_bus.subscribe("Final_Soterramento", Final_soterramento)