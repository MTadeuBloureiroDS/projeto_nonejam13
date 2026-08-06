//

show_debug_message("HP BOSS :" + string(hp.vida_atual))
if (!ta_cutscene) {
    maestro.step()
    introduc.step()
    idle.step()
    tranc.Step()
    atk.step()
}

if (hp.vida_atual <= hp.max_health * .75 && hp.vida_atual > hp.max_health * .40 && !pode_valida_70) {
	global.Event_bus.emit("Vida abaixo 75%",{})
}else if (hp.vida_atual <= hp.max_health * .40 && pode_valida_40) {
	global.Event_bus.emit("Vida abaixo 40%",{})
}else if (hp.vida_atual <= hp.max_health * .20 && pode_valida_20) {
	global.Event_bus.emit("Vida abaixo 20%",{})
}