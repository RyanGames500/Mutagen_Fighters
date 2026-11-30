#macro RB_MAGIC_SPEC    21070
#macro RB_SPEC_HOLA     1
#macro RB_SPEC_DATOS    2
#macro RB_SPEC_NO       3
#macro RB_SPEC_FIN      4
#macro RB_SPEC_MAX      4
#macro RB_SPEC_RETRASO  24
#macro RB_SPEC_POR_PKT  600

function RbSpecServer(_puerto, _version) constructor {
    sock = network_create_socket_ext(network_socket_udp, _puerto);
    ok = (sock >= 0);
    version = _version;
    lista = [];
    pkt = buffer_create(512, buffer_grow, 1);
    finalizado = false;

    static buscar = function(_ip, _port) {
        for (var i = 0; i < array_length(lista); i += 1) {
            if (lista[i].ip == _ip && lista[i].port == _port) return lista[i];
        }
        return undefined;
    }

    static enviar_no = function(_ip, _port, _motivo) {
        buffer_seek(pkt, buffer_seek_start, 0);
        buffer_write(pkt, buffer_u16, RB_MAGIC_SPEC);
        buffer_write(pkt, buffer_u8, RB_SPEC_NO);
        buffer_write(pkt, buffer_u8, _motivo);
        network_send_udp_raw(sock, _ip, _port, pkt, buffer_tell(pkt));
    }

    static on_async = function(_map) {
        if (_map[? "id"] != sock) return;
        if (_map[? "type"] != network_type_data) return;
        if (_map[? "size"] < 11) return;
        var _b = _map[? "buffer"];
        buffer_seek(_b, buffer_seek_start, 0);
        if (buffer_read(_b, buffer_u16) != RB_MAGIC_SPEC) return;
        if (buffer_read(_b, buffer_u8) != RB_SPEC_HOLA) return;
        var _ver = buffer_read(_b, buffer_u32);
        var _tiene = buffer_read(_b, buffer_s32);
        var _ip = _map[? "ip"];
        var _port = _map[? "port"];
        if (_ver != version) { enviar_no(_ip, _port, 1); return; }
        var _e = buscar(_ip, _port);
        if (is_undefined(_e)) {
            if (array_length(lista) >= RB_SPEC_MAX) { enviar_no(_ip, _port, 2); return; }
            _e = { ip : _ip, port : _port, tiene : 0, visto : current_time, enviado : 0 };
            array_push(lista, _e);
        }
        _e.visto = current_time;
        if (_tiene > _e.tiene) _e.tiene = _tiene;
    }

    static update = function(_seed, _entradas, _jugando) {
        if (!ok) return;
        var _now = current_time;
        var _total = _jugando ? array_length(_entradas) : 0;
        for (var i = array_length(lista) - 1; i >= 0; i -= 1) {
            var _e = lista[i];
            if (_now - _e.visto > 5000) { array_delete(lista, i, 1); continue; }
            var _n = clamp(_total - _e.tiene, 0, RB_SPEC_POR_PKT);
            if (_n == 0 && _now - _e.enviado < 250) continue;
            _e.enviado = _now;
            buffer_seek(pkt, buffer_seek_start, 0);
            buffer_write(pkt, buffer_u16, RB_MAGIC_SPEC);
            buffer_write(pkt, buffer_u8, RB_SPEC_DATOS);
            buffer_write(pkt, buffer_u32, _seed);
            buffer_write(pkt, buffer_u8, _jugando ? 1 : 0);
            buffer_write(pkt, buffer_s32, _e.tiene);
            buffer_write(pkt, buffer_u16, _n);
            for (var k = 0; k < _n; k += 1) buffer_write(pkt, buffer_u16, _entradas[_e.tiene + k]);
            network_send_udp_raw(sock, _e.ip, _e.port, pkt, buffer_tell(pkt));
        }
    }

    static cuantos = function() {
        return array_length(lista);
    }

    static fin = function(_motivo, _ganador) {
        if (!ok || finalizado) return;
        finalizado = true;
        buffer_seek(pkt, buffer_seek_start, 0);
        buffer_write(pkt, buffer_u16, RB_MAGIC_SPEC);
        buffer_write(pkt, buffer_u8, RB_SPEC_FIN);
        buffer_write(pkt, buffer_u8, _motivo);
        buffer_write(pkt, buffer_u8, _ganador);
        for (var i = 0; i < array_length(lista); i += 1) {
            repeat (3) network_send_udp_raw(sock, lista[i].ip, lista[i].port, pkt, buffer_tell(pkt));
        }
    }

    static destroy = function() {
        if (sock >= 0) network_destroy(sock);
        sock = -1;
        ok = false;
        if (buffer_exists(pkt)) buffer_delete(pkt);
    }
}

function RbSpecClient(_ip, _port, _version, _puerto_local) constructor {
    sock = -1;
    for (var p = _puerto_local; p < _puerto_local + 8; p += 1) {
        sock = network_create_socket_ext(network_socket_udp, p);
        if (sock >= 0) break;
    }
    ok = (sock >= 0);
    ip = _ip;
    port = _port;
    version = _version;
    seed = -1;
    jugando = false;
    entradas = [];
    al_dia = false;
    terminado = false;
    fin_motivo = 1;
    fin_ganador = 255;
    rechazo = 0;
    ultimo = 0;
    hola_t = 0;
    pkt = buffer_create(16, buffer_fixed, 1);

    static update = function() {
        if (!ok || current_time - hola_t < 33) return;
        hola_t = current_time;
        buffer_seek(pkt, buffer_seek_start, 0);
        buffer_write(pkt, buffer_u16, RB_MAGIC_SPEC);
        buffer_write(pkt, buffer_u8, RB_SPEC_HOLA);
        buffer_write(pkt, buffer_u32, version);
        buffer_write(pkt, buffer_s32, array_length(entradas));
        network_send_udp_raw(sock, ip, port, pkt, buffer_tell(pkt));
    }

    static on_async = function(_map) {
        if (_map[? "id"] != sock) return;
        if (_map[? "type"] != network_type_data) return;
        var _size = _map[? "size"];
        if (_size < 3) return;
        var _b = _map[? "buffer"];
        buffer_seek(_b, buffer_seek_start, 0);
        if (buffer_read(_b, buffer_u16) != RB_MAGIC_SPEC) return;
        var _tipo = buffer_read(_b, buffer_u8);
        ultimo = current_time;
        if (_tipo == RB_SPEC_FIN) {
            if (!terminado && _size >= 5) {
                fin_motivo = buffer_read(_b, buffer_u8);
                fin_ganador = buffer_read(_b, buffer_u8);
            }
            terminado = true;
            return;
        }
        if (_tipo == RB_SPEC_NO) { if (_size >= 4) rechazo = buffer_read(_b, buffer_u8); return; }
        if (_tipo != RB_SPEC_DATOS || _size < 14) return;
        var _seed = buffer_read(_b, buffer_u32);
        var _jug = buffer_read(_b, buffer_u8);
        var _desde = buffer_read(_b, buffer_s32);
        var _n = buffer_read(_b, buffer_u16);
        if (_size < 14 + _n * 2) return;
        al_dia = (_n < RB_SPEC_POR_PKT);
        jugando = (_jug == 1);
        if (!jugando) return;
        seed = _seed;
        for (var k = 0; k < _n; k += 1) {
            var _v = buffer_read(_b, buffer_u16);
            if (_desde + k == array_length(entradas)) array_push(entradas, _v);
        }
    }

    static destroy = function() {
        if (sock >= 0) network_destroy(sock);
        sock = -1;
        ok = false;
        if (buffer_exists(pkt)) buffer_delete(pkt);
    }
}
