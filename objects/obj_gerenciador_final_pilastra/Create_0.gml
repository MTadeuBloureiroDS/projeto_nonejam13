//========================================
// Screen Shake
//========================================

shake_ativo = false;

shake_timer = 0;
shake_duracao = 0;

shake_forca = 0;
shake_forca_inicial = 0;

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
    }
}
global.Event_bus.subscribe("camera_para_boss", estados_animacao)
global.Event_bus.subscribe("tremendo_tela", estados_animacao)
global.Event_bus.subscribe("Invoca_particula", estados_animacao)
global.Event_bus.subscribe("muda_room", estados_animacao)
global.Event_bus.subscribe("dando_movimento_player", estados_animacao)
global.Event_bus.subscribe("abrindo_porta", estados_animacao)
global.Event_bus.subscribe("camera_pro_player", estados_animacao)