/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
if (!colidiu_boss) {
	colidiu_boss = true
    other.hp.dano(Obj_Boss.hp.max_health * .10)
    obj_player.ta_cutscene = false
    Obj_Boss.ta_cutscene = false
    obj_camera.alvo = obj_player
    global.Event_bus.emit("Atacou?",{})
    depth = 10
}