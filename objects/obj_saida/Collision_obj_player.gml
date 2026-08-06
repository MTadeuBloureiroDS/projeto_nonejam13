if (libera_saida) {
    
	if (destino == rm_menu) {
    	indo_pro_menu()
    }
    global.Event_bus.emit("pode mudar de room", {})
    libera_saida = false
}