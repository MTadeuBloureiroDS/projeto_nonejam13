if (global.fragmestos_pegos >= 10) {
	global.Event_bus.emit("SE TRANSFORME", {})
    obj_player.destino_x = x
    obj_player.destino_y = y
}else {
	global.Event_bus.emit("MORRA",{})
}