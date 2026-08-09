if (room == rm_lado_de_fora && flag) {
	libera_saida = true
    destino = Room1
    flag = false
}

if (libera_saida) {
	image_speed = 1
    if (image_index >= image_number-1) {
    	image_speed = 0
        image_index = image_number-1
    }
}
