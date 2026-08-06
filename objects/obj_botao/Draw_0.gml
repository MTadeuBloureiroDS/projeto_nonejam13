draw_self()
draw_set_halign(1)
draw_set_valign(1)

draw_set_font(fnt_dodics)
draw_text_transformed(x,y,texto,.25,.25,0)

draw_set_halign(-1)
draw_set_valign(-1)
if (position_meeting(mouse_x, mouse_y, id))
{
    // mouse está em cima deste objeto
    image_xscale = lerp(image_xscale, xscale + .20,.2)
    image_yscale = lerp(image_yscale, yscale + .20,.2)
    if (mouse_check_button_released(mb_left)) {
    	global.destino = destino
        if (texto == "Sair") {
        	game_end()
        }else if (texto == "Voltar para Menu") {
        	global.pause = falses
        }
        global.Event_bus.emit("pode mudar de room", {})
    }
}else {
	image_xscale = lerp(image_xscale,xscale,.1)
	image_yscale = lerp(image_yscale,yscale,.1)
}

