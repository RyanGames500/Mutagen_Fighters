#macro FG_SUB        100
#macro FG_FLOOR      640
#macro FG_WALL_L     40
#macro FG_WALL_R     1880
#macro FG_STAGE_W    1920
#macro FG_CAM_W      1280
#macro FG_CAM_M      60
#macro FG_HP         170
#macro FG_GRAV       120
#macro FG_PUSHW      26
#macro FG_TIME       5940
#macro FG_WINS       2
#macro FG_INTRO      90
#macro FG_KO_WAIT    150
#macro FG_BUF        6
#macro FG_MOT        10
#macro FG_JUG_MAX    3

#macro FG_IN_L       1
#macro FG_IN_R       2
#macro FG_IN_U       4
#macro FG_IN_D       8
#macro FG_IN_LP      16
#macro FG_IN_MP      32
#macro FG_IN_HP      64
#macro FG_IN_ATK     112

#macro FG_ST_IDLE    0
#macro FG_ST_WALKF   1
#macro FG_ST_WALKB   2
#macro FG_ST_CROUCH  3
#macro FG_ST_AIR     4
#macro FG_ST_ATK     5
#macro FG_ST_HIT     6
#macro FG_ST_BLOCK   7
#macro FG_ST_AIRHIT  8
#macro FG_ST_KD      9
#macro FG_ST_THROWN  10
#macro FG_ST_LAND    11
#macro FG_ST_KO      12
#macro FG_ST_WIN     13
#macro FG_ST_PREJUMP 14
#macro FG_ST_DASHF   15
#macro FG_ST_DASHB   16
#macro FG_DASH_WIN   12

#macro FG_MV_JAB     0
#macro FG_MV_MED     1
#macro FG_MV_HVY     2
#macro FG_MV_LOW     3
#macro FG_MV_UPP     4
#macro FG_MV_JMP     5
#macro FG_MV_HADO    6
#macro FG_MV_THROW   7
#macro FG_MV_THROWHIT 8
#macro FG_MV_LOWM    9
#macro FG_MV_JMPM    10
#macro FG_MV_JMPH    11

#macro FG_PH_INTRO   0
#macro FG_PH_FIGHT   1
#macro FG_PH_KO      2
#macro FG_PH_OVER    3
#macro FG_PH_SELECT  4
#macro FG_MV_ESP0    12

#macro FG_CMD_QCF    0
#macro FG_CMD_QCB    1
#macro FG_CMD_DP     2
#macro FG_CMD_ABAJO  3

#macro FG_TIPO_NORMAL     0
#macro FG_TIPO_PROYECTIL  1
#macro FG_TIPO_EMBESTIDA  2
#macro FG_TIPO_GOLPE      3
#macro FG_TIPO_PICADA     4
#macro FG_SEL_COLS   6
#macro FG_SEL_SLOTS  12
#macro FG_SEL_PRE    30
#macro FG_SEL_VS     150
#macro FG_SEL_WAIT   180
#macro FG_OVER_WAIT  90

#macro FG_THROW_RANGE 92

function fg_player_new() {
    return { x : 0, h : 0, vx : 0, vh : 0, face : 1, hp : FG_HP, st : FG_ST_IDLE, st_t : 0,
             mv : -1, mv_t : 0, hit_done : 0, stun : 0, jug : 0, air_atk : 0, prev_in : 0,
             buf : 0, buf_t : 0, mot : 0, mot_t : 0, inv : 0, crouch : 0, combo : 0,
             pj_on : 0, pj_x : 0, pj_h : 0, pj_vx : 0, pj_t : 0, ch : 0, cur : 0, ok : 0,
             mot_b : 0, mot_bt : 0, mot_d : 0, mot_dt : 0, pj_mv : 0, invg : 0, lag : 0,
             sn_atk : 0, sn_hitl : 0, sn_hith : 0, sn_blk : 0, sn_kd : 0,
             dash_d : 0, dash_t : 0, dash_q : 0 };
}

function fg_reset_round(_s) {
    for (var i = 0; i < 2; i += 1) {
        var _p = _s.pl[i];
        _p.x = ((i == 0) ? 760 : 1160) * FG_SUB;
        _p.h = 0; _p.vx = 0; _p.vh = 0;
        _p.face = (i == 0) ? 1 : -1;
        _p.hp = fg_ch(_p).hp;
        _p.st = FG_ST_IDLE; _p.st_t = 0;
        _p.mv = -1; _p.mv_t = 0; _p.hit_done = 0;
        _p.stun = 0; _p.jug = 0; _p.air_atk = 0;
        _p.buf = 0; _p.buf_t = 0; _p.mot = 0; _p.mot_t = 0;
        _p.mot_b = 0; _p.mot_bt = 0; _p.mot_d = 0; _p.mot_dt = 0; _p.pj_mv = 0; _p.invg = 0; _p.lag = 0;
        _p.dash_d = 0; _p.dash_t = 0; _p.dash_q = 0;
        _p.inv = 0; _p.crouch = 0; _p.combo = 0;
        _p.pj_on = 0; _p.pj_x = 0; _p.pj_h = 0; _p.pj_vx = 0; _p.pj_t = 0;
    }
    _s.phase = FG_PH_INTRO;
    _s.ph_t = 0;
    _s.timer = FG_TIME;
    _s.stop = 0;
    _s.rwinner = -1;
}

function fg_state_new(_seed, _np) {
    var _s = { frame : 0, rng : (_seed mod 2147483646) + 1, np : 2, phase : FG_PH_INTRO, ph_t : 0,
               round : 1, timer : FG_TIME, stop : 0, wins0 : 0, wins1 : 0, rwinner : -1,
               winner : -1, over : 0, partida : 0, pl : [fg_player_new(), fg_player_new()] };
    fg_reset_round(_s);
    _s.phase = FG_PH_SELECT;
    return _s;
}

function fg_copy_into(_d, _o) {
    _d.frame = _o.frame; _d.rng = _o.rng; _d.np = _o.np; _d.phase = _o.phase; _d.ph_t = _o.ph_t;
    _d.round = _o.round; _d.timer = _o.timer; _d.stop = _o.stop; _d.wins0 = _o.wins0; _d.wins1 = _o.wins1;
    _d.rwinner = _o.rwinner; _d.winner = _o.winner; _d.over = _o.over; _d.partida = _o.partida;
    for (var i = 0; i < 2; i += 1) {
        var _a = _d.pl[i], _b = _o.pl[i];
        _a.x = _b.x; _a.h = _b.h; _a.vx = _b.vx; _a.vh = _b.vh; _a.face = _b.face; _a.hp = _b.hp;
        _a.st = _b.st; _a.st_t = _b.st_t; _a.mv = _b.mv; _a.mv_t = _b.mv_t; _a.hit_done = _b.hit_done;
        _a.stun = _b.stun; _a.jug = _b.jug; _a.air_atk = _b.air_atk; _a.prev_in = _b.prev_in;
        _a.buf = _b.buf; _a.buf_t = _b.buf_t; _a.mot = _b.mot; _a.mot_t = _b.mot_t;
        _a.inv = _b.inv; _a.crouch = _b.crouch; _a.combo = _b.combo;
        _a.pj_on = _b.pj_on; _a.pj_x = _b.pj_x; _a.pj_h = _b.pj_h; _a.pj_vx = _b.pj_vx; _a.pj_t = _b.pj_t;
        _a.ch = _b.ch; _a.cur = _b.cur; _a.ok = _b.ok;
        _a.mot_b = _b.mot_b; _a.mot_bt = _b.mot_bt; _a.mot_d = _b.mot_d; _a.mot_dt = _b.mot_dt;
        _a.pj_mv = _b.pj_mv; _a.invg = _b.invg; _a.lag = _b.lag;
        _a.sn_atk = _b.sn_atk; _a.sn_hitl = _b.sn_hitl; _a.sn_hith = _b.sn_hith; _a.sn_blk = _b.sn_blk; _a.sn_kd = _b.sn_kd;
        _a.dash_d = _b.dash_d; _a.dash_t = _b.dash_t; _a.dash_q = _b.dash_q;
    }
}

function fg_mix(_c, _v) {
    return (((_c * 31 + _v) mod 1000000007) + 1000000007) mod 1000000007;
}

function fg_checksum(_s) {
    var _c = 17;
    _c = fg_mix(_c, _s.frame); _c = fg_mix(_c, _s.rng); _c = fg_mix(_c, _s.phase); _c = fg_mix(_c, _s.ph_t);
    _c = fg_mix(_c, _s.round); _c = fg_mix(_c, _s.timer); _c = fg_mix(_c, _s.stop);
    _c = fg_mix(_c, _s.wins0); _c = fg_mix(_c, _s.wins1); _c = fg_mix(_c, _s.rwinner);
    _c = fg_mix(_c, _s.winner); _c = fg_mix(_c, _s.over); _c = fg_mix(_c, _s.partida);
    for (var i = 0; i < 2; i += 1) {
        var _p = _s.pl[i];
        _c = fg_mix(_c, _p.x); _c = fg_mix(_c, _p.h); _c = fg_mix(_c, _p.vx); _c = fg_mix(_c, _p.vh);
        _c = fg_mix(_c, _p.face); _c = fg_mix(_c, _p.hp); _c = fg_mix(_c, _p.st); _c = fg_mix(_c, _p.st_t);
        _c = fg_mix(_c, _p.mv); _c = fg_mix(_c, _p.mv_t); _c = fg_mix(_c, _p.hit_done); _c = fg_mix(_c, _p.stun);
        _c = fg_mix(_c, _p.jug); _c = fg_mix(_c, _p.air_atk); _c = fg_mix(_c, _p.prev_in);
        _c = fg_mix(_c, _p.buf); _c = fg_mix(_c, _p.buf_t); _c = fg_mix(_c, _p.mot); _c = fg_mix(_c, _p.mot_t);
        _c = fg_mix(_c, _p.inv); _c = fg_mix(_c, _p.crouch); _c = fg_mix(_c, _p.combo);
        _c = fg_mix(_c, _p.pj_on); _c = fg_mix(_c, _p.pj_x); _c = fg_mix(_c, _p.pj_h);
        _c = fg_mix(_c, _p.pj_vx); _c = fg_mix(_c, _p.pj_t);
        _c = fg_mix(_c, _p.ch); _c = fg_mix(_c, _p.cur); _c = fg_mix(_c, _p.ok);
        _c = fg_mix(_c, _p.mot_b); _c = fg_mix(_c, _p.mot_bt); _c = fg_mix(_c, _p.mot_d); _c = fg_mix(_c, _p.mot_dt);
        _c = fg_mix(_c, _p.pj_mv); _c = fg_mix(_c, _p.invg); _c = fg_mix(_c, _p.lag);
        _c = fg_mix(_c, _p.sn_atk); _c = fg_mix(_c, _p.sn_hitl); _c = fg_mix(_c, _p.sn_hith);
        _c = fg_mix(_c, _p.sn_blk); _c = fg_mix(_c, _p.sn_kd);
        _c = fg_mix(_c, _p.dash_d); _c = fg_mix(_c, _p.dash_t); _c = fg_mix(_c, _p.dash_q);
    }
    return _c;
}

function fg_describe(_s) {
    var _t = "frame " + string(_s.frame) + " fase " + string(_s.phase) + " ph_t " + string(_s.ph_t)
        + " ronda " + string(_s.round) + " timer " + string(_s.timer) + " stop " + string(_s.stop)
        + " wins " + string(_s.wins0) + "-" + string(_s.wins1) + " rwinner " + string(_s.rwinner)
        + " winner " + string(_s.winner) + " over " + string(_s.over) + " partida " + string(_s.partida) + "\n";
    for (var i = 0; i < 2; i += 1) {
        var _p = _s.pl[i];
        _t += "J" + string(i + 1) + ": x " + string(_p.x) + " h " + string(_p.h) + " vx " + string(_p.vx)
            + " vh " + string(_p.vh) + " face " + string(_p.face) + " hp " + string(_p.hp)
            + " st " + string(_p.st) + " st_t " + string(_p.st_t) + " mv " + string(_p.mv)
            + " mv_t " + string(_p.mv_t) + " hit_done " + string(_p.hit_done) + " stun " + string(_p.stun)
            + " jug " + string(_p.jug) + " air_atk " + string(_p.air_atk) + " prev_in " + string(_p.prev_in)
            + " buf " + string(_p.buf) + " buf_t " + string(_p.buf_t) + " mot " + string(_p.mot)
            + " mot_t " + string(_p.mot_t) + " inv " + string(_p.inv) + " crouch " + string(_p.crouch)
            + " combo " + string(_p.combo) + " pj " + string(_p.pj_on) + "/" + string(_p.pj_x) + "/"
            + string(_p.pj_h) + "/" + string(_p.pj_vx) + "/" + string(_p.pj_t)
            + " ch " + string(_p.ch) + " cur " + string(_p.cur) + " ok " + string(_p.ok)
            + " qcb " + string(_p.mot_b) + "/" + string(_p.mot_bt) + " dp " + string(_p.mot_d) + "/" + string(_p.mot_dt)
            + " pj_mv " + string(_p.pj_mv) + " invg " + string(_p.invg) + " lag " + string(_p.lag)
            + " sn " + string(_p.sn_atk) + "/" + string(_p.sn_hitl) + "/" + string(_p.sn_hith) + "/" + string(_p.sn_blk) + "/" + string(_p.sn_kd)
            + " dash " + string(_p.dash_d) + "/" + string(_p.dash_t) + "/" + string(_p.dash_q) + "\n";
    }
    return _t;
}

function fg_corrupt(_s) {
    _s.pl[0].x += 300;
}

function fg_fwd(_p) { return (_p.face == 1) ? FG_IN_R : FG_IN_L; }
function fg_back(_p) { return (_p.face == 1) ? FG_IN_L : FG_IN_R; }

function fg_grounded_neutral(_p) {
    return (_p.st == FG_ST_IDLE || _p.st == FG_ST_WALKF || _p.st == FG_ST_WALKB || _p.st == FG_ST_CROUCH);
}

function fg_set_state(_p, _st) {
    _p.st = _st;
    _p.st_t = 0;
}

function fg_es_aereo(_mv) {
    return (_mv == FG_MV_JMP || _mv == FG_MV_JMPM || _mv == FG_MV_JMPH);
}

function fg_start_move(_p, _mv) {
    fg_set_state(_p, FG_ST_ATK);
    _p.mv = _mv;
    _p.mv_t = 0;
    _p.hit_done = 0;
    _p.buf = 0;
    _p.buf_t = 0;
    if (!fg_es_aereo(_mv)) _p.vx = 0;
    _p.sn_atk += 1;
    if (_mv >= FG_MV_ESP0) {
        _p.mot = 0;
        _p.mot_b = 0;
        _p.mot_d = 0;
        var _me = fg_mvd(_p, _mv);
        if (_me.inv > 0) _p.invg = _me.inv;
        if (_me.tipo == FG_TIPO_PICADA) _p.vh = 0;
    }
}

function fg_mv_total(_p, _mv) {
    var _m = fg_mvd(_p, _mv);
    return _m.st + _m.ac + _m.rc;
}

function fg_is_active(_p) {
    if (_p.st != FG_ST_ATK || _p.mv < 0 || _p.hit_done == 1) return false;
    var _m = fg_mvd(_p, _p.mv);
    if (_m.ac <= 0) return false;
    return (_p.mv_t >= _m.st && _p.mv_t < _m.st + _m.ac);
}

function fg_hurt_top(_p) {
    var _c = fg_ch(_p);
    if (_p.st == FG_ST_CROUCH || (_p.st == FG_ST_BLOCK && _p.crouch == 1)) return _c.alto_agachado;
    if (_p.st == FG_ST_ATK && _p.mv >= 0 && _c.mv[_p.mv].crouch == 1) return _c.alto_golpe_bajo;
    return _c.alto;
}

function fg_can_be_hit(_p) {
    if (_p.invg > 0) return false;
    if (_p.st == FG_ST_KD || _p.st == FG_ST_KO || _p.st == FG_ST_THROWN || _p.st == FG_ST_WIN) return false;
    if (_p.st == FG_ST_AIRHIT && _p.jug >= FG_JUG_MAX) return false;
    return true;
}

function fg_overlap(_ax1, _ax2, _ay1, _ay2, _bx1, _bx2, _by1, _by2) {
    return (_ax1 < _bx2 && _ax2 > _bx1 && _ay1 < _by2 && _ay2 > _by1);
}

function fg_can_block(_d, _in, _lvl, _from_x) {
    if (!(fg_grounded_neutral(_d) || _d.st == FG_ST_BLOCK)) return false;
    var _away = (_from_x > _d.x) ? FG_IN_L : FG_IN_R;
    if ((_in & _away) == 0) return false;
    var _down = ((_in & FG_IN_D) != 0);
    if (_lvl == 1 && !_down) return false;
    if (_lvl == 2 && _down) return false;
    return true;
}

function fg_apply_hit(_s, _a, _d, _din, _m, _from_x) {
    var _dir = (_from_x > _d.x) ? -1 : 1;
    if (fg_can_block(_d, _din, _m.lvl, _from_x)) {
        _d.crouch = ((_din & FG_IN_D) != 0) ? 1 : 0;
        fg_set_state(_d, FG_ST_BLOCK);
        _d.stun = _m.bs;
        _d.vx = _dir * _m.push;
        _d.mv = -1;
        _s.stop = max(_s.stop, (_m.stop div 2) + 2);
        _a.sn_blk += 1;
        return 1;
    }
    _d.hp = max(0, _d.hp - _m.dmg);
    _d.combo += 1;
    if (_m.dmg >= 10) _a.sn_hith += 1;
    else _a.sn_hitl += 1;
    _d.mv = -1;
    _d.buf = 0;
    _s.stop = max(_s.stop, _m.stop);
    var _air = (_d.h > 0 || _d.st == FG_ST_AIRHIT || _d.st == FG_ST_AIR);
    if (_d.hp <= 0 || _m.launch > 0 || _air) {
        var _vh = (_m.launch > 0) ? _m.launch : 1300;
        if (_d.hp <= 0) _vh = max(_vh, 1600);
        fg_set_state(_d, FG_ST_AIRHIT);
        _d.vh = _vh;
        _d.vx = _dir * (_m.push div 2 + 200);
        if (_d.h <= 0) _d.h = 1;
        _d.jug += 1;
    } else {
        fg_set_state(_d, FG_ST_HIT);
        _d.stun = _m.hs;
        _d.vx = _dir * _m.push;
    }
    return 2;
}

function fg_read(_p, _in, _frozen) {
    var _press = _in & ~_p.prev_in;
    _p.prev_in = _in;
    if ((_press & FG_IN_ATK) != 0) {
        _p.buf = _p.buf | (_press & FG_IN_ATK);
        _p.buf_t = FG_BUF;
    } else if (_frozen) {
    } else if (_p.buf_t > 0) {
        _p.buf_t -= 1;
        if (_p.buf_t == 0) _p.buf = 0;
    }
    var _f = fg_fwd(_p);
    var _b = fg_back(_p);
    var _dn = ((_in & FG_IN_D) != 0);
    var _fw = ((_in & _f) != 0);
    var _bk = ((_in & _b) != 0);
    _p.dash_q = 0;
    if (!_dn && (_press & _f) != 0) {
        if (_p.dash_d == 1 && _p.dash_t > 0) { _p.dash_q = 1; _p.dash_d = 0; _p.dash_t = 0; }
        else { _p.dash_d = 1; _p.dash_t = FG_DASH_WIN; }
    } else if (!_dn && (_press & _b) != 0) {
        if (_p.dash_d == 2 && _p.dash_t > 0) { _p.dash_q = 2; _p.dash_d = 0; _p.dash_t = 0; }
        else { _p.dash_d = 2; _p.dash_t = FG_DASH_WIN; }
    } else if (!_frozen && _p.dash_t > 0) {
        _p.dash_t -= 1;
        if (_p.dash_t == 0) _p.dash_d = 0;
    }
    if (_dn && !_fw && !_bk) { _p.mot = 1; _p.mot_t = FG_MOT; }
    else if (_dn && _fw && _p.mot >= 1) { _p.mot = 2; _p.mot_t = FG_MOT; }
    else if (!_dn && _fw && _p.mot >= 2) { _p.mot = 3; _p.mot_t = FG_MOT; }
    else if (!_frozen && _p.mot_t > 0) {
        _p.mot_t -= 1;
        if (_p.mot_t == 0) _p.mot = 0;
    }
    if (_dn && !_fw && !_bk) { _p.mot_b = 1; _p.mot_bt = FG_MOT; }
    else if (_dn && _bk && _p.mot_b >= 1) { _p.mot_b = 2; _p.mot_bt = FG_MOT; }
    else if (!_dn && _bk && _p.mot_b >= 2) { _p.mot_b = 3; _p.mot_bt = FG_MOT; }
    else if (!_frozen && _p.mot_bt > 0) {
        _p.mot_bt -= 1;
        if (_p.mot_bt == 0) _p.mot_b = 0;
    }
    if (!_dn && _fw) {
        if (_p.mot_d <= 1) { _p.mot_d = 1; _p.mot_dt = FG_MOT; }
        else if (!_frozen && _p.mot_dt > 0) { _p.mot_dt -= 1; if (_p.mot_dt == 0) _p.mot_d = 0; }
    }
    else if (_dn && !_fw && _p.mot_d >= 1) { _p.mot_d = 2; _p.mot_dt = FG_MOT; }
    else if (_dn && _fw && _p.mot_d >= 2) { _p.mot_d = 3; _p.mot_dt = FG_MOT; }
    else if (!_frozen && _p.mot_dt > 0) {
        _p.mot_dt -= 1;
        if (_p.mot_dt == 0) _p.mot_d = 0;
    }
}

function fg_cmd_ok(_p, _in, _cmd) {
    switch (_cmd) {
        case FG_CMD_QCF:   return (_p.mot >= 2);
        case FG_CMD_QCB:   return (_p.mot_b >= 2);
        case FG_CMD_DP:    return (_p.mot_d >= 3);
        case FG_CMD_ABAJO: return ((_in & FG_IN_D) != 0);
    }
    return false;
}

function fg_pick_especial(_p, _in, _aire) {
    if (_p.buf == 0) return -1;
    var _c = fg_ch(_p);
    var _n = array_length(_c.esp);
    for (var _pasada = 0; _pasada < 2; _pasada += 1) {
        for (var k = 0; k < _n; k += 1) {
            var _slot = _c.esp[k];
            var _m = _c.mv[_slot];
            if ((_pasada == 0) != (_m.cmd == FG_CMD_DP)) continue;
            if (_m.aire != _aire) continue;
            if ((_p.buf & _m.boton) == 0) continue;
            if (_m.tipo == FG_TIPO_PROYECTIL && _p.pj_on != 0) continue;
            if (fg_cmd_ok(_p, _in, _m.cmd)) return _slot;
        }
    }
    return -1;
}

function fg_pick_move(_p, _in) {
    if (_p.buf == 0) return -1;
    var _esp = fg_pick_especial(_p, _in, 0);
    if (_esp >= 0) return _esp;
    var _lp = ((_p.buf & FG_IN_LP) != 0);
    var _hp = ((_p.buf & FG_IN_HP) != 0);
    var _mp = ((_p.buf & FG_IN_MP) != 0);
    if ((_lp && ((_in & FG_IN_HP) != 0)) || (_hp && ((_in & FG_IN_LP) != 0))) return FG_MV_THROW;
    var _down = ((_in & FG_IN_D) != 0);
    if (_hp) return _down ? FG_MV_UPP : FG_MV_HVY;
    if (_mp) return _down ? FG_MV_LOWM : FG_MV_MED;
    if (_lp) return _down ? FG_MV_LOW : FG_MV_JAB;
    return -1;
}

function fg_update_player(_s, _i, _in) {
    var _p = _s.pl[_i];
    var _o = _s.pl[1 - _i];
    _p.st_t += 1;
    if (_p.inv > 0) _p.inv -= 1;
    if (_p.invg > 0) _p.invg -= 1;
    var _fight = (_s.phase == FG_PH_FIGHT);

    switch (_p.st) {
        case FG_ST_IDLE:
        case FG_ST_WALKF:
        case FG_ST_WALKB:
        case FG_ST_CROUCH:
            if (_fight) {
                var _mvn = fg_pick_move(_p, _in);
                if (_mvn >= 0) {
                    fg_start_move(_p, _mvn);
                    break;
                }
                if ((_in & FG_IN_U) != 0) {
                    fg_set_state(_p, FG_ST_PREJUMP);
                    _p.vx = 0;
                    break;
                }
                if (_p.dash_q == 1) {
                    fg_set_state(_p, FG_ST_DASHF);
                    _p.vx = 0;
                    break;
                }
                if (_p.dash_q == 2) {
                    fg_set_state(_p, FG_ST_DASHB);
                    _p.vx = 0;
                    _p.invg = max(_p.invg, fg_ch(_p).bd_inv);
                    break;
                }
            }
            var _f = fg_fwd(_p);
            var _b = fg_back(_p);
            var _nst = FG_ST_IDLE;
            _p.vx = 0;
            if (_fight && (_in & FG_IN_D) != 0) _nst = FG_ST_CROUCH;
            else if (_fight && (_in & _f) != 0) { _nst = FG_ST_WALKF; _p.vx = _p.face * fg_ch(_p).walkf; }
            else if (_fight && (_in & _b) != 0) { _nst = FG_ST_WALKB; _p.vx = -_p.face * fg_ch(_p).walkb; }
            if (_nst != _p.st) fg_set_state(_p, _nst);
            _p.x += _p.vx;
            if (_p.combo > 0 && _o.st != FG_ST_ATK) _p.combo = 0;
            _p.jug = 0;
        break;

        case FG_ST_DASHF:
        case FG_ST_DASHB:
            var _cd = fg_ch(_p);
            var _adel = (_p.st == FG_ST_DASHF);
            var _dmov = _adel ? _cd.dash_mov : _cd.bd_mov;
            var _dtot = _adel ? _cd.dash_tot : _cd.bd_tot;
            var _ddist = (_adel ? _cd.dash_dist : _cd.bd_dist) * FG_SUB;
            if (_p.st_t <= _dmov) {
                var _paso = (_ddist * _p.st_t) div _dmov - (_ddist * (_p.st_t - 1)) div _dmov;
                _p.x += (_adel ? 1 : -1) * _p.face * _paso;
            }
            _p.vx = 0;
            if (_p.combo > 0 && _o.st != FG_ST_ATK) _p.combo = 0;
            if (_p.st_t >= _dtot) fg_set_state(_p, FG_ST_IDLE);
        break;

        case FG_ST_PREJUMP:
            if (_p.st_t >= 3) {
                var _dx = 0;
                if ((_in & FG_IN_R) != 0) _dx = 1;
                if ((_in & FG_IN_L) != 0) _dx -= 1;
                fg_set_state(_p, FG_ST_AIR);
                _p.vh = fg_ch(_p).salto_vh;
                _p.vx = _dx * fg_ch(_p).salto_vx;
                _p.h = 1;
                _p.air_atk = 0;
            }
        break;

        case FG_ST_AIR:
            if (_fight && _p.air_atk == 0 && _p.buf != 0) {
                _p.air_atk = 1;
                var _esp_a = fg_pick_especial(_p, _in, 1);
                if (_esp_a >= 0) {
                    fg_start_move(_p, _esp_a);
                    break;
                }
                var _keep_vx = _p.vx;
                var _aer = FG_MV_JMP;
                if ((_p.buf & FG_IN_HP) != 0) _aer = FG_MV_JMPH;
                else if ((_p.buf & FG_IN_MP) != 0) _aer = FG_MV_JMPM;
                fg_start_move(_p, _aer);
                _p.vx = _keep_vx;
            }
            fg_move_air(_p);
            if (_p.h <= 0) fg_land(_p);
        break;

        case FG_ST_ATK:
            _p.mv_t += 1;
            if (fg_es_aereo(_p.mv)) {
                fg_move_air(_p);
                if (_p.h <= 0) fg_land(_p);
                break;
            }
            var _mm = fg_mvd(_p, _p.mv);
            if (_mm.tipo == FG_TIPO_PICADA) {
                _p.vh = 0;
                if (_p.mv_t > _mm.st) {
                    _p.x += _p.face * _mm.caida_vx;
                    _p.h -= _mm.caida_vh;
                    if (_p.h <= 0) {
                        fg_land(_p);
                        _p.lag = _mm.rc;
                    }
                }
                break;
            }
            if (_mm.tipo == FG_TIPO_EMBESTIDA && _p.hit_done == 0 && _p.mv_t > _mm.st && _p.mv_t <= _mm.st + _mm.ac) {
                _p.vx = _p.face * _mm.vel;
            }
            _p.x += _p.vx;
            _p.vx = (_p.vx * 7) div 10;
            if (_mm.tipo == FG_TIPO_PROYECTIL && _p.mv_t == _mm.st && _p.pj_on == 0) {
                var _cj = fg_ch(_p);
                _p.pj_on = 1;
                _p.pj_mv = _p.mv;
                _p.pj_x = _p.x + _p.face * _cj.pj_salida * FG_SUB;
                _p.pj_h = _cj.pj_alto * FG_SUB;
                _p.pj_vx = _p.face * _cj.pj_vel;
                _p.pj_t = 0;
            }
            if (_p.mv == FG_MV_THROWHIT) {
                if (_p.mv_t == fg_mvd(_p, FG_MV_THROWHIT).st && _o.st == FG_ST_THROWN) {
                    var _tm = fg_mvd(_p, FG_MV_THROWHIT);
                    _o.hp = max(0, _o.hp - _tm.dmg);
                    _o.combo += 1;
                    _p.sn_hith += 1;
                    fg_set_state(_o, FG_ST_AIRHIT);
                    _o.vh = _tm.launch;
                    _o.vx = _p.face * 900;
                    _o.h = 1;
                    _o.jug = FG_JUG_MAX;
                    _s.stop = max(_s.stop, _tm.stop);
                }
            }
            if (_fight && _p.hit_done == 1 && (_p.mv == FG_MV_JAB || _p.mv == FG_MV_MED || _p.mv == FG_MV_LOW || _p.mv == FG_MV_LOWM)) {
                var _esp_c = fg_pick_especial(_p, _in, 0);
                if (_esp_c >= 0) {
                    fg_start_move(_p, _esp_c);
                    break;
                }
            }
            if (_p.mv_t >= fg_mv_total(_p, _p.mv)) {
                var _was_crouch = fg_mvd(_p, _p.mv).crouch;
                _p.mv = -1;
                fg_set_state(_p, (_was_crouch == 1 && (_in & FG_IN_D) != 0) ? FG_ST_CROUCH : FG_ST_IDLE);
            }
        break;

        case FG_ST_HIT:
        case FG_ST_BLOCK:
            _p.x += _p.vx;
            _p.vx = (_p.vx * 85) div 100;
            if (_p.st == FG_ST_BLOCK) _p.crouch = ((_in & FG_IN_D) != 0) ? 1 : 0;
            _p.stun -= 1;
            if (_p.stun <= 0) {
                _p.stun = 0;
                _p.vx = 0;
                fg_set_state(_p, (_p.st == FG_ST_BLOCK && _p.crouch == 1) ? FG_ST_CROUCH : FG_ST_IDLE);
            }
        break;

        case FG_ST_AIRHIT:
            fg_move_air(_p);
            if (_p.h <= 0) {
                _p.h = 0;
                _p.vh = 0;
                _p.vx = 0;
                _p.jug = 0;
                _p.sn_kd += 1;
                fg_set_state(_p, (_p.hp <= 0) ? FG_ST_KO : FG_ST_KD);
            }
        break;

        case FG_ST_KD:
            if (_p.st_t >= 45) {
                fg_set_state(_p, FG_ST_IDLE);
                _p.inv = 8;
            }
        break;

        case FG_ST_THROWN:
            _p.x = _o.x + _o.face * 62 * FG_SUB;
            _p.h = 0;
            _p.vx = 0;
            if (_o.st != FG_ST_ATK || _o.mv != FG_MV_THROWHIT) fg_set_state(_p, FG_ST_IDLE);
        break;

        case FG_ST_LAND:
            _p.vx = 0;
            if (_p.st_t >= max(4, _p.lag)) {
                _p.lag = 0;
                fg_set_state(_p, FG_ST_IDLE);
            }
        break;

        case FG_ST_KO:
        case FG_ST_WIN:
            _p.vx = 0;
        break;
    }
}

function fg_move_air(_p) {
    _p.x += _p.vx;
    _p.h += _p.vh;
    _p.vh -= FG_GRAV;
}

function fg_land(_p) {
    _p.h = 0;
    _p.vh = 0;
    _p.vx = 0;
    _p.mv = -1;
    _p.air_atk = 0;
    fg_set_state(_p, FG_ST_LAND);
}

function fg_update_pj(_s, _i) {
    var _p = _s.pl[_i];
    if (_p.pj_on == 0) return;
    _p.pj_x += _p.pj_vx;
    _p.pj_t += 1;
    var _cc = fg_cam_centro(_s);
    var _hw = (FG_CAM_W div 2 + 60) * FG_SUB;
    if (_p.pj_x < _cc - _hw || _p.pj_x > _cc + _hw) _p.pj_on = 0;
}

function fg_cam_centro(_s) {
    var _mid = (_s.pl[0].x + _s.pl[1].x) div 2;
    var _half = (FG_CAM_W div 2) * FG_SUB;
    return clamp(_mid, _half, FG_STAGE_W * FG_SUB - _half);
}

function fg_push(_s, _ox0, _ox1) {
    var _a = _s.pl[0], _b = _s.pl[1];
    var _min = FG_PUSHW * 2 * FG_SUB;
    var _both_low = (_a.h < 120 * FG_SUB && _b.h < 120 * FG_SUB);
    if (_both_low && _a.st != FG_ST_THROWN && _b.st != FG_ST_THROWN) {
        var _d = abs(_a.x - _b.x);
        if (_d < _min) {
            var _ov = _min - _d;
            var _sa = (_a.x < _b.x) ? -1 : ((_a.x > _b.x) ? 1 : -_a.face);
            var _half = _ov div 2;
            _a.x += _sa * _half;
            _b.x -= _sa * (_ov - _half);
        }
    }
    for (var i = 0; i < 2; i += 1) {
        var _p = _s.pl[i];
        var _o = _s.pl[1 - i];
        var _lo = FG_WALL_L * FG_SUB, _hi = FG_WALL_R * FG_SUB;
        if (_p.x < _lo) {
            if (_both_low && _o.x - _p.x < _min) _o.x += _lo - _p.x;
            _p.x = _lo;
        }
        if (_p.x > _hi) {
            if (_both_low && _p.x - _o.x < _min) _o.x -= _p.x - _hi;
            _p.x = _hi;
        }
    }
    if (_a.st == FG_ST_THROWN || _b.st == FG_ST_THROWN) return;
    var _max = (FG_CAM_W - FG_CAM_M * 2) * FG_SUB;
    var _sep = abs(_a.x - _b.x);
    if (_sep <= _max) return;
    var _exc = _sep - _max;
    var _ia = (_a.x < _b.x) ? -1 : 1;
    var _da = max(0, (_a.x - _ox0) * _ia);
    var _db = max(0, (_b.x - _ox1) * -_ia);
    var _qa = min(_exc, _da);
    _a.x -= _ia * _qa;
    _exc -= _qa;
    var _qb = min(_exc, _db);
    _b.x += _ia * _qb;
    _exc -= _qb;
    if (_exc > 0) {
        var _ha = _exc div 2;
        _a.x -= _ia * _ha;
        _b.x += _ia * (_exc - _ha);
    }
}

function fg_hit_check(_s, _ins) {
    var _res = [0, 0];
    var _hx = [0, 0];
    var _mi = [0, 0];
    for (var i = 0; i < 2; i += 1) {
        var _a = _s.pl[i];
        var _d = _s.pl[1 - i];
        if (!fg_is_active(_a) || !fg_can_be_hit(_d)) continue;
        var _m = fg_mvd(_a, _a.mv);
        var _ax1 = (_a.face == 1) ? _a.x + _m.x1 * FG_SUB : _a.x - _m.x2 * FG_SUB;
        var _ax2 = (_a.face == 1) ? _a.x + _m.x2 * FG_SUB : _a.x - _m.x1 * FG_SUB;
        var _ay1 = _a.h + _m.y1 * FG_SUB;
        var _ay2 = _a.h + _m.y2 * FG_SUB;
        var _dw = fg_ch(_d).ancho;
        var _dx1 = _d.x - _dw * FG_SUB, _dx2 = _d.x + _dw * FG_SUB;
        var _dy1 = _d.h, _dy2 = _d.h + fg_hurt_top(_d) * FG_SUB;
        if (fg_overlap(_ax1, _ax2, _ay1, _ay2, _dx1, _dx2, _dy1, _dy2)) {
            _res[i] = 1;
            _hx[i] = _a.x;
            _mi[i] = _a.mv;
        }
    }
    for (var j = 0; j < 2; j += 1) {
        if (_res[j] == 0) continue;
        var _a2 = _s.pl[j];
        var _d2 = _s.pl[1 - j];
        var _mv2 = fg_mvd(_a2, _mi[j]);
        _a2.hit_done = 1;
        fg_apply_hit(_s, _a2, _d2, _ins[1 - j], _mv2, _hx[j]);
        if (_a2.h <= 0 && (_d2.x <= FG_WALL_L * FG_SUB || _d2.x >= FG_WALL_R * FG_SUB || abs(_d2.x - _a2.x) >= (FG_CAM_W - FG_CAM_M * 2 - 40) * FG_SUB)) {
            _a2.vx = ((_d2.x > _a2.x) ? -1 : 1) * (_mv2.push div 2);
        }
    }
}

function fg_pj_check(_s, _ins) {
    var _a = _s.pl[0], _b = _s.pl[1];
    if (_a.pj_on == 1 && _b.pj_on == 1 && abs(_a.pj_x - _b.pj_x) < (fg_ch(_a).pj_radio + fg_ch(_b).pj_radio) * FG_SUB) {
        _a.pj_on = 0;
        _b.pj_on = 0;
        return;
    }
    for (var i = 0; i < 2; i += 1) {
        var _p = _s.pl[i];
        var _d = _s.pl[1 - i];
        if (_p.pj_on == 0 || !fg_can_be_hit(_d)) continue;
        var _m = fg_mvd(_p, _p.pj_mv);
        var _r = fg_ch(_p).pj_radio * FG_SUB;
        var _dw = fg_ch(_d).ancho * FG_SUB;
        if (fg_overlap(_p.pj_x - _r, _p.pj_x + _r, _p.pj_h - _r, _p.pj_h + _r,
                _d.x - _dw, _d.x + _dw, _d.h, _d.h + fg_hurt_top(_d) * FG_SUB)) {
            _p.pj_on = 0;
            fg_apply_hit(_s, _p, _d, _ins[1 - i], _m, _p.pj_x - _p.pj_vx);
        }
    }
}

function fg_throw_check(_s) {
    var _t0 = (_s.pl[0].st == FG_ST_ATK && _s.pl[0].mv == FG_MV_THROW && _s.pl[0].mv_t == fg_mvd(_s.pl[0], FG_MV_THROW).st);
    var _t1 = (_s.pl[1].st == FG_ST_ATK && _s.pl[1].mv == FG_MV_THROW && _s.pl[1].mv_t == fg_mvd(_s.pl[1], FG_MV_THROW).st);
    if (_t0 && _t1) return;
    for (var i = 0; i < 2; i += 1) {
        if (!((i == 0) ? _t0 : _t1)) continue;
        var _a = _s.pl[i];
        var _d = _s.pl[1 - i];
        var _ok = (_d.h <= 0 && _d.inv == 0 && abs(_d.x - _a.x) <= FG_THROW_RANGE * FG_SUB
            && (fg_grounded_neutral(_d) || _d.st == FG_ST_LAND || (_d.st == FG_ST_DASHF && _d.st_t > fg_ch(_d).dash_mov) || (_d.st == FG_ST_DASHB && _d.invg == 0) || (_d.st == FG_ST_ATK && !fg_es_aereo(_d.mv) && _d.mv != FG_MV_THROWHIT)));
        if (!_ok) continue;
        _a.mv = FG_MV_THROWHIT;
        _a.mv_t = 0;
        _a.vx = 0;
        _d.mv = -1;
        _d.buf = 0;
        fg_set_state(_d, FG_ST_THROWN);
        _d.x = _a.x + _a.face * 62 * FG_SUB;
        return;
    }
}

function fg_face_update(_s) {
    for (var i = 0; i < 2; i += 1) {
        var _p = _s.pl[i];
        var _o = _s.pl[1 - i];
        if (fg_grounded_neutral(_p) || _p.st == FG_ST_LAND || _p.st == FG_ST_PREJUMP) {
            if (_o.x > _p.x) _p.face = 1;
            else if (_o.x < _p.x) _p.face = -1;
        }
    }
}

function fg_rounds(_s) {
    _s.ph_t += 1;
    var _a = _s.pl[0], _b = _s.pl[1];
    switch (_s.phase) {
        case FG_PH_INTRO:
            if (_s.ph_t >= FG_INTRO) { _s.phase = FG_PH_FIGHT; _s.ph_t = 0; }
        break;
        case FG_PH_FIGHT:
            if (_a.hp <= 0 || _b.hp <= 0) {
                _s.rwinner = (_a.hp <= 0 && _b.hp <= 0) ? -1 : ((_a.hp <= 0) ? 1 : 0);
                _s.phase = FG_PH_KO;
                _s.ph_t = 0;
                break;
            }
            _s.timer -= 1;
            if (_s.timer <= 0) {
                _s.timer = 0;
                _s.rwinner = (_a.hp == _b.hp) ? -1 : ((_a.hp > _b.hp) ? 0 : 1);
                _s.phase = FG_PH_KO;
                _s.ph_t = 0;
            }
        break;
        case FG_PH_KO:
            if (_s.ph_t == 60 && _s.rwinner >= 0) {
                var _w = _s.pl[_s.rwinner];
                if (_w.h <= 0 && _w.st != FG_ST_KO) {
                    _w.mv = -1;
                    fg_set_state(_w, FG_ST_WIN);
                }
            }
            if (_s.ph_t >= FG_KO_WAIT) {
                if (_s.rwinner == 0) _s.wins0 += 1;
                if (_s.rwinner == 1) _s.wins1 += 1;
                if (_s.wins0 >= FG_WINS || _s.wins1 >= FG_WINS) {
                    _s.winner = (_s.wins0 >= FG_WINS) ? 0 : 1;
                    _s.over = 1;
                    _s.phase = FG_PH_OVER;
                    _s.ph_t = 0;
                } else {
                    _s.round += 1;
                    fg_reset_round(_s);
                }
            }
        break;
        case FG_PH_OVER:
        break;
    }
}

function fg_select_step(_s, _ins) {
    var _n = fg_nchars();
    for (var i = 0; i < 2; i += 1) {
        var _p = _s.pl[i];
        var _in = _ins[i];
        var _press = _in & ~_p.prev_in;
        _p.prev_in = _in;
        var _cols = max(1, (_n + 1) div 2);
        if (_p.cur >= _n) _p.cur = _n - 1;
        if (_p.ok == 0) {
            var _col = _p.cur mod _cols;
            if ((_press & FG_IN_R) != 0 && _col < _cols - 1 && _p.cur + 1 < _n) _p.cur += 1;
            if ((_press & FG_IN_L) != 0 && _col > 0) _p.cur -= 1;
            if ((_press & FG_IN_U) != 0 && _p.cur >= _cols) _p.cur -= _cols;
            if ((_press & FG_IN_D) != 0 && _p.cur + _cols < _n) _p.cur += _cols;
            if ((_press & FG_IN_LP) != 0) _p.ok = 1;
        } else if ((_press & FG_IN_HP) != 0 && _s.ph_t < FG_SEL_PRE) {
            _p.ok = 0;
        }
    }
    if (_s.pl[0].ok == 1 && _s.pl[1].ok == 1) {
        _s.ph_t += 1;
        if (_s.ph_t >= FG_SEL_WAIT) {
            for (var j = 0; j < 2; j += 1) {
                _s.pl[j].ch = _s.pl[j].cur;
                _s.pl[j].ok = 0;
            }
            _s.round = 1;
            _s.partida += 1;
            _s.wins0 = 0;
            _s.wins1 = 0;
            _s.winner = -1;
            _s.over = 0;
            fg_reset_round(_s);
        }
    } else {
        _s.ph_t = 0;
    }
}

function fg_over_step(_s, _ins) {
    if (_s.ph_t < FG_OVER_WAIT) return;
    for (var i = 0; i < 2; i += 1) {
        var _p = _s.pl[i];
        if (((_ins[i] & ~_p.prev_in) & FG_IN_LP) != 0) _p.ok = 1;
    }
    if (_s.pl[0].ok == 1 && _s.pl[1].ok == 1) {
        for (var j = 0; j < 2; j += 1) {
            _s.pl[j].ok = 0;
            _s.pl[j].cur = _s.pl[j].ch;
            _s.pl[j].prev_in = _ins[j];
        }
        _s.phase = FG_PH_SELECT;
        _s.ph_t = 0;
        return true;
    }
    return false;
}

function fg_step(_s, _ins) {
    _s.frame += 1;
    if (_s.phase == FG_PH_SELECT) {
        fg_select_step(_s, _ins);
        return;
    }
    if (_s.phase == FG_PH_OVER && fg_over_step(_s, _ins)) return;
    var _in0 = _ins[0], _in1 = _ins[1];
    if (_s.phase != FG_PH_FIGHT) { _in0 = 0; _in1 = 0; }
    var _use = [_in0, _in1];
    var _frozen = (_s.stop > 0);
    fg_read(_s.pl[0], _in0, _frozen);
    fg_read(_s.pl[1], _in1, _frozen);
    if (_s.stop > 0) {
        _s.stop -= 1;
        return;
    }
    var _lento = (_s.phase == FG_PH_KO && _s.ph_t < 60 && (_s.pl[0].hp <= 0 || _s.pl[1].hp <= 0) && (_s.ph_t mod 3) != 0);
    if (!_lento) {
        var _ox0 = _s.pl[0].x;
        var _ox1 = _s.pl[1].x;
        fg_update_player(_s, 0, _in0);
        fg_update_player(_s, 1, _in1);
        fg_update_pj(_s, 0);
        fg_update_pj(_s, 1);
        fg_push(_s, _ox0, _ox1);
        fg_throw_check(_s);
        if (_s.phase == FG_PH_FIGHT) {
            fg_hit_check(_s, _use);
            fg_pj_check(_s, _use);
        }
    }
    fg_face_update(_s);
    fg_rounds(_s);
}

function fg_game() {
    var _g = {
        players   : 2,
        copy_into : fg_copy_into,
        step      : fg_step,
        checksum  : fg_checksum,
        describe  : fg_describe,
        corrupt   : fg_corrupt
    };
    _g.create = function(_seed, _np = 2) {
        return fg_state_new(_seed, _np);
    };
    return _g;
}
