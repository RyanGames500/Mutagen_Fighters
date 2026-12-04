#macro FG_SIM_VERSION 41

#macro FG_DEBIL     0
#macro FG_MEDIO     1
#macro FG_FUERTE    2
#macro FG_BAJO      3
#macro FG_UPPER     4
#macro FG_AEREO     5
#macro FG_AGARRE    7
#macro FG_LANZA     8
#macro FG_AGACHADO_DEBIL  3
#macro FG_AGACHADO_MEDIO  9
#macro FG_AGACHADO_FUERTE 4
#macro FG_AEREO_DEBIL     5
#macro FG_AEREO_MEDIO     10
#macro FG_AEREO_FUERTE    11
#macro FG_ADELANTE_MEDIO  12
#macro FG_ATRAS_MEDIO     13
#macro FG_ADELANTE_DEBIL  14
#macro FG_DEBIL_2         15
#macro FG_ADELANTE_FUERTE 16

#macro FG_NIVEL_MEDIO 0
#macro FG_NIVEL_BAJO  1
#macro FG_NIVEL_ALTO  2

function fg_chars() {
    if (!variable_global_exists("fg_lista_chars")) {
        global.fg_lista_chars = [
            fg_char_joe(),
            fg_char_lex(),
			fg_char_blitsen(),
			fg_char_saori(),
			fg_char_scar(),
			fg_char_brad(),
			fg_char_mayel(),
			fg_char_danny(),
			fg_char_shingo()
        ];
        for (var i = 0; i < array_length(global.fg_lista_chars); i += 1) fg_completar(global.fg_lista_chars[i]);
    }
    return global.fg_lista_chars;
}

function fg_nchars() { return array_length(fg_chars()); }
function fg_ch(_p) { return fg_chars()[_p.ch]; }
function fg_mvd(_p, _mv) { return fg_chars()[_p.ch].mv[_mv]; }

function fg_mv_nuevo(_st, _ac, _rc, _x1, _x2, _y1, _y2, _dmg, _hs, _bs, _push, _stop, _lvl, _launch, _crouch) {
    return { st : _st, ac : _ac, rc : _rc, x1 : _x1, x2 : _x2, y1 : _y1, y2 : _y2, dmg : _dmg, hs : _hs, bs : _bs,
             push : _push, stop : _stop, lvl : _lvl, launch : _launch, crouch : _crouch,
             tipo : FG_TIPO_NORMAL, cmd : -1, aire : 0, boton : FG_IN_ATK, inv : 0, vel : 0, caida_vx : 0, caida_vh : 0,
             costo : 0, ex : 0, freno : 0, freno_rc : 0, rc_hit : -1, g2_t : -1, nivel_fx : 0, avance : 0, avance_t : 0, lev_aire : 0, sube : 0, sube_t : 0, da_mun : 0 };
}

function fg_personaje(_nombre, _vida) {
    var _c = {
        nombre : _nombre, hp : _vida, poses : [],
        walkf : 380, walkb : 320, salto_vh : 2300, salto_vx : 560,
        tiene_carrera : 1, run_arr : 4, run_vel : 900, run_max : 30, run_freno : 8, run_salto_vx : 780,
        ancho : 24, alto : 175, alto_agachado : 115, alto_golpe_bajo : 120,
        pj_vel : 900, pj_alto : 125, pj_radio : 22, pj_salida : 70,
        dash_dist : 150, dash_mov : 13, dash_tot : 19, bd_dist : 120, bd_mov : 15, bd_tot : 23, bd_inv : 8, tiene_backdash : 1, tiene_agarre : 1, mun_max : 0, mun_recarga : 120, recarga : -1, cadena_aire : 0, agarre_dx : 3, agarre_h : -FG_AGARRE_BAJA, agarre_golpes : [], agarre_bb : 0, pies : 0, tiene_dash : 1, salto_pre : 3, caida_lag : 4, caida_peso : 0, pausa_debil : 0, pausa_fuerte : 0, bot_zoner : 0,
        spr : {}, mv : [], anim : [], esp : []
    };
    _c.mv = [
        fg_mv_nuevo(4,  3,  8,  18, 82,  110, 152, 5,  14, 10, 600, 7,  0, 0,    0),
        fg_mv_nuevo(6,  3,  13, 18, 94,  70,  126, 9,  17, 12, 750, 9,  0, 0,    0),
        fg_mv_nuevo(10, 4,  20, 10, 104, 60,  172, 18, 0,  16, 900, 13, 0, 1800, 0),
        fg_mv_nuevo(4,  3,  14, 15, 104, 0,   36,  7,  15, 11, 650, 8,  1, 0,    1),
        fg_mv_nuevo(9,  4,  24, 5,  78,  120, 250, 14, 0,  15, 500, 12, 0, 2200, 1),
        fg_mv_nuevo(5,  10, 0,  10, 88,  -10, 72,  10, 16, 11, 600, 9,  2, 0,    0),
        fg_mv_nuevo(12, 0,  28, 0,  0,   0,   0,   10, 18, 12, 600, 8,  0, 0,    0),
        fg_mv_nuevo(3,  0,  22, 0,  0,   0,   0,   0,  0,  0,  0,   0,  0, 0,    0),
        fg_mv_nuevo(24, 0,  16, 0,  0,   0,   0,   15, 0,  0,  0,   6,  0, 1600, 0),
        fg_mv_nuevo(5,  3,  15, 15, 104, 0,   36,  9,  16, 12, 700, 9,  1, 0,    1),
        fg_mv_nuevo(6,  8,  0,  10, 92,  -10, 76,  12, 17, 12, 650, 10, 2, 0,    0),
        fg_mv_nuevo(8,  6,  0,  10, 98,  -20, 80,  15, 18, 13, 750, 12, 2, 0,    0),
        fg_mv_nuevo(10, 3,  17, 20, 88,  60,  130, 10, 20, 13, 1300, 11, 0, 0,   0),
        fg_mv_nuevo(8,  4,  16, 10, 100, 120, 215, 9,  16, 12, 600, 10, 0, 0,    0),
        fg_mv_nuevo(7,  3,  14, 20, 96,  110, 152, 6,  14, 10, 650, 8,  0, 0,    0),
        fg_mv_nuevo(4,  3,  11, 18, 100, 110, 152, 5,  16, 11, 700, 8,  0, 0,    0),
        fg_mv_nuevo(10, 4,  20, 10, 104, 60,  172, 16, 0,  16, 900, 13, 0, 1800, 0)
    ];
    for (var i = 0; i < 17; i += 1) array_push(_c.anim, { spr : -1, a : [0], b : [0], c : [0] });
    return _c;
}

function fg_copiar_golpe(_c, _a, _de) {
    var _o = _c.mv[_de];
    var _n = {};
    var _k = variable_struct_get_names(_o);
    for (var i = 0; i < array_length(_k); i += 1) _n[$ _k[i]] = _o[$ _k[i]];
    _c.mv[_a] = _n;
    _c.anim[_a] = _c.anim[_de];
}

function fg_completar(_c) {
    if (_c.anim[FG_AGACHADO_MEDIO].spr == -1) fg_copiar_golpe(_c, FG_AGACHADO_MEDIO, FG_AGACHADO_DEBIL);
    if (_c.anim[FG_AEREO_MEDIO].spr == -1) fg_copiar_golpe(_c, FG_AEREO_MEDIO, FG_AEREO_DEBIL);
    if (_c.anim[FG_AEREO_FUERTE].spr == -1) fg_copiar_golpe(_c, FG_AEREO_FUERTE, FG_AEREO_MEDIO);
}

function fg_cuadros_auto(_spr, _arranque, _activo, _recupera) {
    var _n = max(1, sprite_get_number(_spr));
    var _tot = max(1, _arranque + _activo + _recupera);
    var _na = clamp(round(_n * _arranque / _tot), 1, _n);
    var _nb = clamp(round(_n * _activo / _tot), 1, _n);
    var _a = [], _b = [], _r = [];
    for (var k = 0; k < _n; k += 1) {
        if (k < _na) array_push(_a, k);
        else if (k < _na + _nb) array_push(_b, k);
        else array_push(_r, k);
    }
    if (array_length(_b) == 0) _b = [_n - 1];
    if (array_length(_r) == 0) _r = [_n - 1];
    return { spr : _spr, a : _a, b : _b, c : _r };
}

function fg_golpe(_c, _cual, _spr, _arranque, _activo, _recupera, _dano) {
    var _m = _c.mv[_cual];
    _m.st = _arranque;
    _m.ac = _activo;
    _m.rc = _recupera;
    _m.dmg = _dano;
    _c.anim[_cual] = fg_cuadros_auto(_spr, _arranque, _activo, _recupera);
    if (_cual == FG_LANZA) _c.spr.agarre = _spr;
}

function fg_especial(_c, _comando, _tipo, _spr, _arranque, _activo, _recupera, _dano) {
    var _m;
    switch (_tipo) {
        case FG_TIPO_PROYECTIL: _m = fg_mv_nuevo(_arranque, _activo, _recupera, 0, 0, 0, 0, _dano, 18, 12, 600, 8, 0, 0, 0); break;
        case FG_TIPO_EMBESTIDA: _m = fg_mv_nuevo(_arranque, _activo, _recupera, 10, 95, 50, 140, _dano, 18, 14, 900, 10, 0, 1200, 0); break;
        case FG_TIPO_GOLPE:     _m = fg_mv_nuevo(_arranque, _activo, _recupera, 5, 90, 60, 200, _dano, 0, 16, 700, 12, 0, 2000, 0); break;
        case FG_TIPO_PICADA:    _m = fg_mv_nuevo(_arranque, _activo, _recupera, 0, 70, -20, 50, _dano, 14, 10, 500, 8, 2, 0, 0); break;
        default:                _m = fg_mv_nuevo(_arranque, _activo, _recupera, 10, 90, 60, 150, _dano, 16, 12, 600, 9, 0, 0, 0); break;
    }
    _m.tipo = _tipo;
    _m.cmd = _comando;
    _m.costo = FG_COSTO_ESP;
    if (_tipo == FG_TIPO_PICADA) {
        _m.aire = 1;
        _m.vel = 0;
        _m.caida_vx = 900;
        _m.caida_vh = 1100;
    }
    if (_tipo == FG_TIPO_EMBESTIDA) _m.vel = 1100;
    var _slot = array_length(_c.mv);
    array_push(_c.mv, _m);
    array_push(_c.anim, fg_cuadros_auto(_spr, _arranque, _activo, _recupera));
    array_push(_c.esp, _slot);
    return _slot;
}

function fg_golpe_cuadros(_c, _cual, _arranque, _activo, _recupera) {
    var _an = _c.anim[_cual];
    _an.a = _arranque;
    _an.b = _activo;
    _an.c = _recupera;
}

function fg_golpe_caja(_c, _cual, _desde_x, _hasta_x, _desde_y, _hasta_y) {
    var _m = _c.mv[_cual];
    _m.x1 = _desde_x;
    _m.x2 = _hasta_x;
    _m.y1 = _desde_y;
    _m.y2 = _hasta_y;
}

function fg_golpe_aturde(_c, _cual, _al_pegar, _al_bloquear) {
    _c.mv[_cual].hs = _al_pegar;
    _c.mv[_cual].bs = _al_bloquear;
}

function fg_golpe_impacto(_c, _cual, _empuje, _pausa) {
    _c.mv[_cual].push = _empuje;
    _c.mv[_cual].stop = _pausa;
}

function fg_golpe_tipo(_c, _cual, _nivel, _levanta) {
    _c.mv[_cual].lvl = _nivel;
    _c.mv[_cual].launch = _levanta;
}

function fg_especial_velocidad(_c, _cual, _velocidad) {
    _c.mv[_cual].vel = _velocidad;
}

function fg_especial_picada(_c, _cual, _avance, _bajada) {
    _c.mv[_cual].caida_vx = _avance;
    _c.mv[_cual].caida_vh = _bajada;
}

function fg_especial_invencible(_c, _cual, _frames) {
    _c.mv[_cual].inv = _frames;
}

function fg_especial_boton(_c, _cual, _boton) {
    _c.mv[_cual].boton = _boton;
}

function fg_carrera(_c, _comando, _boton, _spr, _arranque, _activo, _recupera, _dano, _vel, _freno, _freno_rc) {
    var _m = fg_mv_nuevo(_arranque, _activo, _recupera, 10, 100, 50, 130, _dano, 18, 14, 800, 10, FG_NIVEL_ALTO, 0, 0);
    _m.tipo = FG_TIPO_CARRERA;
    _m.cmd = _comando;
    _m.boton = _boton;
    _m.vel = _vel;
    _m.freno = _freno;
    _m.freno_rc = _freno_rc;
    _m.costo = FG_COSTO_ESP;
    var _slot = array_length(_c.mv);
    array_push(_c.mv, _m);
    array_push(_c.anim, fg_cuadros_auto(_spr, _arranque, _activo, _recupera));
    array_push(_c.esp, _slot);
    return _slot;
}

function fg_especial_ex(_c, _cual) {
    _c.mv[_cual].ex = 1;
    _c.mv[_cual].costo = FG_COSTO_EX;
    _c.mv[_cual].nivel_fx = 1;
    _c.mv[_cual].boton = FG_IN_LP | FG_IN_MP;
}

function fg_especial_super(_c, _cual, _costo, _nivel_fx, _invencible, _rc_al_pegar) {
    var _m = _c.mv[_cual];
    _m.cmd = FG_CMD_SUPER;
    _m.costo = _costo;
    _m.nivel_fx = _nivel_fx;
    _m.inv = _invencible;
    _m.rc_hit = _rc_al_pegar;
}

function fg_especial_costo(_c, _cual, _costo) {
    _c.mv[_cual].costo = _costo;
}

function fg_especial_nombre(_c, _cual, _nombre) {
    _c.mv[_cual].nombre = _nombre;
}

function fg_golpe_aturde_aire(_c, _cual, _aturde) {
    _c.mv[_cual].hs = _aturde;
}

function fg_segundo_golpe(_c, _cual, _cuando, _activo, _dano, _empuje, _pausa, _levanta, _aturde) {
    var _m = _c.mv[_cual];
    var _g = fg_mv_nuevo(0, _activo, 0, _m.x1, _m.x2, _m.y1, _m.y2, _dano, _aturde, _m.bs, _empuje, _pausa, _m.lvl, _levanta, 0);
    _m.g2 = _g;
    _m.g2_t = _cuando;
}

function fg_golpe_avance(_c, _cual, _velocidad, _cuando) {
    _c.mv[_cual].avance = _velocidad;
    _c.mv[_cual].avance_t = _cuando;
}

function fg_golpe_levanta_aire(_c, _cual, _levanta) {
    _c.mv[_cual].lev_aire = _levanta;
}

function fg_golpe_tabla(_c, _cual, _tabla) {
    _c.anim[_cual].tl = _tabla;
}

function fg_movimiento(_c, _caminar, _retroceder, _salto_alto, _salto_largo) {
    _c.walkf = _caminar;
    _c.walkb = _retroceder;
    _c.salto_vh = _salto_alto;
    _c.salto_vx = _salto_largo;
}

function fg_dash(_c, _spr, _distancia, _cuadros) {
    _c.spr.dash = _spr;
    _c.dash_dist = _distancia;
    _c.dash_tot = max(2, _cuadros);
    _c.dash_mov = max(1, (_c.dash_tot * 2) div 3);
}

function fg_backdash(_c, _spr, _distancia, _cuadros, _invencible) {
    _c.spr.backdash = _spr;
    _c.bd_dist = _distancia;
    _c.bd_tot = max(2, _cuadros);
    _c.bd_mov = max(1, (_c.bd_tot * 2) div 3);
    _c.bd_inv = _invencible;
}

function fg_correr(_c, _velocidad, _frames_max, _freno, _salto_largo) {
    _c.tiene_carrera = 1;
    _c.run_vel = _velocidad;
    _c.run_max = _frames_max;
    _c.run_freno = _freno;
    _c.run_salto_vx = _salto_largo;
}

function fg_sin_carrera(_c) {
    _c.tiene_carrera = 0;
}

function fg_sin_backdash(_c) {
    _c.tiene_backdash = 0;
}

function fg_municion(_c, _max, _recarga) {
    _c.mun_max = _max;
    _c.mun_recarga = _recarga;
}

function fg_cadena(_c, _desde, _boton, _spr, _arranque, _activo, _recupera, _dano) {
    var _m = fg_mv_nuevo(_arranque, _activo, _recupera, 18, 82, 110, 152, _dano, 16, 11, 600, 8, 0, 0, 0);
    _m.cancela = 1;
    var _slot = array_length(_c.mv);
    array_push(_c.mv, _m);
    array_push(_c.anim, fg_cuadros_auto(_spr, _arranque, _activo, _recupera));
    _c.mv[_desde].sig = _slot;
    _c.mv[_desde].sig_boton = _boton;
    return _slot;
}

function fg_golpe_municion(_c, _cual, _costo) {
    _c.mv[_cual].mun = _costo;
}

function fg_golpe_sube(_c, _cual, _impulso, _cuando) {
    _c.mv[_cual].sube = _impulso;
    _c.mv[_cual].sube_t = _cuando;
}

function fg_golpe_aterriza(_c, _cual, _lag) {
    _c.mv[_cual].sube_lag = _lag;
}

function fg_golpe_cancelable(_c, _cual) {
    _c.mv[_cual].cancela = 1;
}

function fg_recarga(_c, _spr, _arranque, _recupera, _balas, _tabla) {
    var _m = fg_mv_nuevo(_arranque, 0, _recupera, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
    _m.da_mun = _balas;
    var _slot = array_length(_c.mv);
    array_push(_c.mv, _m);
    array_push(_c.anim, fg_cuadros_auto(_spr, _arranque, 1, _recupera));
    _c.anim[_slot].tl = _tabla;
    _c.recarga = _slot;
    return _slot;
}

function fg_bala_trampa(_c, _cual) {
    _c.mv[_cual].bala.trampa = 1;
}

function fg_golpe_multi(_c, _cual, _puerta, _fallo, _fin) {
    var _m = _c.mv[_cual];
    _m.multi = [];
    _m.m_puerta = _puerta;
    _m.m_fallo = _fallo;
    _m.m_fin = _fin;
}

function fg_multi_golpe(_c, _cual, _cuando, _x1, _x2, _y1, _y2, _dano, _nivel, _levanta, _aturde, _empuje, _pausa) {
    var _g = fg_mv_nuevo(_cuando, 4, 0, _x1, _x2, _y1, _y2, _dano, _aturde, 14, _empuje, _pausa, _nivel, _levanta, 0);
    _g.nivel_fx = _c.mv[_cual].nivel_fx;
    _g.flota = 480;
    array_push(_c.mv[_cual].multi, _g);
}

function fg_super_lengua(_c, _boton, _spr, _costo, _alcance, _y1, _y2, _dano, _golpe, _final) {
    var _m = fg_mv_nuevo(16, 0, 300, 10, _alcance[3], _y1, _y2, _dano, 0, 14, 0, 10, 0, 0, 0);
    _m.tipo = FG_TIPO_LENGUA;
    _m.cmd = FG_CMD_SUPER;
    _m.boton = _boton;
    _m.costo = _costo;
    _m.nivel_fx = 3;
    _m.inv = 16;
    _m.lg_alcance = _alcance;
    _m.lg_golpe = _golpe;
    _m.lg_final = _final;
    var _slot = array_length(_c.mv);
    array_push(_c.mv, _m);
    array_push(_c.anim, fg_cuadros_auto(_spr, 16, 1, 30));
    array_push(_c.esp, _slot);
    return _slot;
}

function fg_super_asalto(_c, _boton, _variante, _costo, _nivel, _dano, _golpe, _final) {
    var _m = fg_mv_nuevo(8, 0, 300, 0, 0, 0, 0, _dano, 0, 14, 0, 10, 0, 0, 0);
    _m.tipo = FG_TIPO_ASALTO;
    _m.cmd = FG_CMD_SUPER;
    _m.boton = _boton;
    _m.costo = _costo;
    _m.nivel_fx = _nivel;
    _m.inv = 10;
    _m.asalto = _variante;
    _m.as_golpe = _golpe;
    _m.as_final = _final;
    var _slot = array_length(_c.mv);
    array_push(_c.mv, _m);
    array_push(_c.anim, fg_cuadros_auto(_c.poses[0], 8, 1, 30));
    array_push(_c.esp, _slot);
    return _slot;
}

function fg_super_fuego(_c, _boton, _variante, _costo, _nivel, _dano, _golpe, _final, _solo) {
    var _m = fg_mv_nuevo(8, 0, 300, 0, 0, 0, 0, _dano, 0, 14, 0, 10, 0, 0, 0);
    _m.tipo = FG_TIPO_FUEGO;
    _m.cmd = FG_CMD_SUPER;
    _m.boton = _boton;
    _m.costo = _costo;
    _m.nivel_fx = _nivel;
    _m.inv = 2;
    _m.fuego = _variante;
    _m.fg_golpe = _golpe;
    _m.fg_final = _final;
    _m.fg_solo = _solo;
    var _slot = array_length(_c.mv);
    array_push(_c.mv, _m);
    array_push(_c.anim, fg_cuadros_auto(_c.poses[0], 8, 1, 30));
    array_push(_c.esp, _slot);
    return _slot;
}

function fg_rodar_rebote(_c, _comando, _boton, _dano, _final) {
    var _m = fg_mv_nuevo(5, 0, 300, 0, 72, 0, 100, _dano, 55, 14, 200, 8, FG_NIVEL_BAJO, 0, 0);
    _m.tipo = FG_TIPO_REBOTE;
    _m.cmd = _comando;
    _m.boton = _boton;
    _m.costo = FG_COSTO_ESP;
    _m.rb_final = _final;
    var _slot = array_length(_c.mv);
    array_push(_c.mv, _m);
    array_push(_c.anim, fg_cuadros_auto(_c.poses[0], 5, 1, 30));
    array_push(_c.esp, _slot);
    return _slot;
}

function fg_presa(_c, _comando, _boton, _variante, _golpe, _golpe2, _final) {
    var _m = fg_mv_nuevo(9, 0, 300, 0, 0, 0, 0, _final, 0, 14, 0, 10, 0, 0, 0);
    _m.tipo = FG_TIPO_PRESA;
    _m.cmd = _comando;
    _m.boton = _boton;
    _m.costo = FG_COSTO_ESP;
    _m.presa = _variante;
    _m.pr_golpe = _golpe;
    _m.pr_golpe2 = _golpe2;
    _m.pr_final = _final;
    var _slot = array_length(_c.mv);
    array_push(_c.mv, _m);
    array_push(_c.anim, fg_cuadros_auto(_c.poses[2], 9, 1, 30));
    array_push(_c.esp, _slot);
    return _slot;
}

function fg_super_rueda(_c, _boton, _variante, _costo, _nivel, _dano, _golpe, _final) {
    var _m = fg_mv_nuevo(12, 0, 300, 0, 0, 0, 0, _dano, 0, 14, 0, 10, 0, 0, 0);
    _m.tipo = FG_TIPO_RUEDA;
    _m.cmd = FG_CMD_SUPER;
    _m.boton = _boton;
    _m.costo = _costo;
    _m.nivel_fx = _nivel;
    _m.inv = 2;
    _m.rueda = _variante;
    _m.rd_golpe = _golpe;
    _m.rd_final = _final;
    var _slot = array_length(_c.mv);
    array_push(_c.mv, _m);
    array_push(_c.anim, fg_cuadros_auto(_c.poses[0], 12, 1, 30));
    array_push(_c.esp, _slot);
    return _slot;
}

function fg_super_tornado(_c, _boton, _variante, _costo, _nivel, _dano, _golpe, _final) {
    var _m = fg_mv_nuevo(12, 0, 300, 0, 0, 0, 0, _dano, 0, 14, 0, 10, 0, 0, 0);
    _m.tipo = FG_TIPO_TORNADO;
    _m.cmd = FG_CMD_SUPER;
    _m.boton = _boton;
    _m.costo = _costo;
    _m.nivel_fx = _nivel;
    _m.tornado = _variante;
    _m.tr_golpe = _golpe;
    _m.tr_final = _final;
    var _slot = array_length(_c.mv);
    array_push(_c.mv, _m);
    array_push(_c.anim, fg_cuadros_auto(_c.poses[0], 12, 1, 30));
    array_push(_c.esp, _slot);
    return _slot;
}

function fg_bala_regresa(_c, _cual) {
    _c.mv[_cual].bala.vuelve = 1;
}

function fg_bala_hielo(_c, _cual, _congela, _acel, _vmax) {
    _c.mv[_cual].bala.congela = _congela;
    if (_acel > 0) {
        _c.mv[_cual].bala.acel = _acel;
        _c.mv[_cual].bala.vmax = _vmax;
    }
}

function fg_bala_minas(_c, _cual, _xs, _hs, _arma) {
    _c.mv[_cual].bala.minas_x = _xs;
    _c.mv[_cual].bala.minas_h = _hs;
    _c.mv[_cual].bala.max_grupo = array_length(_xs);
    _c.mv[_cual].bala.arma = _arma;
}

function fg_golpe_tabla_spr(_c, _cual, _tabla) {
    _c.anim[_cual].tls = _tabla;
}

function fg_agarre_pos(_c, _adelante, _alto, _golpes) {
    _c.agarre_dx = _adelante;
    _c.agarre_h = _alto;
    _c.agarre_golpes = _golpes;
}

function fg_golpe_combo(_c, _desde, _boton, _hacia) {
    _c.mv[_desde].sig = _hacia;
    _c.mv[_desde].sig_boton = _boton;
    _c.mv[_desde].sig_abajo = 1;
}

function fg_sin_agarre(_c) {
    _c.tiene_agarre = 0;
}

function fg_especial_bala(_c, _comando, _boton, _spr, _arranque, _recupera, _dano) {
    var _m = fg_mv_nuevo(_arranque, 0, _recupera, 0, 0, 0, 0, _dano, 18, 12, 600, 8, 0, 0, 0);
    _m.cmd = _comando;
    _m.boton = _boton;
    _m.costo = FG_COSTO_ESP;
    var _slot = array_length(_c.mv);
    array_push(_c.mv, _m);
    array_push(_c.anim, fg_cuadros_auto(_spr, _arranque, 1, _recupera));
    array_push(_c.esp, _slot);
    return _slot;
}

function fg_golpe_bala(_c, _cual, _spr, _arranque, _recupera, _dano) {
    var _m = _c.mv[_cual];
    _m.st = _arranque;
    _m.ac = 0;
    _m.rc = _recupera;
    _m.dmg = _dano;
    _m.x1 = 0; _m.x2 = 0; _m.y1 = 0; _m.y2 = 0;
    _c.anim[_cual] = fg_cuadros_auto(_spr, _arranque, 1, _recupera);
}

function fg_bala(_c, _cual, _spr, _fizzle, _salida, _alto, _radio, _vida, _grav, _suelo, _grupo) {
    _c.mv[_cual].bala = { spr : _spr, fizzle : _fizzle, salida : _salida, alto : _alto, radio : _radio, vida : _vida,
                          grav : _grav, suelo : _suelo, grupo : _grupo, arco : 0, arco2 : 0, viaje : 0, escala : 1, color : c_white };
    _c.mv[_cual].disparos = [];
}

function fg_disparo(_c, _cual, _cuando, _vel, _vel_atras, _sube) {
    array_push(_c.mv[_cual].disparos, [_cuando, _vel, _vel_atras, _sube]);
}

function fg_bala_busca(_c, _cual, _viaje, _arco, _arco2) {
    var _b = _c.mv[_cual].bala;
    _b.viaje = _viaje;
    _b.arco = _arco;
    _b.arco2 = _arco2;
}

function fg_bala_aspecto(_c, _cual, _escala, _color) {
    _c.mv[_cual].bala.escala = _escala;
    _c.mv[_cual].bala.color = _color;
}

function fg_bala_ultimo(_c, _cual, _dano, _levanta, _pausa) {
    var _o = _c.mv[_cual];
    var _n = {};
    var _k = variable_struct_get_names(_o);
    for (var i = 0; i < array_length(_k); i += 1) _n[$ _k[i]] = _o[$ _k[i]];
    _n.dmg = _dano;
    _n.launch = _levanta;
    _n.stop = _pausa;
    _o.ultimo = _n;
}

function fg_super_cine(_c, _boton, _costo, _poses, _cine) {
    var _m = fg_mv_nuevo(12, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
    _m.tipo = FG_TIPO_CINE;
    _m.cmd = FG_CMD_SUPER;
    _m.boton = _boton;
    _m.costo = _costo;
    _m.nivel_fx = 3;
    _m.cine = _cine;
    _c.poses = _poses;
    var _slot = array_length(_c.mv);
    array_push(_c.mv, _m);
    array_push(_c.anim, { spr : _poses[0], a : [0], b : [0], c : [0] });
    array_push(_c.esp, _slot);
    return _slot;
}

function fg_proyectil(_c, _spr, _velocidad) {
    _c.spr.proyectil = _spr;
    _c.pj_vel = _velocidad;
}

function fg_version() {
    if (!variable_global_exists("fg_ver")) {
        var _cn = ["hp", "walkf", "walkb", "salto_vh", "salto_vx", "ancho", "alto", "alto_agachado", "alto_golpe_bajo", "tiene_backdash", "tiene_carrera", "run_arr", "run_vel", "run_max", "run_freno", "run_salto_vx",
                   "pj_vel", "pj_alto", "pj_radio", "pj_salida",
                   "dash_dist", "dash_mov", "dash_tot", "bd_dist", "bd_mov", "bd_tot", "bd_inv", "tiene_agarre", "mun_max", "mun_recarga", "cadena_aire", "agarre_dx", "agarre_h", "agarre_bb", "tiene_dash", "salto_pre", "caida_lag", "caida_peso", "pausa_debil", "pausa_fuerte"];
    
        var _mn = ["st", "ac", "rc", "x1", "x2", "y1", "y2", "dmg", "hs", "bs", "push", "stop", "lvl", "launch", "crouch",
                   "tipo", "cmd", "aire", "boton", "inv", "vel", "caida_vx", "caida_vh",
                   "costo", "ex", "freno", "freno_rc", "rc_hit", "g2_t", "nivel_fx", "avance", "avance_t", "lev_aire", "mun", "sig", "sig_boton", "cancela", "sube", "sube_t", "da_mun", "lg_golpe", "lg_final", "flota", "sube_lag", "asalto", "as_golpe", "as_final", "sig_abajo", "fuego", "fg_golpe", "fg_final", "fg_solo", "rb_final", "presa", "pr_golpe", "pr_golpe2", "pr_final", "rueda", "rd_golpe", "rd_final", "tornado", "tr_golpe", "tr_final", "vuelo"];
        var _h = fg_mix(17, FG_SIM_VERSION);
        var _l = fg_chars();
        _h = fg_mix(_h, array_length(_l));
        for (var i = 0; i < array_length(_l); i += 1) {
            var _c = _l[i];
            for (var a = 0; a < array_length(_cn); a += 1) _h = fg_mix(_h, _c[$ _cn[a]]);
            for (var a2 = 0; a2 < array_length(_c.agarre_golpes); a2 += 1) _h = fg_mix(_h, _c.agarre_golpes[a2]);
            _h = fg_mix(_h, array_length(_c.esp));
            for (var e = 0; e < array_length(_c.esp); e += 1) _h = fg_mix(_h, _c.esp[e]);
            _h = fg_mix(_h, array_length(_c.mv));
            for (var m = 0; m < array_length(_c.mv); m += 1) {
                var _mv = _c.mv[m];
                for (var b = 0; b < array_length(_mn); b += 1) {
                    var _v = _mv[$ _mn[b]];
                    if (!is_undefined(_v)) _h = fg_mix(_h, _v);
                }
                var _ci = _mv[$ "cine"];
                if (!is_undefined(_ci)) {
                    _h = fg_mix(_h, _ci.carrera); _h = fg_mix(_h, _ci.cerca); _h = fg_mix(_h, _ci.remate_vel); _h = fg_mix(_h, _ci.fin);
                    for (var a1 = 0; a1 < array_length(_ci.abre); a1 += 1) _h = fg_mix(_h, _ci.abre[a1]);
                    for (var a2 = 0; a2 < array_length(_ci.remate); a2 += 1) _h = fg_mix(_h, _ci.remate[a2]);
                    for (var a3 = 0; a3 < array_length(_ci.golpes); a3 += 1) for (var a4 = 0; a4 < array_length(_ci.golpes[a3]); a4 += 1) _h = fg_mix(_h, _ci.golpes[a3][a4]);
                    for (var a5 = 0; a5 < array_length(_ci.tl); a5 += 1) for (var a6 = 0; a6 < array_length(_ci.tl[a5]); a6 += 1) _h = fg_mix(_h, _ci.tl[a5][a6]);
                    var _cx = ["fr_inicio", "fr_remate", "fr_fin"];
                    for (var a7 = 0; a7 < 3; a7 += 1) {
                        var _ct = _ci[$ _cx[a7]];
                        if (!is_undefined(_ct)) for (var a8 = 0; a8 < array_length(_ct); a8 += 1) _h = fg_mix(_h, _ct[a8]);
                    }
                    var _cy = ["fr_corre", "fr_dispara", "fr_pega", "boom"];
                    for (var a9 = 0; a9 < 4; a9 += 1) {
                        var _cv = _ci[$ _cy[a9]];
                        if (!is_undefined(_cv)) _h = fg_mix(_h, _cv);
                    }
                }
                var _g2 = _mv[$ "g2"];
                if (!is_undefined(_g2)) {
                    for (var b2 = 0; b2 < array_length(_mn); b2 += 1) {
                        var _v2 = _g2[$ _mn[b2]];
                        if (!is_undefined(_v2)) _h = fg_mix(_h, _v2);
                    }
                }
                var _la = _mv[$ "lg_alcance"];
                if (!is_undefined(_la)) for (var e3 = 0; e3 < array_length(_la); e3 += 1) _h = fg_mix(_h, _la[e3]);
                var _ml = _mv[$ "multi"];
                if (!is_undefined(_ml)) {
                    _h = fg_mix(_h, _mv.m_puerta); _h = fg_mix(_h, _mv.m_fallo); _h = fg_mix(_h, _mv.m_fin);
                    for (var e1 = 0; e1 < array_length(_ml); e1 += 1) {
                        for (var e2 = 0; e2 < array_length(_mn); e2 += 1) {
                            var _v3 = _ml[e1][$ _mn[e2]];
                            if (!is_undefined(_v3)) _h = fg_mix(_h, _v3);
                        }
                    }
                }
                var _bl = _mv[$ "bala"];
                if (!is_undefined(_bl)) {
                    _h = fg_mix(_h, _bl.salida); _h = fg_mix(_h, _bl.alto); _h = fg_mix(_h, _bl.radio); _h = fg_mix(_h, _bl.vida);
                    _h = fg_mix(_h, _bl.grav); _h = fg_mix(_h, _bl.suelo); _h = fg_mix(_h, _bl.grupo);
                    if (!is_undefined(_bl[$ "trampa"])) _h = fg_mix(_h, _bl.trampa);
                    _h = fg_mix(_h, _bl.viaje); _h = fg_mix(_h, _bl.arco); _h = fg_mix(_h, _bl.arco2);
                    for (var d1 = 0; d1 < array_length(_mv.disparos); d1 += 1) for (var d2 = 0; d2 < 4; d2 += 1) _h = fg_mix(_h, _mv.disparos[d1][d2]);
                    var _ul = _mv[$ "ultimo"];
                    if (!is_undefined(_ul)) { _h = fg_mix(_h, _ul.dmg); _h = fg_mix(_h, _ul.launch); _h = fg_mix(_h, _ul.stop); }
                }
            }
        }
        global.fg_ver = _h;
    }
    return global.fg_ver;
}
