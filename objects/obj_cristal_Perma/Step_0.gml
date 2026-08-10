hp.step()
if (global.pause) {
	exit;
}
if (hp.vida_atual <= 0) {
    for (var i = 0; i < ds_list_size(global.cristais); i++) {
    	if (global.cristais[| i] == id) {
            global.Event_bus.emit("acabou_laser",{})
            ds_list_delete(global.cristais,i)
            instance_destroy(id)
        }
    }
}
show_debug_message(ds_list_size(global.cristais))
if (ds_list_size(global.cristais) > limite) {
    var _velho = global.cristais[| 0]
    instance_destroy(_velho)
    ds_list_delete(global.cristais, 0)
}