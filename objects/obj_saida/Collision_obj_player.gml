if (libera_saida) {
	global.destino = destino
    global.Event_bus.emit("pode mudar de room", {})
    libera_saida = false
}