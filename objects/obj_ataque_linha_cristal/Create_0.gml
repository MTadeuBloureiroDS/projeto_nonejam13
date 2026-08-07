//estados
enum estadosAtaque
{
    MIRANDO,
    DISPARANDO,
}


velocidade = 2 //crescer com o tempo
fim_x = x
fim_y = y
alvo_x = 0
alvo_y = 0
alcance = 0

pode_atacar = false
tempo_mira = game_get_speed(gamespeed_fps)*5
timer_mira = tempo_mira

ultimo_espinho = 0

estado = estadosAtaque.MIRANDO

ponta_x = x;
ponta_y = y;
incremento = .25
atirou = false