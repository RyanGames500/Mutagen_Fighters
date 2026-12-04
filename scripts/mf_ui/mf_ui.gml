#macro MENU_B_ACC   make_colour_rgb(255, 176, 32)
#macro MENU_B_RED   make_colour_rgb(222, 48, 56)
#macro MENU_B_DARK  make_colour_rgb(18, 20, 30)
#macro MENU_B_INK   make_colour_rgb(15, 15, 20)
#macro MENU_B_TEXT  make_colour_rgb(205, 208, 220)
#macro MF_TITULO    "MUTAGEN FIGHTERS"

function hud_quad(_bx0, _bx1, _y, _h, _sl, _col, _alpha) {
    if (_bx1 <= _bx0) return;
    draw_set_alpha(_alpha);
    draw_set_color(_col);
    draw_triangle(_bx0 + _sl, _y, _bx1 + _sl, _y, _bx1, _y + _h, false);
    draw_triangle(_bx0 + _sl, _y, _bx1, _y + _h, _bx0, _y + _h, false);
    draw_set_alpha(1);
}

function mf_quad(_x1, _y1, _x2, _y2, _sk) {
    draw_triangle(_x1 + _sk, _y1, _x2 + _sk, _y1, _x1, _y2, false);
    draw_triangle(_x2 + _sk, _y1, _x2, _y2, _x1, _y2, false);
}

function draw_hp_bar(_x, _y, _width, _height, _pad, _hp, _hp_prev, _hp_max, _direction, _cara) {
    if (_hp_max <= 0) _hp_max = 1;
    var _ratio = clamp(_hp / _hp_max, 0, 1);
    var _ratio_prev = max(_ratio, clamp(_hp_prev / _hp_max, 0, 1));
    var _ox1, _ox2, _ix1, _ix2;
    if (_direction == 1) {
        _ox1 = _x;
        _ox2 = _x + _width + (_pad * 2);
        _ix1 = _x + _pad;
        _ix2 = _x + _width + _pad;
    } else {
        _ox1 = _x - _width - (_pad * 2);
        _ox2 = _x;
        _ix1 = _x - _width - _pad;
        _ix2 = _x - _pad;
    }
    var _iy1 = _y + _pad;
    var _sl = _height * 0.45;
    var _wb = (_ix2 - _ix1) - _sl;
    var _low = (_ratio > 0 && _ratio <= 0.25);
    var _pulse = _low ? (0.5 + 0.5 * dsin(current_time / 3)) : 0;
    var _col = merge_colour(make_colour_rgb(222, 48, 56), c_white, _pulse * 0.45);
    var _accent = (_direction == 1) ? make_colour_rgb(70, 130, 240) : make_colour_rgb(255, 176, 32);
    hud_quad(_ox1, _ox2 - _sl, _y, _height + (_pad * 2), _sl, make_colour_rgb(8, 8, 14), 1);
    hud_quad(_ix1, _ix2 - _sl, _iy1, _height, _sl, make_colour_rgb(34, 36, 50), 1);
    if (_direction == 1) {
        hud_quad(_ix1, _ix1 + (_wb * _ratio_prev), _iy1, _height, _sl, make_colour_rgb(255, 214, 70), 1);
        hud_quad(_ix1, _ix1 + (_wb * _ratio), _iy1, _height, _sl, _col, 1);
    } else {
        var _b = _ix2 - _sl;
        hud_quad(_b - (_wb * _ratio_prev), _b, _iy1, _height, _sl, make_colour_rgb(255, 214, 70), 1);
        hud_quad(_b - (_wb * _ratio), _b, _iy1, _height, _sl, _col, 1);
    }
    var _fsz = 64;
    var _fx = (_direction == 1) ? (_ox2 + 8) : (_ox1 - _fsz - 8);
    var _fy = _y - 10;
    var _fidx = clamp(_cara, 0, sprite_get_number(spr_chars_caras) - 1);
    draw_set_alpha(1);
    draw_set_color(make_colour_rgb(8, 8, 14));
    draw_rectangle(_fx, _fy, _fx + _fsz, _fy + _fsz, false);
    draw_sprite_stretched_ext(spr_chars_caras, _fidx, _fx + 4, _fy + 4, _fsz - 8, _fsz - 8, (_hp <= 0) ? c_dkgray : c_white, 1);
    draw_set_color(_accent);
    draw_rectangle(_fx, _fy, _fx + _fsz, _fy + 3, false);
    draw_rectangle(_fx, _fy + _fsz - 3, _fx + _fsz, _fy + _fsz, false);
    draw_rectangle(_fx, _fy, _fx + 3, _fy + _fsz, false);
    draw_rectangle(_fx + _fsz - 3, _fy, _fx + _fsz, _fy + _fsz, false);
    draw_set_alpha(1);
    draw_set_color(c_white);
}

function draw_meter_bar(_x, _y, _width, _height, _pad, _meter, _meter_max, _direction) {
    if (_meter_max <= 0) _meter_max = 1;
    var _ratio = clamp(_meter / _meter_max, 0, 1);
    var _ox1, _ox2, _ix1, _ix2;
    if (_direction == 1) {
        _ox1 = _x;
        _ox2 = _x + _width + (_pad * 2);
        _ix1 = _x + _pad;
        _ix2 = _x + _width + _pad;
    } else {
        _ox1 = _x - _width - (_pad * 2);
        _ox2 = _x;
        _ix1 = _x - _width - _pad;
        _ix2 = _x - _pad;
    }
    var _iy1 = _y + _pad;
    var _sl = _height * 0.5;
    var _levels = 3;
    var _per = 4;
    var _segs = _levels * _per;
    var _gap = 2;
    var _lvl_gap = 6;
    var _wb = (_ix2 - _ix1) - _sl;
    var _segw = (_wb - (_gap * (_per - 1) * _levels) - (_lvl_gap * (_levels - 1))) / _segs;
    var _col_full = [make_colour_rgb(40, 210, 255), make_colour_rgb(255, 200, 40), make_colour_rgb(255, 70, 110)];
    var _col_part = [make_colour_rgb(20, 130, 170), make_colour_rgb(170, 130, 20), make_colour_rgb(170, 40, 75)];
    hud_quad(_ox1, _ox2 - _sl, _y, _height + (_pad * 2), _sl, make_colour_rgb(8, 8, 14), 1);
    hud_quad(_ix1, _ix2 - _sl, _iy1, _height, _sl, make_colour_rgb(24, 26, 38), 1);
    for (var i = 0; i < _segs; i++) {
        var _lv = i div _per;
        var _off = (i * _segw) + ((i - _lv) * _gap) + (_lv * _lvl_gap);
        var _sx1, _sx2;
        if (_direction == 1) {
            _sx1 = _ix1 + _off;
            _sx2 = _sx1 + _segw;
        } else {
            _sx2 = (_ix2 - _sl) - _off;
            _sx1 = _sx2 - _segw;
        }
        hud_quad(_sx1, _sx2, _iy1, _height, _sl, make_colour_rgb(46, 50, 66), 1);
        var _p = clamp((_ratio * _segs) - i, 0, 1);
        if (_p > 0) {
            var _fx1, _fx2;
            if (_direction == 1) {
                _fx1 = _sx1;
                _fx2 = _sx1 + (_segw * _p);
            } else {
                _fx1 = _sx2 - (_segw * _p);
                _fx2 = _sx2;
            }
            var _lvl_full = (_meter >= ((_lv + 1) * (_meter_max / _levels)));
            var _glow = _lvl_full ? (0.5 + 0.5 * dsin(current_time / 3)) : 0;
            var _colm = (_p >= 1) ? _col_full[_lv] : _col_part[_lv];
            _colm = merge_colour(_colm, c_white, _glow * 0.4);
            hud_quad(_fx1, _fx2, _iy1, _height, _sl, _colm, 1);
        }
    }
    draw_set_alpha(1);
    draw_set_color(c_white);
}

function draw_round_vial(_x, _y, _fill) {
    var _w = 10;
    var _h = 16;
    var _sl = 5;
    var _x0 = _x - ((_w + _sl) / 2);
    var _py = _y + 6;
    hud_quad(_x0 - 2, _x0 + _w + 2, _py - 2, _h + 4, _sl, make_colour_rgb(8, 8, 14), 1);
    hud_quad(_x0, _x0 + _w, _py, _h, _sl, make_colour_rgb(50, 54, 70), 1);
    var _col = make_colour_rgb(255, 176, 32);
    if (_fill >= 1) _col = merge_colour(_col, c_white, 0.25 + (0.25 * dsin(current_time / 4)));
    hud_quad(_x0, _x0 + (_w * clamp(_fill, 0, 1)), _py, _h, _sl, _col, 1);
    draw_set_alpha(1);
    draw_set_color(c_white);
}

function mf_combo_callout(_hits) {
    if (_hits >= 10) return { text : "MEGA COMBO", col : c_red };
    if (_hits >= 7) return { text : "ULTRA COMBO", col : c_orange };
    if (_hits >= 5) return { text : "SUPER COMBO", col : make_colour_rgb(255, 221, 0) };
    if (_hits >= 3) return { text : "NOOB COMBO", col : c_white };
    return undefined;
}

function mf_hud_nuevo() {
    return { prev : [0, 0], vida : [0, 0], espera : [0, 0], wins_seen : [0, 0], win_ms : [0, 0],
             cfin : [0, 0], cshow : [0, 0], cvivo : [false, false] };
}

function mf_draw_hud(_s, _names, _m) {
    var _cw = 1280;
    var _ch = 720;
    var _margin = 16;
    var _pad = 6;
    var _bw = 400;
    var _bh = 32;
    var _mbw = 300;
    var _mbh = 14;
    var _my = _margin + _bh + (_pad * 2) + 4;
    var _ny = _my + _mbh + (_pad * 2) + 4;
    for (var i = 0; i < 2; i += 1) {
        var _p = _s.pl[i];
        var _c = fg_ch(_p);
        var _hpmax = max(1, _c.hp);
        if (_p.hp >= _m.prev[i]) {
            _m.prev[i] = _p.hp;
            _m.vida[i] = _p.hp;
        } else if (_m.vida[i] != _p.hp) {
            _m.vida[i] = _p.hp;
            _m.espera[i] = 40;
        } else if (_m.espera[i] > 0) {
            _m.espera[i] -= 1;
        } else {
            _m.prev[i] = max(_p.hp, _m.prev[i] - _hpmax / 90);
        }
        var _cara = variable_struct_exists(_c, "cara") ? _c.cara : 0;
        var _dir = (i == 0) ? -1 : 1;
        var _bx = (i == 0) ? ((_cw div 2) - (_margin * 3)) : ((_cw div 2) + (_margin * 3));
        draw_hp_bar(_bx, _margin, _bw, _bh, _pad, _p.hp, _m.prev[i], _hpmax, _dir, _cara);
        draw_meter_bar(_bx, _my, _mbw, _mbh, _pad, _p.barra, FG_BARRA_MAX, _dir);
        draw_set_font(fnt_menu);
        draw_set_valign(fa_top);
        var _nx = (i == 0) ? (_bx - _bw) : (_bx + _bw);
        draw_set_halign((i == 0) ? fa_left : fa_right);
        draw_set_color(c_black);
        draw_text(_nx + 2, _ny + 2, _names[i]);
        draw_text(_nx - 2, _ny + 2, _names[i]);
        draw_set_color(c_white);
        draw_text(_nx, _ny, _names[i]);
        if (_c.mun_max > 0) {
            var _nw = string_width(_names[i]);
            var _mt = "x" + string(_p.mun);
            var _tw = string_width(_mt);
            var _ax = (i == 0) ? (_nx + _nw + 14) : (_nx - _nw - 34 - _tw);
            var _ay = _ny - 8;
            var _llena = (_p.mun > 0);
            draw_set_color(c_black);
            draw_rectangle(_ax - 2, _ay + 4, _ax + 12, _ay + 36, false);
            draw_triangle(_ax - 2, _ay + 11, _ax + 12, _ay + 11, _ax + 5, _ay - 1, false);
            draw_set_color(_llena ? make_colour_rgb(230, 180, 60) : make_colour_rgb(70, 70, 80));
            draw_rectangle(_ax, _ay + 12, _ax + 10, _ay + 34, false);
            draw_set_color(_llena ? make_colour_rgb(200, 90, 40) : make_colour_rgb(55, 55, 62));
            draw_triangle(_ax, _ay + 12, _ax + 10, _ay + 12, _ax + 5, _ay + 2, false);
            draw_set_halign(fa_left);
            draw_set_color(c_black);
            draw_text(_ax + 22, _ny + 2, _mt);
            draw_set_color(_llena ? make_colour_rgb(255, 220, 120) : c_gray);
            draw_text(_ax + 20, _ny, _mt);
            draw_set_halign((i == 0) ? fa_left : fa_right);
        }
        var _nxi = (i == 0) ? (_bx - _bw + 12) : (_bx + _bw - 12);
        var _cy = _margin + 4;
        draw_set_color(c_black);
        draw_text(_nxi + 2, _cy + 2, _c.nombre);
        draw_text(_nxi - 2, _cy + 2, _c.nombre);
        draw_set_color(c_white);
        draw_text(_nxi, _cy, _c.nombre);
        var _wins = (i == 0) ? _s.wins0 : _s.wins1;
        if (_wins != _m.wins_seen[i]) {
            if (_wins > _m.wins_seen[i]) _m.win_ms[i] = current_time;
            _m.wins_seen[i] = _wins;
        }
        var _fa = clamp((current_time - _m.win_ms[i]) / 700, 0, 1);
        for (var k = 0; k < FG_WINS; k += 1) {
            var _vx = (_cw div 2) + ((i == 0) ? (-62 - (k * 18)) : (62 + (k * 18)));
            var _f = 0;
            if (k < _wins - 1) _f = 1;
            else if (k == _wins - 1) _f = _fa;
            draw_round_vial(_vx, _ny + 2, _f);
        }
    }

    if (_s.phase == FG_PH_FIGHT) {
        var _timer = max(0, _s.timer div 60);
        draw_set_font(fnt_timer);
        draw_set_halign(fa_center);
        draw_set_valign(fa_center);
        draw_set_color(c_black);
        draw_text((_cw div 2) + 6, 44, _timer);
        draw_text((_cw div 2) - 6, 44, _timer);
        draw_text(_cw div 2, 50, _timer);
        draw_text(_cw div 2, 38, _timer);
        draw_set_color(c_white);
        draw_text(_cw div 2, 44, _timer);
    }

    for (var j = 0; j < 2; j += 1) {
        var _v = _s.pl[j];
        var _n = _v.combo;
        if (_n >= 2) {
            _m.cfin[j] = _n;
            _m.cshow[j] = 90;
            _m.cvivo[j] = true;
        } else {
            _m.cvivo[j] = false;
            if (_m.cshow[j] > 0) _m.cshow[j] -= 1;
        }
        var _live = (_n >= 2);
        var _ended = (!_live && _m.cshow[j] > 0 && _m.cfin[j] >= 2);
        var _call = (_ended) ? mf_combo_callout(_m.cfin[j]) : undefined;
        if (!(_live || _ended || !is_undefined(_call))) continue;
        var _fade = min(1, _m.cshow[j] / 20);
        var _ccx = (j == 0) ? _cw * 0.09 : _cw * 0.91;
        var _ccy = _ch * 0.32;
        var _u = 0.55;
        draw_set_halign(fa_center);
        draw_set_valign(fa_center);
        var _hn = _live ? _n : _m.cfin[j];
        var _al = _live ? 1 : _fade;
        var _tint = merge_colour(MENU_B_ACC, MENU_B_RED, clamp((_hn - 5) / 15, 0, 1));
        var _w = 130 * _u;
        var _sk = 24 * _u;
        var _t = 62 * _u;
        var _b = 40 * _u;
        draw_set_alpha(0.85 * _al);
        draw_set_color(MENU_B_DARK);
        draw_triangle(_ccx - _w + _sk, _ccy - _t, _ccx + _w + _sk, _ccy - _t, _ccx - _w, _ccy + _b, false);
        draw_triangle(_ccx + _w + _sk, _ccy - _t, _ccx + _w, _ccy + _b, _ccx - _w, _ccy + _b, false);
        draw_set_alpha(_al);
        draw_set_color(_tint);
        draw_triangle(_ccx - _w + _sk, _ccy + _b - 3, _ccx + _w + _sk, _ccy + _b - 3, _ccx - _w, _ccy + _b, false);
        draw_triangle(_ccx + _w + _sk, _ccy + _b - 3, _ccx + _w, _ccy + _b, _ccx - _w, _ccy + _b, false);
        draw_set_font(fnt_menu);
        var _ns = 3.2 * _u;
        var _hs = 1.3 * _u;
        draw_set_color(c_black);
        draw_text_transformed(_ccx - (30 * _u) + 2, _ccy - (12 * _u) + 2, string(_hn), _ns, _ns, 0);
        draw_set_color(c_white);
        draw_text_transformed(_ccx - (30 * _u), _ccy - (12 * _u), string(_hn), _ns, _ns, 0);
        draw_set_color(c_black);
        draw_text_transformed(_ccx + (70 * _u) + 2, _ccy + (6 * _u) + 2, "HITS", _hs, _hs, 0);
        draw_set_color(_tint);
        draw_text_transformed(_ccx + (70 * _u), _ccy + (6 * _u), "HITS", _hs, _hs, 0);
        if (!is_undefined(_call)) {
            draw_set_font(fnt_countdown);
            var _cs = 0.3 * _u;
            var _cww = string_width(_call.text) * _cs / 2 + (30 * _u);
            var _chh = 22 * _u;
            var _csk = 18 * _u;
            var _cyy = _ccy + (80 * _u);
            draw_set_alpha(0.85 * _fade);
            draw_set_color(MENU_B_DARK);
            mf_quad(_ccx - _cww, _cyy - _chh, _ccx + _cww, _cyy + _chh, _csk);
            draw_set_alpha(_fade);
            draw_set_color(_call.col);
            mf_quad(_ccx - _cww, _cyy + _chh - 3, _ccx + _cww, _cyy + _chh, _csk * 0.1);
            draw_set_color(c_black);
            draw_text_transformed(_ccx + (8 * _u) + 2, _cyy + 2, _call.text, _cs, _cs, 0);
            draw_set_color(_call.col);
            draw_text_transformed(_ccx + (8 * _u), _cyy, _call.text, _cs, _cs, 0);
        }
        draw_set_alpha(1);
    }

    var _cx = _cw div 2;
    var _cym = _ch div 2;
    var _sf = -1;
    if (_s.phase == FG_PH_INTRO) _sf = (_s.ph_t < 55) ? (150 - (_s.ph_t * 100) div 55) : (50 - (_s.ph_t - 55));
    else if (_s.phase == FG_PH_FIGHT && _s.ph_t < 16) _sf = 15 - _s.ph_t;
    if (_sf >= 0) {
        draw_set_font(fnt_countdown);
        draw_set_halign(fa_center);
        draw_set_valign(fa_center);
        var _txt = "ROUND " + string(_s.round);
        if (_s.wins0 == FG_WINS - 1 && _s.wins1 == FG_WINS - 1) _txt = "FINAL ROUND";
        if (_sf > 50) {
            var _age = max(0, 150 - _sf);
            var _in = clamp(_age / 14, 0, 1);
            var _out = clamp((_sf - 50) / 12, 0, 1);
            var _a = min(_in, _out);
            var _slide = (1 - _in) * -_cw * 0.25;
            var _hw = max(260, (string_width(_txt) * 0.6) / 2 + 80);
            var _hh = 50;
            var _skr = 26;
            draw_set_alpha(0.85 * _a);
            draw_set_color(MENU_B_DARK);
            mf_quad(_cx - _hw + _slide, _cym - _hh, _cx + _hw + _slide, _cym + _hh, _skr);
            draw_set_alpha(_a);
            draw_set_color(MENU_B_RED);
            mf_quad(_cx - _hw + _slide, _cym - _hh, _cx - _hw + 14 + _slide, _cym + _hh, _skr);
            draw_set_color(MENU_B_ACC);
            mf_quad(_cx - _hw + _slide, _cym + _hh - 5, _cx + _hw + _slide, _cym + _hh, _skr * 0.1);
            draw_set_color(c_black);
            draw_text_transformed(_cx + 3 + _slide, _cym + 3, _txt, 0.6, 0.6, 0);
            draw_set_color(c_white);
            draw_text_transformed(_cx + _slide, _cym, _txt, 0.6, 0.6, 0);
        } else {
            var _ag = 50 - _sf;
            var _pop = 1 + 0.5 * max(0, 1 - _ag / 6);
            var _heat = clamp(_ag / 18, 0, 1);
            var _colf = merge_colour(c_white, MENU_B_ACC, _heat);
            var _fo = clamp(_sf / 12, 0, 1);
            var _bww = _cw * clamp(_ag / 8, 0, 1);
            if (_ag < 6) {
                draw_set_alpha(0.6 * (1 - _ag / 6));
                draw_set_color(c_white);
                draw_rectangle(0, 0, _cw, _ch, false);
            }
            draw_set_alpha(0.85 * _fo);
            draw_set_color(MENU_B_DARK);
            mf_quad(_cx - _bww / 2, _cym - 70, _cx + _bww / 2, _cym + 70, 40);
            draw_set_alpha(_fo);
            draw_set_color(MENU_B_RED);
            mf_quad(_cx - _bww / 2, _cym - 70, _cx + _bww / 2, _cym - 62, 3);
            draw_set_color(MENU_B_ACC);
            mf_quad(_cx - _bww / 2, _cym + 62, _cx + _bww / 2, _cym + 70, 3);
            draw_set_color(c_black);
            draw_text_transformed(_cx + 5, _cym + 5, "FIGHT!", 1.3 * _pop, 1.3 * _pop, 0);
            draw_set_color(_colf);
            draw_text_transformed(_cx, _cym, "FIGHT!", 1.3 * _pop, 1.3 * _pop, 0);
        }
        draw_set_alpha(1);
    }

    if (_s.phase == FG_PH_KO || _s.phase == FG_PH_OVER) {
        draw_set_font(fnt_countdown);
        draw_set_halign(fa_center);
        draw_set_valign(fa_center);
        var _any_ko = (_s.pl[0].hp <= 0 || _s.pl[1].hp <= 0);
        var _ganador = (_s.phase == FG_PH_OVER) ? _s.winner : _s.rwinner;
        var _text = (_ganador < 0) ? "DRAW GAME!" : (fg_ch(_s.pl[_ganador]).nombre + " WINS");
        var _ko_age = _s.ph_t;
        if (_s.phase == FG_PH_KO && _any_ko) {
            var _ks = 1.3;
            var _cyk = _ch * 0.40;
            var _pk = clamp(_ko_age / 10, 0, 1);
            var _sc, _alk;
            if (_ko_age < 10) {
                _sc = lerp(5.5, 1, _pk * _pk * _pk);
                _alk = min(1, _ko_age / 4);
            } else {
                _sc = 1 + max(0, 1 - (_ko_age - 10) / 7) * 0.28;
                _alk = 1;
            }
            _sc *= _ks;
            var _shake_t = max(0, 1 - (_ko_age - 10) / 46);
            var _sm = (_ko_age >= 10 && _ko_age < 56) ? 20 * _shake_t * _shake_t : 0;
            var _shx = dsin(_ko_age * 137.5) * _sm;
            var _shy = dcos(_ko_age * 91.3) * _sm;
            if (_ko_age >= 6 && _ko_age < 90) {
                draw_set_alpha(0.22);
                draw_set_color(c_black);
                draw_rectangle(0, 0, _cw, _ch, false);
            }
            if (_ko_age >= 10) {
                var _ff = max(0, 1 - (_ko_age - 10) / 20);
                draw_set_alpha(0.55 * _ff);
                draw_set_color(c_white);
                draw_rectangle(0, 0, _cw, _ch, false);
                var _r = (_ko_age - 10) * 26;
                var _ra = max(0, 1 - (_ko_age - 10) / 22);
                draw_set_alpha(_ra);
                draw_ellipse(_cx - _r * 1.2, _cyk + 90 - _r * 0.4, _cx + _r * 1.2, _cyk + 90 + _r * 0.4, true);
            }
            var _tx = _cx + _shx;
            var _ty = _cyk + _shy;
            var _ol = 6 * _sc;
            draw_set_alpha(_alk);
            draw_set_color(MENU_B_INK);
            for (var a = 0; a < 8; a++) draw_text_transformed(_tx + lengthdir_x(_ol, a * 45), _ty + lengthdir_y(_ol, a * 45), "KO", _sc, _sc, 4);
            draw_text_transformed_color(_tx, _ty, "KO", _sc, _sc, 4, #F4F6FC, #F4F6FC, #6C7184, #B4B8C8, _alk);
            if (_ko_age >= 62 && _ganador >= 0) {
                var _wa = clamp((_ko_age - 62) / 14, 0, 1);
                var _sl = (1 - _wa) * 50;
                var _hwk = string_width(_text) * 0.3 / 2 + 70;
                var _wy = _cyk + 140;
                draw_set_alpha(0.9 * _wa);
                draw_set_color(MENU_B_DARK);
                mf_quad(_cx - _hwk + _sl, _wy - 20, _cx + _hwk + _sl, _wy + 20, 20);
                draw_set_alpha(_wa);
                draw_set_color(MENU_B_RED);
                mf_quad(_cx - _hwk + _sl, _wy - 20, _cx - _hwk + 10 + _sl, _wy + 20, 20);
                draw_set_color(MENU_B_ACC);
                mf_quad(_cx - _hwk + _sl, _wy + 16, _cx + _hwk + _sl, _wy + 20, 3);
                draw_set_color(c_black);
                draw_text_transformed(_cx + _sl + 10, _wy + 2, _text, 0.3, 0.3, 0);
                draw_set_color(MENU_B_ACC);
                draw_text_transformed(_cx + _sl + 8, _wy, _text, 0.3, 0.3, 0);
            }
        } else if (_s.phase == FG_PH_OVER || _ko_age > 40) {
            var _ws = 0.45;
            var _hww = string_width(_text) * _ws / 2 + 70;
            var _hhw = string_height(_text) * _ws / 2 + 14;
            var _mym = _ch * 0.30;
            draw_set_alpha(0.85);
            draw_set_color(MENU_B_DARK);
            mf_quad(_cx - _hww, _mym - _hhw, _cx + _hww, _mym + _hhw, 22);
            draw_set_alpha(1);
            draw_set_color(MENU_B_RED);
            mf_quad(_cx - _hww, _mym - _hhw, _cx - _hww + 12, _mym + _hhw, 22);
            draw_set_color(MENU_B_ACC);
            mf_quad(_cx - _hww, _mym + _hhw - 4, _cx + _hww, _mym + _hhw, 3);
            draw_set_color(c_black);
            draw_text_transformed(_cx + 13, _mym + 3, _text, _ws, _ws, 0);
            draw_set_color(MENU_B_ACC);
            draw_text_transformed(_cx + 10, _mym, _text, _ws, _ws, 0);
        } else {
            var _tsz = 0.6;
            draw_set_color(c_black);
            draw_text_transformed(_cx + 4, _ch * 0.40 + 4, "TIME", _tsz, _tsz, 0);
            draw_set_color(c_white);
            draw_text_transformed(_cx, _ch * 0.40, "TIME", _tsz, _tsz, 0);
        }
        draw_set_alpha(1);
    }
    draw_set_font(-1);
    draw_set_alpha(1);
    draw_set_color(c_white);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}

function mf_aj_cargar() {
    ini_open("ajustes.ini");
    global.mf_aj = {
        musica  : clamp(ini_read_real("audio", "musica", 8), 0, 10),
        efectos : clamp(ini_read_real("audio", "efectos", 10), 0, 10),
        menu    : clamp(ini_read_real("audio", "menu", 8), 0, 10),
        scan    : (ini_read_real("video", "scanlines", 0) == 1),
        grabar  : (ini_read_real("juego", "grabar", 1) == 1),
        nombre  : ini_read_string("juego", "nombre", "PLAYER")
    };
    ini_close();
}

function mf_aj() {
    if (!variable_global_exists("mf_aj")) mf_aj_cargar();
    return global.mf_aj;
}

function mf_aj_guardar() {
    var _a = mf_aj();
    ini_open("ajustes.ini");
    ini_write_real("audio", "musica", _a.musica);
    ini_write_real("audio", "efectos", _a.efectos);
    ini_write_real("audio", "menu", _a.menu);
    ini_write_real("video", "scanlines", _a.scan ? 1 : 0);
    ini_write_real("juego", "grabar", _a.grabar ? 1 : 0);
    ini_write_string("juego", "nombre", _a.nombre);
    ini_close();
}

function mf_menu_nuevo() {
    return { estado : "main", idx : 0, slide : array_create(24, 0), last : "", trans : 1,
             notice : "", notice_t : 0, rects : [], px : -1, py : -1, texto : "",
             reps : [], reps_ok : false, rep_archivo : "", borrar : -1 };
}

function mf_menu_lista(_m, _ip) {
    if (_m.estado == "online") return ["QUICK PLAY", "SALA PRIVADA", "BACK"];
    if (_m.estado == "sala") return ["HOST MATCH", "JOIN: " + _ip, "SET IP", "SPECTATE MATCH", "BACK"];
    if (_m.estado == "replays") {
        var _r = [];
        for (var i = 0; i < array_length(_m.reps); i++) array_push(_r, mf_rep_nombre(_m.reps[i]));
        array_push(_r, "BACK");
        return _r;
    }
    if (_m.estado == "settings" || _m.estado == "nombre") return ["MUSIC VOLUME", "SFX VOLUME", "MENU VOLUME", "ENABLE SCANLINES", "RECORD REPLAYS", "SET NAME", "BACK"];
    return ["LOCAL VS", "ARCADE", "SURVIVAL", "ONLINE MATCHMAKING", "REPLAYS", "SETTINGS", "TRAINING", "EXIT"];
}

function mf_menu_desc(_name) {
    if (string_pos("JOIN: ", _name) == 1) return "Join a friend's match\nwith the IP of the host.";
    switch (_name) {
        case "LOCAL VS":           return "1v1 on the same machine.";
        case "ARCADE":             return "Fight the CPU all the way to the final boss.";
        case "SURVIVAL":           return "How far can you go?";
        case "ONLINE MATCHMAKING": return "Find a rival or play a private room.\nRollback netcode.";
        case "REPLAYS":            return "Watch your saved fights again.";
        case "SETTINGS":           return "Volume, CRT effect, name and more.";
        case "TRAINING":           return "Practice combos and check frame data.";
        case "EXIT":               return "Leave the game.";
        case "QUICK PLAY":         return "Find a rival right now.";
        case "SALA PRIVADA":       return "Play a friend by IP\nor watch a live match.";
        case "HOST MATCH":         return "Create a match on your PC.\nYour friend joins with your IP.";
        case "SET IP":             return "Type the IP of the host.";
        case "SPECTATE MATCH":     return "Watch a live match at that IP.";
        case "BACK":               return "Go back.";
    }
    return "";
}

function mf_ajuste_tip(_label) {
    switch (_label) {
        case "MUSIC VOLUME":
        case "SFX VOLUME":
        case "MENU VOLUME":      return "Adjust the " + string_lower(_label) + ".";
        case "ENABLE SCANLINES": return "Retro CRT scanlines over the whole game.";
        case "RECORD REPLAYS":   return "Automatically save every match as a replay.";
        case "SET NAME":         return "Your nickname in online lobbies.";
        case "BACK":             return "Return to the main menu.";
    }
    return "";
}

function mf_rep_buscar(_m) {
    _m.reps = [];
    var _f = file_find_first("repeticiones/rep_*.json", 0);
    while (_f != "") {
        array_push(_m.reps, _f);
        _f = file_find_next();
    }
    file_find_close();
    array_sort(_m.reps, false);
    _m.reps_ok = true;
    _m.borrar = -1;
}

function mf_rep_nombre(_f) {
    if (string_length(_f) < 19) return string_upper(_f);
    var _d = string_copy(_f, 5, 8);
    var _h = string_copy(_f, 14, 6);
    return string_copy(_d, 1, 4) + "-" + string_copy(_d, 5, 2) + "-" + string_copy(_d, 7, 2) + "   " + string_copy(_h, 1, 2) + ":" + string_copy(_h, 3, 2) + ":" + string_copy(_h, 5, 2);
}

function mf_rep_step(_m, _l, _up, _dn, _ok, _back, _del, _mx, _my, _moved, _click) {
    var _n = array_length(_l);
    if (_moved || _click) {
        for (var h = array_length(_m.rects) - 1; h >= 0; h -= 1) {
            var _r = _m.rects[h];
            if (!point_in_rectangle(_mx, _my, _r.l, _r.t, _r.r, _r.b)) continue;
            if (_r.kind == "item") {
                _m.idx = _r.i;
                if (_click) _ok = true;
            } else if (_r.kind == "del") {
                _m.idx = _r.i;
                if (_click) {
                    if (_m.borrar == _r.i) { _del = true; _m.borrar = -1; }
                    else { _m.borrar = _r.i; mf_menu_aviso(_m, "TAP X AGAIN TO DELETE"); _m.notice_t = 75; }
                }
            } else if (_r.kind == "back" && _click) {
                _back = true;
            }
            break;
        }
    }
    if (_up) { _m.idx = (_m.idx + _n - 1) mod _n; _m.borrar = -1; }
    if (_dn) { _m.idx = (_m.idx + 1) mod _n; _m.borrar = -1; }
    if (_del && _m.idx < array_length(_m.reps)) {
        var _path = "repeticiones/" + _m.reps[_m.idx];
        if (file_exists(_path)) file_delete(_path);
        mf_rep_buscar(_m);
        _m.idx = clamp(_m.idx, 0, array_length(_m.reps));
        mf_menu_aviso(_m, "REPLAY DELETED!");
        _m.notice_t = 75;
        return "";
    }
    if (_back) {
        mf_menu_ir(_m, "main");
        _m.idx = 4;
        return "";
    }
    if (!_ok) return "";
    if (_m.idx >= array_length(_m.reps)) {
        mf_menu_ir(_m, "main");
        _m.idx = 4;
        return "";
    }
    _m.rep_archivo = "repeticiones/" + _m.reps[_m.idx];
    return "repeticion";
}

function mf_menu_ir(_m, _estado) {
    _m.estado = _estado;
    _m.idx = 0;
    for (var i = 0; i < 24; i += 1) _m.slide[i] = 0;
}

function mf_menu_aviso(_m, _txt) {
    _m.notice = _txt;
    _m.notice_t = 180;
}

function mf_ajuste_mover(_label, _dir) {
    var _a = mf_aj();
    switch (_label) {
        case "MUSIC VOLUME":     _a.musica = clamp(_a.musica + _dir, 0, 10); return true;
        case "SFX VOLUME":       _a.efectos = clamp(_a.efectos + _dir, 0, 10); return true;
        case "MENU VOLUME":      _a.menu = clamp(_a.menu + _dir, 0, 10); return true;
        case "ENABLE SCANLINES": _a.scan = !_a.scan; return true;
        case "RECORD REPLAYS":   _a.grabar = !_a.grabar; return true;
    }
    return false;
}

function mf_nombre_step(_m) {
    if (string_length(keyboard_string) > 12) keyboard_string = string_copy(keyboard_string, 1, 12);
    _m.texto = keyboard_string;
    var _en = keyboard_check_pressed(vk_enter);
    var _es = keyboard_check_pressed(vk_escape);
    if (mouse_check_button_pressed(mb_left)) {
        var _mx = device_mouse_x_to_gui(0);
        var _my = device_mouse_y_to_gui(0);
        for (var h = array_length(_m.rects) - 1; h >= 0; h -= 1) {
            var _r = _m.rects[h];
            if (!point_in_rectangle(_mx, _my, _r.l, _r.t, _r.r, _r.b)) continue;
            if (_r.kind == "ok") _en = true;
            else if (_r.kind == "cancel") _es = true;
            break;
        }
    }
    if (_en) {
        var _tx = string_trim(_m.texto);
        if (_tx != "") {
            mf_aj().nombre = _tx;
            mf_aj_guardar();
        }
    }
    if (_en || _es) {
        keyboard_string = "";
        if (os_type == os_android || os_type == os_ios) keyboard_virtual_hide();
        _m.estado = "settings";
        _m.idx = 5;
    }
    return "";
}

function mf_menu_step(_m, _ip) {
    if (_m.notice_t > 0) _m.notice_t -= 1;
    if (_m.estado == "nombre") return mf_nombre_step(_m);
    if (_m.estado == "replays" && !_m.reps_ok) mf_rep_buscar(_m);
    var _l = mf_menu_lista(_m, _ip);
    var _n = array_length(_l);
    var _aj = (_m.estado == "settings");
    _m.idx = clamp(_m.idx, 0, _n - 1);
    var _up = keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W"));
    var _dn = keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"));
    var _lf = keyboard_check_pressed(vk_left) || keyboard_check_pressed(ord("A"));
    var _rt = keyboard_check_pressed(vk_right) || keyboard_check_pressed(ord("D"));
    var _ok = keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space) || keyboard_check_pressed(ord("J"));
    var _reps = (_m.estado == "replays");
    var _del = keyboard_check_pressed(vk_delete) || (_reps && os_type != os_android && keyboard_check_pressed(vk_backspace));
    var _back = keyboard_check_pressed(vk_escape) || (!_reps && keyboard_check_pressed(vk_backspace)) || keyboard_check_pressed(ord("K"));
    for (var g = 0; g < gamepad_get_device_count(); g += 1) {
        if (!gamepad_is_connected(g)) continue;
        _up = _up || gamepad_button_check_pressed(g, gp_padu);
        _dn = _dn || gamepad_button_check_pressed(g, gp_padd);
        _del = _del || (_reps && gamepad_button_check_pressed(g, gp_face4));
        _lf = _lf || gamepad_button_check_pressed(g, gp_padl);
        _rt = _rt || gamepad_button_check_pressed(g, gp_padr);
        _ok = _ok || gamepad_button_check_pressed(g, gp_face1) || gamepad_button_check_pressed(g, gp_start);
        _back = _back || gamepad_button_check_pressed(g, gp_face2);
    }
    var _cambio = false;
    var _mx = device_mouse_x_to_gui(0);
    var _my = device_mouse_y_to_gui(0);
    var _moved = (_mx != _m.px || _my != _m.py);
    _m.px = _mx;
    _m.py = _my;
    var _click = mouse_check_button_pressed(mb_left);
    if (_reps) return mf_rep_step(_m, _l, _up, _dn, _ok, _back, _del, _mx, _my, _moved, _click);
    if (_moved || _click) {
        for (var h = array_length(_m.rects) - 1; h >= 0; h -= 1) {
            var _r = _m.rects[h];
            if (!point_in_rectangle(_mx, _my, _r.l, _r.t, _r.r, _r.b)) continue;
            if (_r.kind == "item") {
                _m.idx = _r.i;
                if (_click) {
                    if (!_aj) _ok = true;
                    else {
                        var _rl = _l[_r.i];
                        if (_rl == "ENABLE SCANLINES" || _rl == "RECORD REPLAYS" || _rl == "SET NAME" || _rl == "BACK") _ok = true;
                    }
                }
            } else if (_r.kind == "bar") {
                _m.idx = _r.i;
                if (_click) {
                    var _v = clamp(floor(((_mx - _r.l) / (_r.r - _r.l)) * 11), 0, 10);
                    var _a = mf_aj();
                    if (_l[_r.i] == "MUSIC VOLUME") _a.musica = _v;
                    else if (_l[_r.i] == "SFX VOLUME") _a.efectos = _v;
                    else _a.menu = _v;
                    _cambio = true;
                }
            } else if (_r.kind == "back" && _click) {
                _back = true;
            }
            break;
        }
    }
    if (_up) _m.idx = (_m.idx + _n - 1) mod _n;
    if (_dn) _m.idx = (_m.idx + 1) mod _n;
    if (_aj) {
        var _sel = _l[_m.idx];
        if (_lf || _rt) {
            if (mf_ajuste_mover(_sel, _rt ? 1 : -1)) _cambio = true;
        }
        if (_ok) {
            if (_sel == "ENABLE SCANLINES" || _sel == "RECORD REPLAYS") _cambio = mf_ajuste_mover(_sel, 1);
            else if (_sel == "SET NAME") {
                _m.estado = "nombre";
                keyboard_string = mf_aj().nombre;
                _m.texto = keyboard_string;
                if (os_type == os_android || os_type == os_ios) keyboard_virtual_show(kbv_type_default, kbv_returnkey_done, kbv_autocapitalize_none, false);
            } else if (_sel == "BACK") _back = true;
        }
        if (_cambio) mf_aj_guardar();
        if (_back) {
            mf_menu_ir(_m, "main");
            _m.idx = 5;
        }
        return "";
    }
    if (_back && _m.estado != "main") {
        mf_menu_ir(_m, (_m.estado == "sala") ? "online" : "main");
        return "";
    }
    if (!_ok) return "";
    var _op = _l[_m.idx];
    if (string_pos("JOIN: ", _op) == 1) return "join";
    switch (_op) {
        case "LOCAL VS":           return "local";
        case "ARCADE":             return "cpu";
        case "ONLINE MATCHMAKING": mf_menu_ir(_m, "online"); return "";
        case "REPLAYS":            mf_menu_ir(_m, "replays"); mf_rep_buscar(_m); return "";
        case "SETTINGS":           mf_menu_ir(_m, "settings"); return "";
        case "EXIT":               return "salir";
        case "QUICK PLAY":         return "gamdato";
        case "SALA PRIVADA":       mf_menu_ir(_m, "sala"); return "";
        case "HOST MATCH":         return "host";
        case "SET IP":             return "ip";
        case "SPECTATE MATCH":     return "mirar";
        case "TRAINING":           return "training";
        case "BACK":               mf_menu_ir(_m, (_m.estado == "sala") ? "online" : "main"); return "";
    }
    mf_menu_aviso(_m, "COMING SOON");
    return "";
}

function mf_text_outline(_x, _y, _str, _sc, _col, _out_col, _o) {
    draw_set_color(_out_col);
    for (var _ox = -1; _ox <= 1; _ox++) {
        for (var _oy = -1; _oy <= 1; _oy++) {
            if (_ox == 0 && _oy == 0) continue;
            draw_text_transformed(_x + (_ox * _o), _y + (_oy * _o), _str, _sc, _sc, 0);
        }
    }
    draw_set_color(_col);
    draw_text_transformed(_x, _y, _str, _sc, _sc, 0);
}

function mf_para(_x, _y, _w, _h, _sl, _col, _alpha) {
    draw_set_alpha(_alpha);
    draw_set_color(_col);
    draw_triangle(_x, _y, _x + _w, _y, _x + _w - _sl, _y + _h, false);
    draw_triangle(_x, _y, _x + _w - _sl, _y + _h, _x - _sl, _y + _h, false);
}

function mf_strip(_x, _y, _w, _h, _sl, _sel, _fade) {
    mf_para(_x, _y, _w, _h, _sl, _sel ? MENU_B_ACC : MENU_B_DARK, _fade * (_sel ? 1 : 0.9));
    if (_sel) {
        mf_para(_x + _w + (6 * (_h / 52)), _y, 16 * (_h / 52), _h, _sl, MENU_B_RED, _fade);
    } else {
        draw_set_alpha(_fade);
        draw_set_color(make_colour_rgb(90, 94, 110));
        draw_line_width(_x + _w - _sl, _y + _h, _x + _w, _y, 2);
    }
}

function mf_draw_escena(_gui_w, _gui_h, _s) {
    var _t = current_time;
    var _c1 = make_colour_rgb(226, 206, 168);
    var _c2 = make_colour_rgb(176, 146, 100);
    draw_rectangle_color(0, 0, _gui_w, _gui_h, _c1, _c1, _c2, _c2, false);
    var _k = 2.8 * _s;
    var _drift = sin(_t / 4000) * 14 * _s;
    var _layers = [
        [spr_stage7_fondo1, -30 * _s + (_drift * 0.4), 470 * _s],
        [spr_stage7_fondo2, -70 * _s + _drift, _gui_h + (170 * _s)],
        [spr_stage7_fondo3, -30 * _s + (_drift * 1.4), _gui_h - (40 * _s)]
    ];
    for (var i = 0; i < array_length(_layers); i++) {
        var _sp = _layers[i][0];
        if (!sprite_exists(_sp)) continue;
        draw_sprite_ext(_sp, 0, _layers[i][1], _layers[i][2] - (sprite_get_height(_sp) * _k), _k, _k, 0, c_white, 1);
    }
    draw_set_alpha(0.62);
    draw_set_color(make_colour_rgb(10, 12, 20));
    draw_rectangle(0, 0, _gui_w, _gui_h, false);
    draw_set_alpha(1);
    draw_set_font(fnt_menu);
    draw_set_halign(fa_left);
    draw_set_valign(fa_middle);
    var _ts = 2.1 * _s;
    mf_text_outline(50 * _s, 52 * _s, MF_TITULO, _ts, make_colour_rgb(236, 236, 236), c_black, max(2, round(3 * _s)));
    draw_set_color(MENU_B_ACC);
    draw_rectangle(50 * _s, 92 * _s, (50 * _s) + (string_width(MF_TITULO) * _ts), 96 * _s, false);
    draw_set_color(c_white);
}

function mf_ajuste_valor(_label, _sel, _x, _yy, _sh, _rx, _ym, _i, _m, _s) {
    var _a = mf_aj();
    draw_set_halign(fa_right);
    switch (_label) {
        case "MUSIC VOLUME":
        case "SFX VOLUME":
        case "MENU VOLUME":
            var _val = (_label == "MUSIC VOLUME") ? _a.musica : ((_label == "SFX VOLUME") ? _a.efectos : _a.menu);
            var _bars = 10;
            var _bw = 14 * _s;
            var _bh = 14 * _s;
            var _gap = 4 * _s;
            for (var b = 0; b < _bars; b++) {
                var _bx = _rx - ((_bars - b) * (_bw + _gap));
                var _by = _ym - (_bh / 2);
                var _col;
                if (b < _val) _col = (b > 7) ? MENU_B_RED : (_sel ? MENU_B_INK : MENU_B_ACC);
                else _col = _sel ? make_colour_rgb(190, 120, 10) : make_colour_rgb(44, 48, 62);
                draw_set_color(_col);
                draw_rectangle(_bx, _by, _bx + _bw, _by + _bh, false);
            }
            array_push(_m.rects, { kind : "bar", i : _i, l : _rx - (11 * (_bw + _gap)), t : _yy, r : _rx - _gap, b : _yy + _sh });
        break;
        case "ENABLE SCANLINES":
            draw_set_color(_a.scan ? (_sel ? MENU_B_INK : make_colour_rgb(80, 220, 130)) : (_sel ? make_colour_rgb(140, 20, 30) : MENU_B_RED));
            draw_text_transformed(_rx, _ym, _a.scan ? "[ ON ]" : "[ OFF ]", 1.0 * _s, 1.0 * _s, 0);
        break;
        case "RECORD REPLAYS":
            draw_set_color(_a.grabar ? (_sel ? MENU_B_INK : make_colour_rgb(80, 220, 130)) : (_sel ? make_colour_rgb(140, 20, 30) : MENU_B_RED));
            draw_text_transformed(_rx, _ym, _a.grabar ? "[ AUTO-SAVE ]" : "[ OFF ]", 1.0 * _s, 1.0 * _s, 0);
        break;
        case "SET NAME":
            draw_set_color(_sel ? MENU_B_INK : make_colour_rgb(90, 220, 235));
            draw_text_transformed(_rx, _ym, _a.nombre, 1.0 * _s, 1.0 * _s, 0);
        break;
    }
    draw_set_halign(fa_left);
}

function mf_draw_nombre(_m, _gui_w, _gui_h, _s) {
    draw_set_color(c_black);
    draw_set_alpha(0.78);
    draw_rectangle(0, 0, _gui_w, _gui_h, false);
    draw_set_alpha(1);
    var _mw = 640 * _s;
    var _mh = 280 * _s;
    var _mx = (_gui_w / 2) - (_mw / 2);
    var _my = (_gui_h / 2) - (_mh / 2);
    var _sl = 26 * _s;
    draw_set_font(fnt_menu);
    draw_set_valign(fa_middle);
    mf_para(_mx + _sl, _my, _mw, 56 * _s, _sl, MENU_B_ACC, 1);
    draw_set_halign(fa_center);
    draw_set_color(MENU_B_INK);
    draw_text_transformed(_gui_w / 2, _my + (28 * _s), "YOUR NAME:", 1.2 * _s, 1.2 * _s, 0);
    var _fl = _mx + _sl + (10 * _s);
    var _ft = _my + (84 * _s);
    var _fw = _mw - (20 * _s);
    var _fh = 60 * _s;
    mf_para(_fl, _ft, _fw, _fh, _sl * 0.6, MENU_B_DARK, 0.95);
    mf_para_line(_fl, _ft, _fw, _fh, _sl * 0.6, MENU_B_ACC, 1, 2);
    var _blink = ((current_time div 500) mod 2 == 0) ? "|" : "";
    draw_set_alpha(1);
    draw_set_color(c_white);
    draw_text_transformed(_gui_w / 2, _ft + (_fh * 0.5), _m.texto + _blink, 1.5 * _s, 1.5 * _s, 0);
    var _bt = _my + (180 * _s);
    var _bh = 60 * _s;
    var _bw = 270 * _s;
    var _cl = _mx + _sl + (10 * _s);
    var _ol = _cl + _bw + (40 * _s);
    array_push(_m.rects, { kind : "cancel", i : -1, l : _cl - _sl, t : _bt, r : _cl + _bw, b : _bt + _bh });
    array_push(_m.rects, { kind : "ok", i : -1, l : _ol - _sl, t : _bt, r : _ol + _bw, b : _bt + _bh });
    mf_para(_cl, _bt, _bw, _bh, _sl * 0.6, MENU_B_RED, 1);
    draw_set_alpha(1);
    draw_set_color(c_white);
    draw_text_transformed(_cl + (_bw * 0.5) - (_sl * 0.3), _bt + (_bh * 0.5), "CANCEL", 1.1 * _s, 1.1 * _s, 0);
    mf_para(_ol, _bt, _bw, _bh, _sl * 0.6, MENU_B_ACC, 1);
    draw_set_alpha(1);
    draw_set_color(MENU_B_INK);
    draw_text_transformed(_ol + (_bw * 0.5) - (_sl * 0.3), _bt + (_bh * 0.5), "OK", 1.1 * _s, 1.1 * _s, 0);
}

function mf_draw_menu(_m, _ip) {
    var _gui_w = 1280;
    var _gui_h = 720;
    var _s = 1;
    _m.rects = [];
    var _est = (_m.estado == "nombre") ? "settings" : _m.estado;
    var _aj = (_est == "settings");
    if (_m.last != _est) {
        _m.last = _est;
        _m.trans = 0;
    }
    _m.trans = min(_m.trans + 0.08, 1);
    var _fade = _m.trans;
    mf_draw_escena(_gui_w, _gui_h, _s);
    var _l = mf_menu_lista(_m, _ip);
    var _n = array_length(_l);
    var _y0 = 150 * _s;
    var _step = min(58 * _s, (_gui_h - (90 * _s) - _y0) / max(1, _n));
    var _sh = _step - (6 * _s);
    var _sl = _sh * 0.65;
    draw_set_font(fnt_menu);
    draw_set_halign(fa_left);
    draw_set_valign(fa_middle);
    var _reps = (_est == "replays");
    var _max = _reps ? 7 : _n;
    var _first = _reps ? clamp(_m.idx - 3, 0, max(0, _n - _max)) : 0;
    var _vis = min(_n - _first, _max);
    if (_reps) _step = min(58 * _s, (_gui_h - (90 * _s) - _y0) / max(1, _max));
    _sh = _step - (6 * _s);
    _sl = _sh * 0.65;
    for (var kk = 0; kk < _vis; kk++) {
        var i = _first + kk;
        var _sel = (i == _m.idx);
        var _yy = _y0 + (kk * _step);
        var _k = i mod 24;
        _m.slide[_k] += ((_sel ? (70 * _s) : 0) - _m.slide[_k]) * 0.3;
        var _sd = _m.slide[_k];
        var _w = ((_aj ? 640 : (_reps ? 620 : 330)) * _s) + (_sd * 1.4);
        var _x = (-40 * _s) + _sd;
        array_push(_m.rects, { kind : "item", i : i, l : 0, t : _yy, r : _x + _w, b : _yy + _sh });
        mf_strip(_x, _yy, _w, _sh, _sl, _sel, _fade);
        draw_set_alpha(_fade);
        draw_set_color(_sel ? MENU_B_INK : MENU_B_TEXT);
        var _txs = ((_aj || _reps) ? (_sel ? 1.2 : 1.0) : (_sel ? 1.3 : 1.1)) * _s;
        draw_text_transformed((60 * _s) + _sd, _yy + (_sh * 0.5), _l[i], _txs, _txs, 0);
        if (_reps && _l[i] != "BACK") {
            var _dl = _x + _w - _sl - (80 * _s);
            array_push(_m.rects, { kind : "del", i : i, l : _dl, t : _yy, r : _x + _w - _sl, b : _yy + _sh });
            var _armed = (_m.borrar == i);
            draw_set_halign(fa_center);
            draw_set_color(_armed ? MENU_B_RED : (_sel ? MENU_B_INK : make_colour_rgb(150, 155, 170)));
            draw_text_transformed(_dl + (40 * _s), _yy + (_sh * 0.5), _armed ? "SURE?" : "X", 1.0 * _s, 1.0 * _s, 0);
            draw_set_halign(fa_left);
        }
        if (_aj) mf_ajuste_valor(_l[i], _sel, _x, _yy, _sh, _x + _w - _sl - (28 * _s), _yy + (_sh * 0.5), i, _m, _s);
    }
    var _cur = _l[clamp(_m.idx, 0, _n - 1)];
    var _title = _aj ? "SETTINGS" : _cur;
    var _desc = _aj ? mf_ajuste_tip(_cur) : mf_menu_desc(_cur);
    if (_reps) {
        _title = "SAVED REPLAYS";
        _desc = string(min(_m.idx + 1, _n)) + " / " + string(_n) + "\nSelect one to watch it.";
        if (_n == 1) _desc = "No replays saved yet.\nPlay a match to record one.";
    }
    draw_set_halign(fa_right);
    draw_set_valign(fa_top);
    draw_set_alpha(_fade);
    draw_set_color(MENU_B_ACC);
    draw_text_transformed(_gui_w - (50 * _s), 30 * _s, _title, 1.5 * _s, 1.5 * _s, 0);
    draw_set_color(make_colour_rgb(220, 222, 230));
    draw_text_ext_transformed(_gui_w - (50 * _s), 78 * _s, _desc, 22 * _s, 420 * _s, 1.0 * _s, 1.0 * _s, 0);
    draw_set_alpha(1);
    if (_est != "main") {
        var _bh = 44 * _s;
        var _by = _gui_h - (110 * _s);
        var _bsl = _bh * 0.65;
        var _bww = 230 * _s;
        var _bx = -30 * _s;
        array_push(_m.rects, { kind : "back", i : -1, l : 0, t : _by, r : _bx + _bww, b : _by + _bh });
        mf_para(_bx, _by, _bww, _bh, _bsl, MENU_B_RED, _fade);
        draw_set_halign(fa_left);
        draw_set_valign(fa_middle);
        draw_set_alpha(_fade);
        draw_set_color(c_white);
        draw_text_transformed(50 * _s, _by + (_bh * 0.5), "< BACK", 1.1 * _s, 1.1 * _s, 0);
        draw_set_alpha(1);
    }
    if (_m.notice_t > 0) {
        var _a = min(_m.notice_t / 20, 1.0);
        var _nw = 560 * _s;
        var _nh = 64 * _s;
        var _nx = (_gui_w / 2) - (_nw / 2);
        var _ny = _gui_h - (190 * _s);
        var _nsl = _nh * 0.65;
        mf_para(_nx + _nsl, _ny, _nw, _nh, _nsl, MENU_B_DARK, 0.95 * _a);
        mf_para(_nx + _nsl, _ny, 10 * _s, _nh, _nsl, MENU_B_ACC, _a);
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);
        draw_set_alpha(_a);
        draw_set_color(c_white);
        draw_text_transformed(_gui_w / 2, _ny + (_nh * 0.5), _m.notice, 1.1 * _s, 1.1 * _s, 0);
        draw_set_alpha(1);
    }
    var _foot = "[UP/DOWN] NAVIGATE | [ENTER] CONFIRM | [ESC] BACK";
    if (_est == "main") _foot = "[UP/DOWN] NAVIGATE | [ENTER] SELECT | MOUSE OK";
    else if (_aj) _foot = "[UP/DOWN] NAVIGATE | [LEFT/RIGHT] ADJUST | [ESC] BACK";
    else if (_reps) _foot = "[UP/DOWN] NAVIGATE | [ENTER] WATCH | [DEL] DELETE | [ESC] BACK";
    draw_set_alpha(0.7);
    draw_set_color(make_colour_rgb(8, 8, 14));
    draw_rectangle(0, _gui_h - (52 * _s), _gui_w, _gui_h, false);
    draw_set_alpha(1);
    draw_set_color(MENU_B_ACC);
    draw_rectangle(0, _gui_h - (54 * _s), _gui_w, _gui_h - (52 * _s), false);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_alpha(0.9);
    draw_text_transformed(_gui_w / 2, _gui_h - (27 * _s), _foot, 1.0 * _s, 1.0 * _s, 0);
    draw_set_alpha(1);
    if (_m.estado == "nombre") mf_draw_nombre(_m, _gui_w, _gui_h, _s);
    draw_set_font(-1);
    draw_set_color(c_white);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}

#macro CSS_B_BLUE   make_colour_rgb(70, 130, 240)
#macro MF_ESCENARIO "JOE CITY"

function mf_para_line(_x, _y, _w, _h, _sl, _col, _alpha, _th) {
    draw_set_alpha(_alpha);
    draw_set_color(_col);
    draw_line_width(_x, _y, _x + _w, _y, _th);
    draw_line_width(_x + _w, _y, _x + _w - _sl, _y + _h, _th);
    draw_line_width(_x + _w - _sl, _y + _h, _x - _sl, _y + _h, _th);
    draw_line_width(_x - _sl, _y + _h, _x, _y, _th);
}

function mf_draw_bg(_gui_w, _gui_h, _s, _dim) {
    var _t = current_time;
    var _c1 = make_colour_rgb(226, 206, 168);
    var _c2 = make_colour_rgb(176, 146, 100);
    draw_rectangle_color(0, 0, _gui_w, _gui_h, _c1, _c1, _c2, _c2, false);
    var _k = 2.8 * _s;
    var _drift = sin(_t / 4000) * 14 * _s;
    var _layers = [
        [spr_stage7_fondo1, -30 * _s + (_drift * 0.4), 470 * _s],
        [spr_stage7_fondo2, -70 * _s + _drift, _gui_h + (170 * _s)],
        [spr_stage7_fondo3, -30 * _s + (_drift * 1.4), _gui_h - (40 * _s)]
    ];
    for (var i = 0; i < array_length(_layers); i++) {
        var _sp = _layers[i][0];
        draw_sprite_ext(_sp, 0, _layers[i][1], _layers[i][2] - (sprite_get_height(_sp) * _k), _k, _k, 0, c_white, 1);
    }
    draw_set_alpha(_dim);
    draw_set_color(make_colour_rgb(10, 12, 20));
    draw_rectangle(0, 0, _gui_w, _gui_h, false);
    draw_set_alpha(1);
}

function css_b_text(_x, _y, _str, _sx, _sy, _col, _halign, _alpha) {
    draw_set_halign(_halign);
    draw_set_valign(fa_middle);
    draw_set_alpha(_alpha);
    draw_set_color(c_black);
    var _o = max(1, round(2 * _sx));
    draw_text_transformed(_x - _o, _y, _str, _sx, _sy, 0);
    draw_text_transformed(_x + _o, _y, _str, _sx, _sy, 0);
    draw_text_transformed(_x, _y - _o, _str, _sx, _sy, 0);
    draw_text_transformed(_x, _y + _o, _str, _sx, _sy, 0);
    draw_set_color(_col);
    draw_text_transformed(_x, _y, _str, _sx, _sy, 0);
    draw_set_alpha(1);
}

function css_b_plate(_x, _y, _w, _h, _sl, _col, _idx, _name, _tag, _status, _ready, _s) {
    mf_para(_x, _y, _w, _h, _sl, MENU_B_DARK, 0.92);
    mf_para_line(_x, _y, _w, _h, _sl, _col, 1, 3);
    mf_para(_x, _y, 12 * _s, _h, _sl, _col, 1);
    var _fs = _h - (16 * _s);
    var _fx = _x + (_sl * 0.5) + (22 * _s);
    var _fy = _y + (8 * _s);
    draw_set_alpha(1);
    draw_set_color(c_black);
    draw_rectangle(_fx - (2 * _s), _fy - (2 * _s), _fx + _fs + (2 * _s), _fy + _fs + (2 * _s), false);
    draw_sprite_stretched(spr_chars_caras, _idx, _fx, _fy, _fs, _fs);
    var _tx = _fx + _fs + (22 * _s);
    css_b_text(_tx, _y + (_h * 0.40), _name, 1.5 * _s, 1.5 * _s, c_white, fa_left, 1);
    draw_set_font(fnt_menu);
    draw_set_halign(fa_left);
    draw_set_valign(fa_middle);
    draw_set_color(_ready ? make_colour_rgb(110, 240, 160) : _col);
    draw_text_transformed(_tx, _y + (_h * 0.80), _tag + "  " + _status, 0.65 * _s, 0.65 * _s, 0);
}

function css_b_box_line(_l, _t, _r, _b, _th, _col, _alpha) {
    draw_set_alpha(_alpha);
    draw_set_color(_col);
    draw_rectangle(_l, _t, _r, _t + _th, false);
    draw_rectangle(_l, _b - _th, _r, _b, false);
    draw_rectangle(_l, _t, _l + _th, _b, false);
    draw_rectangle(_r - _th, _t, _r, _b, false);
    draw_set_alpha(1);
}

function css_b_rand(_seed) {
    return frac(abs(dsin(_seed * 12.9898) * 43758.5453));
}

function css_b_fx_spawn(_fx, _x, _y, _col, _s) {
    var _t0 = current_time;
    for (var k = 0; k < 34; k++) {
        var _sd = _t0 + (k * 17.31);
        var _ang = css_b_rand(_sd) * 360;
        var _spd = (2.5 + (css_b_rand(_sd + 3.7) * 7)) * _s;
        array_push(_fx, { kind : 0, t0 : _t0, x : _x, y : _y, vx : lengthdir_x(_spd, _ang), vy : lengthdir_y(_spd, _ang) - (1.5 * _s),
                          life : 380 + (css_b_rand(_sd + 9.1) * 420), sz : (2 + floor(css_b_rand(_sd + 5.3) * 4)) * _s, col : ((k mod 3) == 0) ? c_white : _col });
    }
    array_push(_fx, { kind : 1, t0 : _t0, x : _x, y : _y, vx : 0, vy : 0, life : 420, sz : 0, col : _col });
    array_push(_fx, { kind : 2, t0 : _t0, x : _x, y : _y, vx : 0, vy : 0, life : 160, sz : 0, col : c_white });
}

function css_b_fx_draw(_fx, _s, _box) {
    var _now = current_time;
    gpu_set_blendmode(bm_add);
    for (var i = array_length(_fx) - 1; i >= 0; i--) {
        var _p = _fx[i];
        var _age = _now - _p.t0;
        if (_age > _p.life) {
            _fx[i] = _fx[array_length(_fx) - 1];
            array_pop(_fx);
            continue;
        }
        var _u = _age / _p.life;
        var _f = _age / 16.67;
        if (_p.kind == 0) {
            var _px = _p.x + (_p.vx * _f);
            var _py = _p.y + (_p.vy * _f) + (0.12 * _s * _f * _f * 0.5);
            draw_set_alpha(1 - _u);
            draw_set_color(_p.col);
            draw_rectangle(_px, _py, _px + _p.sz, _py + _p.sz, false);
        } else if (_p.kind == 1) {
            var _r = (_box * 0.35) + (_u * _box * 0.85);
            draw_set_color(_p.col);
            for (var q = 0; q < 3; q++) {
                draw_set_alpha((1 - _u) * 0.7);
                draw_circle(_p.x, _p.y, _r + q, true);
            }
        } else {
            draw_set_alpha((1 - _u) * 0.75);
            draw_set_color(_p.col);
            draw_rectangle(_p.x - (_box / 2), _p.y - (_box / 2), _p.x + (_box / 2), _p.y + (_box / 2), false);
        }
    }
    gpu_set_blendmode(bm_normal);
    draw_set_alpha(1);
}

function css_b_fighter(_spr, _frame, _x, _feet, _h, _s, _flip, _col, _pal = -1, _pi = 1) {
    if (!sprite_exists(_spr)) return;
    var _sc = max(1, round((_h * _s) / sprite_get_height(_spr)));
    var _fr = _frame mod sprite_get_number(_spr);
    var _py = _feet - ((sprite_get_height(_spr) - sprite_get_yoffset(_spr)) * _sc);
    var _sw = (sprite_get_width(_spr) * _sc) * 0.7;
    draw_set_alpha(0.45);
    draw_set_color(c_black);
    draw_ellipse(_x - _sw, _feet - (14 * _s), _x + _sw, _feet + (14 * _s), false);
    draw_set_alpha(1);
    if (_pal != -1) fg_pal_set(_pal, 1);
    draw_sprite_ext(_spr, _fr, _x, _py, _flip ? -_sc : _sc, _sc, 0, _col, 1);
    if (_pal != -1) fg_pal_reset();
}

function css_b_pal(_c, _espejo) {
    var _pb = _c[$ "pal_base"];
    if (is_undefined(_pb)) _pb = 0;
    var _i = _pb + (_espejo ? 1 : 0);
    if (_i <= 0 || is_undefined(_c[$ "paleta"])) return [-1, 0];
    return [_c.paleta, _i];
}

function mf_cara(_c) {
    return variable_struct_exists(_c, "cara") ? _c.cara : 0;
}

function mf_css_nuevo() {
    return { fx : [], prev : [-1, -1], flash : [-10000, -10000] };
}

function mf_draw_select(_s, _tags, _m) {
    var _gui_w = 1280;
    var _gui_h = 720;
    var _s1 = 1;
    var _t = current_time;
    var _cx = _gui_w / 2;
    var _n = fg_nchars();
    var _pre = (_s.pl[0].ok == 1 && _s.pl[1].ok == 1) ? _s.ph_t : -1;
    if (_pre >= FG_SEL_PRE) {
        mf_draw_vs(_s, _tags, _pre - FG_SEL_PRE);
        return;
    }
    var _cols = max(1, (_n + 1) div 2);
    var _w = 92 * _s1;
    var _gap = 8 * _s1;
    var _gx = _cx - (((_cols * (_w + _gap)) - _gap) / 2);
    var _gy = _gui_h * 0.375;
    var _cu = [clamp(_s.pl[0].cur, 0, _n - 1), clamp(_s.pl[1].cur, 0, _n - 1)];
    var _cl = [MENU_B_ACC, CSS_B_BLUE];
    for (var i = 0; i < 2; i += 1) {
        var _r = _s.pl[i].ok;
        if (_m.prev[i] == 0 && _r == 1) {
            css_b_fx_spawn(_m.fx, _gx + ((_cu[i] mod _cols) * (_w + _gap)) + (_w / 2), _gy + ((_cu[i] div _cols) * (_w + _gap)) + (_w / 2), _cl[i], _s1);
            _m.flash[i] = _t;
        }
        _m.prev[i] = _r;
    }
    draw_set_font(fnt_menu);
    mf_draw_bg(_gui_w, _gui_h, _s1, 0.62);
    var _c1 = fg_chars()[_cu[0]];
    var _c2 = fg_chars()[_cu[1]];
    var _feet = _gui_h * 0.89;
    var _fr = _t div 130;
    var _same = (_cu[0] == _cu[1]);
    var _p1 = css_b_pal(_c1, false);
    var _p2 = css_b_pal(_c2, _same);
    css_b_fighter(_c1.spr.idle, _fr, _gui_w * 0.17, _feet, 340, _s1, false, c_white, _p1[0], _p1[1]);
    css_b_fighter(_c2.spr.idle, _fr, _gui_w * 0.83, _feet, 340, _s1, true, c_white, _p2[0], _p2[1]);
    css_b_text(40 * _s1, 34 * _s1, MF_TITULO, 1.0 * _s1, 1.0 * _s1, make_colour_rgb(236, 236, 236), fa_left, 1);
    draw_set_color(MENU_B_ACC);
    draw_rectangle(40 * _s1, 58 * _s1, 150 * _s1, 62 * _s1, false);
    css_b_text(_gui_w - (40 * _s1), 40 * _s1, "SELECT FIGHTER", 1.4 * _s1, 1.4 * _s1, MENU_B_ACC, fa_right, 1);
    var _ph = 96 * _s1;
    var _pw = 420 * _s1;
    var _pl = 24 * _s1;
    var _py = 110 * _s1;
    var _k1 = clamp(1 - ((_t - _m.flash[0]) / 350), 0, 1);
    var _k2 = clamp(1 - ((_t - _m.flash[1]) / 350), 0, 1);
    var _r1 = (_s.pl[0].ok == 1);
    var _r2 = (_s.pl[1].ok == 1);
    css_b_plate(40 * _s1, _py, _pw, _ph, _pl, merge_colour(MENU_B_ACC, c_white, _k1), mf_cara(_c1), _c1.nombre, _tags[0], _r1 ? "READY" : "SELECTING...", _r1, _s1);
    css_b_plate(_gui_w - (40 * _s1) - _pw - _pl, _py, _pw, _ph, _pl, merge_colour(CSS_B_BLUE, c_white, _k2), mf_cara(_c2), _c2.nombre, _tags[1], _r2 ? "READY" : "SELECTING...", _r2, _s1);
    var _in = 4 * _s1;
    for (var k = 0; k < _n; k++) {
        var _x = _gx + ((k mod _cols) * (_w + _gap));
        var _y = _gy + ((k div _cols) * (_w + _gap));
        var _is1 = (k == _cu[0]);
        var _is2 = (k == _cu[1]);
        draw_set_alpha(0.92);
        draw_set_color(MENU_B_DARK);
        draw_rectangle(_x, _y, _x + _w, _y + _w, false);
        draw_set_alpha(1);
        var _tint = (_is1 || _is2) ? c_white : make_colour_rgb(170, 170, 178);
        draw_sprite_stretched_ext(spr_chars_caras, mf_cara(fg_chars()[k]), _x + _in, _y + _in, _w - (_in * 2), _w - (_in * 2), _tint, 1);
        if (!_is1 && !_is2) css_b_box_line(_x, _y, _x + _w, _y + _w, 2 * _s1, make_colour_rgb(70, 74, 92), 1);
        if (_is1) css_b_box_line(_x, _y, _x + _w, _y + _w, 4 * _s1, MENU_B_ACC, 1);
        if (_is2) {
            var _o = _is1 ? (5 * _s1) : 0;
            css_b_box_line(_x - _o, _y - _o, _x + _w + _o, _y + _w + _o, 4 * _s1, CSS_B_BLUE, 1);
        }
        if (_is1 && _r1) css_b_text(_x + (_w / 2), _y + _w - (14 * _s1), "READY", 0.7 * _s1, 0.7 * _s1, make_colour_rgb(110, 240, 160), fa_center, 1);
        if (_is2 && _r2) {
            var _ry = (_is1 && _r1) ? (_y + _w - (32 * _s1)) : (_y + _w - (14 * _s1));
            css_b_text(_x + (_w / 2), _ry, "READY", 0.7 * _s1, 0.7 * _s1, make_colour_rgb(110, 240, 160), fa_center, 1);
        }
    }
    css_b_fx_draw(_m.fx, _s1, _w);
    css_b_text(_cx, _gy + (2 * (_w + _gap)) + (30 * _s1), "VS", 2.6 * _s1, 2.6 * _s1, make_colour_rgb(236, 236, 236), fa_center, 1);
    if (_pre >= 0) {
        css_b_text(_cx, _gui_h - (74 * _s1), "STARTING IN " + string(max(1, ceil((FG_SEL_PRE - _pre) / 30))) + "...", 1.1 * _s1, 1.1 * _s1, MENU_B_ACC, fa_center, 1);
    }
    var _fb = 44 * _s1;
    draw_set_alpha(0.94);
    draw_set_color(make_colour_rgb(8, 8, 14));
    draw_rectangle(0, _gui_h - _fb, _gui_w, _gui_h, false);
    draw_set_alpha(1);
    draw_set_color(MENU_B_ACC);
    draw_rectangle(0, _gui_h - _fb - (2 * _s1), _gui_w, _gui_h - _fb, false);
    draw_set_font(fnt_menu);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(make_colour_rgb(205, 208, 220));
    draw_text_transformed(_cx, _gui_h - (_fb / 2), "MOVE: [LEFT/RIGHT]   |   SELECT: [LIGHT ATTACK]   |   CANCEL: [HEAVY ATTACK]", 0.7 * _s1, 0.7 * _s1, 0);
    draw_set_font(-1);
    draw_set_alpha(1);
    draw_set_color(c_white);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}

function mf_ease(_u) {
    _u = clamp(_u, 0, 1);
    return 1 - power(1 - _u, 3);
}

function mf_draw_vs(_s, _tags, _f) {
    var _gui_w = 1280;
    var _gui_h = 720;
    var _s1 = 1;
    var _cx = _gui_w / 2;
    var _n = fg_nchars();
    var _c1 = fg_chars()[clamp(_s.pl[0].cur, 0, _n - 1)];
    var _c2 = fg_chars()[clamp(_s.pl[1].cur, 0, _n - 1)];
    var _same = (_s.pl[0].cur == _s.pl[1].cur);
    var _k1 = mf_ease(_f / 16);
    var _k2 = mf_ease((_f - 4) / 16);
    var _kn1 = mf_ease((_f - 18) / 14);
    var _kn2 = mf_ease((_f - 22) / 14);
    var _kv = mf_ease((_f - 14) / 10);
    var _ks = mf_ease((_f - 30) / 14);
    var _shk = max(0, 30 - _f) * 0.7 * _s1;
    var _ox = sin(_f * 3.1) * _shk;
    var _oy = cos(_f * 2.3) * _shk;
    gpu_set_texfilter(false);
    draw_set_font(fnt_menu);
    mf_draw_bg(_gui_w, _gui_h, _s1, 0.88);
    var _dl = -(1 - _k1) * _gui_w;
    var _dr = (1 - _k2) * _gui_w;
    draw_set_alpha(0.85);
    draw_set_color(merge_colour(MENU_B_DARK, MENU_B_ACC, 0.2));
    draw_triangle(_dl, 0, _dl + (_gui_w * 0.54), 0, _dl + (_gui_w * 0.42), _gui_h, false);
    draw_triangle(_dl, 0, _dl + (_gui_w * 0.42), _gui_h, _dl, _gui_h, false);
    draw_set_color(merge_colour(MENU_B_DARK, CSS_B_BLUE, 0.2));
    draw_triangle(_dr + (_gui_w * 0.58), 0, _dr + _gui_w, 0, _dr + _gui_w, _gui_h, false);
    draw_triangle(_dr + (_gui_w * 0.58), 0, _dr + _gui_w, _gui_h, _dr + (_gui_w * 0.46), _gui_h, false);
    draw_set_alpha(1);
    var _feet = _gui_h * 0.86;
    var _fr = current_time div 130;
    var _p1 = css_b_pal(_c1, false);
    var _p2 = css_b_pal(_c2, _same);
    css_b_fighter(_c1.spr.idle, _fr, (_gui_w * 0.2) + _dl + _ox, _feet + _oy, 430, _s1, false, c_white, _p1[0], _p1[1]);
    css_b_fighter(_c2.spr.idle, _fr, (_gui_w * 0.8) + _dr + _ox, _feet + _oy, 430, _s1, true, c_white, _p2[0], _p2[1]);
    var _ph = 96 * _s1;
    var _pw = 420 * _s1;
    var _pl = 24 * _s1;
    var _py = 70 * _s1;
    draw_set_font(fnt_menu);
    css_b_plate((40 * _s1) - ((1 - _kn1) * 600 * _s1) + _ox, _py + _oy, _pw, _ph, _pl, MENU_B_ACC, mf_cara(_c1), _c1.nombre, _tags[0], "", false, _s1);
    css_b_plate(_gui_w - (40 * _s1) - _pw - _pl + ((1 - _kn2) * 600 * _s1) + _ox, _py + _oy, _pw, _ph, _pl, CSS_B_BLUE, mf_cara(_c2), _c2.nombre, _tags[1], "", false, _s1);
    if (_f >= 14) {
        var _sc = (1 + ((1 - _kv) * 3)) * _s1;
        var _va = min(1, _kv * 1.4);
        var _vy = _gui_h * 0.46;
        draw_set_font(fnt_countdown);
        css_b_text(_cx + _ox + (5 * _s1), _vy + _oy + (5 * _s1), "VS", _sc, _sc, MENU_B_ACC, fa_center, _va);
        css_b_text(_cx + _ox, _vy + _oy, "VS", _sc, _sc, make_colour_rgb(236, 236, 236), fa_center, _va);
        draw_set_font(fnt_menu);
    }
    if (_ks > 0) {
        var _sw = 520 * _s1;
        var _sh = 44 * _s1;
        var _sx = _cx - (_sw / 2);
        var _sy = _gui_h - (84 * _s1);
        mf_para(_sx, _sy, _sw, _sh, 20 * _s1, MENU_B_DARK, 0.95 * _ks);
        mf_para_line(_sx, _sy, _sw, _sh, 20 * _s1, MENU_B_ACC, _ks, 2);
        css_b_text(_sx + (50 * _s1), _sy + (_sh / 2), "STAGE", 0.6 * _s1, 0.6 * _s1, MENU_B_ACC, fa_left, _ks);
        css_b_text(_sx + _sw - (20 * _s1), _sy + (_sh / 2), fg_escenarios()[_s.stage].nombre, 0.9 * _s1, 0.9 * _s1, c_white, fa_right, _ks);
    }
    if (_f >= 14 && _f < 22) {
        draw_set_alpha(0.55 * (1 - ((_f - 14) / 8)));
        draw_set_color(c_white);
        draw_rectangle(0, 0, _gui_w, _gui_h, false);
    }
    if (_f > FG_SEL_VS - 12) {
        draw_set_alpha(clamp((_f - (FG_SEL_VS - 12)) / 10, 0, 1));
        draw_set_color(c_black);
        draw_rectangle(0, 0, _gui_w, _gui_h, false);
    }
    draw_set_font(-1);
    draw_set_alpha(1);
    draw_set_color(c_white);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}

function mf_mmv(_mm, _k, _def) {
    return (is_struct(_mm) && variable_struct_exists(_mm, _k)) ? _mm[$ _k] : _def;
}

function mf_buscar_nuevo() {
    var _ch = fg_chars();
    var _n = array_length(_ch);
    return { fade : 0, spr_l : _ch[irandom(_n - 1)].spr.idle, spr_r : _ch[irandom(_n - 1)].spr.idle, btn : undefined, hover : false };
}

function mf_buscar_click(_b) {
    if (_b.fade < 1 || is_undefined(_b.btn)) { _b.hover = false; return false; }
    var _r = _b.btn;
    _b.hover = point_in_rectangle(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), _r.l, _r.t, _r.r, _r.b);
    return _b.hover && mouse_check_button_pressed(mb_left);
}

function mf_mm_confirmado(_mm, _id) {
    var _l = mf_mmv(_mm, "confirmed_players", []);
    for (var i = 0; i < array_length(_l); i++) {
        if (string(_l[i]) == string(_id)) return true;
    }
    return false;
}

function mf_fighter(_spr, _frame, _x, _feet, _h, _s, _flip, _col, _alpha) {
    if (!sprite_exists(_spr)) return;
    var _sc = max(1, round((_h * _s) / sprite_get_height(_spr)));
    var _fr = _frame mod sprite_get_number(_spr);
    var _py = _feet - ((sprite_get_height(_spr) - sprite_get_yoffset(_spr)) * _sc);
    var _sw = (sprite_get_width(_spr) * _sc) * 0.7;
    draw_set_alpha(0.45 * _alpha);
    draw_set_color(c_black);
    draw_ellipse(_x - _sw, _feet - (14 * _s), _x + _sw, _feet + (14 * _s), false);
    draw_sprite_ext(_spr, _fr, _x, _py, _flip ? -_sc : _sc, _sc, 0, _col, _alpha);
    draw_set_alpha(1);
}

function mf_chevrons(_cx, _y, _s, _fade, _col) {
    var _t = current_time;
    var _w = 26 * _s;
    var _h = 18 * _s;
    var _gap = 10 * _s;
    var _n = 10;
    var _x0 = _cx - (((_n * (_w + _gap)) - _gap) / 2);
    for (var _k = 0; _k < _n; _k++) {
        var _a = 0.2 + (0.8 * max(0, sin((_t / 160) - (_k * 0.55))));
        mf_para(_x0 + (_k * (_w + _gap)) + (_h * 0.4), _y - (_h / 2), _w, _h, _h * 0.4, _col, _a * _fade);
    }
    draw_set_alpha(1);
}

function mf_button(_x, _y, _w, _h, _label, _hover, _col, _txt_col, _fade, _s) {
    var _sl = _h * 0.35;
    mf_para(_x + _sl, _y, _w - _sl, _h, _sl, _hover ? merge_colour(_col, c_white, 0.25) : _col, _fade * (_hover ? 1 : 0.92));
    if (_hover) mf_para_line(_x + _sl, _y, _w - _sl, _h, _sl, c_white, _fade, 2);
    draw_set_font(fnt_menu);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_alpha(_fade);
    draw_set_color(_txt_col);
    draw_text_transformed(_x + (_w * 0.5), _y + (_h * 0.5), _label, 1.0 * _s, 1.0 * _s, 0);
    draw_set_alpha(1);
}

function mf_draw_buscar(_b, _fase, _status, _seg, _rival) {
    _b.fade = min(_b.fade + 0.05, 1);
    var _fa = _b.fade;
    var _mm = fg_gamdato_activo() ? gmda_matchmakingState() : undefined;
    var _gui_w = 1280;
    var _gui_h = 720;
    var _s = 1;
    var _t = current_time;
    var _cx = _gui_w / 2;
    var _found = (_fase == "confirm" || _fase == "match_found" || _fase == "starting");
    var _acc = _found ? make_colour_rgb(80, 220, 130) : MENU_B_ACC;
    var _dots = string_repeat(".", (_t div 500) mod 4);

    draw_set_font(fnt_menu);
    draw_set_valign(fa_middle);
    draw_set_halign(fa_center);
    mf_draw_bg(_gui_w, _gui_h, _s, 0.66);

    var _opp_name = _found ? _rival : "???";
    var _feet = _gui_h * 0.84;
    var _fr = _t div 130;
    var _lx = _gui_w * 0.16;
    var _rx = _gui_w * 0.84;

    mf_fighter(_b.spr_l, _fr, _lx, _feet, 400, _s, false, c_white, 1);
    mf_fighter(_b.spr_r, _fr, _rx, _feet, 400, _s, true, _found ? make_colour_rgb(120, 24, 34) : c_black, 0.95);

    if (!_found) {
        draw_set_alpha((0.4 + (dsin(_t / 8) * 0.25)) * _fa);
        draw_set_color(c_white);
        draw_set_halign(fa_center);
        draw_text_transformed(_rx, _feet - (190 * _s), "?", 4 * _s, 4 * _s, 0);
    }

    for (var _p = 0; _p < 2; _p++) {
        var _px = (_p == 0) ? _lx : _rx;
        var _pw = 270 * _s;
        var _ph = 40 * _s;
        var _sl = _ph * 0.4;
        var _py = _feet + (22 * _s);
        mf_para(_px - (_pw / 2) + (_sl / 2), _py, _pw, _ph, _sl, MENU_B_DARK, 0.92 * _fa);
        mf_para(_px - (_pw / 2) + (_sl / 2), _py, 8 * _s, _ph, _sl, (_p == 0) ? MENU_B_ACC : (_found ? MENU_B_RED : make_colour_rgb(90, 94, 110)), _fa);
        draw_set_alpha(_fa);
        draw_set_halign(fa_center);
        draw_set_color(c_white);
        draw_text_transformed(_px, _py + (_ph / 2), (_p == 0) ? mf_aj().nombre : _opp_name, 0.9 * _s, 0.9 * _s, 0);
    }

    if (_fa < 1) {
        draw_set_alpha(1 - _fa);
        draw_set_color(c_black);
        draw_rectangle(0, 0, _gui_w, _gui_h, false);
    }

    var _pw2 = 580 * _s;
    var _py2 = 110 * _s;
    var _ph2 = (_gui_h / 2 + 150) - _py2 - (22 * _s);
    var _px2 = _cx - (_pw2 / 2) + (13 * _s);
    var _sl2 = 26 * _s;

    mf_para(_px2, _py2, _pw2, _ph2, _sl2, MENU_B_DARK, 0.92 * _fa);

    var _head = "SEARCHING FOR A RIVAL";
    if (_fase == "connecting") _head = "CONNECTING";
    else if (_fase == "confirm" || _fase == "match_found") _head = "RIVAL FOUND";
    else if (_fase == "starting") _head = "LINK ESTABLISHED";

    mf_para(_px2, _py2, _pw2, 56 * _s, _sl2 * 0.5, _acc, _fa);
    draw_set_alpha(_fa);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(MENU_B_INK);
    var _hp = (_fase == "confirm") ? (1.3 + (dsin(_t / 3) * 0.05)) : 1.3;
    draw_text_transformed(_cx, _py2 + (28 * _s), _head, _hp * _s, _hp * _s, 0);
    draw_set_color(c_white);

    if (_fase == "confirm") {
        var _left_sec = max(0, ceil(mf_mmv(_mm, "confirm_ms_left", 0) / 1000));
        draw_set_color((_left_sec <= 5) ? MENU_B_RED : MENU_B_ACC);
        draw_text_transformed(_cx, _py2 + (100 * _s), "ACCEPT IN " + string(_left_sec) + "s", 1.4 * _s, 1.4 * _s, 0);
        draw_set_color(MENU_B_TEXT);
        draw_text_transformed(_cx, _py2 + (140 * _s), "READY: " + string(mf_mmv(_mm, "players_ready", 0)) + "/" + string(mf_mmv(_mm, "players_needed", 2)), 0.95 * _s, 0.95 * _s, 0);

        var _rw = _pw2 - (110 * _s);
        var _rh = 42 * _s;
        var _rsl = _rh * 0.4;
        var _rx0 = _cx - (_rw / 2) + (_rsl / 2);
        var _ry = _py2 + (170 * _s);
        var _rows = [];
        array_push(_rows, { name : "P1  " + string(gmda_getPlayername()) + " (YOU)", ok : mf_mm_confirmado(_mm, gmda_getPlayerid()) });
        var _peers = mf_mmv(_mm, "opponents", []);
        for (var i = 0; i < array_length(_peers); i++) {
            var _op = _peers[i];
            var _nm = (variable_struct_exists(_op, "player_name") && string(_op.player_name) != "") ? string(_op.player_name) : string(_op.player_id);
            array_push(_rows, { name : "P2  " + _nm, ok : mf_mm_confirmado(_mm, _op.player_id) });
        }
        for (var r = 0; r < array_length(_rows); r++) {
            var _yy = _ry + (r * (_rh + (8 * _s)));
            mf_para(_rx0, _yy, _rw, _rh, _rsl, _rows[r].ok ? make_colour_rgb(30, 90, 62) : make_colour_rgb(32, 36, 52), _fa);
            draw_set_alpha(_fa);
            draw_set_halign(fa_left);
            draw_set_color(c_white);
            draw_text_transformed(_rx0 + (18 * _s), _yy + (_rh / 2), _rows[r].name, 0.9 * _s, 0.9 * _s, 0);
            draw_set_halign(fa_right);
            draw_set_color(_rows[r].ok ? make_colour_rgb(110, 240, 160) : MENU_B_ACC);
            draw_text_transformed(_rx0 + _rw - _rsl - (16 * _s), _yy + (_rh / 2), _rows[r].ok ? "READY" : "PENDING...", 0.9 * _s, 0.9 * _s, 0);
        }
        draw_set_alpha(_fa);
        draw_set_halign(fa_center);
        draw_set_color(make_colour_rgb(150, 155, 170));
        draw_text_transformed(_cx, _py2 + _ph2 - (34 * _s), _status + _dots, 0.85 * _s, 0.85 * _s, 0);
    } else if (_fase == "match_found" || _fase == "starting") {
        draw_set_color(make_colour_rgb(150, 155, 170));
        draw_text_transformed(_cx, _py2 + (110 * _s), "YOUR OPPONENT", 0.9 * _s, 0.9 * _s, 0);
        draw_set_color(c_white);
        draw_text_transformed(_cx, _py2 + (160 * _s), _opp_name, 1.7 * _s, 1.7 * _s, 0);
        mf_chevrons(_cx, _py2 + (225 * _s), _s, _fa, MENU_B_RED);
        draw_set_alpha((0.6 + (dsin(_t / 4) * 0.4)) * _fa);
        draw_set_halign(fa_center);
        draw_set_color(MENU_B_ACC);
        draw_text_transformed(_cx, _py2 + (295 * _s), "GET READY", 1.3 * _s, 1.3 * _s, 0);
        draw_set_alpha(_fa);
        draw_set_color(make_colour_rgb(150, 155, 170));
        draw_text_transformed(_cx, _py2 + _ph2 - (34 * _s), _status, 0.85 * _s, 0.85 * _s, 0);
    } else {
        draw_text_transformed(_cx, _py2 + (115 * _s), _status + _dots, 1.1 * _s, 1.1 * _s, 0);
        mf_chevrons(_cx, _py2 + (175 * _s), _s, _fa, MENU_B_ACC);
        if (_fase == "searching") {
            draw_set_alpha(_fa);
            draw_set_halign(fa_center);
            draw_set_color(make_colour_rgb(150, 155, 170));
            draw_text_transformed(_cx, _py2 + (235 * _s), "QUEUE POSITION: " + string(mf_mmv(_mm, "position", 0)) + "    PLAYERS: " + string(array_length(mf_mmv(_mm, "opponents", []))) + "/" + string(mf_mmv(_mm, "players_needed", 2)), 0.9 * _s, 0.9 * _s, 0);
            var _sec = _seg mod 60;
            var _min = _seg div 60;
            draw_set_color(MENU_B_ACC);
            draw_text_transformed(_cx, _py2 + (295 * _s), string(_min) + ":" + ((_sec < 10) ? "0" : "") + string(_sec), 2.0 * _s, 2.0 * _s, 0);
        }
    }

    var _bw = 240;
    var _bh = 52;
    var _bx = _cx - _bw / 2;
    var _by = _gui_h / 2 + 150;
    var _vis = (_fase != "match_found" && _fase != "starting");
    _b.btn = _vis ? { l : _bx, t : _by, r : _bx + _bw, b : _by + _bh } : undefined;
    if (_vis) {
        mf_button(_bx, _by, _bw, _bh, (_fase == "confirm") ? "CANCEL" : "LEAVE QUEUE", _b.hover, MENU_B_RED, c_white, _fa, _s);
        draw_set_alpha(_fa * 0.85);
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);
        draw_set_color(MENU_B_ACC);
        draw_text_transformed(_cx, _gui_h - (36 * _s), "[ESC] ABORT SEARCH", 0.9 * _s, 0.9 * _s, 0);
    }

    draw_set_font(-1);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_alpha(1);
    draw_set_color(c_white);
}

function mf_draw_crt() {
    if (!mf_aj().scan) return;
    draw_set_color(c_black);
    draw_set_alpha(0.18);
    for (var _y = 0; _y < 720; _y += 2) draw_rectangle(0, _y, 1280, _y, false);
    var _w = 1280;
    var _h = 720;
    var _ia = 0;
    var _ib = 0.22;
    var _ax = _w * _ia, _ay = _h * _ia, _bx = _w * _ib, _by = _h * _ib;
    var _x1 = [_ax, _w - _ax, _w - _ax, _ax];
    var _y1 = [_ay, _ay, _h - _ay, _h - _ay];
    var _x2 = [_bx, _w - _bx, _w - _bx, _bx];
    var _y2 = [_by, _by, _h - _by, _h - _by];
    draw_set_alpha(1);
    draw_primitive_begin(pr_trianglelist);
    for (var i = 0; i < 4; i++) {
        var j = (i + 1) mod 4;
        draw_vertex_color(_x1[i], _y1[i], c_black, 0.35);
        draw_vertex_color(_x1[j], _y1[j], c_black, 0.35);
        draw_vertex_color(_x2[j], _y2[j], c_black, 0);
        draw_vertex_color(_x1[i], _y1[i], c_black, 0.35);
        draw_vertex_color(_x2[j], _y2[j], c_black, 0);
        draw_vertex_color(_x2[i], _y2[i], c_black, 0);
    }
    draw_primitive_end();
    draw_set_color(c_white);
}

function mf_tr_nombres() {
    return ["STANDING", "CROUCHING", "JUMPING", "BLOCK STANDING", "BLOCK CROUCHING", "PLAYER 2"];
}

function mf_tr_nuevo() {
    return { dummy : 0, rec : [], rec_st : 0, rec_pos : 0, hp : [FG_HP, FG_HP],
             last : 0, combo : 0, maxd : 0, inp : [[], []], hit : [false, false],
             fd : [mf_tr_fd_nuevo(), mf_tr_fd_nuevo()], bar : [[], []], bar_idle : 0, bar_total : 0, adv : [0, 0],
             fdb : {}, ml : false, ml_tab : 0, ml_idx : 0,
             inf_hp : true, inf_meter : true, fd_on : true, inputs_on : true };
}

function mf_tr_espejo(_in) {
    var _o = _in & ~(FG_IN_L | FG_IN_R);
    if ((_in & FG_IN_L) != 0) _o |= FG_IN_R;
    if ((_in & FG_IN_R) != 0) _o |= FG_IN_L;
    return _o;
}

function mf_tr_reset(_s, _t) {
    fg_reset_round(_s);
    _s.phase = FG_PH_FIGHT;
    _s.ph_t = 0;
    for (var i = 0; i < 2; i += 1) _t.hp[i] = fg_ch(_s.pl[i]).hp;
    _t.last = 0;
    _t.combo = 0;
    _t.maxd = 0;
    _t.inp = [[], []];
    _t.hit = [false, false];
    _t.rec_pos = 0;
    _t.fd = [mf_tr_fd_nuevo(), mf_tr_fd_nuevo()];
    _t.bar = [[], []];
    _t.bar_idle = 0;
    _t.bar_total = 0;
    _t.adv = [0, 0];
}

function mf_tr_rec(_s, _t, _st) {
    if (_st == 2 && array_length(_t.rec) == 0) _st = 0;
    if (_st == 1) _t.rec = [];
    if (_st != 0) mf_tr_reset(_s, _t);
    _t.rec_st = _st;
    _t.rec_pos = 0;
}

function mf_tr_entradas(_s, _t, _k0, _k1) {
    if (_s.phase == FG_PH_SELECT) return [fg_clean(_k0 | _k1), fg_bot_input(_s, 1)];
    var _d = _s.pl[1];
    var _o = _s.pl[0];
    if (_t.rec_st == 1) {
        var _r = fg_clean(_k0 | _k1);
        array_push(_t.rec, (_d.face == 1) ? _r : mf_tr_espejo(_r));
        if (array_length(_t.rec) >= 1800) _t.rec_st = 0;
        return [0, _r];
    }
    var _p1 = fg_clean((_t.dummy == 5) ? _k0 : (_k0 | _k1));
    if (_t.rec_st == 2) {
        var _n = array_length(_t.rec);
        if (_n == 0) {
            _t.rec_st = 0;
            return [_p1, 0];
        }
        if (_t.rec_pos >= _n) {
            if (fg_grounded_neutral(_d)) _t.rec_pos = 0;
            else return [_p1, 0];
        }
        var _e = _t.rec[_t.rec_pos];
        _t.rec_pos += 1;
        return [_p1, (_d.face == 1) ? _e : mf_tr_espejo(_e)];
    }
    var _back = (_o.x > _d.x) ? FG_IN_L : FG_IN_R;
    var _amenaza = (_o.st == FG_ST_ATK || _o.pj_on == 1 || fg_balas_vivas(_o) || _d.st == FG_ST_BLOCK);
    var _in = 0;
    switch (_t.dummy) {
        case 1: _in = FG_IN_D; break;
        case 2: _in = FG_IN_U; break;
        case 3: if (_amenaza) _in = _back; break;
        case 4: _in = FG_IN_D | (_amenaza ? _back : 0); break;
        case 5: _in = fg_clean(_k1); break;
    }
    return [_p1, _in];
}

function mf_tr_inp(_t, _i, _in, _face) {
    var _fwd = (_face == 1) ? FG_IN_R : FG_IN_L;
    var _bk = (_face == 1) ? FG_IN_L : FG_IN_R;
    var _h = ((_in & _fwd) != 0) ? 1 : (((_in & _bk) != 0) ? -1 : 0);
    var _v = ((_in & FG_IN_U) != 0) ? 1 : (((_in & FG_IN_D) != 0) ? -1 : 0);
    var _dir = (_h + 1) * 3 + (_v + 1);
    var _mask = (((_in & FG_IN_LP) != 0) ? 1 : 0) | (((_in & FG_IN_MP) != 0) ? 2 : 0) | (((_in & FG_IN_HP) != 0) ? 4 : 0);
    var _rows = _t.inp[_i];
    if (array_length(_rows) > 0 && _rows[0].dir == _dir && _rows[0].mask == _mask) {
        _rows[0].frames += 1;
    } else {
        array_insert(_rows, 0, { dir : _dir, mask : _mask, frames : 1 });
        if (array_length(_rows) > 13) array_pop(_rows);
    }
}

function mf_tr_golpeado(_p) {
    return (_p.st == FG_ST_HIT || _p.st == FG_ST_AIRHIT || _p.st == FG_ST_KD || _p.st == FG_ST_THROWN);
}

function mf_tr_step(_s, _t, _ins) {
    var _pel = (_s.phase != FG_PH_SELECT);
    var _frozen = (_s.stop > 0);
    var _dmgs = [0, 0];
    if (_pel) {
        for (var i = 0; i < 2; i += 1) _s.pl[i].hp = fg_ch(_s.pl[i]).hp;
    }
    fg_step(_s, _ins);
    if (_s.phase == FG_PH_SELECT) return;
    if (_s.phase == FG_PH_INTRO) {
        _s.phase = FG_PH_FIGHT;
        _s.ph_t = 0;
    }
    _s.timer = FG_TIME;
    for (var j = 0; j < 2; j += 1) {
        var _p = _s.pl[j];
        var _full = fg_ch(_p).hp;
        if (_pel) {
            var _dmg = _full - _p.hp;
            if (_dmg > 0) {
                _dmgs[j] = _dmg;
                _t.hp[j] = max(1, _t.hp[j] - _dmg);
                _t.last = _dmg;
                _t.combo = _t.hit[j] ? _t.combo + _dmg : _dmg;
                _t.maxd = max(_t.maxd, _t.combo);
            }
            mf_tr_inp(_t, j, _ins[j], _p.face);
        } else {
            _t.hp[j] = _full;
        }
        _p.hp = _full;
        if (_t.inf_meter) _p.barra = FG_BARRA_MAX;
        _t.hit[j] = mf_tr_golpeado(_p);
        if (_t.inf_hp && !_t.hit[j] && _p.st != FG_ST_BLOCK) _t.hp[j] = _full;
    }
    if (_pel) {
        mf_tr_fd_update(_s, _t, _frozen, _dmgs);
        mf_tr_bar_update(_s, _t, _frozen);
    }
}

function mf_tr_txt(_x, _y, _txt, _sc, _col) {
    draw_set_color(c_black);
    draw_text_transformed(_x + 2, _y + 2, _txt, _sc, _sc, 0);
    draw_set_color(_col);
    draw_text_transformed(_x, _y, _txt, _sc, _sc, 0);
}

function mf_tr_arrow(_cx, _cy, _ang, _alpha, _r) {
    var _tx = _cx + lengthdir_x(_r, _ang);
    var _ty = _cy + lengthdir_y(_r, _ang);
    var _bx = _cx - lengthdir_x(_r, _ang);
    var _by = _cy - lengthdir_y(_r, _ang);
    var _h1x = _tx + lengthdir_x(_r, _ang + 150);
    var _h1y = _ty + lengthdir_y(_r, _ang + 150);
    var _h2x = _tx + lengthdir_x(_r, _ang - 150);
    var _h2y = _ty + lengthdir_y(_r, _ang - 150);
    var _lw = max(2, round(_r / 3));
    draw_set_alpha(_alpha);
    draw_set_color(c_black);
    draw_line_width(_bx + 1, _by + 1, _tx + 1, _ty + 1, _lw + 2);
    draw_set_color(c_white);
    draw_line_width(_bx, _by, _tx, _ty, _lw);
    draw_triangle(_tx, _ty, _h1x, _h1y, _h2x, _h2y, false);
    draw_set_color(c_black);
    draw_triangle(_tx, _ty, _h1x, _h1y, _h2x, _h2y, true);
    draw_set_alpha(1);
}

function mf_tr_btn(_cx, _cy, _col, _letter, _alpha, _r) {
    var _k = 0.4 * (_r / 11);
    draw_set_alpha(_alpha);
    draw_set_color(_col);
    draw_circle(_cx, _cy, _r, false);
    draw_set_color(c_black);
    draw_circle(_cx, _cy, _r, true);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(c_white);
    draw_text_transformed(_cx, _cy, _letter, _k, _k, 0);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_alpha(1);
}

function mf_tr_draw_inputs(_t) {
    var _gw = 1280;
    var _gh = 720;
    var _rh = 24;
    var _w = 136;
    var _sl = 6;
    var _y = _gh * 0.34;
    var _cols = (_t.dummy == 5) ? 2 : 1;
    var _angs = [225, 180, 135, 270, -1, 90, 315, 0, 45];
    draw_set_font(fnt_menu);
    for (var _n = 0; _n < _cols; _n++) {
        var _x = (_n == 0) ? 14 : (_gw - 14 - _w);
        var _rows = _t.inp[_n];
        var _cnt = array_length(_rows);
        if (_cnt == 0) continue;
        var _acc = (_n == 0) ? MENU_B_ACC : make_colour_rgb(70, 130, 240);
        var _h = (_cnt * _rh) + 8;
        var _bx0 = _x + (_sl * 0.5) + 12;
        mf_para(_x + _sl, _y, _w, _h, _sl, MENU_B_DARK, 0.72);
        mf_para(_x + _sl, _y, 4, _h, _sl, _acc, 1);
        draw_set_alpha(1);
        for (var _i = 0; _i < _cnt; _i++) {
            var _row = _rows[_i];
            var _cy = _y + 16 + (_i * _rh);
            var _a = 1 - (_i * 0.07);
            draw_set_halign(fa_left);
            draw_set_valign(fa_middle);
            draw_set_alpha(_a);
            mf_tr_txt(_bx0, _cy, string(min(_row.frames, 99)), 0.45, make_colour_rgb(190, 190, 195));
            draw_set_alpha(1);
            var _ang = _angs[_row.dir];
            if (_ang >= 0) {
                mf_tr_arrow(_bx0 + 38, _cy, _ang, _a, 9);
            } else {
                draw_set_alpha(_a);
                draw_set_color(c_black);
                draw_circle(_bx0 + 38, _cy, 4, false);
                draw_set_color(c_white);
                draw_circle(_bx0 + 38, _cy, 3, false);
                draw_set_alpha(1);
            }
            var _bx = _bx0 + 66;
            if ((_row.mask & 1) != 0) { mf_tr_btn(_bx, _cy, make_colour_rgb(50, 190, 90), "L", _a, 10); _bx += 24; }
            if ((_row.mask & 2) != 0) { mf_tr_btn(_bx, _cy, make_colour_rgb(60, 130, 230), "M", _a, 10); _bx += 24; }
            if ((_row.mask & 4) != 0) { mf_tr_btn(_bx, _cy, make_colour_rgb(160, 80, 220), "H", _a, 10); _bx += 24; }
        }
    }
    draw_set_color(c_white);
    draw_set_alpha(1);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}

function mf_tr_draw_damage(_t) {
    var _gw = 1280;
    var _gh = 720;
    var _w = 280;
    var _h = 75;
    var _sl = 8;
    var _lh = 23;
    var _x0 = (_gw - _w) * 0.5;
    var _y = (_gh * 0.21) - 6;
    var _tx0 = _x0 + (_sl * 0.5) + 16;
    var _tx1 = _x0 + _sl + _w - 10;
    var _labels = ["LAST HIT", "COMBO", "MAX"];
    var _vals = [string(_t.last), string(_t.combo), string(_t.maxd)];
    var _cols = [c_white, c_white, MENU_B_ACC];
    mf_para(_x0 + _sl, _y, _w, _h, _sl, MENU_B_DARK, 0.78);
    mf_para(_x0 + _sl, _y, 6, _h, _sl, MENU_B_ACC, 1);
    draw_set_alpha(1);
    draw_set_font(fnt_menu);
    draw_set_valign(fa_middle);
    for (var _i = 0; _i < 3; _i++) {
        var _cy = _y + 15 + (_i * _lh);
        draw_set_halign(fa_left);
        mf_tr_txt(_tx0, _cy, _labels[_i], 0.42, make_colour_rgb(138, 142, 164));
        draw_set_halign(fa_right);
        mf_tr_txt(_tx1, _cy, _vals[_i], 0.52, _cols[_i]);
    }
    draw_set_color(c_white);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}

function mf_tr_draw_rec(_t) {
    if (_t.rec_st == 0) return;
    var _gw = 1280;
    var _gh = 720;
    var _w = 340;
    var _h = 28;
    var _sl = 10;
    var _x0 = (_gw - _w) * 0.5;
    var _y = _gh * 0.15;
    var _rec = (_t.rec_st == 1);
    var _col = _rec ? MENU_B_RED : make_colour_rgb(70, 220, 110);
    var _cy = _y + (_h * 0.5);
    mf_para(_x0 + _sl, _y, _w, _h, _sl, MENU_B_DARK, 0.82);
    mf_para(_x0 + _sl, _y, 8, _h, _sl, _col, 1);
    draw_set_alpha(1);
    if (_rec) {
        if ((current_time mod 1000) < 667) {
            draw_set_color(_col);
            draw_circle(_x0 + 28, _cy, 5, false);
        }
    } else {
        draw_set_color(_col);
        draw_triangle(_x0 + 24, _cy - 5, _x0 + 24, _cy + 5, _x0 + 33, _cy, false);
    }
    draw_set_font(fnt_menu);
    draw_set_valign(fa_middle);
    draw_set_halign(fa_left);
    mf_tr_txt(_x0 + 46, _cy, _rec ? ("REC  " + string(array_length(_t.rec) div 60) + "s") : "PLAYBACK", 0.42, c_white);
    draw_set_halign(fa_right);
    mf_tr_txt(_x0 + _sl + _w - 12, _cy, _rec ? "[F4] STOP" : "[F5] STOP", 0.36, MENU_B_ACC);
    draw_set_color(c_white);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}

function mf_tr_draw(_t) {
    if (_t.ml) {
        mf_tr_draw_movelist(_t);
        return;
    }
    if (_t.fd_on) mf_tr_draw_bars(_t);
    if (_t.inputs_on) mf_tr_draw_inputs(_t);
    if (_t.fd_on) mf_tr_draw_damage(_t);
    mf_tr_draw_rec(_t);
    var _txt = "[F1] HITBOXES  [F2] RESET  [F3] DUMMY: " + mf_tr_nombres()[_t.dummy] + "  [F4] REC  [F5] PLAY  [F6] MOVES  [ESC] PAUSE";
    draw_set_alpha(0.7);
    draw_set_color(make_colour_rgb(8, 8, 14));
    draw_rectangle(0, 690, 1280, 720, false);
    draw_set_alpha(1);
    draw_set_font(fnt_menu);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    mf_tr_txt(640, 705, _txt, 0.6, MENU_B_ACC);
    draw_set_font(-1);
    draw_set_color(c_white);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}

function mf_tr_fd_nuevo() {
    return { on : false, key : -1, ch : 0, frame : 0, startup : -1, seg : [], on_now : false, gap : 0, proj : false, pj_prev : 0,
             sn : 0, snb : 0, adv_on : false, adv_key : -1, adv_count : 0, adv_ta : -1, adv_td : -1, adv_kind : 1, adv_label : "",
             d_startup : "-", d_active : "-", d_recovery : "-", d_hit : "-", d_block : "-", d_dmg : "-" };
}

function mf_tr_key(_mv) {
    return (_mv == FG_MV_THROWHIT) ? FG_MV_THROW : _mv;
}

function mf_tr_fdb(_t, _ch, _key, _crear) {
    var _k = string(_ch) + "_" + string(_key);
    if (variable_struct_exists(_t.fdb, _k)) return _t.fdb[$ _k];
    if (!_crear) return undefined;
    var _e = { st : "-", ac : "-", rc : "-", hit : "-", blk : "-", dmg : "-" };
    _t.fdb[$ _k] = _e;
    return _e;
}

function mf_tr_activo(_p) {
    if (_p.st != FG_ST_ATK || _p.mv < 0) return false;
    var _m = fg_mvd(_p, _p.mv);
    if (_p.mv == FG_MV_THROW) return (_p.mv_t == _m.st);
    if (_p.mv == FG_MV_THROWHIT) return (_p.mv_t == 0);
    if (_m.tipo == FG_TIPO_PROYECTIL || _m.ac <= 0) return false;
    return (_p.mv_t >= _m.st && _p.mv_t < _m.st + _m.ac);
}

function mf_tr_ocupado(_p) {
    var _st = _p.st;
    return (_st == FG_ST_ATK || _st == FG_ST_HIT || _st == FG_ST_AIRHIT || _st == FG_ST_BLOCK || _st == FG_ST_THROWN || _st == FG_ST_KD);
}

function mf_tr_fd_update(_s, _t, _frozen, _dmgs) {
    for (var _n = 0; _n < 2; _n++) {
        var _p = _s.pl[_n];
        var _o = _s.pl[1 - _n];
        var _fd = _t.fd[_n];
        var _sn = _p.sn_hitl + _p.sn_hith + _p.sn_blk;
        var _conn = (_sn > _fd.sn);
        var _blocked = (_p.sn_blk > _fd.snb);
        _fd.sn = _sn;
        _fd.snb = _p.sn_blk;
        var _key = mf_tr_key(_p.mv);
        if (_conn) {
            _fd.d_dmg = string(_dmgs[1 - _n]);
            if (_blocked) {
                _fd.adv_kind = 2;
            } else if (_o.st == FG_ST_THROWN) {
                _fd.d_hit = "AGARRE";
                _fd.adv_kind = 3;
                _fd.adv_label = "AGARRE";
            } else if (_o.st == FG_ST_KD || _o.st == FG_ST_AIRHIT) {
                _fd.d_hit = "KD";
                _fd.adv_kind = 3;
                _fd.adv_label = "KD";
            } else {
                _fd.adv_kind = 1;
            }
            _fd.adv_on = true;
            _fd.adv_key = _key;
            _fd.adv_count = 0;
            _fd.adv_ta = -1;
            _fd.adv_td = -1;
            if (_key >= 0) {
                var _rec = mf_tr_fdb(_t, _p.ch, _key, true);
                if (!_blocked) _rec.dmg = _fd.d_dmg;
                if (_fd.adv_kind == 3) _rec.hit = _fd.adv_label;
            }
        }
        if (_fd.adv_on) {
            if (_p.st == FG_ST_ATK && _key != _fd.adv_key) {
                _fd.adv_on = false;
            } else if (!_frozen) {
                _fd.adv_count += 1;
                if (_fd.adv_ta < 0 && fg_grounded_neutral(_p)) _fd.adv_ta = _fd.adv_count;
                if (_fd.adv_td < 0 && fg_grounded_neutral(_o)) _fd.adv_td = _fd.adv_count;
                if (_fd.adv_ta >= 0 && _fd.adv_td >= 0) {
                    var _adv = _fd.adv_td - _fd.adv_ta;
                    var _txt = ((_adv > 0) ? "+" : "") + string(_adv);
                    if (_fd.adv_kind == 3) _txt = _fd.adv_label + " " + _txt;
                    if (_fd.adv_kind == 2) _fd.d_block = _txt; else _fd.d_hit = _txt;
                    if (_fd.adv_key >= 0) {
                        var _rec2 = mf_tr_fdb(_t, _p.ch, _fd.adv_key, true);
                        if (_fd.adv_kind == 2) _rec2.blk = _txt; else _rec2.hit = _txt;
                    }
                    _t.adv[_n] = _adv;
                    _t.adv[1 - _n] = -_adv;
                    _fd.adv_on = false;
                } else if (_fd.adv_count > ((_fd.adv_kind == 3) ? 300 : 180)) {
                    _fd.adv_on = false;
                }
            }
        }
        if (_p.st == FG_ST_ATK && _p.mv >= 0) {
            if (!_fd.on || _fd.key != _key) {
                _fd.on = true;
                _fd.key = _key;
                _fd.ch = _p.ch;
                _fd.frame = 0;
                _fd.startup = -1;
                _fd.seg = [];
                _fd.on_now = false;
                _fd.gap = 0;
                _fd.proj = false;
                _fd.d_startup = "...";
                _fd.d_active = "...";
                _fd.d_recovery = "...";
                _fd.d_hit = "-";
                _fd.d_block = "-";
                _fd.d_dmg = "-";
                _fd.adv_on = false;
            }
            if (!_frozen) {
                _fd.frame += 1;
                if (_p.pj_on == 1 && _fd.pj_prev == 0 && !_fd.proj) {
                    _fd.proj = true;
                    if (_fd.startup < 0) _fd.startup = _fd.frame;
                }
                if (mf_tr_activo(_p)) {
                    if (_fd.startup < 0) _fd.startup = _fd.frame;
                    if (!_fd.on_now) {
                        if (array_length(_fd.seg) > 0) array_push(_fd.seg, _fd.gap);
                        array_push(_fd.seg, 0);
                        _fd.gap = 0;
                    }
                    var _l = array_length(_fd.seg) - 1;
                    _fd.seg[_l] = _fd.seg[_l] + 1;
                    _fd.on_now = true;
                } else {
                    _fd.on_now = false;
                    if (array_length(_fd.seg) > 0) _fd.gap += 1;
                }
            }
        } else if (_fd.on) {
            _fd.on = false;
            if (array_length(_fd.seg) > 0) {
                _fd.d_startup = string(_fd.startup);
                var _sg = "";
                for (var _i = 0; _i < array_length(_fd.seg); _i++) {
                    _sg += ((_i mod 2) == 0) ? string(_fd.seg[_i]) : ("(" + string(_fd.seg[_i]) + ")");
                }
                _fd.d_active = _sg;
                _fd.d_recovery = string(_fd.gap);
            } else if (_fd.proj) {
                _fd.d_startup = string(_fd.startup);
                _fd.d_active = "PROY";
                _fd.d_recovery = string(max(0, _fd.frame - _fd.startup));
            } else {
                _fd.d_startup = "-";
                _fd.d_active = "-";
                _fd.d_recovery = string(_fd.frame);
            }
            var _rec3 = mf_tr_fdb(_t, _fd.ch, _fd.key, true);
            _rec3.st = _fd.d_startup;
            _rec3.ac = _fd.d_active;
            _rec3.rc = _fd.d_recovery;
        }
        _fd.pj_prev = _p.pj_on;
    }
}

function mf_tr_bar_push(_t, _ta, _tb) {
    if (array_length(_t.bar[0]) >= 50) {
        array_delete(_t.bar[0], 0, 1);
        array_delete(_t.bar[1], 0, 1);
    }
    array_push(_t.bar[0], _ta);
    array_push(_t.bar[1], _tb);
    _t.bar_total += 1;
}

function mf_tr_bar_update(_s, _t, _frozen) {
    var _busy = [mf_tr_ocupado(_s.pl[0]), mf_tr_ocupado(_s.pl[1])];
    if (!_busy[0] && !_busy[1]) {
        _t.bar_idle += 1;
        return;
    }
    if (_t.bar_idle > 10) {
        _t.bar = [[], []];
        _t.bar_total = 0;
        _t.adv = [0, 0];
    } else if (_t.bar_idle > 0) {
        for (var _g = 0; _g < _t.bar_idle; _g++) mf_tr_bar_push(_t, 0, 0);
    }
    _t.bar_idle = 0;
    if (_frozen) return;
    var _ts = [0, 0];
    for (var _n = 0; _n < 2; _n++) {
        var _fd = _t.fd[_n];
        if (_s.pl[_n].st == FG_ST_ATK) {
            if (_fd.on_now) _ts[_n] = 2;
            else if (array_length(_fd.seg) == 0 && _fd.startup < 0) _ts[_n] = 1;
            else _ts[_n] = 3;
        } else if (_busy[_n]) {
            _ts[_n] = 4;
        }
    }
    mf_tr_bar_push(_t, _ts[0], _ts[1]);
}

function mf_tr_bar_color(_k) {
    switch (_k) {
        case 1: return make_colour_rgb(70, 220, 110);
        case 2: return make_colour_rgb(230, 50, 60);
        case 3: return make_colour_rgb(245, 170, 30);
        case 4: return make_colour_rgb(205, 200, 245);
    }
    return make_colour_rgb(44, 44, 52);
}

function mf_tr_adv_txt(_x, _y, _txt, _sc) {
    var _col = c_white;
    if (string_char_at(_txt, 1) == "+") _col = make_colour_rgb(110, 230, 150);
    else if (string_char_at(_txt, 1) == "-" && string_length(_txt) > 1) _col = make_colour_rgb(255, 90, 80);
    draw_set_color(c_black);
    draw_text_transformed(_x + 1, _y + 1, _txt, _sc, _sc, 0);
    draw_set_color(_col);
    draw_text_transformed(_x, _y, _txt, _sc, _sc, 0);
}

function mf_tr_draw_bars(_t) {
    var _cells = 50;
    var _cw = 13;
    var _rh = 22;
    var _gap = 6;
    var _w = _cells * _cw;
    var _x = 640 - (_w * 0.5);
    var _y = 720 - 106;
    draw_set_font(fnt_menu);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_alpha(1);
    for (var _r = 0; _r < 2; _r++) {
        var _by = _y + (_r * (_rh + _gap));
        var _arr = _t.bar[_r];
        var _len = array_length(_arr);
        mf_tr_txt(_x - 34, _by + 3, "P" + string(_r + 1), 0.45, (_r == 0) ? make_colour_rgb(110, 230, 150) : make_colour_rgb(240, 190, 70));
        for (var _i = 0; _i < _cells; _i++) {
            var _x0 = _x + (_i * _cw);
            draw_set_color(mf_tr_bar_color((_i < _len) ? _arr[_i] : 0));
            draw_rectangle(_x0, _by, _x0 + _cw - 1, _by + _rh, false);
            draw_set_color(c_black);
            draw_rectangle(_x0, _by, _x0 + _cw - 1, _by + _rh, true);
        }
        draw_set_halign(fa_right);
        draw_set_valign(fa_middle);
        var _i2 = 0;
        while (_i2 < _len) {
            var _k = _arr[_i2];
            var _j = _i2;
            while (_j < _len && _arr[_j] == _k) _j += 1;
            if (_k >= 1 && _k <= 4) mf_tr_txt(_x + (_j * _cw) - 3, _by + (_rh * 0.5), string(_j - _i2), 0.45, c_white);
            _i2 = _j;
        }
        var _av = _t.adv[_r];
        draw_set_halign(fa_left);
        draw_set_valign(fa_middle);
        mf_tr_adv_txt(_x + _w + 12, _by + (_rh * 0.5), ((_av > 0) ? "+" : "") + string(_av), 0.6);
    }
    var _tl = array_length(_t.bar[0]);
    if (_tl > 0) {
        draw_set_halign(fa_right);
        draw_set_valign(fa_bottom);
        mf_tr_txt(_x + (_tl * _cw) - 2, _y - 5, string(_t.bar_total), 0.45, c_white);
    }
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    var _items = [[1, "STARTUP"], [2, "ACTIVE"], [3, "RECOVERY"], [4, "STUN"]];
    var _lx = _x;
    var _ly = _y + (_rh * 2) + _gap + 8;
    for (var _m = 0; _m < array_length(_items); _m++) {
        draw_set_color(mf_tr_bar_color(_items[_m][0]));
        draw_rectangle(_lx, _ly + 2, _lx + 12, _ly + 14, false);
        draw_set_color(c_black);
        draw_rectangle(_lx, _ly + 2, _lx + 12, _ly + 14, true);
        mf_tr_txt(_lx + 18, _ly, _items[_m][1], 0.38, c_white);
        _lx += 18 + (string_width(_items[_m][1]) * 0.38) + 24;
    }
    draw_set_color(c_white);
    draw_set_alpha(1);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}

function mf_tr_cmd_txt(_cmd, _aire) {
    var _r = "";
    switch (_cmd) {
        case FG_CMD_QCF:   _r = "D DF F"; break;
        case FG_CMD_QCB:   _r = "D DB B"; break;
        case FG_CMD_DP:    _r = "F D DF"; break;
        case FG_CMD_ABAJO: _r = "D"; break;
        case FG_CMD_BF:    _r = "B F"; break;
        case FG_CMD_BB:    _r = "B B"; break;
        case FG_CMD_SUPER: _r = "D DF F D DF F"; break;
        case FG_CMD_CARGA_AF: _r = "HOLD B F"; break;
        case FG_CMD_CARGA_AA: _r = "HOLD D U"; break;
    }
    if (_aire) _r = "AIR " + _r;
    return _r;
}

function mf_tr_boton_txt(_b) {
    var _l = [];
    if ((_b & FG_IN_LP) != 0) array_push(_l, "L");
    if ((_b & FG_IN_MP) != 0) array_push(_l, "M");
    if ((_b & FG_IN_HP) != 0) array_push(_l, "H");
    var _r = "";
    for (var i = 0; i < array_length(_l); i++) _r += ((i > 0) ? " / " : "") + _l[i];
    return _r;
}

function mf_tr_esp_nombre(_m) {
    if (variable_struct_exists(_m, "nombre")) return _m.nombre;
    switch (_m.tipo) {
        case FG_TIPO_PROYECTIL: return "FIREBALL";
        case FG_TIPO_EMBESTIDA: return "RUSH";
        case FG_TIPO_GOLPE:     return "RISING STRIKE";
        case FG_TIPO_PICADA:    return "DIVE (AIR)";
    }
    return "SPECIAL";
}

function mf_tr_ml_filas(_c, _tab) {
    if (_tab == 1) {
        var _n = [
            ["LIGHT", "L", 0, 0, FG_DEBIL],
            ["MEDIUM", "M", 0, 0, FG_MEDIO],
            ["HEAVY", "H", 0, 0, FG_FUERTE],
            ["CROUCH LIGHT", "D + L", 0, 0, FG_AGACHADO_DEBIL],
            ["CROUCH MEDIUM", "D + M", 0, 0, FG_AGACHADO_MEDIO],
            ["CROUCH HEAVY", "D + H", 0, 0, FG_AGACHADO_FUERTE],
            ["AIR LIGHT", "AIR + L", 0, 0, FG_AEREO_DEBIL],
            ["AIR MEDIUM", "AIR + M", 0, 0, FG_AEREO_MEDIO],
            ["AIR HEAVY", "AIR + H", 0, 0, FG_AEREO_FUERTE],
            ["THROW", "L + H", 0, 0, FG_MV_THROW]
        ];
        var _ex = [
            ["SPIN KICK", "F + M", 0, 0, FG_ADELANTE_MEDIO],
            ["HIGH KICK", "B + M", 0, 0, FG_ATRAS_MEDIO],
            ["LONG PUNCH", "F + L", 0, 0, FG_ADELANTE_DEBIL],
            ["ONE-TWO", "L, L", 0, 0, FG_DEBIL_2],
            ["FORWARD HEAVY", "F + H", 0, 0, FG_ADELANTE_FUERTE]
        ];
        var _f = [];
        for (var k = 0; k < 9; k++) array_push(_f, _n[k]);
        for (var j = 0; j < array_length(_ex); j++) {
            var _sl = _ex[j][4];
            if (_c.anim[_sl].spr == -1) continue;
            var _fila = [_ex[j][0], _ex[j][1], 0, 0, _sl];
            if (variable_struct_exists(_c.mv[_sl], "nombre")) _fila[0] = _c.mv[_sl].nombre;
            array_push(_f, _fila);
        }
        var _l3 = _c.mv[FG_DEBIL_2][$ "sig"];
        if (!is_undefined(_l3)) array_push(_f, ["AUTO COMBO", "L, L, L", 0, 0, _l3]);
        var _m2 = _c.mv[FG_MEDIO][$ "sig"];
        if (!is_undefined(_m2) && !is_undefined(_c.mv[_m2][$ "sig"])) array_push(_f, ["AUTO COMBO", "M, M, M", 0, 0, _c.mv[_m2].sig]);
        if (_c.recarga >= 0) array_push(_f, ["RELOAD", "D + L + M", 0, 0, _c.recarga]);
        if (_c.tiene_agarre == 1) array_push(_f, _n[9]);
        return _f;
    }
    var _r = [];
    for (var i = 0; i < array_length(_c.esp); i++) {
        var _slot = _c.esp[i];
        var _m = _c.mv[_slot];
        var _bt = (_m.ex == 1) ? "L + M" : mf_tr_boton_txt(_m.boton);
        var _tipo = (_m.cmd == FG_CMD_SUPER) ? 2 : ((_m.ex == 1) ? 1 : 0);
        array_push(_r, [mf_tr_esp_nombre(_m), mf_tr_cmd_txt(_m.cmd, _m.aire == 1) + " + " + _bt, _m.costo, _tipo, _slot]);
    }
    return _r;
}

function mf_tr_ml_abrir(_t, _s) {
    _t.ml = true;
    _t.ml_tab = 0;
    _t.ml_idx = _s.pl[0].ch;
}

function mf_tr_ml_step(_t) {
    var _n = fg_nchars();
    var _up = keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W"));
    var _dn = keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"));
    var _lf = keyboard_check_pressed(vk_left) || keyboard_check_pressed(ord("A"));
    var _rt = keyboard_check_pressed(vk_right) || keyboard_check_pressed(ord("D"));
    var _close = keyboard_check_pressed(vk_escape) || keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_f6);
    for (var g = 0; g < gamepad_get_device_count(); g += 1) {
        if (!gamepad_is_connected(g)) continue;
        _up = _up || gamepad_button_check_pressed(g, gp_padu);
        _dn = _dn || gamepad_button_check_pressed(g, gp_padd);
        _lf = _lf || gamepad_button_check_pressed(g, gp_padl);
        _rt = _rt || gamepad_button_check_pressed(g, gp_padr);
        _close = _close || gamepad_button_check_pressed(g, gp_face2) || gamepad_button_check_pressed(g, gp_select);
    }
    if (mouse_check_button_pressed(mb_left)) {
        var _tx = device_mouse_x_to_gui(0);
        var _ty = device_mouse_y_to_gui(0);
        if (_tx < 480) _lf = true;
        else if (_tx > 800) _rt = true;
        else if (_ty >= 560) _close = true;
        else _up = true;
    }
    if (mf_atras_movil()) _close = true;
    if (_up || _dn) _t.ml_tab = 1 - _t.ml_tab;
    if (_lf) _t.ml_idx = (_t.ml_idx + _n - 1) mod _n;
    if (_rt) _t.ml_idx = (_t.ml_idx + 1) mod _n;
    if (_close) _t.ml = false;
}

function mf_tr_ml_cmd(_x, _cy, _cmd) {
    var _s = _cmd + " ";
    var _tok = "";
    for (var _i = 1; _i <= string_length(_s); _i++) {
        var _c = string_char_at(_s, _i);
        if (_c != " ") {
            _tok += _c;
        } else if (_tok != "") {
            var _ang = -1;
            var _col = -1;
            switch (_tok) {
                case "F":  _ang = 0;   break;
                case "UF": _ang = 45;  break;
                case "U":  _ang = 90;  break;
                case "UB": _ang = 135; break;
                case "B":  _ang = 180; break;
                case "DB": _ang = 225; break;
                case "D":  _ang = 270; break;
                case "DF": _ang = 315; break;
                case "L":  _col = make_colour_rgb(50, 190, 90);  break;
                case "M":  _col = make_colour_rgb(60, 130, 230); break;
                case "H":  _col = make_colour_rgb(160, 80, 220); break;
            }
            if (_ang >= 0) {
                mf_tr_arrow(_x + 13, _cy, _ang, 1, 9);
                _x += 28;
            } else if (_col != -1) {
                mf_tr_btn(_x + 13, _cy, _col, _tok, 1, 11);
                _x += 30;
            } else {
                var _w = max(18, (string_width(_tok) * 0.5) + 10);
                draw_set_halign(fa_center);
                draw_set_valign(fa_middle);
                mf_tr_txt(_x + (_w * 0.5), _cy, _tok, 0.5, c_white);
                draw_set_halign(fa_left);
                draw_set_valign(fa_top);
                _x += _w;
            }
            _tok = "";
        }
    }
    return _x;
}

function mf_tr_draw_movelist(_t) {
    var _gw = 1280;
    var _gh = 720;
    var _pw = 1200;
    var _px = (_gw - _pw) * 0.5;
    var _py = 70;
    var _ph = _gh - 140;
    var _c = fg_chars()[_t.ml_idx];
    var _name = _c.nombre;
    var _rows = mf_tr_ml_filas(_c, _t.ml_tab);
    var _gray = make_colour_rgb(138, 142, 164);
    var _gold = make_colour_rgb(255, 200, 60);
    var _green = make_colour_rgb(140, 240, 176);
    var _redt = make_colour_rgb(255, 143, 143);
    draw_set_alpha(0.93);
    draw_set_color(MENU_B_DARK);
    draw_rectangle(_px, _py, _px + _pw, _py + _ph, false);
    draw_set_alpha(1);
    draw_set_color(MENU_B_ACC);
    draw_rectangle(_px, _py, _px + 8, _py + _ph, false);
    draw_rectangle(_px, _py, _px + _pw, _py + 2, false);
    draw_set_font(fnt_menu);
    var _tw = 540;
    var _tx = (_gw - _tw) * 0.5;
    mf_para(_tx + 28, _py - 16, _tw, 62, 28, MENU_B_DARK, 0.97);
    mf_para(_tx + 28, _py - 16, 16, 62, 28, MENU_B_ACC, 1);
    draw_set_alpha(1);
    draw_set_valign(fa_middle);
    draw_set_halign(fa_center);
    mf_tr_txt(_gw * 0.5, _py + 14, _name, 0.8, c_white);
    mf_tr_txt((_gw * 0.5) - 190, _py + 14, "<", 0.7, MENU_B_ACC);
    mf_tr_txt((_gw * 0.5) + 190, _py + 14, ">", 0.7, MENU_B_ACC);
    var _tabs = ["SPECIALS", "NORMALS"];
    for (var _k2 = 0; _k2 < 2; _k2++) {
        var _on = (_t.ml_tab == _k2);
        var _tbx = (_gw * 0.5) - 190 + (_k2 * 190);
        mf_para(_tbx + 14, _py + 64, 170, 30, 14, _on ? MENU_B_ACC : MENU_B_DARK, _on ? 1 : 0.9);
        if (!_on) mf_para(_tbx + 14, _py + 64, 170, 3, 14, make_colour_rgb(90, 94, 116), 1);
        draw_set_alpha(1);
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);
        if (_on) {
            draw_set_color(MENU_B_INK);
            draw_text_transformed(_tbx + 92, _py + 80, _tabs[_k2], 0.5, 0.5, 0);
        } else {
            mf_tr_txt(_tbx + 92, _py + 80, _tabs[_k2], 0.5, _gray);
        }
    }
    var _cx0 = _px + 44;
    var _cx1 = _px + 360;
    var _cols = [630, 712, 800, 892, 982, 1068, 1148];
    var _heads = ["METER", "STARTUP", "ACTIVE", "RECOVERY", "HIT", "BLOCK", "DAMAGE"];
    var _hy = _py + 128;
    draw_set_halign(fa_left);
    draw_set_valign(fa_middle);
    mf_tr_txt(_cx0 - 14, _hy, "MOVE", 0.42, _gray);
    mf_tr_txt(_cx1, _hy, "COMMAND", 0.42, _gray);
    draw_set_halign(fa_center);
    for (var _h = 0; _h < 7; _h++) mf_tr_txt(_px + _cols[_h], _hy, _heads[_h], 0.42, _gray);
    draw_set_color(MENU_B_ACC);
    draw_rectangle(_px + 24, _hy + 15, _px + _pw - 24, _hy + 17, false);
    var _n = array_length(_rows);
    var _rh = min(54, floor(300 / max(1, _n)));
    if (_n == 0) {
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);
        mf_tr_txt(_gw * 0.5, _py + 260, "NO SPECIALS OR SUPERS", 0.65, c_white);
    }
    for (var _i = 0; _i < _n; _i++) {
        var _r = _rows[_i];
        var _y = _hy + 44 + (_i * _rh);
        var _col = c_white;
        if (_r[3] == 1) _col = make_colour_rgb(110, 190, 255);
        if (_r[3] == 2) _col = _gold;
        if (_i mod 2 == 0) {
            draw_set_alpha(0.045);
            draw_set_color(c_white);
            draw_rectangle(_px + 24, _y - (_rh * 0.5) + 3, _px + _pw - 24, _y + (_rh * 0.5) - 1, false);
            draw_set_alpha(1);
        }
        mf_tr_ml_cmd(_cx1, _y, _r[1]);
        var _rec = mf_tr_fdb(_t, _t.ml_idx, _r[4], false);
        var _vals = ["-", "-", "-", "-", "-", "-"];
        if (!is_undefined(_rec)) _vals = [_rec.st, _rec.ac, _rec.rc, _rec.hit, _rec.blk, _rec.dmg];
        draw_set_valign(fa_middle);
        draw_set_halign(fa_left);
        mf_tr_txt(_cx0, _y, _r[0], 0.62, _col);
        draw_set_halign(fa_center);
        mf_tr_txt(_px + _cols[0], _y, (_r[2] == 0) ? "-" : string(_r[2]), 0.56, (_r[2] == 0) ? _gray : _col);
        for (var _k = 0; _k < 6; _k++) {
            var _t2 = _vals[_k];
            var _cxk = _px + _cols[_k + 1];
            if (_t2 == "-" || _t2 == "...") {
                mf_tr_txt(_cxk, _y, "-", 0.56, _gray);
            } else if (_k == 3 || _k == 4) {
                var _ac = c_white;
                if (string_char_at(_t2, 1) == "+") _ac = _green;
                else if (string_char_at(_t2, 1) == "-") _ac = _redt;
                mf_tr_txt(_cxk, _y, _t2, 0.56, _ac);
            } else {
                mf_tr_txt(_cxk, _y, _t2, 0.56, c_white);
            }
        }
    }
    var _ly = _py + _ph - 78;
    var _lx = _px + 150;
    var _bc = [make_colour_rgb(50, 190, 90), make_colour_rgb(60, 130, 230), make_colour_rgb(160, 80, 220)];
    var _bl = ["L", "M", "H"];
    var _bt = ["= X   /   J", "= Y   /   K", "= B   /   L"];
    for (var _b = 0; _b < 3; _b++) {
        var _bx = _lx + (_b * 320);
        mf_tr_btn(_bx, _ly, _bc[_b], _bl[_b], 1, 14);
        draw_set_halign(fa_left);
        draw_set_valign(fa_middle);
        mf_tr_txt(_bx + 26, _ly, _bt[_b], 0.56, c_white);
    }
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    mf_tr_txt(_gw * 0.5, _py + _ph - 34, "FILLS IN AS YOU USE EACH MOVE   |   ON HIT / BLOCK = ADVANTAGE", 0.42, make_colour_rgb(182, 185, 205));
    draw_set_alpha(0.7);
    draw_set_color(make_colour_rgb(8, 8, 14));
    draw_rectangle(0, _gh - 52, _gw, _gh, false);
    draw_set_alpha(1);
    draw_set_color(MENU_B_ACC);
    draw_rectangle(0, _gh - 54, _gw, _gh - 52, false);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_alpha(0.92);
    draw_text_transformed(_gw * 0.5, _gh - 27, "UP / DOWN: SPECIALS / NORMALS   |   LEFT / RIGHT: CHARACTER   |   ENTER OR ESC: BACK", 0.5, 0.5, 0);
    draw_set_color(c_white);
    draw_set_alpha(1);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}

function mf_pausa_nueva() {
    return { idx : 0 };
}

function mf_pausa_items(_tr) {
    if (_tr) return ["resume", "moves", "dummy", "rec", "hp", "meter", "hitbox", "fd", "inputs", "reset", "exit"];
    return ["resume", "moves", "exit"];
}

function mf_pausa_label(_id, _t, _cajas) {
    switch (_id) {
        case "resume": return "RESUME";
        case "moves":  return "MOVE LIST";
        case "dummy":  return "DUMMY: " + mf_tr_nombres()[_t.dummy];
        case "rec":    return "RECORDING: " + ((_t.rec_st == 1) ? "RECORDING" : ((_t.rec_st == 2) ? "PLAYING" : "OFF"));
        case "hp":     return "INFINITE HEALTH: " + (_t.inf_hp ? "ON" : "OFF");
        case "meter":  return "INFINITE METER: " + (_t.inf_meter ? "ON" : "OFF");
        case "hitbox": return "HITBOXES: " + (_cajas ? "ON" : "OFF");
        case "fd":     return "FRAME DATA: " + (_t.fd_on ? "ON" : "OFF");
        case "inputs": return "INPUTS: " + (_t.inputs_on ? "ON" : "OFF");
        case "reset":  return "RESET POSITION";
        case "exit":   return "EXIT TO MENU";
    }
    return _id;
}

function mf_pausa_abrir_tecla() {
    if (keyboard_check_pressed(vk_escape) || mf_atras_movil()) return true;
    for (var g = 0; g < gamepad_get_device_count(); g += 1) {
        if (gamepad_is_connected(g) && gamepad_button_check_pressed(g, gp_start)) return true;
    }
    return false;
}

function mf_pausa_step(_pm, _t, _s, _tr) {
    if (_t.ml) {
        mf_tr_ml_step(_t);
        return "";
    }
    var _items = mf_pausa_items(_tr);
    var _n = array_length(_items);
    _pm.idx = clamp(_pm.idx, 0, _n - 1);
    var _up = keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W"));
    var _down = keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"));
    var _left = keyboard_check_pressed(vk_left) || keyboard_check_pressed(ord("A"));
    var _right = keyboard_check_pressed(vk_right) || keyboard_check_pressed(ord("D"));
    var _ok = keyboard_check_pressed(vk_enter);
    var _back = keyboard_check_pressed(vk_escape);
    for (var g = 0; g < gamepad_get_device_count(); g += 1) {
        if (!gamepad_is_connected(g)) continue;
        _up = _up || gamepad_button_check_pressed(g, gp_padu);
        _down = _down || gamepad_button_check_pressed(g, gp_padd);
        _left = _left || gamepad_button_check_pressed(g, gp_padl);
        _right = _right || gamepad_button_check_pressed(g, gp_padr);
        _ok = _ok || gamepad_button_check_pressed(g, gp_face1);
        _back = _back || gamepad_button_check_pressed(g, gp_face2) || gamepad_button_check_pressed(g, gp_start);
    }
    if (mouse_check_button_pressed(mb_left)) {
        var _tx = device_mouse_x_to_gui(0);
        var _ty = device_mouse_y_to_gui(0);
        var _rh = 48;
        var _top = 360 - ((_n * _rh) div 2);
        for (var _i = 0; _i < _n; _i++) {
            var _ry = _top + (_i * _rh);
            if (abs(_ty - _ry) <= (_rh * 0.5) && abs(_tx - 640) <= 380) {
                if (_items[_i] != "exit" || _pm.idx == _i) _ok = true;
                _pm.idx = _i;
                break;
            }
        }
    }
    var _id = _items[_pm.idx];
    if (_up) _pm.idx = (_pm.idx + _n - 1) mod _n;
    if (_down) _pm.idx = (_pm.idx + 1) mod _n;
    var _step = (_right ? 1 : 0) - (_left ? 1 : 0);
    if (_ok) _step = 1;
    var _acc = "";
    switch (_id) {
        case "resume":
            if (_ok) _acc = "resume";
        break;
        case "moves":
            if (_ok) mf_tr_ml_abrir(_t, _s);
        break;
        case "dummy":
            if (_step != 0) {
                var _len = array_length(mf_tr_nombres());
                _t.dummy = (_t.dummy + _step + _len) mod _len;
                _t.inp[1] = [];
            }
        break;
        case "rec":
            if (_step != 0) _acc = "rec";
        break;
        case "hp":
            if (_step != 0) _t.inf_hp = !_t.inf_hp;
        break;
        case "meter":
            if (_step != 0) _t.inf_meter = !_t.inf_meter;
        break;
        case "hitbox":
            if (_step != 0) _acc = "hitbox";
        break;
        case "fd":
            if (_step != 0) _t.fd_on = !_t.fd_on;
        break;
        case "inputs":
            if (_step != 0) _t.inputs_on = !_t.inputs_on;
        break;
        case "reset":
            if (_ok) _acc = "reset";
        break;
        case "exit":
            if (_ok) _acc = "exit";
        break;
    }
    if (_back && _acc == "") _acc = "resume";
    return _acc;
}

function mf_footer(_gui_w, _gui_h, _s, _text) {
    draw_set_alpha(0.7);
    draw_set_color(make_colour_rgb(8, 8, 14));
    draw_rectangle(0, _gui_h - (52 * _s), _gui_w, _gui_h, false);
    draw_set_alpha(1);
    draw_set_color(MENU_B_ACC);
    draw_rectangle(0, _gui_h - (54 * _s), _gui_w, _gui_h - (52 * _s), false);
    draw_set_font(fnt_menu);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(MENU_B_ACC);
    draw_set_alpha(0.9);
    draw_text_transformed(_gui_w / 2, _gui_h - (27 * _s), _text, 1.0 * _s, 1.0 * _s, 0);
    draw_set_alpha(1);
}

function mf_pausa_draw(_pm, _t, _tr, _cajas) {
    if (_t.ml) {
        mf_tr_draw_movelist(_t);
        return;
    }
    var _items = mf_pausa_items(_tr);
    var _n = array_length(_items);
    var _idx = clamp(_pm.idx, 0, _n - 1);
    var _rh = 48;
    var _cx = 640;
    var _top = 360 - ((_n * _rh) div 2);
    var _w = 640;
    var _h = 40;
    var _sl = 26;
    draw_set_font(fnt_menu);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_alpha(1);
    var _tw = 560;
    var _th = 46;
    mf_para(_cx - (_tw / 2) + (_sl / 2), _top - 80, _tw, _th, _sl, MENU_B_ACC, 1);
    draw_set_alpha(1);
    draw_set_color(MENU_B_INK);
    draw_text_transformed(_cx, _top - 80 + (_th / 2), _tr ? "PAUSE - TRAINING" : "PAUSE", 1.1, 1.1, 0);
    for (var _i = 0; _i < _n; _i++) {
        var _y = _top + (_i * _rh);
        var _sel = (_i == _idx);
        var _off = _sel ? 24 : 0;
        mf_strip(_cx - (_w / 2) + (_sl / 2) + _off, _y - (_h / 2), _w, _h, _sl, _sel, 1);
        draw_set_alpha(1);
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);
        draw_set_color(_sel ? MENU_B_INK : MENU_B_TEXT);
        draw_text_transformed(_cx + _off, _y, mf_pausa_label(_items[_i], _t, _cajas), _sel ? 0.9 : 0.8, _sel ? 0.9 : 0.8, 0);
    }
    mf_footer(1280, 720, 0.7, "UP/DOWN: MOVE   |   LEFT/RIGHT: CHANGE   |   ENTER: SELECT   |   ESC: RESUME");
    draw_set_font(-1);
    draw_set_alpha(1);
    draw_set_color(c_white);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}

function mf_olm_nuevo() {
    return { open : false, idx : 0, confirm : false, cs : 0 };
}

function mf_olm_items() {
    return ["resume", "moves", "music", "sfx", "leave"];
}

function mf_olm_label(_id) {
    switch (_id) {
        case "resume": return "RESUME";
        case "moves":  return "MOVE LIST";
        case "music":  return "MUSIC";
        case "sfx":    return "SFX";
        case "leave":  return "LEAVE MATCH";
    }
    return _id;
}

function mf_olm_abrir(_o) {
    _o.open = true;
    _o.idx = 0;
    _o.confirm = false;
    _o.cs = 0;
}

function mf_olm_tecla() {
    if (keyboard_check_pressed(vk_escape) || keyboard_check_pressed(vk_backspace)) return true;
    for (var g = 0; g < gamepad_get_device_count(); g += 1) {
        if (gamepad_is_connected(g) && gamepad_button_check_pressed(g, gp_start)) return true;
    }
    return false;
}

function mf_olm_step(_o, _t, _ch) {
    if (_t.ml) {
        mf_tr_ml_step(_t);
        return "";
    }
    var _items = mf_olm_items();
    var _n = array_length(_items);
    _o.idx = clamp(_o.idx, 0, _n - 1);
    var _px = 60;
    var _w = 470;
    var _ty0 = 250;
    var _rh = 58;
    var _bx = _px + 250;
    var _bw = 170;
    var _cx = 640;
    var _up = keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W"));
    var _down = keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"));
    var _left = keyboard_check_pressed(vk_left) || keyboard_check_pressed(ord("A"));
    var _right = keyboard_check_pressed(vk_right) || keyboard_check_pressed(ord("D"));
    var _ok = keyboard_check_pressed(vk_enter);
    var _back = keyboard_check_pressed(vk_escape) || keyboard_check_pressed(vk_backspace);
    for (var g = 0; g < gamepad_get_device_count(); g += 1) {
        if (!gamepad_is_connected(g)) continue;
        _up = _up || gamepad_button_check_pressed(g, gp_padu);
        _down = _down || gamepad_button_check_pressed(g, gp_padd);
        _left = _left || gamepad_button_check_pressed(g, gp_padl);
        _right = _right || gamepad_button_check_pressed(g, gp_padr);
        _ok = _ok || gamepad_button_check_pressed(g, gp_face1);
        _back = _back || gamepad_button_check_pressed(g, gp_face2) || gamepad_button_check_pressed(g, gp_start);
    }
    var _tx = -1;
    var _ty = -1;
    if (mouse_check_button_pressed(mb_left)) {
        _tx = device_mouse_x_to_gui(0);
        _ty = device_mouse_y_to_gui(0);
    }
    if (_o.confirm) {
        if (_left) _o.cs = 0;
        if (_right) _o.cs = 1;
        if (_tx >= 0 && abs(_ty - 455) <= 24) {
            if (_tx >= _cx - 260 && _tx <= _cx - 40) { _o.cs = 0; _ok = true; }
            else if (_tx >= _cx + 40 && _tx <= _cx + 260) { _o.cs = 1; _ok = true; }
        }
        if (_back) _o.confirm = false;
        else if (_ok) {
            if (_o.cs == 1) return "leave";
            _o.confirm = false;
        }
        return "";
    }
    var _a = mf_aj();
    var _cambio = false;
    if (_tx >= 0 && _tx < _px + _w) {
        for (var _i = 0; _i < _n; _i++) {
            if (abs(_ty - (_ty0 + (_i * _rh))) <= 26) {
                _o.idx = _i;
                if ((_items[_i] == "music" || _items[_i] == "sfx") && _tx >= _bx && _tx <= _bx + _bw) {
                    var _v = round(clamp((_tx - _bx) / _bw, 0, 1) * 10);
                    if (_items[_i] == "music") _a.musica = _v; else _a.efectos = _v;
                    _cambio = true;
                } else {
                    _ok = true;
                }
                break;
            }
        }
    }
    if (_up) _o.idx = (_o.idx + _n - 1) mod _n;
    if (_down) _o.idx = (_o.idx + 1) mod _n;
    var _step = (_right ? 1 : 0) - (_left ? 1 : 0);
    switch (_items[_o.idx]) {
        case "resume":
            if (_ok) _o.open = false;
        break;
        case "moves":
            if (_ok) {
                _t.ml = true;
                _t.ml_tab = 0;
                _t.ml_idx = _ch;
            }
        break;
        case "music":
            if (_step != 0) { _a.musica = clamp(_a.musica + _step, 0, 10); _cambio = true; }
        break;
        case "sfx":
            if (_step != 0) { _a.efectos = clamp(_a.efectos + _step, 0, 10); _cambio = true; }
        break;
        case "leave":
            if (_ok) {
                _o.confirm = true;
                _o.cs = 0;
            }
        break;
    }
    if (_cambio) mf_aj_guardar();
    if (_back) _o.open = false;
    return "";
}

function mf_olm_draw(_o, _t) {
    if (_t.ml) {
        mf_tr_draw_movelist(_t);
        return;
    }
    var _items = mf_olm_items();
    var _n = array_length(_items);
    var _px = 60;
    var _py = 150;
    var _w = 470;
    var _h = 380;
    var _sl = 18;
    var _ty0 = 250;
    var _rh = 58;
    var _cx = 640;
    var _red_txt = make_colour_rgb(255, 143, 143);
    var _a = mf_aj();
    draw_set_alpha(0.35);
    draw_set_color(make_colour_rgb(6, 8, 14));
    draw_rectangle(0, 0, 1280, 720, false);
    mf_para(_px + _sl, _py - 50, _w, 50, _sl, MENU_B_DARK, 0.85);
    mf_para(_px + _sl, _py - 50, 14, 50, _sl, MENU_B_ACC, 1);
    mf_para(_px + _sl, _py, _w, _h, _sl, MENU_B_DARK, 0.6);
    mf_para(_px + _sl, _py, 6, _h, _sl, MENU_B_ACC, 1);
    draw_set_alpha(1);
    draw_set_font(fnt_menu);
    draw_set_halign(fa_left);
    draw_set_valign(fa_middle);
    mf_tr_txt(_px + 44, _py - 25, "PAUSE", 0.9, c_white);
    for (var _i = 0; _i < _n; _i++) {
        var _id = _items[_i];
        var _y = _ty0 + (_i * _rh);
        var _sel = (_i == _o.idx);
        var _leave = (_id == "leave");
        if (_sel) {
            mf_para(_px + 34, _y - 24, _w - 30, 48, 14, _leave ? MENU_B_RED : MENU_B_ACC, 1);
            draw_set_alpha(1);
            draw_set_halign(fa_left);
            draw_set_valign(fa_middle);
            draw_set_color(_leave ? c_white : MENU_B_INK);
            draw_text_transformed(_px + 54, _y, mf_olm_label(_id), 0.9, 0.9, 0);
        } else {
            draw_set_halign(fa_left);
            draw_set_valign(fa_middle);
            mf_tr_txt(_px + 54, _y, mf_olm_label(_id), 0.8, _leave ? _red_txt : c_white);
        }
        if (_id == "music" || _id == "sfx") {
            var _v = ((_id == "music") ? _a.musica : _a.efectos) / 10;
            var _bx = _px + 250;
            var _bw = 170;
            mf_para(_bx + 6, _y - 7, _bw, 14, 6, _sel ? MENU_B_INK : make_colour_rgb(44, 44, 52), _sel ? 0.5 : 1);
            if (_v > 0) mf_para(_bx + 6, _y - 7, _bw * _v, 14, 6, _sel ? MENU_B_INK : MENU_B_ACC, 1);
            draw_set_alpha(1);
            draw_set_halign(fa_right);
            draw_set_valign(fa_middle);
            draw_set_color(_sel ? MENU_B_INK : MENU_B_TEXT);
            draw_text_transformed(_px + _w - 22, _y, string(round(_v * 100)), 0.6, 0.6, 0);
        }
    }
    var _by = _py + _h + 22;
    mf_para(_px + _sl, _by, _w, 34, 14, c_black, 0.55);
    draw_set_alpha(1);
    if ((current_time div 500) mod 2 == 0) {
        draw_set_color(MENU_B_RED);
        draw_circle(_px + 30, _by + 17, 5, false);
    }
    draw_set_halign(fa_left);
    draw_set_valign(fa_middle);
    mf_tr_txt(_px + 44, _by + 17, "MATCH IS LIVE  -  YOUR OPPONENT CANNOT SEE THIS MENU", 0.4, make_colour_rgb(232, 232, 240));
    if (_o.confirm) {
        draw_set_alpha(0.6);
        draw_set_color(c_black);
        draw_rectangle(0, 0, 1280, 720, false);
        draw_set_alpha(1);
        mf_para(_cx - 340 + 24, 330, 680, 190, 24, MENU_B_DARK, 0.98);
        mf_para(_cx - 340 + 24, 330, 16, 190, 24, MENU_B_RED, 1);
        draw_set_alpha(1);
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);
        mf_tr_txt(_cx + 12, 372, "LEAVE THE MATCH?", 1.0, c_white);
        mf_tr_txt(_cx + 12, 410, "YOU FORFEIT AND THE OPPONENT WINS", 0.4, make_colour_rgb(182, 185, 205));
        for (var _b = 0; _b < 2; _b++) {
            var _bxx = (_b == 0) ? (_cx - 260) : (_cx + 40);
            var _on = (_o.cs == _b);
            var _bc = (_b == 0) ? make_colour_rgb(50, 190, 90) : MENU_B_RED;
            mf_para(_bxx + 14, 432, 220, 46, 14, _on ? _bc : make_colour_rgb(34, 36, 47), 1);
            draw_set_alpha(1);
            draw_set_halign(fa_center);
            draw_set_valign(fa_middle);
            draw_set_color(_on ? c_white : make_colour_rgb(138, 142, 164));
            draw_text_transformed(_bxx + 117, 456, (_b == 0) ? "STAY" : "LEAVE", 0.8, 0.8, 0);
        }
    }
    draw_set_font(-1);
    draw_set_alpha(1);
    draw_set_color(c_white);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}

function mf_stage_preview(_id, _x, _y, _w, _h, _tint) {
    var _k = _w / 1280;
    var _r = [_x, _y, _x + _w, _y + _h];
    var _cx = (FG_STAGE_W - FG_CAM_W) / 2;
    fg_draw_escenario(_id, false, _cx, _x, _y + FG_PISO * _k, FG_ZOOM * _k, _r, _tint);
    fg_draw_escenario(_id, true, _cx, _x, _y + FG_PISO * _k, FG_ZOOM * _k, _r, _tint);
}

function mf_draw_stage_sel(_s, _online) {
    var _gui_w = 1280;
    var _gui_h = 720;
    var _sc = 1;
    var _t = current_time;
    var _cx = _gui_w / 2;
    var _lista = fg_escenarios();
    var _total = array_length(_lista);
    var _chosen = (_s.stage_step == 2);
    var _cur = _chosen ? _s.stage : _s.stage_cur;
    var _label = _lista[_cur].nombre;
    draw_set_font(fnt_menu);
    mf_draw_bg(_gui_w, _gui_h, _sc, 0.8);
    draw_set_halign(fa_left);
    draw_set_valign(fa_middle);
    mf_text_outline(50 * _sc, 52 * _sc, MF_TITULO, 2.1 * _sc, make_colour_rgb(236, 236, 236), c_black, max(2, round(3 * _sc)));
    draw_set_halign(fa_right);
    draw_set_valign(fa_top);
    draw_set_alpha(1);
    draw_set_color(MENU_B_ACC);
    draw_text_transformed(_gui_w - (50 * _sc), 30 * _sc, "SELECT STAGE", 1.5 * _sc, 1.5 * _sc, 0);
    draw_set_color(make_colour_rgb(220, 222, 230));
    draw_text_ext_transformed(_gui_w - (50 * _sc), 78 * _sc, _online ? "Player 1 picks the stage." : "Pick where the fight happens.", 22 * _sc, 420 * _sc, 1.0 * _sc, 1.0 * _sc, 0);
    var _pw = 560 * _sc;
    var _ph = 315 * _sc;
    var _px = _cx - (_pw / 2);
    var _py = 120 * _sc;
    var _pulse = _chosen ? (0.6 + (dsin(_t / 3) * 0.4)) : 1;
    mf_stage_preview(_cur, _px, _py, _pw, _ph, c_white);
    var _bc = _chosen ? merge_colour(MENU_B_ACC, c_white, 1 - _pulse) : MENU_B_ACC;
    var _bl = 5 * _sc;
    draw_set_alpha(1);
    draw_set_color(_bc);
    draw_rectangle(_px - _bl, _py - _bl, _px + _pw + _bl, _py, false);
    draw_rectangle(_px - _bl, _py + _ph, _px + _pw + _bl, _py + _ph + _bl, false);
    draw_rectangle(_px - _bl, _py, _px, _py + _ph, false);
    draw_rectangle(_px + _pw, _py, _px + _pw + _bl, _py + _ph, false);
    if (!_chosen) {
        var _nudge = dsin(_t / 4) * 6 * _sc;
        var _ah = 34 * _sc;
        var _ay = _py + (_ph / 2);
        draw_set_color(MENU_B_ACC);
        draw_triangle(_px - (50 * _sc) + _nudge, _ay, _px - (22 * _sc) + _nudge, _ay - _ah, _px - (22 * _sc) + _nudge, _ay + _ah, false);
        draw_triangle(_px + _pw + (50 * _sc) - _nudge, _ay, _px + _pw + (22 * _sc) - _nudge, _ay - _ah, _px + _pw + (22 * _sc) - _nudge, _ay + _ah, false);
    }
    var _nw = 520 * _sc;
    var _nh = 56 * _sc;
    var _nsl = 24 * _sc;
    var _ny = _py + _ph + (24 * _sc);
    mf_para(_cx - (_nw / 2) + (_nsl / 2), _ny, _nw, _nh, _nsl, MENU_B_ACC, 1);
    mf_para(_cx + (_nw / 2) + (_nsl / 2) + (6 * _sc), _ny, 16 * _sc, _nh, _nsl, MENU_B_RED, 1);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_alpha(1);
    draw_set_color(MENU_B_INK);
    draw_text_transformed(_cx, _ny + (_nh / 2), _label, 1.4 * _sc, 1.4 * _sc, 0);
    draw_set_color(make_colour_rgb(205, 208, 220));
    draw_text_transformed(_cx, _ny + _nh + (20 * _sc), "STAGE " + string(_cur + 1) + " / " + string(_total), 0.8 * _sc, 0.8 * _sc, 0);
    var _tw = 96 * _sc;
    var _th = 54 * _sc;
    var _tg = 12 * _sc;
    var _tx0 = _cx - (((_total * (_tw + _tg)) - _tg) / 2);
    var _ty = _ny + _nh + (42 * _sc);
    for (var _i = 0; _i < _total; _i++) {
        var _x = _tx0 + (_i * (_tw + _tg));
        var _on = (_i == _cur);
        mf_stage_preview(_i, _x, _ty, _tw, _th, _on ? c_white : make_colour_rgb(120, 120, 128));
        draw_set_alpha(1);
        draw_set_color(_on ? MENU_B_ACC : make_colour_rgb(70, 74, 92));
        var _lw = (_on ? 4 : 2) * _sc;
        draw_rectangle(_x, _ty, _x + _tw, _ty + _lw, false);
        draw_rectangle(_x, _ty + _th - _lw, _x + _tw, _ty + _th, false);
        draw_rectangle(_x, _ty, _x + _lw, _ty + _th, false);
        draw_rectangle(_x + _tw - _lw, _ty, _x + _tw, _ty + _th, false);
    }
    mf_footer(_gui_w, _gui_h, _sc, _chosen ? "STARTING..." : "MOVE: [LEFT/RIGHT]   |   CONFIRM: [LIGHT ATTACK]");
    draw_set_font(-1);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_alpha(1);
    draw_set_color(c_white);
}

#macro MF_TOUCH_PC false

function mf_touch_nuevo() {
    var _t = { activo : MF_TOUCH_PC || (os_type == os_android) || (os_type == os_ios),
               pad_h : 0, pad_v : 0, stick_x : 0, stick_y : 0,
               a_down : false, c_down : false, b_down : false, ex_down : false, pausa_down : false, pausa_prev : false, pausa_pressed : false,
               pad_x : 0, pad_y : 0, pad_r : 0, dead_r : 0, btn_r : 0,
               a_x : 0, a_y : 0, c_x : 0, c_y : 0, b_x : 0, b_y : 0, ex_x : 0, ex_y : 0, pausa_x : 0, pausa_y : 0, pausa_r : 0 };
    mf_touch_layout(_t);
    return _t;
}

function mf_touch_layout(_t) {
    var _gw = 1280;
    var _gh = 720;
    var _unit = min(_gw, _gh);
    _t.pad_r = _unit * 0.16;
    _t.dead_r = _t.pad_r * 0.35;
    _t.pad_x = _t.pad_r * 1.35;
    _t.pad_y = _gh - _t.pad_r * 1.35;
    _t.btn_r = _unit * 0.095;
    _t.b_x = _gw - _t.btn_r * 1.5;
    _t.b_y = _gh - _t.btn_r * 2.9;
    _t.a_x = _t.b_x - _t.btn_r * 2.3;
    _t.a_y = _gh - _t.btn_r * 1.5;
    _t.pausa_r = _unit * 0.045;
    _t.pausa_x = _gw - _t.pausa_r * 1.6;
    _t.pausa_y = _t.pausa_r * 1.6;
    _t.c_x = _t.a_x;
    _t.c_y = _t.a_y - _t.btn_r * 2.6;
    _t.ex_x = _t.a_x - _t.btn_r * 2.3;
    _t.ex_y = _t.b_y;
}

function mf_touch_step(_t, _usar) {
    _t.pausa_prev = _t.pausa_down;
    _t.a_down = false;
    _t.c_down = false;
    _t.b_down = false;
    _t.ex_down = false;
    _t.pausa_down = false;
    _t.pad_h = 0;
    _t.pad_v = 0;
    _t.stick_x = 0;
    _t.stick_y = 0;
    _t.pausa_pressed = false;
    if (!_t.activo || !_usar) return;
    var _px = 0;
    var _py = 0;
    var _pad = false;
    for (var i = 0; i < 5; i += 1) {
        if (!device_mouse_check_button(i, mb_left)) continue;
        var _mx = device_mouse_x_to_gui(i);
        var _my = device_mouse_y_to_gui(i);
        if (point_distance(_mx, _my, _t.pausa_x, _t.pausa_y) <= _t.pausa_r * 1.4) { _t.pausa_down = true; continue; }
        if (point_distance(_mx, _my, _t.b_x, _t.b_y) <= _t.btn_r * 1.2) { _t.b_down = true; continue; }
        if (point_distance(_mx, _my, _t.a_x, _t.a_y) <= _t.btn_r * 1.2) { _t.a_down = true; continue; }
        if (point_distance(_mx, _my, _t.c_x, _t.c_y) <= _t.btn_r * 1.2) { _t.c_down = true; continue; }
        if (point_distance(_mx, _my, _t.ex_x, _t.ex_y) <= _t.btn_r * 1.2) { _t.ex_down = true; continue; }
        if (!_pad && _mx < 640) {
            _pad = true;
            _px = _mx;
            _py = _my;
        }
    }
    if (_pad) {
        var _dx = _px - _t.pad_x;
        var _dy = _py - _t.pad_y;
        var _dist = point_distance(0, 0, _dx, _dy);
        var _ang = point_direction(0, 0, _dx, _dy);
        var _cl = min(_dist, _t.pad_r);
        _t.stick_x = lengthdir_x(_cl, _ang);
        _t.stick_y = lengthdir_y(_cl, _ang);
        if (_dist > _t.dead_r) {
            var _snap = round(_ang / 45) * 45;
            _t.pad_h = sign(round(lengthdir_x(1, _snap)));
            _t.pad_v = sign(round(lengthdir_y(1, _snap)));
        }
    }
    _t.pausa_pressed = _t.pausa_down && !_t.pausa_prev;
}

function mf_touch_bits(_t) {
    var _i = 0;
    if (_t.pad_h < 0) _i |= FG_IN_L;
    if (_t.pad_h > 0) _i |= FG_IN_R;
    if (_t.pad_v < 0) _i |= FG_IN_U;
    if (_t.pad_v > 0) _i |= FG_IN_D;
    if (_t.a_down || _t.ex_down) _i |= FG_IN_LP;
    if (_t.c_down || _t.ex_down) _i |= FG_IN_MP;
    if (_t.b_down) _i |= FG_IN_HP;
    return _i;
}

function mf_touch_btn(_x, _y, _r, _col, _txt, _on, _idle, _live, _scale) {
    draw_set_alpha(_on ? _live : _idle);
    draw_set_color(_on ? _col : c_black);
    draw_circle(_x, _y, _r, false);
    draw_set_alpha(_on ? 1 : 0.8);
    draw_set_color(_col);
    for (var _k = 0; _k < 4; _k++) draw_circle(_x, _y, _r - _k, true);
    draw_set_alpha(_on ? 1 : 0.92);
    draw_set_color(c_white);
    draw_text_transformed(_x, _y, _txt, _scale, _scale, 0);
}

function mf_touch_draw(_t) {
    if (!_t.activo) return;
    var _idle = 0.35;
    var _live = 0.6;
    var _acc = make_colour_rgb(255, 176, 32);
    var _dark = make_colour_rgb(12, 14, 22);
    draw_set_circle_precision(32);
    draw_set_font(fnt_menu);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_alpha(_idle);
    draw_set_color(_dark);
    draw_circle(_t.pad_x, _t.pad_y, _t.pad_r, false);
    draw_set_alpha(0.8);
    draw_set_color(_acc);
    for (var _k = 0; _k < 4; _k++) draw_circle(_t.pad_x, _t.pad_y, _t.pad_r - _k, true);
    draw_set_alpha(0.14);
    draw_set_color(c_white);
    draw_circle(_t.pad_x, _t.pad_y, _t.pad_r * 0.35, true);
    for (var _a = 0; _a < 360; _a += 90) {
        mf_tr_arrow(_t.pad_x + lengthdir_x(_t.pad_r * 0.78, _a), _t.pad_y + lengthdir_y(_t.pad_r * 0.78, _a), _a, 0.65, _t.pad_r * 0.1);
    }
    var _moving = (_t.pad_h != 0 || _t.pad_v != 0);
    draw_set_alpha(_moving ? 0.9 : 0.55);
    draw_set_color(_acc);
    draw_circle(_t.pad_x + _t.stick_x, _t.pad_y + _t.stick_y, _t.pad_r * 0.4, false);
    draw_set_alpha(1);
    draw_set_color(_dark);
    for (var _k2 = 0; _k2 < 3; _k2++) draw_circle(_t.pad_x + _t.stick_x, _t.pad_y + _t.stick_y, (_t.pad_r * 0.4) - _k2, true);
    draw_set_font(fnt_menu);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    mf_touch_btn(_t.a_x, _t.a_y, _t.btn_r, make_colour_rgb(50, 190, 90), "A", _t.a_down, _idle, _live, 1);
    mf_touch_btn(_t.c_x, _t.c_y, _t.btn_r, make_colour_rgb(60, 130, 230), "C", _t.c_down, _idle, _live, 1);
    mf_touch_btn(_t.b_x, _t.b_y, _t.btn_r, make_colour_rgb(160, 80, 220), "B", _t.b_down, _idle, _live, 1);
    mf_touch_btn(_t.ex_x, _t.ex_y, _t.btn_r, _acc, "EX", _t.ex_down, _idle, _live + 0.15, 0.8);
    draw_set_alpha(_t.pausa_down ? _live : _idle);
    draw_set_color(_t.pausa_down ? _acc : _dark);
    draw_circle(_t.pausa_x, _t.pausa_y, _t.pausa_r, false);
    draw_set_alpha(0.85);
    draw_set_color(c_white);
    for (var _k3 = 0; _k3 < 3; _k3++) draw_circle(_t.pausa_x, _t.pausa_y, _t.pausa_r - _k3, true);
    draw_set_alpha(0.95);
    draw_rectangle(_t.pausa_x - _t.pausa_r * 0.28, _t.pausa_y - _t.pausa_r * 0.35, _t.pausa_x - _t.pausa_r * 0.10, _t.pausa_y + _t.pausa_r * 0.35, false);
    draw_rectangle(_t.pausa_x + _t.pausa_r * 0.10, _t.pausa_y - _t.pausa_r * 0.35, _t.pausa_x + _t.pausa_r * 0.28, _t.pausa_y + _t.pausa_r * 0.35, false);
    draw_set_font(-1);
    draw_set_alpha(1);
    draw_set_color(c_white);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}

function mf_atras_movil() {
    return (os_type == os_android) && keyboard_check_pressed(vk_backspace);
}
