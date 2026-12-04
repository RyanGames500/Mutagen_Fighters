#macro FG_SC 4
#macro FG_ZOOM (1280 / FG_CAM_W)
#macro FG_SCD (FG_SC * FG_ZOOM)
#macro FG_PISO 661

function fg_pick(_list, _t, _len) {
    var _n = array_length(_list);
    if (_len <= 0) return _list[_n - 1];
    return _list[clamp((_t * _n) div _len, 0, _n - 1)];
}

function fg_anim(_s, _p, _o) {
    var _t = _p.st_t;
    var _c = fg_ch(_p);
    var _sp = _c.spr;
    switch (_p.st) {
        case FG_ST_IDLE:    return [_sp.idle, (_s.frame div 8) mod sprite_get_number(_sp.idle)];
        case FG_ST_WALKF:   return [_sp.walk, (_t div 5) mod sprite_get_number(_sp.walk)];
        case FG_ST_WALKB:   return [_sp.walk_atras, (_t div 5) mod sprite_get_number(_sp.walk_atras)];
        case FG_ST_CROUCH:  return [_sp.agachado, min(sprite_get_number(_sp.agachado) - 1, _t div 2)];
        case FG_ST_DASHF:
            var _sd = is_undefined(_sp[$ "dash"]) ? _sp.walk : _sp.dash;
            var _nd = sprite_get_number(_sd);
            return [_sd, min(_nd - 1, (_t * _nd) div max(1, _c.dash_tot))];
        case FG_ST_DASHB:
            var _sb = is_undefined(_sp[$ "backdash"]) ? _sp.salto_atras : _sp.backdash;
            var _nb = sprite_get_number(_sb);
            return [_sb, min(_nb - 1, (_t * _nb) div max(1, _c.bd_tot))];
        case FG_ST_RUN:
            var _sr = is_undefined(_sp[$ "dash"]) ? _sp.walk : _sp.dash;
            return [_sr, (_t div 4) mod sprite_get_number(_sr)];
        case FG_ST_RUNSTOP:
            var _ss = is_undefined(_sp[$ "dash"]) ? _sp.walk : _sp.dash;
            return [_ss, 0];
        case FG_ST_PREJUMP: return [_sp.agachado, 1];
        case FG_ST_LAND:    return [_sp.agachado, 1];
        case FG_ST_AIR:
            if (_p.vx * _p.face < 0) return [_sp.salto_atras, 0];
            return [_sp.salto, min(sprite_get_number(_sp.salto) - 1, _t div 3)];
        case FG_ST_HIT:     return [_sp.golpeado, 0];
        case FG_ST_BLOCK:   return [(_p.crouch == 1) ? _sp.defensa_baja : _sp.defensa_alta, 0];
        case FG_ST_AIRHIT:
            var _na = sprite_get_number(_sp.derribado);
            return [_sp.derribado, min(max(0, _na - 3), _t div 5)];
        case FG_ST_KD:
        case FG_ST_KO:
            var _nk = sprite_get_number(_sp.derribado);
            if (_t < 8) return [_sp.derribado, clamp(_nk - 2 + _t div 4, 0, _nk - 1)];
            return [_sp.acostado, 0];
        case FG_ST_THROWN:  if (_p.tp >= 10) return [_sp.agarrado, min(_p.tp - 10, sprite_get_number(_sp.agarrado) - 1)];
            if (_p.tp == 4) return [_sp.golpeado_aire, 0];
            if (_p.tp == 5) return [_sp.acostado, 0];
            if (_p.tp == 3) return [_sp.agarrado, min(1, sprite_get_number(_sp.agarrado) - 1)];
            if (_p.tp == 2) return [_sp.agarrado, 0];
            if (_p.tp == 1) return [_sp.golpeado, min(1, sprite_get_number(_sp.golpeado) - 1)];
            return (_p.lg_v == 2) ? [_sp.golpeado_aire, min(1, sprite_get_number(_sp.golpeado_aire) - 1)] : [_sp.golpeado, 0];
        case FG_ST_WIN:     return [_sp.victoria, min(sprite_get_number(_sp.victoria) - 1, _t div 6)];
        case FG_ST_ATK:
            if (_p.mv < 0) return [_sp.idle, 0];
            var _a = _c.anim[_p.mv];
            var _m = _c.mv[_p.mv];
            if (_m.tipo == FG_TIPO_LENGUA) return [_a.spr, min(_p.pfr, sprite_get_number(_a.spr) - 1)];
            if (_m.tipo == FG_TIPO_ASALTO || _m.tipo == FG_TIPO_FUEGO || _m.tipo == FG_TIPO_REBOTE || _m.tipo == FG_TIPO_PRESA || _m.tipo == FG_TIPO_RUEDA || _m.tipo == FG_TIPO_TORNADO) {
                var _pa = _c.poses[_p.pose];
                return [_pa, min(_p.pfr, sprite_get_number(_pa) - 1)];
            }
            if (_m.tipo == FG_TIPO_CINE) {
                var _ps = _c.poses[_p.pose];
                return [_ps, min(_p.pfr, sprite_get_number(_ps) - 1)];
            }
            var _mt = _p.mv_t;
            if (_p.mv == FG_MV_THROWHIT && is_undefined(_a[$ "tl"])) {
                var _na = sprite_get_number(_sp.agarre);
                return [_sp.agarre, min(_na - 1, (_mt * _na) div max(1, fg_mv_total(_p, FG_MV_THROWHIT)))];
            }
            var _ts = _a[$ "tls"];
            if (!is_undefined(_ts)) {
                var _ss = _ts[1];
                var _sf = _ts[2];
                for (var k2 = 0; k2 + 2 < array_length(_ts); k2 += 3) if (_ts[k2] <= _mt) { _ss = _ts[k2 + 1]; _sf = _ts[k2 + 2]; }
                return [_ss, min(_sf, sprite_get_number(_ss) - 1)];
            }
            var _tl = _a[$ "tl"];
            if (!is_undefined(_tl)) {
                var _fr = _tl[1];
                for (var k = 0; k < array_length(_tl); k += 2) if (_tl[k] <= _mt) _fr = _tl[k + 1];
                return [_a.spr, min(_fr, sprite_get_number(_a.spr) - 1)];
            }
            if (_mt < _m.st) return [_a.spr, fg_pick(_a.a, _mt, _m.st)];
            if (_mt < _m.st + _m.ac) return [_a.spr, fg_pick(_a.b, _mt - _m.st, _m.ac)];
            return [_a.spr, fg_pick(_a.c, _mt - _m.st - _m.ac, _m.rc)];
    }
    return [_sp.idle, 0];
}

function fg_sx(_x) { return (_x / FG_SUB - global.fg_cam_x) * FG_ZOOM; }
function fg_sy(_h) { return FG_PISO - (_h / FG_SUB) * FG_ZOOM + global.fg_cam_y; }

function fg_cam_nueva() {
    return { x : (FG_STAGE_W - FG_CAM_W) / 2, shake : 0, hith : [0, 0], ko : false };
}

function fg_cam_centrar() {
    global.fg_cam_x = (FG_STAGE_W - FG_CAM_W) div 2;
    global.fg_cam_y = 0;
}

function fg_camara(_s, _c) {
    var _t = clamp(fg_cam_centro(_s) / FG_SUB - FG_CAM_W / 2, 0, FG_STAGE_W - FG_CAM_W);
    if (abs(_t - _c.x) > 300 || (_s.phase == FG_PH_INTRO && _s.ph_t < 2)) _c.x = _t;
    else _c.x = lerp(_c.x, _t, 0.1);
    for (var i = 0; i < 2; i += 1) {
        if (_s.pl[i].sn_hith > _c.hith[i]) _c.shake = max(_c.shake, 7);
        _c.hith[i] = _s.pl[i].sn_hith;
    }
    var _ko = (_s.phase == FG_PH_KO && (_s.pl[0].hp <= 0 || _s.pl[1].hp <= 0));
    if (_ko && _s.ph_t >= 14 && !_c.ko) {
        _c.ko = true;
        _c.shake = max(_c.shake, 34);
    }
    if (!_ko) _c.ko = false;
    var _dx = 0;
    var _dy = 0;
    if (_c.shake >= 1) {
        _dx = choose(-_c.shake, _c.shake);
        _dy = choose(-_c.shake, _c.shake);
        _c.shake *= 0.9;
    } else {
        _c.shake = 0;
    }
    global.fg_cam_x = round(_c.x + _dx);
    global.fg_cam_y = round(_dy);
}

function fg_draw_stage() {
    var _o = -global.fg_cam_x;
    var _oy = global.fg_cam_y;
    draw_rectangle_colour(0, 0, 1280, FG_FLOOR + _oy, make_colour_rgb(22, 24, 40), make_colour_rgb(22, 24, 40),
        make_colour_rgb(70, 40, 60), make_colour_rgb(70, 40, 60), false);
    for (var i = 0; i < 21; i += 1) {
        var _bx = i * 96 - 20 + _o;
        if (_bx > 1280 || _bx + 84 < 0) continue;
        var _bh = 140 + ((i * 53) mod 170);
        draw_set_colour(make_colour_rgb(30 + (i mod 3) * 6, 28, 46));
        draw_rectangle(_bx, FG_FLOOR - _bh + _oy, _bx + 84, FG_FLOOR + _oy, false);
        draw_set_colour(make_colour_rgb(250, 210, 120));
        for (var w = 0; w < 6; w += 1) {
            var _wy = FG_FLOOR - _bh + 18 + w * 22 + _oy;
            if (_wy < FG_FLOOR - 20 + _oy && ((i + w) mod 3) == 0) draw_rectangle(_bx + 14, _wy, _bx + 24, _wy + 8, false);
            if (_wy < FG_FLOOR - 20 + _oy && ((i * 2 + w) mod 4) == 0) draw_rectangle(_bx + 52, _wy, _bx + 62, _wy + 8, false);
        }
    }
    draw_rectangle_colour(0, FG_FLOOR + _oy, 1280, 720, make_colour_rgb(60, 52, 58), make_colour_rgb(60, 52, 58),
        make_colour_rgb(28, 24, 28), make_colour_rgb(28, 24, 28), false);
    draw_set_colour(make_colour_rgb(110, 96, 100));
    draw_line_width(0, FG_FLOOR + _oy, 1280, FG_FLOOR + _oy, 3);
    draw_set_colour(c_white);
}

function fg_intro_activa(_s) {
    return (_s.phase == FG_PH_INTRO && _s.cine > 0);
}

function fg_intro_t(_s) {
    return FG_INTRO_CINE - _s.cine;
}

function fg_intro_ease(_t) {
    _t = clamp(_t, 0, 1);
    return _t * _t * (3 - 2 * _t);
}

function fg_intro_inicio(_i) {
    return (_i == 0) ? 10 : 140;
}

function fg_intro_paso(_s, _i) {
    var _c = fg_ch(_s.pl[_i]);
    var _v = fg_mix(_s.partida * 5 + _s.pl[0].ch * 13 + _s.pl[1].ch * 7 + _s.stage * 3, _i) & 1;
    var _l = _c[$ "intro"];
    if (is_undefined(_l)) return { spr : _c.spr.walk, d : 60, fps : 9, loop : true, polvo : false };
    return _l[_v mod array_length(_l)];
}

function fg_intro_pose(_s, _i) {
    var _t = fg_intro_t(_s);
    var _ini = fg_intro_inicio(_i);
    if (_t < _ini) return undefined;
    var _st = fg_intro_paso(_s, _i);
    var _lf = _t - _ini;
    if (_lf >= _st.d) return [];
    var _u = _lf / _st.d;
    var _dir = (_i == 0) ? -1 : 1;
    var _nf = sprite_get_number(_st.spr);
    var _r = floor(_lf * _st.fps / 50);
    var _f = _st.loop ? (_r mod _nf) : min(_nf - 1, _r);
    var _x = lerp(_s.pl[_i].x / FG_SUB + _dir * 427, _s.pl[_i].x / FG_SUB, fg_intro_ease(_u));
    return [_st.spr, _f, _x];
}

function fg_intro_temblor(_s) {
    if (!fg_intro_activa(_s)) return 0;
    var _t = fg_intro_t(_s);
    var _amp = 0;
    for (var i = 0; i < 2; i += 1) {
        var _at = fg_intro_inicio(i) + fg_intro_paso(_s, i).d;
        if (_t >= _at && _t < _at + 16) _amp = max(_amp, 6 * (1 - (_t - _at) / 16));
    }
    return _amp;
}

function fg_draw_intro_polvo(_s, _i) {
    if (!fg_intro_activa(_s)) return;
    var _t = fg_intro_t(_s);
    var _ini = fg_intro_inicio(_i);
    var _st = fg_intro_paso(_s, _i);
    var _p = _s.pl[_i];
    var _k = FG_SCD / 6;
    var _dir = (_i == 0) ? -1 : 1;
    var _al = _t - (_ini + _st.d);
    var _nl = sprite_get_number(spr_effect_landing_dust);
    if (_st.polvo && _al >= 0 && floor(_al * 0.2) < _nl) {
        draw_sprite_ext(spr_effect_landing_dust, floor(_al * 0.2), fg_sx(_p.x), fg_sy(0), _k * _p.face, _k, 0, c_white, 1);
    }
    if (_st.polvo) {
        var _ns = sprite_get_number(spr_effect_step_dust);
        for (var q = 6; q < _st.d; q += 9) {
            var _ts = _ini + q;
            if (_ts > _t) break;
            var _ag = _t - _ts;
            if (floor(_ag * 0.2) >= _ns) continue;
            var _xs = lerp(_p.x / FG_SUB + _dir * 427, _p.x / FG_SUB, fg_intro_ease(q / _st.d));
            draw_sprite_ext(spr_effect_step_dust, floor(_ag * 0.2), (_xs - global.fg_cam_x) * FG_ZOOM, fg_sy(0), _k * _p.face, _k, 0, c_white, 1);
        }
    }
}

function fg_draw_intro_barras(_s) {
    if (!fg_intro_activa(_s)) return;
    var _t = fg_intro_t(_s);
    var _b = 1;
    if (_t < 25) _b = fg_intro_ease(_t / 25);
    else if (_t >= 300) _b = 1 - fg_intro_ease((_t - 300) / 30);
    var _bar = 74 * _b;
    draw_set_alpha(1);
    draw_set_color(c_black);
    draw_rectangle(0, 0, 1280, _bar, false);
    draw_rectangle(0, 720 - _bar, 1280, 720, false);
    if (_t < 20) {
        draw_set_alpha(1 - _t / 20);
        draw_rectangle(0, 0, 1280, 720, false);
    }
    draw_set_alpha(1);
    draw_set_color(c_white);
}

function fg_draw_fighter(_s, _i) {
    var _p = _s.pl[_i];
    var _o = _s.pl[1 - _i];
    var _an = fg_anim(_s, _p, _o);
    var _spr = _an[0];
    var _img = _an[1];
    var _x = fg_sx(_p.x);
    if (fg_intro_activa(_s)) {
        var _ip = fg_intro_pose(_s, _i);
        if (is_undefined(_ip)) return;
        if (array_length(_ip) == 3) {
            _spr = _ip[0];
            _img = _ip[1];
            _x = (_ip[2] - global.fg_cam_x) * FG_ZOOM;
        }
    }
    var _feet = fg_sy(_p.h);
    if (_s.stop > 0 && (_p.st == FG_ST_HIT || _p.st == FG_ST_BLOCK || _p.st == FG_ST_AIRHIT)) {
        _x += ((_s.frame mod 2) == 0) ? 3 : -3;
    }
    var _ldt = _s.frame - _p.ld_f;
    var _ldn = sprite_get_number(spr_effect_landing_dust);
    if (_ldt >= 0 && floor(_ldt * 0.25) < _ldn) {
        var _ldk = FG_SCD / 4;
        draw_sprite_ext(spr_effect_landing_dust, floor(_ldt * 0.25), fg_sx(_p.ld_x), fg_sy(0), _ldk, _ldk, 0, c_white, 1);
        draw_sprite_ext(spr_effect_landing_dust, floor(_ldt * 0.25), fg_sx(_p.ld_x), fg_sy(0), -_ldk, _ldk, 0, c_white, 1);
    }
    var _sh = clamp(1 - (_p.h / FG_SUB) / 400, 0.4, 1);
    draw_sprite_ext(spr_player_shadow, 0, _x, fg_sy(0) - 4, FG_SCD * _sh, FG_SCD * _sh, 0, c_white, 0.6);
    var _yoff = (sprite_get_bbox_bottom(_spr) + 1 - sprite_get_yoffset(_spr)) * FG_SCD;
    var _pies = fg_ch(_p)[$ "pies"];
    if (!is_undefined(_pies) && _pies > 0) _yoff = _pies * FG_SCD;
    var _ang = 0;
    if (_p.lg_v == 1) {
        _yoff = 0;
        _ang = _p.giro;
    }
    var _pb = fg_ch(_p)[$ "pal_base"];
    if (is_undefined(_pb)) _pb = 0;
    var _pi = _pb + ((_i == 1 && _s.pl[0].ch == _s.pl[1].ch) ? 1 : 0);
    var _pal = (_pi > 0) ? fg_ch(_p)[$ "paleta"] : undefined;
    if (!is_undefined(_pal)) fg_pal_set(_pal, _pi);
    draw_sprite_ext(_spr, _img, _x, _feet - _yoff, FG_SCD * _p.face, FG_SCD, _ang, c_white, 1);
    if (!is_undefined(_pal)) fg_pal_reset();
    if (_p.brillo > 0) {
        var _ga = clamp(_p.brillo / 12, 0, 1) * (0.7 + 0.3 * dsin(_p.brillo * 45));
        var _gc = fg_color_fx(_p);
        gpu_set_blendmode(bm_add);
        draw_sprite_ext(_spr, _img, _x, _feet - _yoff, FG_SCD * _p.face, FG_SCD, 0, _gc, _ga);
        draw_sprite_ext(_spr, _img, _x, _feet - _yoff, FG_SCD * _p.face, FG_SCD, 0, _gc, _ga * 0.6);
        gpu_set_blendmode(bm_normal);
    }
    fg_hielo_draw(_s, _p, _spr, _img, _x, _feet - _yoff, _ang);
}

function fg_hielo_rnd(_i, _k) {
    return frac(abs(sin(_i * 12.9898 + _k * 78.233) * 43758.5453));
}

function fg_hielo_pieza(_x0, _y0, _vx, _vy, _g, _piso, _t, _rebota) {
    var _x = _x0;
    var _y = _y0;
    var _hx = _vx;
    var _hy = _vy;
    var _tt = _t;
    for (var b = 0; b < 3; b += 1) {
        var _a = _g * 0.5;
        var _c = _y - _piso;
        var _land = (-_hy + sqrt(max(_hy * _hy - 4 * _a * _c, 0))) / (2 * _a);
        if (_tt < _land) return [_x + _hx * _tt, _y + _hy * _tt + _a * _tt * _tt];
        _x += _hx * _land;
        _y = _piso;
        var _imp = _hy + _g * _land;
        _tt -= _land;
        if (!_rebota || _imp < 8) break;
        _hy = -_imp * 0.3;
        _hx *= 0.5;
    }
    return [_x, _piso];
}

function fg_hielo_filas(_spr, _img) {
    if (!variable_global_exists("fg_hielo_cache")) global.fg_hielo_cache = {};
    var _key = string(_spr) + "_" + string(_img);
    if (variable_struct_exists(global.fg_hielo_cache, _key)) return global.fg_hielo_cache[$ _key];
    var _w = sprite_get_width(_spr);
    var _h = sprite_get_height(_spr);
    var _surf = surface_create(_w, _h);
    surface_set_target(_surf);
    draw_clear_alpha(c_black, 0);
    draw_sprite(_spr, _img, sprite_get_xoffset(_spr), sprite_get_yoffset(_spr));
    surface_reset_target();
    var _buf = buffer_create(_w * _h * 4, buffer_fixed, 1);
    buffer_get_surface(_buf, _surf, 0);
    surface_free(_surf);
    var _L = array_create(_h, -1);
    var _R = array_create(_h, -1);
    var _top = -1;
    var _bot = -1;
    for (var r = 0; r < _h; r += 1) {
        for (var q = 0; q < _w; q += 1) {
            if (buffer_peek(_buf, (r * _w + q) * 4 + 3, buffer_u8) > 0) {
                if (_L[r] < 0) _L[r] = q;
                _R[r] = q;
                if (_top < 0) _top = r;
                _bot = r;
            }
        }
    }
    buffer_delete(_buf);
    var _res = { L : _L, R : _R, top : _top, bot : _bot };
    global.fg_hielo_cache[$ _key] = _res;
    return _res;
}

function fg_hielo_draw(_s, _p, _spr, _img, _x, _y, _ang) {
    var _sc = FG_SCD;
    var _k = _sc / 6;
    var _piso = fg_sy(0) - _sc;
    if (_p.hz_age > 0 && _p.hielo > 0) {
        var _a = _p.hz_age;
        var _cx = fg_sx(_p.x + _p.hz_dx);
        var _cy = fg_sy(_p.h + _p.hz_dh);
        var _rad = sprite_get_height(_spr) * _sc * 1.5 * min(1, _a / 10);
        var _xs = _sc * _p.face;
        shader_set(sh_ice);
        shader_set_uniform_f(shader_get_uniform(sh_ice, "u_center"), _cx, _cy);
        shader_set_uniform_f(shader_get_uniform(sh_ice, "u_radius"), _rad);
        shader_set_uniform_f(shader_get_uniform(sh_ice, "u_flat"), 1);
        draw_sprite_ext(_spr, _img, _x + _sc, _y, _xs, _sc, _ang, c_white, 1);
        draw_sprite_ext(_spr, _img, _x - _sc, _y, _xs, _sc, _ang, c_white, 1);
        draw_sprite_ext(_spr, _img, _x, _y + _sc, _xs, _sc, _ang, c_white, 1);
        draw_sprite_ext(_spr, _img, _x, _y - _sc, _xs, _sc, _ang, c_white, 1);
        shader_set_uniform_f(shader_get_uniform(sh_ice, "u_flat"), 0);
        draw_sprite_ext(_spr, _img, _x, _y, _xs, _sc, _ang, c_white, 1);
        shader_reset();
        var _rw = fg_hielo_filas(_spr, _img);
        var _xo = sprite_get_xoffset(_spr);
        var _yo = sprite_get_yoffset(_spr);
        if (_a >= 10 && _rw.top >= 0) {
            draw_set_colour(c_white);
            for (var i = 0; i < 3; i += 1) {
                var _ph = (_a + i * 5) mod 12;
                if (_ph >= 6) continue;
                var _kk = (_a div 12) * 3 + i * 7;
                var _row = _rw.top + floor(fg_hielo_rnd(_kk, 3) * (_rw.bot - _rw.top + 1));
                if (_rw.L[_row] < 0) continue;
                var _col = round(lerp(_rw.L[_row], _rw.R[_row], fg_hielo_rnd(_kk, 4))) - _xo;
                var _wx = _x + ((_p.face > 0) ? _col : (-_col - 1)) * _sc;
                var _wy = _y + (_row - _yo) * _sc;
                var _len = (_ph == 2 || _ph == 3) ? _sc * 2 : _sc;
                draw_rectangle(_wx - _len, _wy, _wx + _sc + _len - 1, _wy + _sc - 1, false);
                draw_rectangle(_wx, _wy - _len, _wx + _sc - 1, _wy + _sc + _len - 1, false);
            }
        }
        if (_rw.top >= 0) {
            draw_set_colour(make_colour_rgb(150, 255, 200));
            for (var e = max(0, _a - 39); e <= _a; e += 1) {
                if ((e mod 3) != 0) continue;
                var _tau = _a - e;
                var _row2 = _rw.top + floor(fg_hielo_rnd(e, 5) * (_rw.bot - _rw.top + 1));
                if (_rw.L[_row2] < 0) continue;
                var _col2 = round(lerp(_rw.L[_row2], _rw.R[_row2], fg_hielo_rnd(e, 8))) - _xo;
                var _mx = _x + ((_p.face > 0) ? _col2 : (-_col2 - 1)) * _sc + (fg_hielo_rnd(e, 6) - 0.5) * 0.6 * _tau * _k;
                var _my = _y + (_row2 - _yo) * _sc - 0.6 * _tau * _k;
                draw_set_alpha(0.8 * (1 - _tau / 40));
                draw_rectangle(_mx, _my, _mx + _sc - 1, _my + _sc - 1, false);
            }
            draw_set_alpha(1);
        }
        draw_set_colour(make_colour_rgb(200, 255, 225));
        if (_a < 70) {
            for (var j = 0; j < 18; j += 1) {
                var _an = fg_hielo_rnd(j, 7) * 2 * pi;
                var _sp = (2 + fg_hielo_rnd(j, 9) * 5) * _k;
                var _pc = fg_hielo_pieza(_cx, _cy, cos(_an) * _sp, sin(_an) * _sp, 0.5 * _k, _piso, _a, false);
                draw_rectangle(_pc[0], _pc[1], _pc[0] + _sc - 1, _pc[1] + _sc - 1, false);
            }
        }
        draw_set_colour(c_white);
    }
    if (_p.hz_b >= 0) {
        var _hs = fg_ch(_p).spr.golpeado;
        var _rw2 = fg_hielo_filas(_hs, 0);
        if (_rw2.top < 0) return;
        var _xo2 = sprite_get_xoffset(_hs);
        var _yo2 = sprite_get_yoffset(_hs);
        var _tb = _p.hz_b;
        var _bx = fg_sx(_p.hz_bx);
        var _by = _y + (fg_sy(_p.hz_bh) - fg_sy(_p.h));
        for (var n = 0; n < 26; n += 1) {
            var _row3 = _rw2.top + floor(fg_hielo_rnd(n, 10) * (_rw2.bot - _rw2.top + 1));
            if (_rw2.L[_row3] < 0) continue;
            var _col3 = round(lerp(_rw2.L[_row3], _rw2.R[_row3], fg_hielo_rnd(n, 9))) - _xo2;
            var _sx = _bx + ((_p.hz_bf > 0) ? _col3 : (-_col3 - 1)) * _sc;
            var _sy = _by + (_row3 - _yo2) * _sc;
            var _p2 = fg_hielo_pieza(_sx, _sy, (fg_hielo_rnd(n, 11) - 0.5) * 7 * _k, (-3 - fg_hielo_rnd(n, 12) * 5) * _k, 0.5 * _k, _piso - _sc, _tb, true);
            draw_set_colour((((_tb + n) mod 6) < 3) ? make_colour_rgb(200, 255, 225) : make_colour_rgb(60, 200, 140));
            draw_rectangle(_p2[0], _p2[1], _p2[0] + _sc * 2 - 1, _p2[1] + _sc * 2 - 1, false);
        }
        draw_set_colour(c_white);
    }
}

function fg_pal_set(_pal_spr, _idx) {
    if (_idx <= 0 || !sprite_exists(_pal_spr)) return;
    shader_set(shd_pal_swapper);
    var _tex = sprite_get_texture(_pal_spr, 0);
    var _uv = sprite_get_uvs(_pal_spr, 0);
    texture_set_stage(shader_get_sampler_index(shd_pal_swapper, "u_palTexture"), _tex);
    var _tx = texture_get_texel_width(_tex);
    var _ty = texture_get_texel_height(_tex);
    shader_set_uniform_f(shader_get_uniform(shd_pal_swapper, "u_pixelSize"), _tx, _ty);
    shader_set_uniform_f(shader_get_uniform(shd_pal_swapper, "u_Uvs"), _uv[0] + _tx * 0.5, _uv[1] + _ty * 0.5, _uv[2], _uv[3]);
    shader_set_uniform_f(shader_get_uniform(shd_pal_swapper, "u_paletteId"), _idx);
}

function fg_pal_reset() {
    if (shader_current() != -1) shader_reset();
}

function fg_color_fx(_p) {
    if (_p.sid == 2) return make_colour_rgb(255, 140, 40);
    if (_p.sid == 3) return make_colour_rgb(90, 255, 120);
    return make_colour_rgb(255, 40, 40);
}

function fg_draw_boom(_s) {
    for (var i = 0; i < 2; i += 1) {
        var _p = _s.pl[i];
        if (_p.boom <= 0) continue;
        var _n = sprite_get_number(spr_blocky_buster_wolf_explosion);
        var _f = min(_n - 1, ((FG_BOOM_T - _p.boom) * _n) div FG_BOOM_T);
        var _bk = (_p.boom_g == 1) ? (FG_SCD * 4 / 6) : (FG_SCD * 0.5);
        draw_sprite_ext(spr_blocky_buster_wolf_explosion, _f, fg_sx(_p.boom_x), fg_sy(92 * FG_SUB), _bk * _p.face, _bk, 0, c_white, 1);
    }
}

function fg_draw_super_fx(_s) {
    for (var i = 0; i < 2; i += 1) {
        var _p = _s.pl[i];
        if (_p.sfx <= 0 || _p.sid != 2) continue;
        var _t = 1 - (_p.sfx / FG_SUPER_PAUSA);
        var _fade = 1 - _t;
        var _k = (_p.sid == 3) ? 1.4 : 1;
        var _u = fg_ch(_p).alto * FG_ZOOM;
        var _cx = fg_sx(_p.x);
        var _cy = fg_sy(_p.h) - _u * 0.5;
        var _col = fg_color_fx(_p);
        var _hot = merge_colour(_col, c_white, 0.6);
        draw_set_colour(c_black);
        draw_set_alpha(0.4 * clamp(_p.sfx / 10, 0, 1) * clamp((FG_SUPER_PAUSA - _p.sfx) / 3, 0, 1));
        draw_rectangle(0, 0, 1280, 720, false);
        gpu_set_blendmode(bm_add);
        draw_set_colour(_hot);
        draw_set_alpha(0.55 * _fade);
        for (var r = 0; r < 14; r += 1) {
            var _ang = (r * (360 / 14)) + (_t * 25);
            var _len = _u * lerp(1.2, 3.2, _t) * _k;
            var _w = ((r mod 2) == 0) ? 5 : 8;
            draw_triangle(_cx, _cy, _cx + lengthdir_x(_len, _ang - _w), _cy + lengthdir_y(_len, _ang - _w),
                _cx + lengthdir_x(_len, _ang + _w), _cy + lengthdir_y(_len, _ang + _w), false);
        }
        draw_set_colour(_col);
        for (var g = 0; g < 6; g += 1) {
            draw_set_alpha(0.16 * _fade);
            draw_circle(_cx, _cy, _u * (1.4 - (g * 0.2)) * lerp(1, 0.6, _t) * _k, false);
        }
        var _tt = clamp(_t * 1.5, 0, 1);
        var _rr = _u * lerp(0.3, 1.8, _tt) * _k;
        var _thick = max(3, _u * 0.07);
        draw_set_colour(_hot);
        draw_set_alpha((1 - _tt) * 0.9);
        for (var q = 0; q < _thick; q += 1) draw_circle(_cx, _cy, _rr + q, true);
        if (_t < 0.2) {
            draw_set_colour(c_white);
            draw_set_alpha((1 - (_t / 0.2)) * 0.6);
            draw_circle(_cx, _cy, _u * 0.9 * _k, false);
        }
        gpu_set_blendmode(bm_normal);
    }
    draw_set_alpha(1);
    draw_set_colour(c_white);
}

function fg_draw_spark(_x, _y, _blocked, _t) {
    var _r = 18 + _t * 6;
    draw_set_alpha(1 - _t / 8);
    draw_set_colour(_blocked ? make_colour_rgb(150, 210, 255) : make_colour_rgb(255, 230, 120));
    for (var k = 0; k < 8; k += 1) {
        var _a = k * 45 + _t * 10;
        draw_line_width(_x + lengthdir_x(_r * 0.3, _a), _y + lengthdir_y(_r * 0.3, _a),
            _x + lengthdir_x(_r, _a), _y + lengthdir_y(_r, _a), 4);
    }
    draw_set_alpha(1);
    draw_set_colour(c_white);
}

function fg_draw_world(_s) {
    var _tcx = 0;
    var _tcy = 0;
    var _tq = max(_s.temblor / 10, fg_intro_temblor(_s));
    if (_tq > 0) {
        var _tv = _tq * (FG_SC / 6);
        _tcx = ((_s.frame mod 2) == 0) ? _tv : -_tv;
        _tcy = (((_s.frame div 2) mod 2) == 0) ? _tv : -_tv;
    }
    global.fg_cam_x += _tcx;
    global.fg_cam_y += _tcy;
    fg_draw_escenario_mundo(_s.stage, false);
    fg_draw_super_bg(_s);
    var _back = (_s.pl[0].st == FG_ST_ATK) ? 1 : 0;
    fg_draw_fighter(_s, _back);
    fg_draw_fighter(_s, 1 - _back);
    fg_draw_lengua(_s, 0);
    fg_draw_lengua(_s, 1);
    fg_draw_fuego(_s, 0);
    fg_draw_fuego(_s, 1);
    for (var i = 0; i < 2; i += 1) {
        var _p = _s.pl[i];
        if (_p.pj_on == 1) {
            var _psp = fg_ch(_p).spr.proyectil;
            draw_sprite_ext(_psp, (_p.pj_t div 3) mod sprite_get_number(_psp), fg_sx(_p.pj_x), fg_sy(_p.pj_h),
                FG_SCD * sign(_p.pj_vx), FG_SCD, 0, c_white, 1);
        }
    }
    fg_draw_balas(_s);
    fg_draw_intro_polvo(_s, 0);
    fg_draw_intro_polvo(_s, 1);
    fg_draw_aterrizaje(_s);
    fg_draw_sangre(_s);
    fg_draw_chispas(_s);
    fg_draw_boom(_s);
    fg_draw_escenario_mundo(_s.stage, true);
    fg_draw_lineas(_s);
    global.fg_cam_x -= _tcx;
    global.fg_cam_y -= _tcy;
    fg_draw_super_fx(_s);
    fg_draw_contras(_s);
}

function fg_draw_balas(_s) {
    for (var i = 0; i < 2; i += 1) {
        var _p = _s.pl[i];
        for (var j = 0; j < FG_BALAS; j += 1) {
            var _o = j * FG_BCAMPOS;
            var _on = _p.bl[_o + FG_B_ON];
            if (_on == 0) continue;
            var _b = fg_mvd(_p, _p.bl[_o + FG_B_MV]).bala;
            var _x = fg_sx(_p.bl[_o + FG_B_X]);
            var _y = fg_sy(_p.bl[_o + FG_B_H]);
            var _d = _p.bl[_o + FG_B_D];
            var _t = _p.bl[_o + FG_B_T];
            var _sc = FG_SCD * _b.escala;
            if (_on == 2) {
                if (_b.fizzle < 0) continue;
                var _nf = sprite_get_number(_b.fizzle);
                draw_sprite_ext(_b.fizzle, min(_nf - 1, (_t * _nf) div FG_FIZZ_T), _x, _y, _sc * _d, _sc, 0, c_white, 1);
                continue;
            }
            if (_b[$ "trampa"] == 1 && _p.bl[_o + FG_B_H] <= 0 && _p.bl[_o + FG_B_VX] == 0) {
                draw_sprite_ext(_b.spr, 0, _x, _y, _sc * _d, _sc, 0, (((_t div 8) mod 2) == 0) ? c_red : c_white, 1);
                continue;
            }
            var _ani = _b[$ "anim"];
            if (is_undefined(_ani)) _ani = 3;
            var _fr = (_t div _ani) mod sprite_get_number(_b.spr);
            if (!is_undefined(_b[$ "minas_x"])) {
                var _al = (_t < _b.arma) ? 0.4 : 1;
                if (_b.vida - _t < 60 && ((_t div 4) mod 2) == 0) _al = 0.35;
                var _bob = sin((_b.vida - _t) / 12) * 6 * FG_SCD / 6;
                draw_sprite_ext(_b.spr, _fr, _x, _y + _bob, _sc * _d, _sc, 0, c_white, _al);
                continue;
            }
            if (_b[$ "estela"] == 1) {
                draw_set_colour(make_colour_rgb(80, 255, 180));
                for (var kq = 1; kq <= 3; kq += 1) {
                    var _tx = _x - _d * kq * 14 * FG_SCD / 6;
                    var _ty = _y + (kq mod 2) * 3 * FG_SCD / 6;
                    draw_set_alpha(0.8 - kq * 0.2);
                    draw_rectangle(_tx, _ty, _tx + _sc * 0.5, _ty + _sc * 0.5, false);
                }
                draw_set_alpha(1);
                draw_set_colour(c_white);
                draw_sprite_ext(_b.spr, _fr, _x, _y, _sc * _d, _sc, 0, c_white, 1);
                continue;
            }
            var _dx, _dh;
            if (_b.viaje > 0) {
                var _vj = _b.viaje;
                var _tv = min(_t, _vj);
                var _arc = ((_p.bl[_o + FG_B_K] mod 2) == 0) ? _b.arco : _b.arco2;
                _dx = (_p.bl[_o + FG_B_TX] - _p.bl[_o + FG_B_VX]) / _vj;
                _dh = (_p.bl[_o + FG_B_TH] - _p.bl[_o + FG_B_VH]) / _vj + (_arc * FG_SUB * 4 * (_vj - 2 * _tv)) / (_vj * _vj);
            } else {
                _dx = _p.bl[_o + FG_B_VX];
                _dh = _p.bl[_o + FG_B_VH];
            }
            var _xs = (_dx == 0) ? _d : sign(_dx);
            var _ang = darctan2(_dh, abs(_dx) + 0.001) * _xs;
            if (_b.color != c_white) {
                draw_sprite_ext(_b.spr, _fr, _x - lengthdir_x(10 * FG_ZOOM, (_xs == 1) ? _ang : 180 + _ang), _y - lengthdir_y(10 * FG_ZOOM, (_xs == 1) ? _ang : 180 + _ang), _sc * 1.5 * _xs, _sc, _ang, _b.color, 0.55);
            }
            draw_sprite_ext(_b.spr, _fr, _x, _y, _sc * _xs, _sc, _ang, c_white, 1);
        }
    }
}

function fg_draw_sangre(_s) {
    var _k = FG_SCD / 6;
    var _w = (2 * FG_SUB) div 3;
    for (var i = 0; i < 2; i += 1) {
        var _a = _s.pl[i];
        for (var b = 0; b < 2; b += 1) {
            var _f = (b == 0) ? _a.sa_f : _a.sb_f;
            var _t = _s.frame - _f - ((b == 0) ? _a.sa_d : _a.sb_d);
            if (_f < 0 || _t < 0 || _t > 60) continue;
            var _x0 = (b == 0) ? _a.sa_x : _a.sb_x;
            var _y0 = (b == 0) ? _a.sa_y : _a.sb_y;
            var _n = (b == 0) ? _a.sa_n : _a.sb_n;
            var _lz = ((b == 0) ? _a.sa_m : _a.sb_m) == 1;
            var _dir = (b == 0) ? _a.sa_s : _a.sb_s;
            var _hp = _lz ? 0.5 : 1;
            var _vp = _lz ? 2 : 0.7;
            var _seed = max(1, abs(_f * 7919 + (_x0 div FG_SUB) * 31 + (_y0 div FG_SUB) * 17 + _n * 13) mod 2147483646);
            var _suelo = _y0 / _w;
            for (var q = 0; q < _n; q += 1) {
                _seed = (_seed * 16807) mod 2147483647;
                var _px = -6 + (_seed / 2147483647) * 12;
                _seed = (_seed * 16807) mod 2147483647;
                var _py = -6 + (_seed / 2147483647) * 12;
                _seed = (_seed * 16807) mod 2147483647;
                var _hs = _dir * (1 + (_seed / 2147483647) * 6) * _hp;
                _seed = (_seed * 16807) mod 2147483647;
                var _vs = -(2 + (_seed / 2147483647) * 6) * _vp;
                _seed = (_seed * 16807) mod 2147483647;
                var _sz = 2 * (4 + 2 * floor((_seed / 2147483647) * 3));
                _seed = (_seed * 16807) mod 2147483647;
                var _life = floor(30 + (_seed / 2147483647) * 25);
                if (_t >= _life) continue;
                var _cae = false;
                for (var st = 0; st < _t; st += 1) {
                    if (_cae) break;
                    _vs += 0.7;
                    _hs *= 0.98;
                    _px += _hs;
                    _py += _vs;
                    if (_py >= _suelo) {
                        _py = _suelo;
                        _cae = true;
                    }
                }
                var _sx = fg_sx(_x0 + _px * _w);
                var _sy = fg_sy(_y0 - _py * _w);
                var _ss = _sz * _k;
                draw_set_color((_sz >= 16) ? make_colour_rgb(120, 8, 18) : make_colour_rgb(176, 14, 28));
                draw_set_alpha(min(1, (_life - _t) / 12));
                if (_cae) draw_rectangle(_sx - _ss, _sy - _ss * 0.5, _sx + _ss, _sy, false);
                else draw_rectangle(_sx - _ss * 0.5, _sy - _ss * 0.5, _sx + _ss * 0.5, _sy + _ss * 0.5, false);
            }
        }
    }
    draw_set_alpha(1);
    draw_set_color(c_white);
}

function fg_draw_aterrizaje(_s) {
    var _k = FG_SCD / 6;
    var _n = sprite_get_number(spr_effect_landing_dust);
    for (var i = 0; i < 2; i += 1) {
        var _p = _s.pl[i];
        if (_p.st != FG_ST_KD && _p.st != FG_ST_KO) continue;
        var _f = floor(_p.st_t * 0.2);
        if (_f >= _n) continue;
        draw_sprite_ext(spr_effect_landing_dust, _f, fg_sx(_p.x), fg_sy(0), _k * _p.face, _k, 0, c_white, 1);
    }
}

function fg_draw_lineas(_s) {
    for (var i = 0; i < 2; i += 1) {
        var _a = _s.pl[i];
        var _t = _s.frame - _a.ln_f;
        var _dur = min(_a.ln_n, 20);
        if (_a.ln_f < 0 || _t < 0 || _t >= _dur) continue;
        var _vida = clamp((_dur - _t) / 20, 0, 1);
        draw_set_alpha(1);
        fg_lineas_accion(fg_sx(_a.ln_x), fg_sy(_a.ln_y), 1280, 720, 15, 50, lerp(400, 100, _vida), 100, c_white, 1);
    }
    draw_set_alpha(1);
    draw_set_color(c_white);
}

function fg_draw_contras(_s) {
    for (var i = 0; i < 2; i += 1) {
        var _a = _s.pl[i];
        var _show = 60 - (_s.frame - _a.ch_f);
        if (_a.ch_k <= 0 || _show <= 0 || _show > 60) continue;
        var _cx = (i == 0) ? 1280 * 0.14 : 1280 * 0.86;
        var _cy = (720 * 0.32) - 80;
        var _pop = 1 + (0.4 * max(0, (_show - 50) / 10));
        var _txt = (_a.ch_k == 2) ? "PUNISH COUNTER" : "COUNTER";
        var _col = (_a.ch_k == 2) ? make_colour_rgb(255, 70, 60) : make_colour_rgb(255, 190, 40);
        draw_set_font(fnt_menu);
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);
        draw_set_alpha(min(1, _show / 15));
        draw_set_color(c_black);
        draw_text_transformed(_cx + 3, _cy + 3, _txt, 0.9 * _pop, 0.9 * _pop, 0);
        draw_set_color(_col);
        draw_text_transformed(_cx, _cy, _txt, 0.9 * _pop, 0.9 * _pop, 0);
        draw_set_alpha(1);
        draw_set_color(c_white);
        draw_set_halign(fa_left);
        draw_set_valign(fa_top);
    }
}

function fg_draw_chispas(_s) {
    var _sprs = [spr_effect_spark, spr_effect_spark2, spr_effect_spark3];
    for (var i = 0; i < 2; i += 1) {
        var _a = _s.pl[i];
        var _t = _s.frame - _a.chis_f;
        if (_t < 0) continue;
        var _sp = _sprs[clamp(_a.chis_k, 0, 2)];
        var _f = (_t * 2) div 5;
        if (_f >= sprite_get_number(_sp)) continue;
        var _k = FG_SCD / 6;
        draw_sprite_ext(_sp, _f, fg_sx(_a.chis_x), fg_sy(_a.chis_y), _k * _a.face, _k, 0, c_white, 1);
    }
}

function fg_draw_super_bg(_s) {
    if (!variable_global_exists("fg_sbg_a")) {
        global.fg_sbg_a = 0;
        global.fg_sbg_col = c_white;
        global.fg_sbg_frame = -1;
    }
    var _on = false;
    var _flash = 0;
    for (var i = 0; i < 2; i += 1) {
        var _p = _s.pl[i];
        if (_p.sid == 3 && (_p.sfx > 0 || _p.st == FG_ST_ATK)) {
            _on = true;
            global.fg_sbg_col = fg_color_fx(_p);
            if (_p.sfx > FG_SUPER_PAUSA - 3) _flash = (_p.sfx - (FG_SUPER_PAUSA - 3)) / 3;
        }
    }
    if (global.fg_sbg_frame != _s.frame) {
        global.fg_sbg_frame = _s.frame;
        global.fg_sbg_a = lerp(global.fg_sbg_a, _on ? 1 : 0, _on ? 0.35 : 0.15);
    }
    if (global.fg_sbg_a < 0.01) {
        global.fg_sbg_a = 0;
        return;
    }
    var _a = global.fg_sbg_a;
    var _col = global.fg_sbg_col;
    var _cx = 640;
    var _cy = 360;
    var _seed = floor(current_time / 45);
    var _pulse = 0.85 + (0.15 * dsin(current_time * 0.4));
    draw_set_colour(merge_colour(c_black, _col, 0.25));
    draw_set_alpha(0.95 * _a);
    draw_rectangle(-16, -16, 1296, 736, false);
    gpu_set_blendmode(bm_add);
    draw_set_colour(_col);
    for (var g = 0; g < 7; g += 1) {
        draw_set_alpha(0.12 * _a * _pulse);
        draw_circle(_cx, _cy, 80 + (g * 80), false);
    }
    draw_set_alpha(0.9 * _a);
    fg_lineas_accion(_cx, _cy, 1280, 720, 30, 60, 260, 200, _col, _seed);
    draw_set_alpha(0.75 * _a);
    fg_lineas_accion(_cx, _cy, 1280, 720, 44, 22, 320, 260, c_white, _seed + 7);
    gpu_set_blendmode(bm_normal);
    if (_flash > 0) {
        draw_set_colour(c_white);
        draw_set_alpha(_flash);
        draw_rectangle(-16, -16, 1296, 736, false);
    }
    draw_set_alpha(1);
    draw_set_colour(c_white);
}

function fg_lineas_accion(_x, _y, _w, _h, _num, _ancho, _muerta, _var, _color, _semilla) {
    var _inc = 360 / _num;
    var _len = sqrt((_w * _w) + (_h * _h));
    draw_set_color(_color);
    draw_primitive_begin(pr_trianglelist);
    for (var i = 0; i < _num; i += 1) {
        var _r = sin(i + _semilla);
        var _dir = (_inc * i) + (_r * 20);
        var _xo = _x + lengthdir_x(_len, _dir);
        var _yo = _y + lengthdir_y(_len, _dir);
        var _li = _muerta + (_r * _var);
        var _xi = _x + lengthdir_x(_li, _dir);
        var _yi = _y + lengthdir_y(_li, _dir);
        var _lo = _r * _ancho;
        draw_vertex(_xo, _yo);
        draw_vertex(_xi, _yi);
        draw_vertex(_xo + lengthdir_x(_lo, _dir + 90), _yo + lengthdir_y(_lo, _dir + 90));
    }
    draw_primitive_end();
}

function fg_text(_x, _y, _txt, _sc, _col) {
    draw_set_colour(c_black);
    draw_text_transformed(_x + 3, _y + 3, _txt, _sc, _sc, 0);
    draw_set_colour(_col);
    draw_text_transformed(_x, _y, _txt, _sc, _sc, 0);
    draw_set_colour(c_white);
}

function fg_draw_hud(_s, _names) {
    var _w = 500;
    for (var i = 0; i < 2; i += 1) {
        var _p = _s.pl[i];
        var _x1 = (i == 0) ? 40 : 1280 - 40 - _w;
        var _f = _p.hp / fg_ch(_p).hp;
        draw_set_colour(make_colour_rgb(20, 20, 28));
        draw_rectangle(_x1 - 3, 37, _x1 + _w + 3, 67, false);
        draw_set_colour(make_colour_rgb(150, 30, 30));
        draw_rectangle(_x1, 40, _x1 + _w, 64, false);
        draw_set_colour((_f > 0.3) ? make_colour_rgb(250, 210, 60) : make_colour_rgb(255, 120, 40));
        if (i == 0) draw_rectangle(_x1 + _w * (1 - _f), 40, _x1 + _w, 64, false);
        else draw_rectangle(_x1, 40, _x1 + _w * _f, 64, false);
        draw_set_halign((i == 0) ? fa_left : fa_right);
        fg_text((i == 0) ? _x1 : _x1 + _w, 72, fg_ch(_p).nombre + "  (" + _names[i] + ")", 1.4, c_white);
        var _wins = (i == 0) ? _s.wins0 : _s.wins1;
        for (var k = 0; k < FG_WINS; k += 1) {
            var _cx = (i == 0) ? (_x1 + _w - 16 - k * 26) : (_x1 + 16 + k * 26);
            draw_set_colour((k < _wins) ? make_colour_rgb(255, 220, 60) : make_colour_rgb(60, 60, 70));
            draw_circle(_cx, 84, 9, false);
        }
        if (_p.combo >= 2) {
            fg_text((i == 0) ? 1240 : 40, 220, string(_p.combo) + " GOLPES", 2, make_colour_rgb(255, 200, 80));
        }
    }
    draw_set_halign(fa_center);
    fg_text(640, 30, string(ceil(_s.timer / 60)), 3, c_white);
    if (_s.phase == FG_PH_INTRO) {
        if (_s.ph_t < 55) fg_text(640, 280, "RONDA " + string(_s.round), 4, c_white);
        else fg_text(640, 280, "PELEA!", 5, make_colour_rgb(255, 210, 60));
    } else if (_s.phase == FG_PH_KO) {
        var _ko = (_s.pl[0].hp <= 0 || _s.pl[1].hp <= 0);
        fg_text(640, 260, _ko ? "K.O." : "TIEMPO", 6, make_colour_rgb(255, 80, 60));
        if (_s.ph_t > 60) {
            var _t = (_s.rwinner < 0) ? "EMPATE" : (_names[_s.rwinner] + " GANA LA RONDA");
            fg_text(640, 360, _t, 2, c_white);
        }
    } else if (_s.phase == FG_PH_OVER) {
        fg_text(640, 250, _names[_s.winner] + " GANA!", 5, make_colour_rgb(255, 210, 60));
    }
    draw_set_halign(fa_left);
}

function fg_draw_retrato(_c, _x, _y, _tam) {
    var _sp = _c.spr.idle;
    var _l = sprite_get_bbox_left(_sp);
    var _t = sprite_get_bbox_top(_sp);
    var _w = sprite_get_bbox_right(_sp) - _l + 1;
    var _h = (sprite_get_bbox_bottom(_sp) - _t + 1) div 2;
    var _e = min((_tam - 12) / _w, (_tam - 12) / _h);
    draw_sprite_part_ext(_sp, 0, _l, _t, _w, _h, _x + (_tam - _w * _e) / 2, _y + _tam - 6 - _h * _e, _e, _e, c_white, 1);
}

function fg_draw_select(_s, _names) {
    fg_cam_centrar();
    fg_draw_stage();
    draw_set_alpha(0.35);
    draw_set_colour(c_black);
    draw_rectangle(0, 0, 1280, 720, false);
    draw_set_alpha(1);
    draw_set_halign(fa_center);
    fg_text(640, 28, "ESCOGE TU LUCHADOR", 3, make_colour_rgb(255, 210, 60));
    var _n = fg_nchars();
    var _tam = 110, _gap = 12;
    var _x0 = 640 - (FG_SEL_COLS * _tam + (FG_SEL_COLS - 1) * _gap) / 2;
    var _y0 = 100;
    for (var k = 0; k < FG_SEL_SLOTS; k += 1) {
        var _x = _x0 + (k mod FG_SEL_COLS) * (_tam + _gap);
        var _y = _y0 + (k div FG_SEL_COLS) * (_tam + _gap);
        draw_set_colour(make_colour_rgb(40, 38, 60));
        draw_rectangle(_x, _y, _x + _tam, _y + _tam, false);
        draw_set_colour(make_colour_rgb(90, 90, 120));
        draw_rectangle(_x, _y, _x + _tam, _y + _tam, true);
        if (k < _n) fg_draw_retrato(fg_chars()[k], _x, _y, _tam);
        else fg_text(_x + _tam / 2, _y + _tam / 2 - 14, "?", 2.4, make_colour_rgb(90, 90, 120));
    }
    var _cols = [make_colour_rgb(230, 60, 60), make_colour_rgb(70, 120, 240)];
    for (var i = 0; i < 2; i += 1) {
        var _p = _s.pl[i];
        var _cx = _x0 + (_p.cur mod FG_SEL_COLS) * (_tam + _gap);
        var _cy = _y0 + (_p.cur div FG_SEL_COLS) * (_tam + _gap);
        var _o = 4 + i * 6;
        draw_set_colour(_cols[i]);
        for (var g = 0; g < 5; g += 1) draw_rectangle(_cx - _o - g, _cy - _o - g, _cx + _tam + _o + g, _cy + _tam + _o + g, true);
        var _fx = (i == 0) ? 180 : 1100;
        var _bx = (i == 0) ? 40 : 860;
        var _txt = "?";
        if (_p.cur < _n) {
            var _c = fg_chars()[_p.cur];
            _txt = _c.nombre;
            var _sp = _c.spr.idle;
            var _e = 5;
            var _yoff = (sprite_get_bbox_bottom(_sp) + 1 - sprite_get_yoffset(_sp)) * _e;
            var _tint = (i == 0) ? c_white : make_colour_rgb(255, 190, 170);
            draw_sprite_ext(_sp, (_s.frame div 8) mod sprite_get_number(_sp), _fx, 640 - _yoff, _e * ((i == 0) ? 1 : -1), _e, 0, _tint, 1);
        }
        draw_set_colour((i == 0) ? make_colour_rgb(120, 30, 30) : make_colour_rgb(30, 50, 120));
        draw_rectangle(_bx, 650, _bx + 380, 700, false);
        fg_text(_bx + 190, 660, ((i == 0) ? "1P  " : "2P  ") + _txt, 2, c_white);
        fg_text(_bx + 190, 616, (_p.ok == 1) ? "LISTO!" : _names[i], 1.6, (_p.ok == 1) ? make_colour_rgb(255, 210, 60) : c_silver);
    }
    fg_text(640, 360, "J / X: escoger     K / Y: volver", 1.4, make_colour_rgb(190, 190, 200));
    draw_set_halign(fa_left);
}

function fg_draw_cajas(_s) {
    for (var i = 0; i < 2; i += 1) {
        var _p = _s.pl[i];
        var _c = fg_ch(_p);
        var _x = fg_sx(_p.x);
        var _w = _c.ancho * FG_ZOOM;
        var _top = fg_hurt_top(_p);
        draw_set_alpha(0.35);
        draw_set_colour(fg_can_be_hit(_p) ? make_colour_rgb(60, 140, 255) : c_white);
        draw_rectangle(_x - _w, fg_sy(_p.h + _top * FG_SUB), _x + _w, fg_sy(_p.h), false);
        if (fg_is_active(_p)) {
            var _m = fg_mv_golpe(_p);
            var _ax1 = _p.x + _m.x1 * FG_SUB;
            var _ax2 = _p.x + _m.x2 * FG_SUB;
            if (_p.face == -1) {
                _ax1 = _p.x - _m.x2 * FG_SUB;
                _ax2 = _p.x - _m.x1 * FG_SUB;
            }
            draw_set_colour(c_red);
            draw_rectangle(fg_sx(_ax1), fg_sy(_p.h + _m.y2 * FG_SUB), fg_sx(_ax2), fg_sy(_p.h + _m.y1 * FG_SUB), false);
        }
        if (_p.pj_on == 1) {
            var _r = _c.pj_radio * FG_ZOOM;
            draw_set_colour(c_red);
            draw_rectangle(fg_sx(_p.pj_x) - _r, fg_sy(_p.pj_h) - _r, fg_sx(_p.pj_x) + _r, fg_sy(_p.pj_h) + _r, false);
        }
        for (var j = 0; j < FG_BALAS; j += 1) {
            var _bo = j * FG_BCAMPOS;
            if (_p.bl[_bo + FG_B_ON] != 1) continue;
            var _br = fg_mvd(_p, _p.bl[_bo + FG_B_MV]).bala.radio * FG_ZOOM;
            var _bxs = fg_sx(_p.bl[_bo + FG_B_X]), _bys = fg_sy(_p.bl[_bo + FG_B_H]);
            draw_set_colour(c_red);
            draw_rectangle(_bxs - _br, _bys - _br, _bxs + _br, _bys + _br, false);
        }
        draw_set_colour(c_lime);
        draw_rectangle(_x - FG_PUSHW * FG_ZOOM, fg_sy(_p.h) - 6, _x + FG_PUSHW * FG_ZOOM, fg_sy(_p.h), false);
        draw_set_alpha(1);
        if (_p.st == FG_ST_ATK && _p.mv >= 0) {
            var _md = fg_mvd(_p, _p.mv);
            var _vn = fg_mv_ventana(_p, _md);
            var _fase = "RECUP";
            if (_p.mv_t < _md.st) _fase = "ARRANQUE";
            else if (_p.mv_t >= _vn[0] && _p.mv_t < _vn[0] + _vn[1]) _fase = "ACTIVO";
            else if (_p.mv_t < _vn[0]) _fase = "ACTIVO";
            draw_set_halign(fa_center);
            fg_text(_x, fg_sy(_p.h + (_top + 40) * FG_SUB), _fase + " " + string(_p.mv_t), 1.2, c_yellow);
            draw_set_halign(fa_left);
        }
    }
    draw_set_colour(c_white);
}

function fg_capa(_spr, _par, _yoff, _tile, _mir, _sc, _front, _xoff, _wave) {
    return { spr : _spr, p : _par, yo : _yoff, tile : _tile, mir : _mir, sc : _sc, front : _front, xo : _xoff, wave : _wave, w : 0, h : 0 };
}

function fg_escenarios() {
    if (!variable_global_exists("fg_esc_lista")) {
        var _l = [
            { nombre : "TOXI CITY", gy : -30, arty : 0, capas : [
                fg_capa(spr_stage1_sky, 0.30, 0, false, false, 6, false, 0, false),
                fg_capa(spr_stage1_skyline, 0.12, 0, false, false, 6, false, 0, false),
                fg_capa(spr_stage1_ground, 0, 0, false, false, 6, false, 0, false),
                fg_capa(spr_stage1_acid, 0, 0, false, false, 6, false, 0, true),
                fg_capa(spr_stage1_floor, 0, 0, false, false, 6, false, 0, false) ] },
            { nombre : "LAB ENTRANCE", gy : -90, arty : 80, capas : [
                fg_capa(spr_stage2_back, 0.10, 16, true, true, 5, false, 0, false),
                fg_capa(spr_stage2_pipes, 0.10, 16, true, true, 5, false, 0, false),
                fg_capa(spr_stage2_dust, 0.15, 16, true, true, 5, true, 0, false) ] },
            { nombre : "CONTROL ROOM", gy : -40, arty : 80, capas : [
                fg_capa(spr_stage3_fondo0, 0.05, 0, false, false, 5, false, 0, false),
                fg_capa(spr_stage3_fondo1, 0.10, 0, false, false, 5, false, 0, false),
                fg_capa(spr_stage3_fondo3, 0.10, 0, false, false, 5, false, 0, false),
                fg_capa(spr_stage3_fondo2, 0.10, 0, false, false, 5, false, 0, false),
                fg_capa(spr_stage3_fondo4, 0.10, 64, false, false, 5, false, 0, false),
                fg_capa(spr_stage3_fondo5, 0.15, 20, false, false, 5, true, 0, false),
                fg_capa(spr_stage3_fondo6, 0.15, -31, false, false, 5, true, 0, false) ] },
            { nombre : "CITY LOST", gy : -30, arty : 0, capas : [
                fg_capa(spr_stage4_fondo1, 0, 0, false, false, 4, false, 0, false) ] },
            { nombre : "DESERT", gy : -20, arty : -90, capas : [
                fg_capa(spr_stage5_fondo1, 0.30, -45, false, false, 5, false, 0, false),
                fg_capa(spr_stage5_fondo1, 0.30, 0, false, false, 5, false, 0, false),
                fg_capa(spr_stage5_fondo4, 0.20, -14, false, false, 5, false, 0, false),
                fg_capa(spr_stage5_fondo2, 0.14, 0, false, false, 5, false, 0, false),
                fg_capa(spr_stage5_fondo3, 0.09, 0, false, false, 5, false, 0, false),
                fg_capa(spr_stage5_fondo5, 0, 0, false, false, 5, false, 0, false),
                fg_capa(spr_stage5_fondo6, -0.10, 5, false, false, 5, true, 0, false) ] },
            { nombre : "BLITSEN JUNGLE", gy : -20, arty : -77, capas : [
                fg_capa(spr_stage6_fondo1, 0.30, 0, false, false, 5, false, 0, false),
                fg_capa(spr_stage6_fondo2, 0.20, 0, false, false, 5, false, 0, false),
                fg_capa(spr_stage6_fondo3, 0.14, 0, false, false, 5, false, 0, false),
                fg_capa(spr_stage6_fondo4, 0.09, 0, false, false, 5, false, 0, false),
                fg_capa(spr_stage6_fondo5, 0, 0, false, false, 5, true, 0, false),
                fg_capa(spr_stage6_fondo6, -0.10, 0, false, false, 5, true, 0, false) ] },
            { nombre : "JOE CITY", gy : -20, arty : -77, capas : [
                fg_capa(spr_stage7_fondo1, 0.30, 0, false, false, 5, false, 0, false),
                fg_capa(spr_stage7_fondo2, 0.12, 0, false, false, 5, false, 0, false),
                fg_capa(spr_stage7_fondo3, 0, 0, false, false, 5, false, 0, false),
                fg_capa(spr_stage7_fondo4, -0.10, 0, false, false, 5, true, 0, false) ] }
        ];
        for (var i = 0; i < array_length(_l); i += 1) {
            var _e = _l[i];
            var _f = FG_SC / 6;
            var _fondo = -1;
            var _bot = -1;
            var _bot_y = -100000;
            for (var j = 0; j < array_length(_e.capas); j += 1) {
                var _c = _e.capas[j];
                _c.w = sprite_get_width(_c.spr);
                _c.h = sprite_get_height(_c.spr);
                if (!_c.tile) _f = max(_f, (FG_STAGE_W - _c.p * (FG_STAGE_W - FG_CAM_W)) / (_c.w * _c.sc));
            }
            for (var j2 = 0; j2 < array_length(_e.capas); j2 += 1) {
                var _c2 = _e.capas[j2];
                if (_c2.front) continue;
                if (_fondo < 0) _fondo = j2;
                var _b = (_c2.yo * _c2.sc) + _e.arty + 796;
                if (_b > _bot_y) { _bot_y = _b; _bot = j2; }
            }
            _e.f = _f;
            _e.fondo = _fondo;
            _e.abajo = _bot;
        }
        global.fg_esc_lista = _l;
    }
    return global.fg_esc_lista;
}

function fg_spr_rect(_spr, _sx, _sy, _sw, _sh, _x, _y, _xs, _ys, _tint, _r) {
    var _w = abs(_sw * _xs);
    var _h = _sh * _ys;
    var _x1 = max(_x, _r[0]);
    var _x2 = min(_x + _w, _r[2]);
    var _y1 = max(_y, _r[1]);
    var _y2 = min(_y + _h, _r[3]);
    if (_x2 <= _x1 || _y2 <= _y1) return;
    var _ax = abs(_xs);
    var _top = _sy + (_y1 - _y) / _ys;
    var _hh = (_y2 - _y1) / _ys;
    if (_xs > 0) {
        draw_sprite_part_ext(_spr, 0, _sx + (_x1 - _x) / _ax, _top, (_x2 - _x1) / _ax, _hh, _x1, _y1, _ax, _ys, _tint, 1);
    } else {
        draw_sprite_part_ext(_spr, 0, _sx + (_x + _w - _x2) / _ax, _top, (_x2 - _x1) / _ax, _hh, _x2, _y1, -_ax, _ys, _tint, 1);
    }
}

function fg_esc_capa_geo(_e, _c, _camx) {
    var _s = _c.sc * _e.f;
    var _ww = _c.w * _s;
    var _topg = 796 - (_c.h * _c.sc) + (_c.yo * _c.sc) + _e.arty;
    var _top = (_topg - (672 + _e.gy)) * _e.f;
    if (_c.wave) _top += sin(current_time * 0.0025) * 3 / FG_ZOOM;
    var _x0 = (FG_STAGE_W / 2) - (_ww / 2) + (_camx - (FG_STAGE_W - FG_CAM_W) / 2) * _c.p;
    return [_s, _ww, _top, _x0];
}

function fg_esc_capa(_e, _c, _camx, _ox, _oy, _zs, _r, _tint, _fila, _y_a, _y_b) {
    var _g = fg_esc_capa_geo(_e, _c, _camx);
    var _s = _g[0];
    var _ww = _g[1];
    var _sy = 0;
    var _sh = _c.h;
    var _top = _oy + _g[2] * _zs;
    var _ys = _s * _zs;
    if (_fila >= 0) {
        _sy = _fila;
        _sh = 1;
        _top = _y_a;
        _ys = max(1, _y_b - _y_a);
    }
    var _i0 = 0;
    var _i1 = 0;
    if (_c.tile) {
        _i0 = floor((_camx - _g[3]) / _ww);
        _i1 = floor((_camx + FG_CAM_W - _g[3]) / _ww);
    }
    for (var i = _i0; i <= _i1; i += 1) {
        var _tx = _ox + (_g[3] + i * _ww - _camx) * _zs;
        var _mir = (_c.mir && (abs(i) mod 2) == 1);
        fg_spr_rect(_c.spr, 0, _sy, _c.w, _sh, _tx, _top, _mir ? -_s * _zs : _s * _zs, _ys, _tint, _r);
    }
}

function fg_draw_escenario(_id, _front, _camx, _ox, _oy, _zs, _r, _tint) {
    var _e = fg_escenarios()[clamp(_id, 0, array_length(fg_escenarios()) - 1)];
    if (!_front) {
        draw_set_colour(make_colour_rgb(26, 26, 26));
        draw_rectangle(_r[0], _r[1], _r[2], _r[3], false);
        var _cf = _e.capas[_e.fondo];
        var _gf = fg_esc_capa_geo(_e, _cf, _camx);
        var _tf = _oy + _gf[2] * _zs;
        if (_tf > _r[1]) fg_esc_capa(_e, _cf, _camx, _ox, _oy, _zs, _r, _tint, 0, _r[1] - 2, _tf + 1);
        var _cb = _e.capas[_e.abajo];
        var _gb = fg_esc_capa_geo(_e, _cb, _camx);
        var _bb = _oy + (_gb[2] + _cb.h * _gb[0]) * _zs;
        if (_bb < _r[3]) fg_esc_capa(_e, _cb, _camx, _ox, _oy, _zs, _r, _tint, _cb.h - 1, _bb - 1, _r[3] + 2);
    }
    for (var j = 0; j < array_length(_e.capas); j += 1) {
        var _c = _e.capas[j];
        if (_c.front != _front) continue;
        fg_esc_capa(_e, _c, _camx, _ox, _oy, _zs, _r, _tint, -1, 0, 0);
    }
    draw_set_colour(c_white);
}

function fg_draw_escenario_mundo(_id, _front) {
    fg_draw_escenario(_id, _front, global.fg_cam_x, 0, FG_PISO + global.fg_cam_y, FG_ZOOM, [0, 0, 1280, 720], c_white);
}

function fg_draw_lengua(_s, _i) {
    var _p = _s.pl[_i];
    var _o = _s.pl[1 - _i];
    if (_p.st != FG_ST_ATK || _p.mv < 0) return;
    var _m = fg_mvd(_p, _p.mv);
    if (_m.tipo != FG_TIPO_LENGUA) return;
    var _sale = (_p.cf == 1 || (_p.cf == 5 && _p.ct < 8));
    if (!_sale && !((_p.cf == 2 || _p.cf == 3) && _o.lg_v == 1)) return;
    static _boca = [[20.5, 14.5], [13.5, 12.5], [42, 28], [42, 28], [42, 28], [42, 28], [42, 28], [42, 28], [42, 28], [42, 28], [42, 28], [13.5, 14.5], [24.5, 12.5], [21.5, 12.5], [21.5, 12.5], [21.5, 18.5]];
    var _spr = fg_ch(_p).anim[_p.mv].spr;
    var _px = FG_SCD;
    var _yo = (sprite_get_bbox_bottom(_spr) + 1 - sprite_get_yoffset(_spr)) * _px;
    var _bc = _boca[clamp(_p.pfr, 0, 15)];
    var _sx = fg_sx(_p.x) + (_bc[0] - 22) * _px * _p.face;
    var _sy = fg_sy(_p.h) - _yo + (_bc[1] - 31 + 6) * _px;
    var _ex = fg_sx(_o.x);
    var _ey = fg_sy(_o.h);
    if (_sale) {
        _sy -= 6 * _px;
        var _lz = _p.lg_h;
        if (_p.cf == 5) _lz = (_lz * (8 - _p.ct)) div 8;
        _ex = fg_sx(_p.x + _p.face * _lz * FG_SUB);
        _ey = _sy;
        if (_lz <= 4) return;
    }
    var _len = point_distance(_sx, _sy, _ex, _ey);
    var _dir = point_direction(_sx, _sy, _ex, _ey);
    var _n = max(2, ceil(_len / _px));
    var _qx = lengthdir_x(1, _dir + 90);
    var _qy = lengthdir_y(1, _dir + 90);
    var _amp = 1.1 * _px;
    if (_p.cf == 2) _amp = (1.5 + 7 * (1 - _p.ct / FG_LG_JALA)) * _px;
    if (_sale) _amp = 0.8 * _px;
    var _wt = (_s.frame div 3) * 1.8;
    var _c_out = make_colour_rgb(96, 16, 40);
    var _c_sh = make_colour_rgb(176, 40, 70);
    var _c_main = make_colour_rgb(226, 80, 100);
    var _c_lt = make_colour_rgb(255, 150, 160);
    for (var _pass = 0; _pass < 2; _pass += 1) {
        for (var k = 0; k <= _n; k += 1) {
            var _f = k / _n;
            var _w = sin(_f * pi * 3 - _wt) * _amp * sin(_f * pi);
            var _cx = floor((lerp(_sx, _ex, _f) + _qx * _w) / _px) * _px;
            var _cy = floor((lerp(_sy, _ey, _f) + _qy * _w) / _px) * _px;
            if (_pass == 0) {
                draw_set_colour(_c_out);
                draw_rectangle(_cx - _px, _cy - _px, _cx + 2 * _px - 1, _cy + 2 * _px - 1, false);
            } else {
                draw_set_colour(((k mod 4) < 2) ? _c_main : _c_sh);
                if ((k mod 4) == 0) draw_set_colour(_c_lt);
                draw_rectangle(_cx, _cy, _cx + _px - 1, _cy + _px - 1, false);
            }
        }
    }
    var _tx = floor(_ex / _px) * _px;
    var _ty = floor(_ey / _px) * _px;
    draw_set_colour(_c_out);
    draw_rectangle(_tx - 2 * _px, _ty - 2 * _px, _tx + 3 * _px - 1, _ty + 3 * _px - 1, false);
    draw_set_colour(_c_main);
    draw_rectangle(_tx - _px, _ty - _px, _tx + 2 * _px - 1, _ty + 2 * _px - 1, false);
    draw_set_colour(_c_lt);
    draw_rectangle(_tx - _px, _ty - _px, _tx - 1, _ty - 1, false);
    draw_set_colour(c_white);
}

function fg_llama_col(_x, _gy, _h, _p) {
    if (_h <= 0) return;
    draw_set_colour(make_colour_rgb(176, 32, 16));
    draw_rectangle(_x, _gy - _h, _x + 3 * _p - 1, _gy, false);
    draw_set_colour(make_colour_rgb(244, 112, 24));
    draw_rectangle(_x + _p, _gy - floor((_h * 0.7) / _p) * _p, _x + 2 * _p - 1, _gy, false);
    draw_set_colour(make_colour_rgb(255, 200, 64));
    draw_rectangle(_x + _p, _gy - floor((_h * 0.4) / _p) * _p, _x + 2 * _p - 1, _gy, false);
    draw_set_colour(make_colour_rgb(255, 246, 190));
    draw_rectangle(_x + _p, _gy - floor((_h * 0.18) / _p) * _p, _x + 2 * _p - 1, _gy, false);
}

function fg_draw_fuego(_s, _i) {
    var _p = _s.pl[_i];
    var _o = _s.pl[1 - _i];
    var _px = FG_SCD;
    var _f = _px / 6;
    var _gy = floor(fg_sy(0) / _px) * _px;
    if (_p.fw_m == 1) {
        var _d = _p.fw_d;
        var _xf = fg_sx(_p.fw_x) + _d * 80 * _f;
        for (var k = 0; k < 10; k += 1) {
            var _cx = floor((_xf - _d * k * _px * 2) / _px) * _px;
            var _fl = 0.75 + 0.25 * sin(_p.fw_t * 0.9 + k * 2.1);
            var _h = floor((130 * _f * (1 - 0.7 * k / 10) * _fl) / _px) * _px;
            fg_llama_col(_cx, _gy, _h, _px);
        }
        draw_set_colour(make_colour_rgb(255, 200, 64));
        for (var j = 0; j < 5; j += 1) {
            var _ex = floor((_xf - _d * (j * 50 + 20) * _f) / _px) * _px;
            var _ey = floor((_gy - 65 * _f - ((_p.fw_t * 4 + j * 41) mod 120) * _f) / _px) * _px;
            draw_rectangle(_ex, _ey, _ex + _px - 1, _ey + _px - 1, false);
        }
    } else if (_p.fw_m == 2) {
        var _vx = fg_sx(_p.fw_x);
        for (var m = -5; m <= 5; m += 1) {
            var _cx2 = floor((_vx + m * _px * 3 - _px * 1.5) / _px) * _px;
            var _fl2 = 0.7 + 0.3 * sin(_p.fw_t * 0.8 + m * 1.9);
            var _am = abs(m);
            var _k2 = (_am <= 1) ? 0.3 : (1 - (_am - 1) / 5.5);
            var _h2 = floor((300 * _f * _k2 * _fl2) / _px) * _px;
            fg_llama_col(_cx2, _gy, _h2, _px);
        }
        draw_set_colour(make_colour_rgb(255, 200, 64));
        for (var q = 0; q < 8; q += 1) {
            var _ex2 = floor((_vx + (((q * 37) mod 120) - 60) * _f) / _px) * _px;
            var _ey2 = floor((_gy - ((_p.fw_t * 5 + q * 53) mod 300) * _f) / _px) * _px;
            draw_rectangle(_ex2, _ey2, _ex2 + _px - 1, _ey2 + _px - 1, false);
        }
    }
    if (_p.fw_m == 3) {
        var _tq = _p.fw_t;
        var _fx = fg_sx(_p.fw_x);
        var _gq = _gy - _px;
        var _al = clamp((70 - _tq) / 20, 0, 1);
        draw_set_alpha(_al);
        var _sr = [[1, 0], [1, 0], [1, 1], [1, 0], [2, 0], [1, -1], [1, 0], [2, 1], [1, 0], [2, 0]];
        var _sl = [[1, 0], [2, 0], [1, -1], [1, 0], [1, 1], [2, 0], [1, 0], [1, -1], [2, 0], [1, 0]];
        var _nq = min(10, floor(_tq * 0.9));
        draw_set_colour(make_colour_rgb(40, 30, 25));
        for (var dd = 0; dd < 2; dd += 1) {
            var _dq = (dd == 0) ? 1 : -1;
            var _sg = (dd == 0) ? _sr : _sl;
            var _cxq = _fx;
            var _cyq = _gq;
            for (var ii = 0; ii < _nq; ii += 1) {
                var _wq = _sg[ii][0] * _px * 2 * _dq;
                draw_rectangle(min(_cxq, _cxq + _wq), _cyq, max(_cxq, _cxq + _wq), _cyq + _px - 1, false);
                _cxq += _wq;
                _cyq += _sg[ii][1] * _px;
            }
        }
        for (var kq = 0; kq < 14; kq += 1) {
            var _vxq = (((kq * 7) mod 13) - 6) * 1.6 * _f;
            var _vyq = -(14 + ((kq * 5) mod 12)) * _f;
            var _szq = _px * (2 + (kq mod 3)) / 2;
            var _pxq = _fx + ((kq mod 5) - 2) * 20 * _f + _vxq * _tq;
            var _pyq = min(_gq + _vyq * _tq + 0.4 * _f * _tq * _tq, _gq - _szq + _px);
            draw_set_colour(((kq mod 2) == 0) ? make_colour_rgb(110, 90, 70) : make_colour_rgb(150, 130, 100));
            draw_rectangle(floor(_pxq / _px) * _px, floor(_pyq / _px) * _px, floor(_pxq / _px) * _px + _szq, floor(_pyq / _px) * _px + _szq, false);
        }
        if (_tq < 10) {
            draw_set_alpha(1 - _tq / 10);
            draw_set_colour(make_colour_rgb(255, 230, 170));
            var _lnq = (80 + _tq * 34) * _f;
            for (var rq = 0; rq < 12; rq += 1) {
                var _aq = rq * 30 + 15;
                var _wa = ((rq mod 2) == 0) ? 7 : 11;
                var _syq = _gq - 40 * _f;
                draw_triangle(_fx, _syq, _fx + lengthdir_x(_lnq, _aq - _wa), _syq + lengthdir_y(_lnq, _aq - _wa), _fx + lengthdir_x(_lnq, _aq + _wa), _syq + lengthdir_y(_lnq, _aq + _wa), false);
            }
        }
        if (_tq < 7) {
            draw_set_alpha(0.9 * (1 - _tq / 7));
            draw_set_colour(c_white);
            draw_rectangle(-100, -100, 3000, 2000, false);
        }
        draw_set_alpha(1);
    }
    if (_p.st == FG_ST_ATK && _p.mv >= 0) {
        var _m = fg_mvd(_p, _p.mv);
        if (_m.tipo == FG_TIPO_TORNADO && ((_m.tornado == 2 && _p.cf == 0) || (_m.tornado == 2 && _p.cf == 6))) {
            var _gw = clamp(_p.ct / 26, 0, 1);
            var _ax = fg_sx(_p.x);
            var _ay = fg_sy(_p.h);
            gpu_set_blendmode(bm_add);
            for (var ka = 0; ka < 18; ka += 1) {
                var _apx = floor((_ax + (((ka * 37) mod 170) - 85) * (0.5 + _gw) * _f) / _px) * _px;
                var _apy = floor((_ay + 30 * _f - (((_p.ct * 4) + (ka * 29)) mod 260) * _f) / _px) * _px;
                var _asz = _px * (1 + (ka mod 2));
                draw_set_colour(((ka mod 3) == 0) ? c_white : make_colour_rgb(255, 200, 60));
                draw_rectangle(_apx, _apy, _apx + _asz - 1, _apy + _asz - 1, false);
            }
            gpu_set_blendmode(bm_normal);
        }
        if (_m.tipo == FG_TIPO_TORNADO && _m.tornado == 1 && _p.cf == 2) {
            var _tcx = fg_sx(_p.x);
            var _tcy = fg_sy(_p.h) - 60 * _f;
            for (var st2 = 0; st2 < 8; st2 += 1) {
                var _ta = _p.ct * 41 + st2 * 45;
                var _td = (50 + ((_p.ct * 7 + st2 * 19) mod 70)) * _f;
                var _tsx = floor((_tcx + lengthdir_x(_td, _ta)) / _px) * _px;
                var _tsy = floor((_tcy + lengthdir_y(_td * 0.6, _ta)) / _px) * _px;
                draw_set_colour(((st2 mod 2) == 0) ? make_colour_rgb(200, 240, 255) : c_white);
                draw_rectangle(_tsx, _tsy, _tsx + _px - 1, _tsy + _px - 1, false);
            }
        }
        if (_m.tipo == FG_TIPO_RUEDA && _m.rueda == 1 && _p.cf == 2) {
            var _ccx = fg_sx(_o.x) - _p.sq_d * 30 * _f;
            var _ccy = fg_sy(_o.h) - 90 * _f;
            for (var sq = 0; sq < 8; sq += 1) {
                var _as = _p.ct * 37 + sq * 45;
                var _ds = (60 + ((_p.ct * 9 + sq * 23) mod 90)) * _f;
                var _ssx = floor((_ccx + lengthdir_x(_ds, _as)) / _px) * _px;
                var _ssy = floor((_ccy + lengthdir_y(_ds, _as)) / _px) * _px;
                draw_set_colour(((sq mod 2) == 0) ? make_colour_rgb(255, 230, 120) : c_white);
                draw_rectangle(_ssx, _ssy, _ssx + _px - 1, _ssy + _px - 1, false);
            }
        }
        if (_m.tipo == FG_TIPO_FUEGO && _m.fuego == 2 && _p.cf >= 4 && _p.cf <= 6 && _o.h > 0) {
            var _ox = fg_sx(_o.x);
            var _oy = fg_sy(_o.h);
            for (var r = -3; r <= 3; r += 1) {
                var _cx3 = floor((_ox + r * _px * 3 - _px * 1.5) / _px) * _px;
                var _fl3 = 0.7 + 0.3 * sin(_s.frame * 0.9 + r * 2.3);
                var _by = floor((_oy - 128 * _f + abs(r) * 10 * _f) / _px) * _px;
                var _k3 = (r == 0) ? 0.35 : (1 - abs(r) / 4.5);
                var _h3 = floor((140 * _f * _k3 * _fl3) / _px) * _px;
                fg_llama_col(_cx3, _by, _h3, _px);
            }
        }
    }
    draw_set_colour(c_white);
}
