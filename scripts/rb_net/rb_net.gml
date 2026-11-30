function RbLinkSim(_lag, _jitter, _loss) constructor {
    lag_ms = _lag;
    jitter_ms = _jitter;
    loss_pct = _loss;
    queue = [];

    static push = function(_buf, _size) {
        if (loss_pct > 0 && irandom(99) < loss_pct) return;
        var _delay = lag_ms;
        if (jitter_ms > 0) _delay += irandom(jitter_ms);
        array_push(queue, { t : current_time + _delay, data : buffer_base64_encode(_buf, 0, _size) });
    }

    static pop_ready = function() {
        var _out = [];
        var _keep = [];
        var _now = current_time;
        for (var i = 0; i < array_length(queue); i += 1) {
            var _q = queue[i];
            if (_q.t <= _now) array_push(_out, _q.data);
            else array_push(_keep, _q);
        }
        queue = _keep;
        return _out;
    }
}

function RbTransportPipe() constructor {
    other_side = undefined;
    link = new RbLinkSim(0, 0, 0);
    inbox = [];

    static send = function(_buf, _size) {
        link.push(_buf, _size);
    }

    static update = function() {
        var _ready = other_side.link.pop_ready();
        for (var i = 0; i < array_length(_ready); i += 1) {
            array_push(inbox, _ready[i]);
        }
    }
    static poll = function() {
        var _o = inbox;
        inbox = [];
        return _o;
    }
    static on_async = function(_map) { }
    static destroy = function() { }
}

function RbTransportUdp(_local_port, _remote_ip, _remote_port) constructor {
    sock = network_create_socket_ext(network_socket_udp, _local_port);
    ok = (sock >= 0);
    local_port = _local_port;
    remote_ip = _remote_ip;
    remote_port = _remote_port;
    learn_remote = (_remote_ip == "");
    link = new RbLinkSim(0, 0, 0);
    inbox = [];

    static send = function(_buf, _size) {
        if (link.lag_ms <= 0 && link.jitter_ms <= 0 && link.loss_pct <= 0) {
            send_raw(_buf, _size);
            return;
        }
        link.push(_buf, _size);
    }
    static send_raw = function(_buf, _size) {
        if (remote_ip == "" || sock < 0) return;
        network_send_udp_raw(sock, remote_ip, remote_port, _buf, _size);
    }

    static update = function() {
        var _ready = link.pop_ready();
        for (var i = 0; i < array_length(_ready); i += 1) {
            var _b = buffer_base64_decode(_ready[i]);
            send_raw(_b, buffer_get_size(_b));
            buffer_delete(_b);
        }
    }

    static on_async = function(_map) {
        if (_map[? "id"] != sock) return;
        if (_map[? "type"] != network_type_data) return;
        var _ip = _map[? "ip"];
        var _port = _map[? "port"];
        if (learn_remote) {
            if (remote_ip == "") {
                remote_ip = _ip;
                remote_port = _port;
            } else if (_ip != remote_ip || _port != remote_port) {
                return;
            }
        }

        array_push(inbox, buffer_base64_encode(_map[? "buffer"], 0, _map[? "size"]));
    }
    static poll = function() {
        var _o = inbox;
        inbox = [];
        return _o;
    }
    static destroy = function() {
        if (sock >= 0) network_destroy(sock);
        sock = -1;
    }
}
