function RbHub() constructor {
    members = [];
}

function RbTransportHub(_hub) constructor {
    hub = _hub;
    array_push(hub.members, self);
    link = new RbLinkSim(0, 0, 0);
    inbox = [];

    static send = function(_buf, _size) {
        link.push(_buf, _size);
    }

    static update = function() {
        var _ready = link.pop_ready();
        if (array_length(_ready) == 0) return;
        for (var m = 0; m < array_length(hub.members); m += 1) {
            var _t = hub.members[m];
            if (_t == self) continue;
            for (var i = 0; i < array_length(_ready); i += 1) array_push(_t.inbox, _ready[i]);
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
