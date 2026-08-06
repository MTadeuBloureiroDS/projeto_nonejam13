layer_sequence_create("Assets_1",0,0,sq_transicao_sair)
global.Pilastras_Quebradas = 0
global.fragmestos_pegos = 0
global.ponto_fraco_existe = false
global.criou_especial = false
global.pacifista = 0
global.pacifista_flag = false
global.destino = rm_menu

if (instance_exists(obj_player)) {
	instance_destroy(obj_player)
}
