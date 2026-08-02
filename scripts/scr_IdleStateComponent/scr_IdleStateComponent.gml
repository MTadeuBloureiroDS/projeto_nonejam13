function IdleStateComponent(_owner, _tempo_mudar,_chance_ataque) constructor {
    owner = _owner
    
    //randomizando
    randomise();
    
    //fazendo as variaveis de timer, chance, e random
    tempo_mudar = _tempo_mudar
    timer_mudar = 1
    chance_ataque = _chance_ataque
    
    //fazendo o método do subscribe
    ativar_estado
}