/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

draw_self()
var _comprimento = sprite_get_width(sprite_index) * image_xscale
var _ponta_x = x + lengthdir_x(_comprimento,image_angle)
var _ponta_y = y + lengthdir_y(_comprimento,image_angle)
draw_circle(_ponta_x,_ponta_y,4,false)