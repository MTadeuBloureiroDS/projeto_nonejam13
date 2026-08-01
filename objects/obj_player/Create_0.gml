/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

//chamando os components
mv = new SetSpeedComponent(self, .15, obj_chao)
inpts = new InputsPlayerComponent(self, 16)
dash = new DashComponent(self, inpts.max_speed)
hp = new HearthComponent(self, 6)
atk = new AtaqueComponent(self, game_get_speed(gamespeed_fps) /4, 12)
