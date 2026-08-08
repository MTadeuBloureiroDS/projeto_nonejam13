if (!pode_desenhar && instance_exists(Obj_Boss)) {
    global.Pilastras_Quebradas++;
    if (Obj_Boss.hp.vida_atual <= Obj_Boss.hp.max_health * .75 && Obj_Boss.hp.vida_atual > Obj_Boss.hp.max_health * .40) {
        global.Event_bus.emit("PODE TACAR PEDRA",{})
    }else if (Obj_Boss.hp.vida_atual <= Obj_Boss.hp.max_health * .40) {
    	global.Event_bus.emit("PODE TACAR PEDRA2",{})
    }
    pode_desenhar = true
    global.ponto_fraco_existe = false
}
