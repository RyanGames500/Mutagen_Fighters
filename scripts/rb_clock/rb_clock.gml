function RbClock() constructor {
    acc = 0;

    static ticks = function() {
        var _dt = delta_time / 1000000;
        if (_dt > 0.25) _dt = 0.25;
        acc += _dt;
        var _n = 0;

        while (acc >= RB_FRAME_SEC - 0.002 && _n < RB_MAX_TICKS) {
            acc -= RB_FRAME_SEC;
            _n += 1;
        }
        return _n;
    }

    static reset = function() {
        acc = 0;
    }
}
