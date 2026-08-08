layer_sequence_create("Assets_1",0,0,sq_transicao_sair)
global.Pilastras_Quebradas = 0
global.fragmestos_pegos = 0
global.ponto_fraco_existe = false
global.criou_especial = false
global.pacifista = 0
global.pacifista_flag = false
global.destino = rm_menu
layer_sequence_destroy(sq_final_corrupcao_1)
layer_sequence_destroy(sq_final_pacifista)
layer_sequence_destroy(sq_final_soterrado)
layer_sequence_destroy(sq_final_soterrado_pt2)
layer_sequence_destroy(sq_final_transformacao)
layer_sequence_destroy(sq_final_transformacao_FAIL)

if (instance_exists(obj_player)) {
	instance_destroy(obj_player)
}
