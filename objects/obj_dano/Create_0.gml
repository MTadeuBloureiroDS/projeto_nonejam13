
lista_colisoes = ds_list_create()
lista_atacados = ds_list_create()
dano = noone

meu_pai = obj_player
destroi = function()
{
    instance_destroy(id)
}


minha_dir = meu_pai.inpts.move_dir
look_dir = [0,0]
if (minha_dir[1] != 0)
{
    look_dir = [0,sign(minha_dir[1])];
}
else
{
    look_dir = [sign(minha_dir[0]),0];
}


offset_x = look_dir[0] * 20
offset_y = look_dir[1] * 20
itens_que_pode_dar_dano = [obj_teste_dano, Obj_Boss, obj_cristal_Perma]


if (meu_pai.face == 0) {
	image_angle = 0
} else if (meu_pai.face == 1) {
	image_angle = 90
}else if (meu_pai.face == 2) {
	image_angle = 180
}else if (meu_pai.face == 3) {
	image_angle = 270
}