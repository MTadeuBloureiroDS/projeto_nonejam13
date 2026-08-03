/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
show_debug_message("VIDA DO PLAYER: " + string(hp.vida_atual))
//chamando o step do componente
mv.step()
inpts.step()
dash.step()
atk.step()
hp.step()
show_debug_message(hp.vida_atual)

mv.set_speed(inpts.set_inputs())
