if (!pode_desenhar) {
    if (Obj_Boss.hp.vida_atual <= Obj_Boss.hp.max_health * .75 && Obj_Boss.hp.vida_atual > Obj_Boss.hp.max_health * .40) {
        global.Event_bus.emit("PODE TACAR PEDRA2",{})
    }else if (Obj_Boss.hp.vida_atual <= Obj_Boss.hp.max_health * .40) {
    	global.Event_bus.emit("PODE TACAR PEDRA2",{})
    }

    show_message("AAAA")
    pode_desenhar = true
    global.ponto_fraco_existe = false
}
