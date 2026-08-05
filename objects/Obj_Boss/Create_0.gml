
hp = new HearthComponent(self,1000)
maestro = new BossMaestro2(self)
introduc = new IntroductionStateComponent(self, game_get_speed(gamespeed_fps) * 5)
idle = new IdleStateComponent(self, game_get_speed(gamespeed_fps),25)
tranc = new TransitionStateComponent(self, game_get_speed(gamespeed_fps))
atk = new AttackBossStateComponent(self)
hp.vida_atual = hp.max_health * .20