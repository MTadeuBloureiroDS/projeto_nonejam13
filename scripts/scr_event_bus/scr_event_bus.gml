// Os recursos de script mudaram para a v2.3.0; veja
// https://help.yoyogames.com/hc/en-us/articles/360005277377 para obter mais informações
function EventBus() constructor
{
    //lista dos ouvintes
    listeners = {}
    
    //método subscribe
    subscribe = function(_event, _callback)
    {
        if (!variable_struct_exists(listeners,_event)) {
        	variable_struct_set(listeners,_event,[])
        }
        
        array_push(listeners[$ _event], _callback)
    }
    
    //método unsubscribe
    unsubscribe = function(_event, _callback)
    {
        if (!variable_struct_exists(listeners,_event)) return;
            
        var _list = listeners[$ _event]
        for (var i = array_length(_list) - 1; i >= 0 ; i--) {
        	if (_list[i] == _callback) {
            	array_delete(_list, i, 1)
                break;
            }
        }
            
        listeners[$ _event] = _list
    }
    
    //função emitt
    emit = function(_event,_data)
    {
        if (!variable_struct_exists(listeners,_event)) return;
            
        var _list = listeners[$ _event]
        for (var i = 0; i < array_length(_list); i++) {
        	_list[i](_data);
        }
    }
}

global.Event_bus = new  EventBus()