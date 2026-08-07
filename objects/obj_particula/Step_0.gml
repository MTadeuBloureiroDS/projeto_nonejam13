/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
y = clamp(y, y, obj_pilastra.y)
if (y >= obj_pilastra.y) {
	gravity = 0
    image_alpha-= .01
    if (image_alpha <= 0) {
    	instance_destroy(id)
    }
}
