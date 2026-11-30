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
        draw_meter_bar(_bx, _my, _mbw, _mbh, _pad, 0, 300, _dir);
        draw_set_font(fnt_menu);
        draw_set_valign(fa_top);
        var _nx = (i == 0) ? (_bx - _bw) : (_bx + _bw);
        draw_set_halign((i == 0) ? fa_left : fa_right);
        draw_set_color(c_black);
        draw_text(_nx + 2, _ny + 2, _names[i]);
        draw_text(_nx - 2, _ny + 2, _names[i]);
        draw_set_color(c_white);
        draw_text(_nx, _ny, _names[i]);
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

function mf_menu_nuevo() {
    return { estado : "main", idx : 0, slide : array_create(24, 0), last : "", trans : 1,
             notice : "", notice_t : 0, rects : [], px : -1, py : -1 };
}

function mf_menu_lista(_m, _ip) {
    if (_m.estado == "online") return ["QUICK PLAY", "SALA PRIVADA", "BACK"];
    if (_m.estado == "sala") return ["HOST MATCH", "JOIN: " + _ip, "SET IP", "SPECTATE MATCH", "BACK"];
    return ["LOCAL VS", "ARCADE", "SURVIVAL", "ONLINE MATCHMAKING", "REPLAYS", "SETTINGS", "TRAINING", "EXIT"];
}

function mf_menu_desc(_name) {
    if (string_pos("JOIN: ", _name) == 1) return "Join a friend's match\nwith the IP of the host.";
    switch (_name) {
        case "LOCAL VS":           return "1v1 on the same machine.";
        case "ARCADE":             return "Fight the CPU all the way to the final boss.";
        case "SURVIVAL":           return "How far can you go?";
        case "ONLINE MATCHMAKING": return "Find a rival or play a private room.\nRollback netcode.";
        case "REPLAYS":            return "Watch your last fight again.";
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

function mf_menu_ir(_m, _estado) {
    _m.estado = _estado;
    _m.idx = 0;
    for (var i = 0; i < 24; i += 1) _m.slide[i] = 0;
}

function mf_menu_aviso(_m, _txt) {
    _m.notice = _txt;
    _m.notice_t = 180;
}

function mf_menu_step(_m, _ip) {
    if (_m.notice_t > 0) _m.notice_t -= 1;
    var _l = mf_menu_lista(_m, _ip);
    var _n = array_length(_l);
    _m.idx = clamp(_m.idx, 0, _n - 1);
    var _up = keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W"));
    var _dn = keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"));
    var _ok = keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space) || keyboard_check_pressed(ord("J"));
    var _back = keyboard_check_pressed(vk_escape) || keyboard_check_pressed(vk_backspace) || keyboard_check_pressed(ord("K"));
    for (var g = 0; g < gamepad_get_device_count(); g += 1) {
        if (!gamepad_is_connected(g)) continue;
        _up = _up || gamepad_button_check_pressed(g, gp_padu);
        _dn = _dn || gamepad_button_check_pressed(g, gp_padd);
        _ok = _ok || gamepad_button_check_pressed(g, gp_face1) || gamepad_button_check_pressed(g, gp_start);
        _back = _back || gamepad_button_check_pressed(g, gp_face2);
    }
    var _mx = device_mouse_x_to_gui(0);
    var _my = device_mouse_y_to_gui(0);
    var _moved = (_mx != _m.px || _my != _m.py);
    _m.px = _mx;
    _m.py = _my;
    var _click = mouse_check_button_pressed(mb_left);
    if (_moved || _click) {
        for (var h = array_length(_m.rects) - 1; h >= 0; h -= 1) {
            var _r = _m.rects[h];
            if (!point_in_rectangle(_mx, _my, _r.l, _r.t, _r.r, _r.b)) continue;
            if (_r.kind == "item") {
                _m.idx = _r.i;
                if (_click) _ok = true;
            } else if (_r.kind == "back" && _click) {
                _back = true;
            }
            break;
        }
    }
    if (_up) _m.idx = (_m.idx + _n - 1) mod _n;
    if (_dn) _m.idx = (_m.idx + 1) mod _n;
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
        case "REPLAYS":            return "repeticion";
        case "EXIT":               return "salir";
        case "QUICK PLAY":         return "gamdato";
        case "SALA PRIVADA":       mf_menu_ir(_m, "sala"); return "";
        case "HOST MATCH":         return "host";
        case "SET IP":             return "ip";
        case "SPECTATE MATCH":     return "mirar";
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

function mf_draw_menu(_m, _ip) {
    var _gui_w = 1280;
    var _gui_h = 720;
    var _s = 1;
    _m.rects = [];
    if (_m.last != _m.estado) {
        _m.last = _m.estado;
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
    for (var i = 0; i < _n; i++) {
        var _sel = (i == _m.idx);
        var _yy = _y0 + (i * _step);
        var _k = i mod 24;
        _m.slide[_k] += ((_sel ? (70 * _s) : 0) - _m.slide[_k]) * 0.3;
        var _sd = _m.slide[_k];
        var _w = (330 * _s) + (_sd * 1.4);
        var _x = (-40 * _s) + _sd;
        array_push(_m.rects, { kind : "item", i : i, l : 0, t : _yy, r : _x + _w, b : _yy + _sh });
        mf_strip(_x, _yy, _w, _sh, _sl, _sel, _fade);
        draw_set_alpha(_fade);
        draw_set_color(_sel ? MENU_B_INK : MENU_B_TEXT);
        var _txs = (_sel ? 1.3 : 1.1) * _s;
        draw_text_transformed((60 * _s) + _sd, _yy + (_sh * 0.5), _l[i], _txs, _txs, 0);
    }
    var _title = _l[clamp(_m.idx, 0, _n - 1)];
    draw_set_halign(fa_right);
    draw_set_valign(fa_top);
    draw_set_alpha(_fade);
    draw_set_color(MENU_B_ACC);
    draw_text_transformed(_gui_w - (50 * _s), 30 * _s, _title, 1.5 * _s, 1.5 * _s, 0);
    draw_set_color(make_colour_rgb(220, 222, 230));
    draw_text_ext_transformed(_gui_w - (50 * _s), 78 * _s, mf_menu_desc(_title), 22 * _s, 420 * _s, 1.0 * _s, 1.0 * _s, 0);
    draw_set_alpha(1);
    if (_m.estado != "main") {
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
    var _foot = (_m.estado == "main") ? "[UP/DOWN] NAVIGATE | [ENTER] SELECT | MOUSE OK" : "[UP/DOWN] NAVIGATE | [ENTER] CONFIRM | [ESC] BACK";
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

function css_b_fighter(_spr, _frame, _x, _feet, _h, _s, _flip, _col) {
    if (!sprite_exists(_spr)) return;
    var _sc = max(1, round((_h * _s) / sprite_get_height(_spr)));
    var _fr = _frame mod sprite_get_number(_spr);
    var _py = _feet - ((sprite_get_height(_spr) - sprite_get_yoffset(_spr)) * _sc);
    var _sw = (sprite_get_width(_spr) * _sc) * 0.7;
    draw_set_alpha(0.45);
    draw_set_color(c_black);
    draw_ellipse(_x - _sw, _feet - (14 * _s), _x + _sw, _feet + (14 * _s), false);
    draw_set_alpha(1);
    draw_sprite_ext(_spr, _fr, _x, _py, _flip ? -_sc : _sc, _sc, 0, _col, 1);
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
    css_b_fighter(_c1.spr.idle, _fr, _gui_w * 0.17, _feet, 340, _s1, false, c_white);
    css_b_fighter(_c2.spr.idle, _fr, _gui_w * 0.83, _feet, 340, _s1, true, _same ? make_colour_rgb(255, 190, 170) : c_white);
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
    css_b_fighter(_c1.spr.idle, _fr, (_gui_w * 0.2) + _dl + _ox, _feet + _oy, 430, _s1, false, c_white);
    css_b_fighter(_c2.spr.idle, _fr, (_gui_w * 0.8) + _dr + _ox, _feet + _oy, 430, _s1, true, _same ? make_colour_rgb(255, 190, 170) : c_white);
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
        css_b_text(_sx + _sw - (20 * _s1), _sy + (_sh / 2), MF_ESCENARIO, 0.9 * _s1, 0.9 * _s1, c_white, fa_right, _ks);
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
