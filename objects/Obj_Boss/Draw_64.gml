var bx = 256;
var by = 268;

var escala = 2.5;

var porcentagem = clamp(hp.vida_atual / hp.max_health, 0, 1);

var barra_largura = 84;
var barra_altura = 3;

var largura_atual = barra_largura * porcentagem;


// Barra azul
draw_sprite_part_ext(
    spr_barra_boss_fundo,
    0,
    0,
    0,
    largura_atual,
    barra_altura,
    bx - (sprite_get_width(spr_barra_boss_fundo) * escala) / 2,
    by - (barra_altura * escala)-15,
    escala,
    escala,
    c_white,
    1
);


// Molde por cima
draw_sprite_ext(
    spr_barra_boss_molde,
    0,
    bx,
    by - 20,
    escala,
    escala,
    0,
    c_white,
    1
);