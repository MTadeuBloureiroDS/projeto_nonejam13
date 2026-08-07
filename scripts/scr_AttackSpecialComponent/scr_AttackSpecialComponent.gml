function scr_AttackSpecialComponent(_owner) constructor{
    owner = _owner
    
    //criando o ataque especial
    criar_ataque = function()
    {
        if (!global.criou_especial) {
            show_message("AAAAA")
            instance_create_layer(owner.x,owner.y, "Boss", obj_ataque_linha_cristal)
            global.criou_especial = true
        }
    }
    global.Event_bus.subscribe("mensagem_especial",criar_ataque)

}
global.ponto_fraco_existe = false
global.criou_especial = false