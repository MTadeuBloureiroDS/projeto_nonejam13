
hp = new HearthComponent(self,1000)
maestro = new BossMaestro2(self)
introduc = new IntroductionStateComponent(self, game_get_speed(gamespeed_fps) * 5)
idle = new IdleStateComponent(self, game_get_speed(gamespeed_fps),25)
tranc = new TransitionStateComponent(self, game_get_speed(gamespeed_fps))
atk = new AttackBossStateComponent(self)
spc = new scr_AttackSpecialComponent(self)
spc2 = new scr_AttackSpecial2Component(self)
ta_cutscene = false
ta_cutscene_func = function()
{
    ta_cutscene = true
}
global.Event_bus.subscribe("PODE TACAR PEDRA", ta_cutscene_func)
global.Event_bus.subscribe("PODE TACAR PEDRA2", ta_cutscene_func)
pode_valida_70 = false
pode_valida_40 = false
pode_valida_20 = false
pode_valida_0 = false
timer_pisca = 0
tempo_pisca = 8