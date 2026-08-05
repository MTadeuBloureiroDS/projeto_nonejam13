/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
if (!colidiu_boss) {
	colidiu_boss = true
    show_message("ATINGIU")
    other.hp.dano(Obj_Boss.hp.max_health * .20)
}