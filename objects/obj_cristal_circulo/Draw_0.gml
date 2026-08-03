/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor


for (var i = 0; i < 360; i+= 8) {
	var px = x + lengthdir_x(raio,i)
	var py = y + lengthdir_y (raio,i)
    
    draw_sprite_ext(
        spr_espinho,
        0,
        px,
        py,
        espessura/16,
        espessura/16,
        0,
        c_white,
        1
    );
}