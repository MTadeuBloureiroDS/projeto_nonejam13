if (global.pause) {
	exit;
}
/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
if (colidiu_pedra) {
	image_angle = lerp(image_angle, -60, .2)
}

if (colidiu_boss) {
	image_index = 1
    if (!invocou) {
        instance_create_depth(x + (sprite_width + sin(get_timer() / 10000) * 100) * !sign(x - Obj_Boss.x),y - sprite_height / 2,100, obj_particula)
        repete++
        if (repete == 15) {
        	invocou = true
        }
    }
    
    
}