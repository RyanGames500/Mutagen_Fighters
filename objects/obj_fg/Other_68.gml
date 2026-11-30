if (async_load[? "type"] != network_type_data) exit;
if (async_load[? "size"] < 4) exit;
var _mg = buffer_peek(async_load[? "buffer"], 0, buffer_u16);
if (_mg == RB_MAGIC_SPEC) {
    if (!is_undefined(espec)) espec.on_async(async_load);
    if (!is_undefined(mirador)) mirador.on_async(async_load);
    exit;
}
if (is_undefined(sesion)) exit;
if (_mg != RB_MAGIC_MULTI) exit;
sesion.transport.on_async(async_load);
