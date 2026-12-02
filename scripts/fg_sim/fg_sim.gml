#macro FG_SUB        100
#macro FG_FLOOR      640
#macro FG_WALL_L     40
#macro FG_WALL_R     1240
#macro FG_STAGE_W    1280
#macro FG_CAM_W      980
#macro FG_CAM_M      46
#macro FG_HP         170
#macro FG_GRAV       120
#macro FG_PUSHW      26
#macro FG_TIME       5940
#macro FG_WINS       2
#macro FG_INTRO      90
#macro FG_KO_WAIT    150
#macro FG_BUF        6
#macro FG_MOT        10
#macro FG_JUG_MAX    6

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
#macro FG_ST_RUN     17
#macro FG_ST_RUNSTOP 18
#macro FG_KD_NORMAL  28
#macro FG_KD_RAPIDO  16
#macro FG_INTRO_CINE 330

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
#macro FG_MV_FWDM    12
#macro FG_MV_BACKM   13
#macro FG_MV_FWDL    14
#macro FG_MV_JAB2    15

#macro FG_PH_INTRO   0
#macro FG_PH_FIGHT   1
#macro FG_PH_KO      2
#macro FG_PH_OVER    3
#macro FG_PH_SELECT  4
#macro FG_MV_ESP0    16

#macro FG_CMD_QCF    0
#macro FG_CMD_QCB    1
#macro FG_CMD_DP     2
#macro FG_CMD_ABAJO  3
#macro FG_CMD_BF     4
#macro FG_CMD_BB     5
#macro FG_CMD_SUPER  6

#macro FG_TIPO_NORMAL     0
#macro FG_TIPO_PROYECTIL  1
#macro FG_TIPO_EMBESTIDA  2
#macro FG_TIPO_GOLPE      3
#macro FG_TIPO_PICADA     4
#macro FG_TIPO_CARRERA    5
#macro FG_TIPO_CINE       6

#macro FG_BARRA_MAX     300
#macro FG_BARRA_GOLPE   16
#macro FG_COSTO_ESP     25
#macro FG_COSTO_EX      100
#macro FG_COSTO_SUPER   200
#macro FG_COSTO_SUPER2  300
#macro FG_EX_VENTANA    3
#macro FG_EX_PAUSA      10
#macro FG_SUPER_PAUSA   20
#macro FG_SUPER_MOT     60
#macro FG_MOT_DOBLE     20
#macro FG_EX_BRILLO     45
#macro FG_BOOM_T        20
#macro FG_TEMBLOR_FUERTE 7
#macro FG_SEL_COLS   6
#macro FG_SEL_SLOTS  12
#macro FG_SEL_PRE    30
#macro FG_SEL_VS     150
#macro FG_SEL_WAIT   180
#macro FG_OVER_WAIT  90
#macro FG_STAGES     7

#macro FG_THROW_RANGE 92
#macro FG_AGARRE_BAJA 41
#macro FG_AGARRE_TECH 12

function fg_player_new() {
    return { x : 0, h : 0, vx : 0, vh : 0, face : 1, hp : FG_HP, st : FG_ST_IDLE, st_t : 0,
             mv : -1, mv_t : 0, hit_done : 0, stun : 0, jug : 0, air_atk : 0, prev_in : 0,
             buf : 0, buf_t : 0, mot : 0, mot_t : 0, inv : 0, crouch : 0, combo : 0,
             pj_on : 0, pj_x : 0, pj_h : 0, pj_vx : 0, pj_t : 0, ch : 0, cur : 0, ok : 0,
             mot_b : 0, mot_bt : 0, mot_d : 0, mot_dt : 0, pj_mv : 0, invg : 0, lag : 0,
             sn_atk : 0, sn_hitl : 0, sn_hith : 0, sn_blk : 0, sn_kd : 0,
             dash_d : 0, dash_t : 0, dash_q : 0,
             barra : 0, golpe : 0, brillo : 0, sfx : 0, sid : 0, boom : 0, boom_x : 0,
             tb : 0, bb_t : 0, bf_t : 0, q1_t : 0, q2_t : 0,
             chis_f : -1000, chis_x : 0, chis_y : 0, chis_k : 0, boom_g : 0,
             cf : 0, ct : 0, pose : 0, pfr : 0, lock : 0, ccon : 0,
             ch_k : 0, ch_f : -1000, sa_f : -1000, sa_x : 0, sa_y : 0, sa_n : 0, sa_m : 0, sa_d : 0, sa_s : 1,
             sb_f : -1000, sb_x : 0, sb_y : 0, sb_n : 0, sb_m : 0, sb_d : 0, sb_s : 1, sg_i : 0,
             ln_f : -1000, ln_x : 0, ln_y : 0, ln_n : 0, corre : 0, duro : 0, rapido : 0 };
}

function fg_reset_round(_s) {
    for (var i = 0; i < 2; i += 1) {
        var _p = _s.pl[i];
        _p.x = ((i == 0) ? 440 : 840) * FG_SUB;
        _p.h = 0; _p.vx = 0; _p.vh = 0;
        _p.face = (i == 0) ? 1 : -1;
        _p.hp = fg_ch(_p).hp;
        _p.st = FG_ST_IDLE; _p.st_t = 0;
        _p.mv = -1; _p.mv_t = 0; _p.hit_done = 0;
        _p.stun = 0; _p.jug = 0; _p.air_atk = 0;
        _p.buf = 0; _p.buf_t = 0; _p.mot = 0; _p.mot_t = 0;
        _p.mot_b = 0; _p.mot_bt = 0; _p.mot_d = 0; _p.mot_dt = 0; _p.pj_mv = 0; _p.invg = 0; _p.lag = 0;
        _p.dash_d = 0; _p.dash_t = 0; _p.dash_q = 0;
        _p.golpe = 0; _p.brillo = 0; _p.sfx = 0; _p.sid = 0; _p.boom = 0; _p.boom_x = 0;
        _p.tb = 0; _p.bb_t = 0; _p.bf_t = 0; _p.q1_t = 0; _p.q2_t = 0;
        _p.chis_f = -1000; _p.chis_x = 0; _p.chis_y = 0; _p.chis_k = 0; _p.boom_g = 0;
        _p.cf = 0; _p.ct = 0; _p.pose = 0; _p.pfr = 0; _p.lock = 0; _p.ccon = 0;
        _p.ch_k = 0; _p.ch_f = -1000; _p.sa_f = -1000; _p.sb_f = -1000; _p.ln_f = -1000;
        _p.corre = 0; _p.duro = 0; _p.rapido = 0;
        _p.inv = 0; _p.crouch = 0; _p.combo = 0;
        _p.pj_on = 0; _p.pj_x = 0; _p.pj_h = 0; _p.pj_vx = 0; _p.pj_t = 0;
    }
    _s.phase = FG_PH_INTRO;
    _s.ph_t = 0;
    _s.timer = FG_TIME;
    _s.stop = 0;
    _s.temblor = 0;
    _s.rwinner = -1;
}

function fg_state_new(_seed, _np) {
    var _s = { frame : 0, rng : (_seed mod 2147483646) + 1, np : 2, phase : FG_PH_INTRO, ph_t : 0,
               round : 1, timer : FG_TIME, stop : 0, wins0 : 0, wins1 : 0, rwinner : -1,
               winner : -1, over : 0, partida : 0, stage : 0, stage_cur : 0, stage_step : 0, temblor : 0, cine : 0,
               pl : [fg_player_new(), fg_player_new()] };
    fg_reset_round(_s);
    _s.phase = FG_PH_SELECT;
    return _s;
}

function fg_copy_into(_d, _o) {
    _d.frame = _o.frame; _d.rng = _o.rng; _d.np = _o.np; _d.phase = _o.phase; _d.ph_t = _o.ph_t;
    _d.round = _o.round; _d.timer = _o.timer; _d.stop = _o.stop; _d.wins0 = _o.wins0; _d.wins1 = _o.wins1;
    _d.rwinner = _o.rwinner; _d.winner = _o.winner; _d.over = _o.over; _d.partida = _o.partida;
    _d.stage = _o.stage; _d.stage_cur = _o.stage_cur; _d.stage_step = _o.stage_step; _d.temblor = _o.temblor; _d.cine = _o.cine;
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
        _a.barra = _b.barra; _a.golpe = _b.golpe; _a.brillo = _b.brillo; _a.sfx = _b.sfx; _a.sid = _b.sid;
        _a.boom = _b.boom; _a.boom_x = _b.boom_x;
        _a.tb = _b.tb; _a.bb_t = _b.bb_t; _a.bf_t = _b.bf_t; _a.q1_t = _b.q1_t; _a.q2_t = _b.q2_t;
        _a.chis_f = _b.chis_f; _a.chis_x = _b.chis_x; _a.chis_y = _b.chis_y; _a.chis_k = _b.chis_k; _a.boom_g = _b.boom_g;
        _a.cf = _b.cf; _a.ct = _b.ct; _a.pose = _b.pose; _a.pfr = _b.pfr; _a.lock = _b.lock; _a.ccon = _b.ccon;
        var _ex = fg_campos_fx();
        for (var e = 0; e < array_length(_ex); e += 1) _a[$ _ex[e]] = _b[$ _ex[e]];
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
    _c = fg_mix(_c, _s.stage); _c = fg_mix(_c, _s.stage_cur); _c = fg_mix(_c, _s.stage_step); _c = fg_mix(_c, _s.temblor); _c = fg_mix(_c, _s.cine);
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
        _c = fg_mix(_c, _p.barra); _c = fg_mix(_c, _p.golpe); _c = fg_mix(_c, _p.brillo); _c = fg_mix(_c, _p.sfx);
        _c = fg_mix(_c, _p.sid); _c = fg_mix(_c, _p.boom); _c = fg_mix(_c, _p.boom_x);
        _c = fg_mix(_c, _p.tb); _c = fg_mix(_c, _p.bb_t); _c = fg_mix(_c, _p.bf_t); _c = fg_mix(_c, _p.q1_t); _c = fg_mix(_c, _p.q2_t);
        _c = fg_mix(_c, _p.chis_f); _c = fg_mix(_c, _p.chis_x); _c = fg_mix(_c, _p.chis_y); _c = fg_mix(_c, _p.chis_k); _c = fg_mix(_c, _p.boom_g);
        _c = fg_mix(_c, _p.cf); _c = fg_mix(_c, _p.ct); _c = fg_mix(_c, _p.pose); _c = fg_mix(_c, _p.pfr); _c = fg_mix(_c, _p.lock); _c = fg_mix(_c, _p.ccon);
        var _ex = fg_campos_fx();
        for (var e = 0; e < array_length(_ex); e += 1) _c = fg_mix(_c, _p[$ _ex[e]]);
    }
    return _c;
}

function fg_describe(_s) {
    var _t = "frame " + string(_s.frame) + " fase " + string(_s.phase) + " ph_t " + string(_s.ph_t)
        + " ronda " + string(_s.round) + " timer " + string(_s.timer) + " stop " + string(_s.stop)
        + " wins " + string(_s.wins0) + "-" + string(_s.wins1) + " rwinner " + string(_s.rwinner)
        + " winner " + string(_s.winner) + " over " + string(_s.over) + " partida " + string(_s.partida)
        + " stage " + string(_s.stage) + "/" + string(_s.stage_cur) + "/" + string(_s.stage_step) + " temblor " + string(_s.temblor) + " cine " + string(_s.cine) + "\n";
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
            + " dash " + string(_p.dash_d) + "/" + string(_p.dash_t) + "/" + string(_p.dash_q)
            + " barra " + string(_p.barra) + " golpe " + string(_p.golpe) + " fx " + string(_p.brillo) + "/" + string(_p.sfx) + "/" + string(_p.sid)
            + " boom " + string(_p.boom) + "/" + string(_p.boom_x)
            + " cmd " + string(_p.tb) + "/" + string(_p.bb_t) + "/" + string(_p.bf_t) + "/" + string(_p.q1_t) + "/" + string(_p.q2_t)
            + " chispa " + string(_p.chis_f) + "/" + string(_p.chis_x) + "/" + string(_p.chis_y) + "/" + string(_p.chis_k) + "/" + string(_p.boom_g)
            + " fx2 " + fg_texto_fx(_p)
            + " cine " + string(_p.cf) + "/" + string(_p.ct) + "/" + string(_p.pose) + "/" + string(_p.pfr) + "/" + string(_p.lock) + "/" + string(_p.ccon) + "\n";
    }
    return _t;
}

function fg_campos_fx() {
    return ["corre", "duro", "rapido", "ch_k", "ch_f", "sa_f", "sa_x", "sa_y", "sa_n", "sa_m", "sa_d", "sa_s", "sb_f", "sb_x", "sb_y", "sb_n", "sb_m", "sb_d", "sb_s", "sg_i", "ln_f", "ln_x", "ln_y", "ln_n"];
}

function fg_texto_fx(_p) {
    var _ex = fg_campos_fx();
    var _t = "";
    for (var e = 0; e < array_length(_ex); e += 1) _t += string(_p[$ _ex[e]]) + "/";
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
    _p.golpe = 0;
    _p.sn_atk += 1;
    if (_mv >= FG_MV_ESP0) {
        _p.mot = 0;
        _p.mot_b = 0;
        _p.mot_d = 0;
        _p.tb = 0;
        _p.bb_t = 0;
        _p.bf_t = 0;
        _p.q1_t = 0;
        _p.q2_t = 0;
        var _me = fg_mvd(_p, _mv);
        if (_me.inv > 0) _p.invg = _me.inv;
        if (_me.tipo == FG_TIPO_PICADA) _p.vh = 0;
        if (_me.tipo == FG_TIPO_CINE) {
            _p.cf = 0;
            _p.ct = 12;
            _p.pose = 0;
            _p.pfr = 0;
            _p.lock = 0;
            _p.ccon = 0;
            _p.vx = 0;
            _p.invg = 2;
        }
    }
}

function fg_mv_golpe(_p) {
    var _m = fg_mvd(_p, _p.mv);
    if (_p.golpe == 1 && !is_undefined(_m[$ "g2"])) return _m.g2;
    return _m;
}

function fg_mv_ventana(_p, _m) {
    if (_p.golpe == 1 && !is_undefined(_m[$ "g2"])) return [_m.st + _m.g2_t, _m.g2.ac];
    return [_m.st, _m.ac];
}

function fg_temblar(_s, _v) {
    _s.temblor = max(_s.temblor, _v * 10);
}

function fg_chispa(_s, _a, _d, _hy, _bloqueo) {
    _a.chis_f = _s.frame;
    _a.chis_x = _d.x - _a.face * 8 * FG_SUB;
    var _lo = _d.h + 8 * FG_SUB;
    var _hi = _d.h + (fg_hurt_top(_d) - 8) * FG_SUB;
    _a.chis_y = clamp(_hy, _lo, max(_lo, _hi));
    _a.chis_k = _bloqueo ? 2 : ((_s.frame + _a.sn_hitl + _a.sn_hith) mod 2);
}

function fg_contra_tipo(_d) {
    if (_d.st != FG_ST_ATK || _d.mv < 0 || _d.mv == FG_MV_THROWHIT) return 0;
    var _m = fg_mvd(_d, _d.mv);
    if (_m.cmd == FG_CMD_SUPER || _m.nivel_fx >= 2) return 0;
    if (_d.invg > 0) return 0;
    var _v = fg_mv_ventana(_d, _m);
    if (_d.mv_t >= _v[0] + max(1, _v[1]) || _d.hit_done == 1) return 2;
    return 1;
}

function fg_sangre(_s, _a, _dmg, _lanza, _delay) {
    var _n = _lanza ? clamp((_dmg * 3) div 2, 8, 26) : clamp((_dmg * 6) div 5, 3, 14);
    if (_a.sg_i == 0) {
        _a.sa_f = _s.frame; _a.sa_x = _a.chis_x; _a.sa_y = _a.chis_y; _a.sa_n = _n; _a.sa_m = _lanza ? 1 : 0; _a.sa_d = _delay; _a.sa_s = _a.face;
    } else {
        _a.sb_f = _s.frame; _a.sb_x = _a.chis_x; _a.sb_y = _a.chis_y; _a.sb_n = _n; _a.sb_m = _lanza ? 1 : 0; _a.sb_d = _delay; _a.sb_s = _a.face;
    }
    _a.sg_i = 1 - _a.sg_i;
}

function fg_pagar(_p, _costo) {
    _p.barra = max(0, _p.barra - _costo);
}

function fg_activar(_s, _p, _m) {
    if (_m.nivel_fx >= 1) fg_temblar(_s, 5);
    if (_m.nivel_fx == 1) {
        _p.brillo = FG_EX_BRILLO;
        _p.sid = 1;
        _s.stop = max(_s.stop, FG_EX_PAUSA);
    } else if (_m.nivel_fx >= 2) {
        _p.brillo = FG_EX_BRILLO;
        _p.sfx = FG_SUPER_PAUSA;
        _p.sid = _m.nivel_fx;
        _s.stop = max(_s.stop, FG_SUPER_PAUSA);
    }
}

function fg_mv_total(_p, _mv) {
    var _m = fg_mvd(_p, _mv);
    return _m.st + _m.ac + _m.rc;
}

function fg_is_active(_p) {
    if (_p.st != FG_ST_ATK || _p.mv < 0 || _p.hit_done == 1) return false;
    if (_p.mv == FG_MV_THROW || _p.mv == FG_MV_THROWHIT) return false;
    var _m = fg_mvd(_p, _p.mv);
    var _v = fg_mv_ventana(_p, _m);
    if (_v[1] <= 0) return false;
    return (_p.mv_t >= _v[0] && _p.mv_t < _v[0] + _v[1]);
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

function fg_en_combo(_p) {
    return (_p.st == FG_ST_HIT || _p.st == FG_ST_AIRHIT || _p.st == FG_ST_THROWN);
}

function fg_apply_hit(_s, _a, _d, _din, _m, _from_x, _hy = -1) {
    var _dir = (_from_x > _d.x) ? -1 : 1;
    var _ht = fg_hurt_top(_d) * FG_SUB;
    if (_hy < 0) _hy = _d.h + _ht div 2;
    if (fg_can_block(_d, _din, _m.lvl, _from_x)) {
        fg_chispa(_s, _a, _d, _hy, true);
        _d.hp = max(1, _d.hp - (_m.dmg div 4));
        _d.crouch = ((_din & FG_IN_D) != 0) ? 1 : 0;
        fg_set_state(_d, FG_ST_BLOCK);
        _d.stun = _m.bs;
        _d.vx = _dir * _m.push;
        _d.mv = -1;
        _s.stop = max(_s.stop, (_m.stop div 2) + 2);
        _a.sn_blk += 1;
        return 1;
    }
    fg_chispa(_s, _a, _d, _hy, false);
    if (!fg_en_combo(_d)) _d.combo = 0;
    var _ck = fg_contra_tipo(_d);
    var _sup = (_a.st == FG_ST_ATK && _a.mv >= 0 && fg_mvd(_a, _a.mv).nivel_fx >= 2);
    var _tm = _m[$ "temblor"];
    if (is_undefined(_tm) || _tm < 0) {
        _tm = 6;
        if (_m.dmg <= 6) _tm = 3;
        else if (_m.dmg <= 10) _tm = 5;
        if (_m.launch > 0) _tm = max(_tm, FG_TEMBLOR_FUERTE);
    }
    fg_temblar(_s, _tm);
    var _dmg = _m.dmg;
    if (!_sup) {
        var _esc = clamp(100 - 10 * (_d.combo + 1 - 2), 40, 100);
        _dmg = (_dmg * _esc) div 100;
    }
    if (_ck == 1) _dmg = (_dmg * 120) div 100;
    if (_ck == 2) _dmg = (_dmg * 150) div 100;
    _dmg = max(1, _dmg);
    _d.duro = _sup ? 1 : 0;
    if (_ck > 0) {
        _a.ch_k = _ck;
        _a.ch_f = _s.frame;
    }
    fg_sangre(_s, _a, _dmg, _m.launch > 0, _m.stop);
    if (_ck > 0 || (_sup && _m.dmg >= 20)) {
        _a.ln_f = _s.frame;
        _a.ln_x = _d.x;
        var _lt = fg_hurt_top(_d) * FG_SUB;
        _a.ln_y = _d.h + _lt div 2;
        _a.ln_n = _m.dmg;
    }
    if (_a.lock == 1) _dmg = min(_dmg, _d.hp - 1);
    _d.hp = max(0, _d.hp - max(0, _dmg));
    _d.combo += 1;
    if (_m.dmg >= 10) _a.sn_hith += 1;
    else _a.sn_hitl += 1;
    _d.mv = -1;
    _d.buf = 0;
    _s.stop = max(_s.stop, _m.stop);
    var _air = (_d.h > 0 || _d.st == FG_ST_AIRHIT || _d.st == FG_ST_AIR);
    if (_d.hp <= 0 || _m.launch > 0 || _air) {
        var _vh = (_m.launch > 0) ? _m.launch : 1300;
        var _la = _m[$ "lev_aire"];
        if (_air && !is_undefined(_la) && _la > 0) _vh = max(_vh, _la);
        if (_d.hp <= 0) _vh = max(_vh, 1600);
        fg_set_state(_d, FG_ST_AIRHIT);
        _d.vh = _vh;
        _d.vx = _dir * (_m.push div 2 + 200);
        if (_d.h <= 0) _d.h = 1;
        _d.jug += 1;
    } else {
        fg_set_state(_d, FG_ST_HIT);
        _d.stun = _m.hs + ((_ck == 1) ? 4 : ((_ck == 2) ? 8 : 0));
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
    if (!_frozen) {
        if (_p.tb > 0) _p.tb -= 1;
        if (_p.bb_t > 0) _p.bb_t -= 1;
        if (_p.bf_t > 0) _p.bf_t -= 1;
        if (_p.q1_t > 0) _p.q1_t -= 1;
        if (_p.q2_t > 0) _p.q2_t -= 1;
    }
    if (!_dn && (_press & _b) != 0) {
        if (_p.tb > 0) _p.bb_t = FG_MOT;
        _p.tb = FG_MOT_DOBLE;
    }
    if (!_dn && (_press & _f) != 0 && _p.tb > 0) _p.bf_t = FG_MOT;
    var _mot_antes = _p.mot;
    if (_dn && !_fw && !_bk) { _p.mot = 1; _p.mot_t = FG_MOT; }
    else if (_dn && _fw && _p.mot >= 1) { _p.mot = 2; _p.mot_t = FG_MOT; }
    else if (!_dn && _fw && _p.mot >= 2) { _p.mot = 3; _p.mot_t = FG_MOT; }
    else if (!_frozen && _p.mot_t > 0) {
        _p.mot_t -= 1;
        if (_p.mot_t == 0) _p.mot = 0;
    }
    if (_mot_antes < 2 && _p.mot == 2 && _p.q1_t > 0) _p.q2_t = FG_MOT;
    if (_mot_antes == 2 && _p.mot == 3) _p.q1_t = FG_SUPER_MOT;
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
        case FG_CMD_BF:    return (_p.bf_t > 0);
        case FG_CMD_BB:    return (_p.bb_t > 0);
        case FG_CMD_SUPER: return (_p.q2_t > 0);
    }
    return false;
}

function fg_pick_especial(_p, _in, _aire) {
    if (_p.buf == 0) return -1;
    var _c = fg_ch(_p);
    var _n = array_length(_c.esp);
    var _espera = false;
    for (var _pasada = 0; _pasada < 4; _pasada += 1) {
        for (var k = 0; k < _n; k += 1) {
            var _slot = _c.esp[k];
            var _m = _c.mv[_slot];
            var _orden = 3;
            if (_m.cmd == FG_CMD_SUPER) _orden = 0;
            else if (_m.ex == 1) _orden = 1;
            else if (_m.cmd == FG_CMD_DP) _orden = 2;
            if (_orden != _pasada) continue;
            if (_m.aire != _aire) continue;
            if (_m.tipo == FG_TIPO_PROYECTIL && _p.pj_on != 0) continue;
            if (!fg_cmd_ok(_p, _in, _m.cmd)) continue;
            if (_m.ex == 1) {
                if ((_p.buf & _m.boton) != _m.boton) {
                    if ((_p.buf & _m.boton) != 0 && _p.barra >= _m.costo && FG_BUF - _p.buf_t < FG_EX_VENTANA) _espera = true;
                    continue;
                }
            } else if ((_p.buf & _m.boton) == 0) continue;
            if (_p.barra < _m.costo) continue;
            if (_espera && _m.ex == 0 && _m.cmd != FG_CMD_SUPER) return -2;
            return _slot;
        }
    }
    return _espera ? -2 : -1;
}

function fg_iniciar_especial(_s, _p, _mv) {
    var _m = fg_mvd(_p, _mv);
    fg_pagar(_p, _m.costo);
    fg_start_move(_p, _mv);
    fg_activar(_s, _p, _m);
}

function fg_super_cancel_ok(_p) {
    if (_p.h > 0) return false;
    if (_p.st == FG_ST_ATK && _p.mv >= 0 && !fg_es_aereo(_p.mv) && _p.mv != FG_MV_THROW && _p.mv != FG_MV_THROWHIT) {
        if (fg_mvd(_p, _p.mv).cmd == FG_CMD_SUPER) return false;
        return (_p.mv_t < 5 || _p.hit_done == 1 || _p.golpe == 1);
    }
    return false;
}

function fg_pick_super(_p, _in) {
    if (_p.buf == 0) return -1;
    var _c = fg_ch(_p);
    for (var k = 0; k < array_length(_c.esp); k += 1) {
        var _slot = _c.esp[k];
        var _m = _c.mv[_slot];
        if (_m.cmd != FG_CMD_SUPER) continue;
        if ((_p.buf & _m.boton) == 0) continue;
        if (_p.barra < _m.costo) continue;
        if (fg_cmd_ok(_p, _in, _m.cmd)) return _slot;
    }
    return -1;
}

function fg_pick_move(_p, _in) {
    if (_p.buf == 0) return -1;
    var _esp = fg_pick_especial(_p, _in, 0);
    if (_esp >= 0) return _esp;
    if (_esp == -2) return -1;
    var _lp = ((_p.buf & FG_IN_LP) != 0);
    var _hp = ((_p.buf & FG_IN_HP) != 0);
    var _mp = ((_p.buf & FG_IN_MP) != 0);
    if ((_lp && ((_in & FG_IN_HP) != 0)) || (_hp && ((_in & FG_IN_LP) != 0))) return FG_MV_THROW;
    var _down = ((_in & FG_IN_D) != 0);
    var _fw = ((_in & fg_fwd(_p)) != 0);
    var _bk = ((_in & fg_back(_p)) != 0);
    if (_hp) return _down ? FG_MV_UPP : FG_MV_HVY;
    if (_mp) {
        if (_down) return FG_MV_LOWM;
        if (_fw && fg_tiene_golpe(_p, FG_MV_FWDM)) return FG_MV_FWDM;
        if (_bk && fg_tiene_golpe(_p, FG_MV_BACKM)) return FG_MV_BACKM;
        return FG_MV_MED;
    }
    if (_lp) {
        if (_down) return FG_MV_LOW;
        if (_fw && fg_tiene_golpe(_p, FG_MV_FWDL)) return FG_MV_FWDL;
        return FG_MV_JAB;
    }
    return -1;
}

function fg_tiene_golpe(_p, _mv) {
    return (fg_chars()[_p.ch].anim[_mv].spr != -1);
}

function fg_update_player(_s, _i, _in) {
    var _p = _s.pl[_i];
    var _o = _s.pl[1 - _i];
    _p.st_t += 1;
    if (_p.combo > 0 && !fg_en_combo(_p)) _p.combo = 0;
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
                    if (_mvn >= FG_MV_ESP0) fg_iniciar_especial(_s, _p, _mvn);
                    else fg_start_move(_p, _mvn);
                    break;
                }
                if ((_in & FG_IN_U) != 0) {
                    fg_set_state(_p, FG_ST_PREJUMP);
                    _p.vx = 0;
                    break;
                }
                if (_p.dash_q == 1) {
                    fg_set_state(_p, (fg_ch(_p).tiene_carrera == 1) ? FG_ST_RUN : FG_ST_DASHF);
                    _p.vx = 0;
                    break;
                }
                if (_p.dash_q == 2 && fg_ch(_p).tiene_backdash == 1) {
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
            if (_fight) {
                var _esp_d = fg_pick_especial(_p, _in, 0);
                if (_esp_d >= 0) {
                    fg_iniciar_especial(_s, _p, _esp_d);
                    break;
                }
            }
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

        case FG_ST_RUN:
            var _cr = fg_ch(_p);
            if (_fight) {
                var _mvr = fg_pick_move(_p, _in);
                if (_mvr >= 0) {
                    if (_mvr >= FG_MV_ESP0) fg_iniciar_especial(_s, _p, _mvr);
                    else {
                        fg_start_move(_p, _mvr);
                        _p.vx = _p.face * (_cr.run_vel div 2);
                    }
                    break;
                }
                if ((_in & FG_IN_U) != 0) {
                    fg_set_state(_p, FG_ST_PREJUMP);
                    _p.corre = 1;
                    _p.vx = 0;
                    break;
                }
            }
            var _sigue = _fight && (_in & fg_fwd(_p)) != 0 && (_in & FG_IN_D) == 0;
            if (_p.st_t > _cr.run_arr && (!_sigue || _p.st_t > _cr.run_arr + _cr.run_max)) {
                fg_set_state(_p, FG_ST_RUNSTOP);
                break;
            }
            var _rv = (_p.st_t >= _cr.run_arr) ? _cr.run_vel : (_cr.run_vel * _p.st_t) div _cr.run_arr;
            _p.vx = _p.face * _rv;
            _p.x += _p.vx;
            if (_p.combo > 0 && _o.st != FG_ST_ATK) _p.combo = 0;
        break;

        case FG_ST_RUNSTOP:
            _p.vx = (_p.vx * 6) div 10;
            _p.x += _p.vx;
            if (_p.st_t >= fg_ch(_p).run_freno) {
                _p.vx = 0;
                fg_set_state(_p, FG_ST_IDLE);
            }
        break;

        case FG_ST_PREJUMP:
            if (_p.st_t >= 3) {
                var _dx = 0;
                if ((_in & FG_IN_R) != 0) _dx = 1;
                if ((_in & FG_IN_L) != 0) _dx -= 1;
                fg_set_state(_p, FG_ST_AIR);
                _p.vh = fg_ch(_p).salto_vh;
                _p.vx = _dx * fg_ch(_p).salto_vx;
                if (_p.corre == 1 && _dx == _p.face) _p.vx = _dx * fg_ch(_p).run_salto_vx;
                _p.corre = 0;
                _p.h = 1;
                _p.air_atk = 0;
            }
        break;

        case FG_ST_AIR:
            if (_fight && _p.air_atk == 0 && _p.buf != 0) {
                _p.air_atk = 1;
                var _esp_a = fg_pick_especial(_p, _in, 1);
                if (_esp_a >= 0) {
                    fg_iniciar_especial(_s, _p, _esp_a);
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
            if (_fight && fg_super_cancel_ok(_p)) {
                var _sup = fg_pick_super(_p, _in);
                if (_sup >= 0) {
                    fg_iniciar_especial(_s, _p, _sup);
                    break;
                }
            }
            if (fg_es_aereo(_p.mv)) {
                fg_move_air(_p);
                if (_p.h <= 0) fg_land(_p);
                break;
            }
            var _mm = fg_mvd(_p, _p.mv);
            if (_mm.tipo == FG_TIPO_CINE) {
                fg_cine_update(_s, _p, _o, _mm, _in, _i);
                break;
            }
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
            if (_mm.tipo == FG_TIPO_CARRERA) {
                if (_p.mv_t == _mm.st) {
                    _p.vx = _p.face * _mm.vel;
                    if (_mm.nivel_fx == 1) fg_temblar(_s, 4);
                    if (_mm.nivel_fx >= 2) fg_temblar(_s, 8);
                }
                else if (_p.mv_t > _mm.st) {
                    var _fr = (_p.mv_t >= _mm.st + _mm.ac) ? _mm.freno_rc : _mm.freno;
                    var _kf = 1000 - _fr;
                    _p.vx = (_p.vx * _kf) div 1000;
                }
                if (_mm.g2_t >= 0 && _p.golpe == 0 && _p.hit_done == 1 && _p.mv_t == _mm.st + _mm.g2_t) {
                    _p.golpe = 1;
                    _p.hit_done = 0;
                }
                _p.x += _p.vx;
                if (_p.mv_t >= fg_mv_total(_p, _p.mv)) {
                    _p.mv = -1;
                    _p.vx = 0;
                    _p.golpe = 0;
                    fg_set_state(_p, FG_ST_IDLE);
                }
                break;
            }
            if (_mm.tipo == FG_TIPO_EMBESTIDA && _p.hit_done == 0 && _p.mv_t > _mm.st && _p.mv_t <= _mm.st + _mm.ac) {
                _p.vx = _p.face * _mm.vel;
            }
            if (_mm.avance != 0 && _p.mv_t == _mm.avance_t) _p.vx = _p.face * _mm.avance;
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
            if (_p.mv == FG_MV_THROWHIT && _o.st == FG_ST_THROWN) {
                var _tm = fg_mvd(_p, FG_MV_THROWHIT);
                if (_p.mv_t < _tm.st && _p.mv_t >= 4 && ((_p.mv_t - 4) mod 6) == 0) {
                    _o.hp = max(1, _o.hp - 1);
                    _o.combo += 1;
                    _p.sn_hitl += 1;
                    _s.stop = max(_s.stop, 3);
                    fg_temblar(_s, 2);
                }
                if (_p.mv_t == _tm.st) {
                    _o.hp = max(0, _o.hp - 1 - _tm.dmg);
                    _o.combo += 1;
                    _p.sn_hith += 1;
                    _p.barra = min(FG_BARRA_MAX, _p.barra + FG_BARRA_GOLPE);
                    fg_set_state(_o, FG_ST_AIRHIT);
                    _o.duro = 1;
                    _o.vh = _tm.launch;
                    _o.vx = _p.face * _tm.push;
                    _o.h = 1;
                    _o.jug = FG_JUG_MAX;
                    _s.stop = max(_s.stop, _tm.stop);
                    fg_temblar(_s, FG_TEMBLOR_FUERTE);
                }
            }
            if (_fight && _p.mv_t < 5 && _p.mv < FG_MV_ESP0 && _p.mv != FG_MV_THROW && _p.mv != FG_MV_THROWHIT) {
                var _esp_k = fg_pick_especial(_p, _in, 0);
                if (_esp_k >= 0) {
                    fg_iniciar_especial(_s, _p, _esp_k);
                    break;
                }
            }
            if (_fight && _p.hit_done == 1 && (_o.st == FG_ST_HIT || _o.st == FG_ST_AIRHIT) && (_p.mv == FG_MV_JAB || _p.mv == FG_MV_MED || _p.mv == FG_MV_LOW || _p.mv == FG_MV_LOWM || _p.mv == FG_MV_JAB2)) {
                var _esp_c = fg_pick_especial(_p, _in, 0);
                if (_esp_c >= 0) {
                    fg_iniciar_especial(_s, _p, _esp_c);
                    break;
                }
            }
            if (_fight && _p.mv == FG_MV_JAB && _p.hit_done == 1 && (_p.buf & FG_IN_LP) != 0 && (_in & FG_IN_D) == 0 && fg_tiene_golpe(_p, FG_MV_JAB2)) {
                fg_start_move(_p, FG_MV_JAB2);
                break;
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
                fg_temblar(_s, FG_TEMBLOR_FUERTE);
                fg_set_state(_p, (_p.hp <= 0) ? FG_ST_KO : FG_ST_KD);
            }
        break;

        case FG_ST_KD:
            if (_p.duro == 0 && _p.st_t >= 4 && (_p.buf & FG_IN_ATK) != 0) _p.rapido = 1;
            if (_p.st_t >= ((_p.rapido == 1) ? FG_KD_RAPIDO : FG_KD_NORMAL)) {
                _p.buf = 0;
                _p.rapido = 0;
                _p.duro = 0;
                fg_set_state(_p, FG_ST_IDLE);
                _p.inv = 8;
            }
        break;

        case FG_ST_THROWN:
            _p.x = _o.x + _o.face * 3 * FG_SUB;
            _p.h = -FG_AGARRE_BAJA * FG_SUB;
            _p.vx = 0;
            _p.face = -_o.face;
            if (_o.st != FG_ST_ATK || _o.mv != FG_MV_THROWHIT) {
                _p.h = 0;
                fg_set_state(_p, FG_ST_IDLE);
                break;
            }
            if (_p.st_t <= FG_AGARRE_TECH && (_p.buf & (FG_IN_LP | FG_IN_HP)) == (FG_IN_LP | FG_IN_HP)) {
                _p.h = 0;
                _p.buf = 0;
                _p.x = _o.x + _o.face * 40 * FG_SUB;
                _o.mv = -1;
                fg_set_state(_o, FG_ST_HIT);
                _o.stun = 30;
                _o.vx = -_o.face * 1000;
                fg_set_state(_p, FG_ST_HIT);
                _p.stun = 30;
                _p.face = -_o.face;
                _p.vx = -_p.face * 1000;
                _s.stop = max(_s.stop, 10);
                _o.sn_blk += 1;
            }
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

function fg_congelado(_s, _i) {
    var _p = _s.pl[_i];
    var _o = _s.pl[1 - _i];
    if (_o.st != FG_ST_ATK || _o.mv < 0) return false;
    if (fg_mvd(_o, _o.mv).tipo != FG_TIPO_CINE) return false;
    if (_o.cf != 3 && _o.cf != 4) return false;
    return (_p.st == FG_ST_HIT || _p.st == FG_ST_AIRHIT);
}

function fg_cine_caja(_p, _o, _g) {
    var _ax1 = (_p.face == 1) ? _p.x + _g[0] * FG_SUB : _p.x - _g[1] * FG_SUB;
    var _ax2 = (_p.face == 1) ? _p.x + _g[1] * FG_SUB : _p.x - _g[0] * FG_SUB;
    var _dw = fg_ch(_o).ancho * FG_SUB;
    return fg_overlap(_ax1, _ax2, _p.h + _g[2] * FG_SUB, _p.h + _g[3] * FG_SUB, _o.x - _dw, _o.x + _dw, _o.h, _o.h + fg_hurt_top(_o) * FG_SUB);
}

function fg_cine_golpe(_s, _p, _o, _g, _din, _seguro = false) {
    if (!fg_can_be_hit(_o)) return 0;
    if (!_seguro && !fg_cine_caja(_p, _o, _g)) return 0;
    var _m = fg_mv_nuevo(0, 1, 0, _g[0], _g[1], _g[2], _g[3], _g[4], _g[7], 14, _g[6], _g[8], FG_NIVEL_MEDIO, _g[5], 0);
    _m.temblor = _g[9];
    var _ym = (_g[2] + _g[3]) * FG_SUB;
    var _r = fg_apply_hit(_s, _p, _o, _din, _m, _p.x, _p.h + _ym div 2);
    _p.barra = min(FG_BARRA_MAX, _p.barra + FG_BARRA_GOLPE);
    return _r;
}

function fg_cine_update(_s, _p, _o, _m, _in, _i) {
    var _cn = _m.cine;
    var _din = fg_entrada_de(_s, 1 - _i);
    switch (_p.cf) {
        case 0:
            _p.invg = 2;
            _p.ct -= 1;
            if (_p.ct == 8) _p.pfr = 1;
            if (_p.ct == 4) _p.pfr = 2;
            _p.brillo = max(_p.brillo, 10);
            if (_p.ct <= 0) {
                _p.pose = 1;
                _p.pfr = 2;
                _p.cf = 1;
                _p.ct = 18;
                _p.vx = _p.face * _cn.carrera;
            }
        break;
        case 1:
            _p.invg = 2;
            _p.ct -= 1;
            if (abs(_o.x - _p.x) < _cn.cerca * FG_SUB || _p.ct <= 0) {
                _p.vx = 0;
                _p.cf = 2;
                _p.ct = 14;
                _p.ccon = 0;
                _p.pose = 2;
                _p.pfr = 2;
            }
        break;
        case 2:
            _p.ct -= 1;
            _p.vx = (_p.vx * 8) div 10;
            if (_p.ccon == 0 && _p.ct >= 6) _p.ccon = fg_cine_golpe(_s, _p, _o, _cn.abre, _din);
            if (_p.ccon == 2) {
                _p.cf = 3;
                _p.ct = 0;
                _p.lock = 1;
                fg_cine_atrapar(_p, _o, _cn);
            } else if (_p.ccon == 1 || _p.ct <= 0) {
                _p.pose = 0;
                _p.pfr = 7;
                _p.cf = 6;
                _p.ct = 50;
            }
        break;
        case 3:
            _p.invg = 2;
            var _tl = _cn.tl;
            for (var k = 0; k < array_length(_tl); k += 1) {
                var _e = _tl[k];
                if (_e[0] != _p.ct) continue;
                _p.pose = _e[1];
                _p.pfr = _e[2];
                if (_e[3] != 0) _p.vx = _p.face * _e[3];
                if (_e[4] >= 0) {
                    fg_cine_golpe(_s, _p, _o, _cn.golpes[_e[4]], _din, true);
                    fg_temblar(_s, 4);
                }
            }
            _p.ct += 1;
            _p.vx = (_p.vx * 8) div 10;
            if (_p.ct > _cn.fin) {
                _p.cf = 4;
                _p.ct = 5;
                _p.pose = 0;
                _p.pfr = 0;
                _p.vx = 0;
            }
        break;
        case 4:
            _p.invg = 2;
            _p.ct -= 1;
            if (_p.ct == 3) _p.pfr = 1;
            if (_p.ct == 1) _p.pfr = 2;
            _p.brillo = max(_p.brillo, 10);
            if (_p.ct <= 0) {
                _p.pfr = 3;
                _p.cf = 5;
                _p.ct = 24;
                _p.ccon = 0;
                _p.lock = 0;
                _p.vx = _p.face * _cn.remate_vel;
                fg_temblar(_s, 10);
            }
        break;
        case 5:
            _p.invg = 2;
            _p.ct -= 1;
            var _cq = 24 - _p.ct;
            _p.pfr = 3 + (_cq div 5) mod 4;
            _p.vx = (_p.vx * 94) div 100;
            if (_p.ccon == 0 && _p.ct == 23) {
                fg_cine_atrapar(_p, _o, _cn);
                _p.ccon = fg_cine_golpe(_s, _p, _o, _cn.remate, _din, true);
            }
            if (_p.ccon > 0) {
                fg_temblar(_s, 24);
                _p.boom = FG_BOOM_T;
                _p.boom_g = 1;
                _p.boom_x = _p.x + _p.face * 113 * FG_SUB;
                _p.pfr = 7;
                _p.cf = 6;
                _p.ct = 40;
                _p.invg = 0;
            } else if (_p.ct <= 0) {
                _p.pfr = 7;
                _p.cf = 6;
                _p.ct = 50;
                _p.invg = 0;
            }
        break;
        case 6:
            _p.ct -= 1;
            if (_p.ct == 14) _p.pfr = 8;
            _p.vx = (_p.vx * 88) div 100;
            if (_p.ct <= 0) {
                _p.x += _p.vx;
                _p.vx = 0;
                _p.mv = -1;
                _p.lock = 0;
                fg_set_state(_p, FG_ST_IDLE);
                return;
            }
        break;
    }
    _p.x += _p.vx;
}

function fg_cine_atrapar(_p, _o, _cn) {
    var _lo = FG_WALL_L * FG_SUB, _hi = FG_WALL_R * FG_SUB;
    var _dx = _cn.cerca * FG_SUB;
    var _nx = clamp(_p.x + _p.face * _dx, _lo, _hi);
    _p.x = _nx - _p.face * _dx;
    _o.x = _nx;
    _o.h = 0;
    _o.vh = 0;
    _o.vx = 0;
    _o.face = -_p.face;
    fg_set_state(_o, FG_ST_HIT);
    _o.stun = 60;
}

function fg_entrada_de(_s, _i) {
    return _s.pl[_i].prev_in;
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
    var _mg = [0, 0];
    for (var i = 0; i < 2; i += 1) {
        var _a = _s.pl[i];
        var _d = _s.pl[1 - i];
        if (!fg_is_active(_a) || !fg_can_be_hit(_d)) continue;
        var _m = fg_mv_golpe(_a);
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
            _mg[i] = _m;
        }
    }
    for (var j = 0; j < 2; j += 1) {
        if (_res[j] == 0) continue;
        var _a2 = _s.pl[j];
        var _d2 = _s.pl[1 - j];
        var _mv2 = _mg[j];
        var _mb = fg_mvd(_a2, _mi[j]);
        _a2.hit_done = 1;
        var _ym = (_mv2.y1 + _mv2.y2) * FG_SUB;
        fg_apply_hit(_s, _a2, _d2, _ins[1 - j], _mv2, _hx[j], _a2.h + _ym div 2);
        _a2.barra = min(FG_BARRA_MAX, _a2.barra + FG_BARRA_GOLPE);
        if (_mb.rc_hit >= 0 && _a2.st == FG_ST_ATK && _a2.mv == _mi[j]) {
            _a2.mv_t = max(_a2.mv_t, fg_mv_total(_a2, _mi[j]) - _mb.rc_hit);
            _a2.invg = 0;
            if (_mb.nivel_fx >= 2) {
                fg_temblar(_s, 16);
                _a2.boom_g = 0;
                _a2.boom = FG_BOOM_T;
                _a2.boom_x = _a2.x + _a2.face * 100 * FG_SUB;
            }
        }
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
            fg_apply_hit(_s, _p, _d, _ins[1 - i], _m, _p.pj_x - _p.pj_vx, _p.pj_h);
            _p.barra = min(FG_BARRA_MAX, _p.barra + 6);
        }
    }
}

function fg_agarre_activo(_p) {
    if (_p.st != FG_ST_ATK || _p.mv != FG_MV_THROW) return false;
    var _m = fg_mvd(_p, FG_MV_THROW);
    return (_p.mv_t >= _m.st && _p.mv_t < _m.st + max(1, _m.ac));
}

function fg_throw_check(_s, _ins) {
    var _t0 = fg_agarre_activo(_s.pl[0]);
    var _t1 = fg_agarre_activo(_s.pl[1]);
    if (_t0 && _t1) return;
    for (var i = 0; i < 2; i += 1) {
        if (!((i == 0) ? _t0 : _t1)) continue;
        var _a = _s.pl[i];
        var _d = _s.pl[1 - i];
        var _ok = (_d.h <= 0 && _d.inv == 0 && _d.invg == 0 && abs(_d.x - _a.x) <= FG_THROW_RANGE * FG_SUB
            && (fg_grounded_neutral(_d) || _d.st == FG_ST_LAND || _d.st == FG_ST_RUN || _d.st == FG_ST_RUNSTOP || (_d.st == FG_ST_DASHF && _d.st_t > fg_ch(_d).dash_mov) || (_d.st == FG_ST_DASHB && _d.invg == 0) || (_d.st == FG_ST_ATK && !fg_es_aereo(_d.mv) && _d.mv != FG_MV_THROWHIT)));
        if (!_ok) continue;
        _a.mv = FG_MV_THROWHIT;
        _a.mv_t = 0;
        _a.vx = 0;
        if ((_ins[i] & fg_back(_a)) != 0) {
            _a.face = -_a.face;
            _a.x -= _a.face * 13 * FG_SUB;
        }
        _d.mv = -1;
        _d.buf = 0;
        fg_set_state(_d, FG_ST_THROWN);
        _d.x = _a.x + _a.face * 3 * FG_SUB;
        _d.h = -FG_AGARRE_BAJA * FG_SUB;
        _d.face = -_a.face;
        _d.combo += 1;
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
    var _pr = [0, 0];
    for (var k = 0; k < 2; k += 1) {
        _pr[k] = _ins[k] & ~_s.pl[k].prev_in;
        _s.pl[k].prev_in = _ins[k];
    }
    if (_s.stage_step == 1) {
        if ((_pr[0] & FG_IN_R) != 0) _s.stage_cur = (_s.stage_cur + 1) mod FG_STAGES;
        if ((_pr[0] & FG_IN_L) != 0) _s.stage_cur = (_s.stage_cur + FG_STAGES - 1) mod FG_STAGES;
        if ((_pr[0] & FG_IN_LP) != 0) {
            _s.stage = _s.stage_cur;
            _s.stage_step = 2;
            _s.ph_t = 0;
            return;
        }
        for (var c = 0; c < 2; c += 1) {
            if ((_pr[c] & FG_IN_HP) != 0) {
                _s.pl[c].ok = 0;
                _s.stage_step = 0;
                _s.ph_t = 0;
                return;
            }
        }
        return;
    }
    if (_s.stage_step == 2) {
        for (var c2 = 0; c2 < 2; c2 += 1) {
            if ((_pr[c2] & FG_IN_HP) != 0 && _s.ph_t < FG_SEL_PRE) {
                _s.stage_step = 1;
                _s.stage_cur = _s.stage;
                _s.ph_t = 0;
                return;
            }
        }
        _s.ph_t += 1;
        if (_s.ph_t >= FG_SEL_WAIT) {
            for (var j = 0; j < 2; j += 1) {
                _s.pl[j].ch = _s.pl[j].cur;
                _s.pl[j].ok = 0;
                _s.pl[j].barra = 0;
            }
            _s.stage_step = 0;
            _s.round = 1;
            _s.partida += 1;
            _s.wins0 = 0;
            _s.wins1 = 0;
            _s.winner = -1;
            _s.over = 0;
            fg_reset_round(_s);
            _s.cine = FG_INTRO_CINE;
        }
        return;
    }
    for (var i = 0; i < 2; i += 1) {
        var _p = _s.pl[i];
        var _press = _pr[i];
        var _cols = max(1, (_n + 1) div 2);
        if (_p.cur >= _n) _p.cur = _n - 1;
        if (_p.ok == 0) {
            var _col = _p.cur mod _cols;
            if ((_press & FG_IN_R) != 0 && _col < _cols - 1 && _p.cur + 1 < _n) _p.cur += 1;
            if ((_press & FG_IN_L) != 0 && _col > 0) _p.cur -= 1;
            if ((_press & FG_IN_U) != 0 && _p.cur >= _cols) _p.cur -= _cols;
            if ((_press & FG_IN_D) != 0 && _p.cur + _cols < _n) _p.cur += _cols;
            if ((_press & FG_IN_LP) != 0) _p.ok = 1;
        } else if ((_press & FG_IN_HP) != 0) {
            _p.ok = 0;
        }
    }
    _s.ph_t = 0;
    if (_s.pl[0].ok == 1 && _s.pl[1].ok == 1) {
        _s.stage_step = 1;
        _s.stage_cur = _s.stage;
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
        _s.stage_step = 0;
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
    _s.temblor = (_s.temblor * 9) div 10;
    if (_s.temblor < 10) _s.temblor = 0;
    for (var q = 0; q < 2; q += 1) {
        var _pq = _s.pl[q];
        if (_pq.sfx > 0) _pq.sfx -= 1;
        if (_pq.boom > 0) _pq.boom -= 1;
        if (!_frozen && _pq.brillo > 0) _pq.brillo -= 1;
        if (_pq.sfx <= 0 && _pq.brillo <= 0 && _pq.st != FG_ST_ATK) _pq.sid = 0;
    }
    fg_read(_s.pl[0], _in0, _frozen);
    fg_read(_s.pl[1], _in1, _frozen);
    if (_s.stop > 0) {
        _s.stop -= 1;
        return;
    }
    if (_s.phase == FG_PH_INTRO && _s.cine > 0) {
        _s.cine -= 1;
        if (_s.cine > 40 && _s.cine < FG_INTRO_CINE - 20 && ((_ins[0] | _ins[1]) & FG_IN_ATK) != 0) _s.cine = 0;
        fg_face_update(_s);
        return;
    }
    if (_s.phase != FG_PH_INTRO) _s.cine = 0;
    var _lento = (_s.phase == FG_PH_KO && _s.ph_t < 60 && (_s.pl[0].hp <= 0 || _s.pl[1].hp <= 0) && (_s.ph_t mod 3) != 0);
    if (!_lento) {
        var _ox0 = _s.pl[0].x;
        var _ox1 = _s.pl[1].x;
        var _cg0 = fg_congelado(_s, 0);
        var _cg1 = fg_congelado(_s, 1);
        if (!_cg0) fg_update_player(_s, 0, _in0);
        if (!_cg1) fg_update_player(_s, 1, _in1);
        fg_update_pj(_s, 0);
        fg_update_pj(_s, 1);
        fg_push(_s, _ox0, _ox1);
        fg_throw_check(_s, _use);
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
