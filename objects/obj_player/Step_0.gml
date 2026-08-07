/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
//chamando o step do componente

show_debug_message("HP PLAYER :" + string(hp.vida_atual))
if (!ta_cutscene) {
	mv.step()
    inpts.step()
    dash.step()
    atk.step()
    hp.step()
    
    mv.set_speed(inpts.set_inputs())
}else {
    mv.velh = 0
    mv.velv = 0
}

