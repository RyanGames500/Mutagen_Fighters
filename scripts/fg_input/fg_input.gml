function fg_keys(_set) {
    var _i = 0;
    if (_set == 0) {
        if (keyboard_check(ord("A"))) _i |= FG_IN_L;
        if (keyboard_check(ord("D"))) _i |= FG_IN_R;
        if (keyboard_check(ord("W"))) _i |= FG_IN_U;
        if (keyboard_check(ord("S"))) _i |= FG_IN_D;
        if (keyboard_check(ord("J")) || keyboard_check(ord("U"))) _i |= FG_IN_LP;
        if (keyboard_check(ord("K")) || keyboard_check(ord("I"))) _i |= FG_IN_MP;
        if (keyboard_check(ord("L")) || keyboard_check(ord("O"))) _i |= FG_IN_HP;
    } else {
        if (keyboard_check(vk_left))  _i |= FG_IN_L;
        if (keyboard_check(vk_right)) _i |= FG_IN_R;
        if (keyboard_check(vk_up))    _i |= FG_IN_U;
        if (keyboard_check(vk_down))  _i |= FG_IN_D;
        if (keyboard_check(vk_numpad1) || keyboard_check(188)) _i |= FG_IN_LP;
        if (keyboard_check(vk_numpad2) || keyboard_check(190)) _i |= FG_IN_MP;
        if (keyboard_check(vk_numpad3) || keyboard_check(189)) _i |= FG_IN_HP;
    }
    return _i;
}

function fg_pad(_dev) {
    if (!gamepad_is_connected(_dev)) return 0;
    var _i = 0;
    var _ax = gamepad_axis_value(_dev, gp_axislh);
    var _ay = gamepad_axis_value(_dev, gp_axislv);
    if (gamepad_button_check(_dev, gp_padl) || _ax < -0.5) _i |= FG_IN_L;
    if (gamepad_button_check(_dev, gp_padr) || _ax > 0.5)  _i |= FG_IN_R;
    if (gamepad_button_check(_dev, gp_padu) || _ay < -0.5) _i |= FG_IN_U;
    if (gamepad_button_check(_dev, gp_padd) || _ay > 0.5)  _i |= FG_IN_D;
    if (gamepad_button_check(_dev, gp_face3)) _i |= FG_IN_LP;
    if (gamepad_button_check(_dev, gp_face4)) _i |= FG_IN_MP;
    if (gamepad_button_check(_dev, gp_face2)) _i |= FG_IN_HP;
    return _i;
}

function fg_clean(_i) {
    if ((_i & FG_IN_L) != 0 && (_i & FG_IN_R) != 0) _i &= ~(FG_IN_L | FG_IN_R);
    if ((_i & FG_IN_U) != 0 && (_i & FG_IN_D) != 0) _i &= ~FG_IN_U;
    return _i;
}

function fg_bot_input(_s, _i) {
    var _p = _s.pl[_i];
    var _o = _s.pl[1 - _i];
    if (_s.phase == FG_PH_SELECT) {
        if (_p.ok == 1) return 0;
        if (_p.cur != 0) {
            if ((_s.frame mod 2) != 0) return 0;
            if (_p.cur >= FG_SEL_COLS) return FG_IN_U;
            return FG_IN_L;
        }
        return ((_s.frame mod 20) == 10) ? FG_IN_LP : 0;
    }
    if (_s.phase == FG_PH_OVER) return ((_s.frame mod 20) == 10) ? FG_IN_LP : 0;
    if (_s.phase != FG_PH_FIGHT) return 0;
    var _dist = abs(_o.x - _p.x) div FG_SUB;
    var _fwd = (_o.x > _p.x) ? FG_IN_R : FG_IN_L;
    var _back = (_o.x > _p.x) ? FG_IN_L : FG_IN_R;
    var _in = 0;
    if (_o.st == FG_ST_ATK && _dist < 220 && irandom(9) < 6) {
        _in |= _back;
        if (_o.mv == FG_MV_LOW || _o.mv == FG_MV_LOWM) _in |= FG_IN_D;
        return _in;
    }
    if ((_o.pj_on == 1 || fg_balas_vivas(_o)) && irandom(9) < 5) return _back;
    if (fg_ch(_p).bot_zoner == 1) return fg_bot_zoner(_p, _o, _dist, _fwd, _back);
    if (_dist > 380) {
        if (irandom(40) == 0 && _p.pj_on == 0) {
            fg_bot_seq_start(_i);
        }
        _in |= _fwd;
    } else if (_dist > 110) {
        if (irandom(3) > 0) _in |= _fwd;
        if (irandom(30) == 0) _in |= FG_IN_U | _fwd;
    } else {
        var _r = irandom(19);
        if (_r == 0) _in |= FG_IN_LP;
        else if (_r == 1) _in |= FG_IN_MP;
        else if (_r == 2) _in |= FG_IN_HP;
        else if (_r == 3) _in |= FG_IN_D | FG_IN_MP;
        else if (_r == 4) _in |= FG_IN_LP | FG_IN_HP;
        else if (_r < 9) _in |= _back;
    }
    return fg_bot_seq(_i, _fwd, _in);
}

function fg_bot_zoner(_p, _o, _dist, _fwd, _back) {
    var _cb = (_p.cg_b >= FG_CARGA || _p.cg_bt > 0);
    var _cd = (_p.cg_d >= FG_CARGA || _p.cg_dt > 0);
    if (_o.h > 0 && _dist < 300 && _cd && irandom(3) == 0) return FG_IN_U | FG_IN_HP;
    if (_dist < 110) {
        var _r = irandom(11);
        if (_r == 0) return FG_IN_LP;
        if (_r == 1) return FG_IN_D | FG_IN_HP;
        if (_r == 2) return FG_IN_D | FG_IN_MP;
        if (_r == 3 && _p.mun >= 2) return _back | FG_IN_MP;
        return _back | FG_IN_D;
    }
    if (_dist > 220 && _cb && !fg_balas_vivas(_p) && irandom(14) == 0) return _fwd | FG_IN_LP;
    if (_dist > 150 && _dist < 380 && _p.mun > 0 && irandom(40) == 0) return _fwd | FG_IN_MP;
    if (_dist > 600 && irandom(2) == 0) return _fwd;
    return _back | FG_IN_D;
}

global.fg_bot_seq = [-1, -1];
function fg_bot_seq_start(_i) {
    if (global.fg_bot_seq[_i] < 0) global.fg_bot_seq[_i] = 0;
}
function fg_bot_seq(_i, _fwd, _in) {
    var _t = global.fg_bot_seq[_i];
    if (_t < 0) return _in;
    global.fg_bot_seq[_i] = _t + 1;
    var _bk = (_fwd == FG_IN_R) ? FG_IN_L : FG_IN_R;
    if (_t < 2) return _bk;
    if (_t < 3) return 0;
    if (_t < 5) return _fwd | FG_IN_MP;
    global.fg_bot_seq[_i] = -1;
    return 0;
}

function fg_pads_init() {
    global.fg_pad_de = [-1, -1];
}

function fg_pad_algun_boton(_d) {
    return gamepad_button_check_pressed(_d, gp_face1)
        || gamepad_button_check_pressed(_d, gp_face2)
        || gamepad_button_check_pressed(_d, gp_face3)
        || gamepad_button_check_pressed(_d, gp_face4)
        || gamepad_button_check_pressed(_d, gp_start);
}

function fg_pads_asignar() {
    for (var _j = 0; _j < 2; _j++) {
        if (global.fg_pad_de[_j] >= 0 && !gamepad_is_connected(global.fg_pad_de[_j])) global.fg_pad_de[_j] = -1;
    }
    var _n = gamepad_get_device_count();
    for (var _d = 0; _d < _n; _d++) {
        if (!gamepad_is_connected(_d)) continue;
        if (_d == global.fg_pad_de[0] || _d == global.fg_pad_de[1]) continue;
        if (!fg_pad_algun_boton(_d)) continue;
        if (global.fg_pad_de[0] < 0) global.fg_pad_de[0] = _d;
        else if (global.fg_pad_de[1] < 0) global.fg_pad_de[1] = _d;
    }
}

function fg_pad_jugador(_j) {
    var _d = global.fg_pad_de[_j];
    if (_d < 0) return 0;
    return fg_pad(_d);
}
