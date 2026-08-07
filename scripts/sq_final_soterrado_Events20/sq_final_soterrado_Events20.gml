// Auto-generated stubs for each available event.

function camera_vai_para_o_boss()
{
    global.Event_bus.emit("camera_para_boss", {
        valor : "camera_boss"
    })
}



function tremendo_a_tela()
{
     global.Event_bus.emit("tremendo_tela", {
        valor : "tremendo"
    })
}



function invocando_particulas()
{
    global.Event_bus.emit("Invoca_particula", {
        valor : "particula"
    })
}


function muda_de_room()
{
    global.Event_bus.emit("muda_room", {
        valor : "muda_room"
    })
}

function dando_movimento_pro_player()
{
    global.Event_bus.emit("dando_movimento_player", {
        valor : "inputs_back"
    })
}

function abrindo_porta()
{
    global.Event_bus.emit("abrindo_porta", {
        valor : "porta"
    })
}

function camera_vai_pro_player()
{
    global.Event_bus.emit("camera_pro_player", {
        valor : "camera_player"
    })
}