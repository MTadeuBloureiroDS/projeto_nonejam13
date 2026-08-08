//========================================
// Screen Shake
//========================================

shake_ativo = false;

shake_timer = 0;
shake_duracao = 0;

shake_forca = 0;
shake_forca_inicial = 0;

pode_mover = false
alvo = Obj_Boss

estados_animacao = function(_valor)
{
    switch (_valor.valor) {
    	case "camera_boss":
                obj_camera.alvo = Obj_Boss
            
            break;
        case "tremendo":
                shake_ativo = true;
                shake_duracao = 45;
                shake_timer = shake_duracao;
                shake_forca_inicial = 12;
                shake_forca = shake_forca_inicial;
            break;
        case "particula":
                repeat (25) {
                	instance_create_depth(irandom_range(96, room_width - 96),irandom_range(-64, 16),100,obj_particula)
                }
            
            break;
        case "muda_room":
                show_message("MUDOU DE ROOM LEGAL!")
                room_goto(rm_final)
            
            break;
        case "inputs_back":
                obj_player.ta_cutscene = false
            
            break;
        case "porta":
                show_message("AGORA VOCE PODE SAIR DAQUI!")
            obj_saida.libera_saida = true
            obj_camera.alvo = obj_saida
            
            break;
        case "camera_player":
                show_message("AGORA VOCE TEM A CAMERA")
                obj_camera.alvo = obj_player
            break;
        case "boss_morre":
                show_message("O BOSS MORREU")
                instance_destroy(Obj_Boss)
                obj_camera.alvo = obj_cristal_final
                alvo = obj_cristal_final
            break;
        case "tirando_move":
                obj_player.ta_cutscene = true
            if (instance_exists(Obj_Boss)) {
            	Obj_Boss.ta_cutscene = true
            }
            break;
        case "transformacao":
                obj_player.sprite_index = spr_boss_provisorio
            break;
        case "player_centro":
                pode_mover = true
            break;
        case "vira_pedra":
                obj_player.sprite_index = spr_player_pedra
            break;
    }
}

global.Event_bus.subscribe("camera_para_boss", estados_animacao)
global.Event_bus.subscribe("tremendo_tela", estados_animacao)
global.Event_bus.subscribe("Invoca_particula", estados_animacao)
global.Event_bus.subscribe("muda_room", estados_animacao)
global.Event_bus.subscribe("dando_movimento_player", estados_animacao)
global.Event_bus.subscribe("abrindo_porta", estados_animacao)
global.Event_bus.subscribe("camera_pro_player", estados_animacao)
global.Event_bus.subscribe("boss_morre", estados_animacao)
global.Event_bus.subscribe("tirando_movimento", estados_animacao)
global.Event_bus.subscribe("player_pro_centro", estados_animacao)
global.Event_bus.subscribe("transformando", estados_animacao)
global.Event_bus.subscribe("vira_pedra", estados_animacao)

limpar_eventos = function()
{
    global.Event_bus.unsubscribe("camera_para_boss", estados_animacao);
    global.Event_bus.unsubscribe("tremendo_tela", estados_animacao);
    global.Event_bus.unsubscribe("Invoca_particula", estados_animacao);
    global.Event_bus.unsubscribe("muda_room", estados_animacao);
    global.Event_bus.unsubscribe("dando_movimento_player", estados_animacao);
    global.Event_bus.unsubscribe("abrindo_porta", estados_animacao);
    global.Event_bus.unsubscribe("camera_pro_player", estados_animacao);
    global.Event_bus.unsubscribe("boss_morre", estados_animacao);
    global.Event_bus.unsubscribe("tirando_movimento", estados_animacao);
    global.Event_bus.unsubscribe("player_pro_centro", estados_animacao);
    global.Event_bus.unsubscribe("transformando", estados_animacao);
    global.Event_bus.unsubscribe("vira_pedra", estados_animacao);
};