
if (room != rm_menu) {
	desenha_coracao(20, 40)
    draw_sprite(spr_fragmento_de_cristal,1,20, 80)
    draw_set_font(fnt_dodics)
    draw_text_ext_transformed(40,70,global.fragmestos_pegos, 20,1000,.25,.25,0)
    draw_set_font(-1)
}