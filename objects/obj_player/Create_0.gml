/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
//chamando os components

sprites = [
    [spr_player_idle_direita,spr_player_idle_cima,spr_player_idle_esquerda, spr_player_idle_baixo],
    [spr_player_run_direita,spr_player_run_cima,spr_player_run_esquerda, spr_player_run_baixo],
    [spr_player_ataque_direita,spr_player_ataque_cima,spr_player_ataque_esquerda, spr_player_ataque_baixo],
    [spr_player_dodge_direita,spr_player_dodge_cima,spr_player_dodge_esquerda, spr_player_dodge_baixo]
]

estado = 0
face = 0
destino_x = 0
destino_y = 0
mv = new SetSpeedComponent(self, .15, obj_chao)
inpts = new InputsPlayerComponent(self, 8)
dash = new DashComponent(self, inpts.max_speed)
hp = new HearthComponent(self, 6)
atk = new AtaqueComponent(self, game_get_speed(gamespeed_fps) /4, 50)
ta_cutscene = false
ta_cutscene_func = function()
{
    ta_cutscene = true
}
global.Event_bus.subscribe("PODE TACAR PEDRA", ta_cutscene_func)
global.Event_bus.subscribe("PODE TACAR PEDRA2", ta_cutscene_func)

comecei_atacar = function()
{
    atk.ataquei = true
    atk.instancia = instance_create_layer(x,y,"instances", obj_dano)
    atk.instancia.meu_pai = id
    atk.instancia.dano = atk.dano
    atk.instancia.minha_dir = inpts.move_dir
    atk.timer_atk = 0
    
}
global.Event_bus.subscribe("ataquei", comecei_atacar)