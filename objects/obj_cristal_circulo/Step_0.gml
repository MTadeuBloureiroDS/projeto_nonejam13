/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
if (global.pause) {
	exit;
}
if (Obj_Boss.maestro.Estado_atual == "especial") {
    	instance_destroy(id)
}
raio += velocidade

espessura = min(
    espessura + crescimento_espessura,
    espessura_max
)

var _dist = point_distance(
    x,
    y,
    obj_player.x,
    obj_player.y
);

if (abs(_dist - raio) <= espessura) {
	obj_player.hp.dano(1)
    if (obj_player.inpts.max_speed == obj_player.inpts.max_speed_base && obj_player.hp.invuneravel_flag = false) {
	   obj_player.hp.invuneravel(game_get_speed(gamespeed_fps)*1.5)
    }
}

if (raio >= raio_max) {
	instance_destroy(id)
}