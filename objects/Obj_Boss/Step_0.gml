

if (!ta_cutscene) {
    maestro.step()
    introduc.step()
    idle.step()
    tranc.Step()
    atk.step()
}

if (hp.vida_atual <= hp.max_health * .75 && hp.vida_atual > hp.max_health * .40 && !pode_valida_70) {
	show_message("TESTE TESTE 124")
    global.Event_bus.emit("Vida abaixo 75%",{})
    pode_valida_70 = true
}else if (hp.vida_atual <= hp.max_health * .40 && !pode_valida_40) {
	global.Event_bus.emit("Vida abaixo 40%",{})
    pode_valida_40 = true
    show_message("HAHAHAHA")
}else if (hp.vida_atual <= hp.max_health * .20 && !pode_valida_20) {
	global.Event_bus.emit("Vida abaixo 20%",{})
    pode_valida_20 = true
}

if (hp.vida_atual <= 0 && !pode_valida_0) {
	global.Event_bus.emit("VIDA ACABOU",{})
    pode_valida_0 = true
    maestro.Estado_atual = "idle"
    ta_cutscene = true
}

show_debug_message("PILASTRAS" + string(global.Pilastras_Quebradas))
if (global.Pilastras_Quebradas == 2) {
    ta_cutscene = true
    obj_player.ta_cutscene = true
}

if (hp.vida_atual == hp.max_health) {
	global.pacifista--;
    if (global.pacifista <= 0 && global.pacifista_flag == true) {
    	global.pacifista = 0
        global.Event_bus.emit("PACIFISTA",{})
        global.pacifista_flag = false
    }
}


if (sprite_index == spr_boss_morte) {
        if (Obj_Boss.image_index >= Obj_Boss.image_number-1) {
        Obj_Boss.image_speed = 0
        Obj_Boss.image_index= Obj_Boss.image_number -1
        instance_destroy(id)
        obj_camera.alvo = obj_cristal_final
        
        alvo = obj_cristal_final
    }
}