#macro FG_SC 4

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
        case FG_ST_THROWN:  return [_sp.agarrado, (_o.mv_t < 12) ? 0 : 1];
        case FG_ST_WIN:     return [_sp.victoria, min(sprite_get_number(_sp.victoria) - 1, _t div 6)];
        case FG_ST_ATK:
            if (_p.mv < 0) return [_sp.idle, 0];
            var _a = _c.anim[_p.mv];
            var _m = _c.mv[_p.mv];
            var _mt = _p.mv_t;
            if (_p.mv == FG_MV_THROWHIT) {
                var _na = sprite_get_number(_sp.agarre);
                return [_sp.agarre, min(_na - 1, (_mt * _na) div max(1, fg_mv_total(_p, FG_MV_THROWHIT)))];
            }
            if (_mt < _m.st) return [_a.spr, fg_pick(_a.a, _mt, _m.st)];
            if (_mt < _m.st + _m.ac) return [_a.spr, fg_pick(_a.b, _mt - _m.st, _m.ac)];
            return [_a.spr, fg_pick(_a.c, _mt - _m.st - _m.ac, _m.rc)];
    }
    return [_sp.idle, 0];
}

function fg_sx(_x) { return _x / FG_SUB - global.fg_cam_x; }
function fg_sy(_h) { return FG_FLOOR - _h / FG_SUB + global.fg_cam_y; }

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

function fg_draw_fighter(_s, _i) {
    var _p = _s.pl[_i];
    var _o = _s.pl[1 - _i];
    var _an = fg_anim(_s, _p, _o);
    var _spr = _an[0];
    var _img = _an[1];
    var _x = fg_sx(_p.x);
    var _feet = fg_sy(_p.h);
    if (_s.stop > 0 && (_p.st == FG_ST_HIT || _p.st == FG_ST_BLOCK || _p.st == FG_ST_AIRHIT)) {
        _x += ((_s.frame mod 2) == 0) ? 3 : -3;
    }
    var _sh = clamp(1 - (_p.h / FG_SUB) / 400, 0.4, 1);
    draw_sprite_ext(spr_player_shadow, 0, _x, fg_sy(0) - 4, FG_SC * _sh, FG_SC * _sh, 0, c_white, 0.6);
    var _yoff = (sprite_get_bbox_bottom(_spr) + 1 - sprite_get_yoffset(_spr)) * FG_SC;
    var _col = (_i == 0) ? c_white : make_colour_rgb(255, 190, 170);
    draw_sprite_ext(_spr, _img, _x, _feet - _yoff, FG_SC * _p.face, FG_SC, 0, _col, 1);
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
    fg_draw_stage();
    var _back = (_s.pl[0].st == FG_ST_ATK) ? 1 : 0;
    fg_draw_fighter(_s, _back);
    fg_draw_fighter(_s, 1 - _back);
    for (var i = 0; i < 2; i += 1) {
        var _p = _s.pl[i];
        if (_p.pj_on == 1) {
            var _psp = fg_ch(_p).spr.proyectil;
            draw_sprite_ext(_psp, (_p.pj_t div 3) mod sprite_get_number(_psp), fg_sx(_p.pj_x), fg_sy(_p.pj_h),
                FG_SC * sign(_p.pj_vx), FG_SC, 0, c_white, 1);
        }
    }
    for (var j = 0; j < 2; j += 1) {
        var _d = _s.pl[j];
        var _a = _s.pl[1 - j];
        var _hit = (_d.st == FG_ST_HIT || _d.st == FG_ST_AIRHIT || _d.st == FG_ST_BLOCK);
        if (_hit && _d.st_t <= 7) {
            var _dir = (_a.x > _d.x) ? 1 : -1;
            fg_draw_spark(fg_sx(_d.x) + _dir * 24, fg_sy(_d.h) - 120, _d.st == FG_ST_BLOCK, _d.st_t);
        }
    }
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
        var _w = _c.ancho;
        var _top = fg_hurt_top(_p);
        draw_set_alpha(0.35);
        draw_set_colour(fg_can_be_hit(_p) ? make_colour_rgb(60, 140, 255) : c_white);
        draw_rectangle(_x - _w, fg_sy(_p.h + _top * FG_SUB), _x + _w, fg_sy(_p.h), false);
        if (fg_is_active(_p)) {
            var _m = fg_mvd(_p, _p.mv);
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
            var _r = _c.pj_radio;
            draw_set_colour(c_red);
            draw_rectangle(fg_sx(_p.pj_x) - _r, fg_sy(_p.pj_h) - _r, fg_sx(_p.pj_x) + _r, fg_sy(_p.pj_h) + _r, false);
        }
        draw_set_colour(c_lime);
        draw_rectangle(_x - FG_PUSHW, fg_sy(_p.h) - 6, _x + FG_PUSHW, fg_sy(_p.h), false);
        draw_set_alpha(1);
        if (_p.st == FG_ST_ATK && _p.mv >= 0) {
            var _md = fg_mvd(_p, _p.mv);
            var _fase = "RECUP";
            if (_p.mv_t < _md.st) _fase = "ARRANQUE";
            else if (_p.mv_t < _md.st + _md.ac) _fase = "ACTIVO";
            draw_set_halign(fa_center);
            fg_text(_x, fg_sy(_p.h + (_top + 40) * FG_SUB), _fase + " " + string(_p.mv_t), 1.2, c_yellow);
            draw_set_halign(fa_left);
        }
    }
    draw_set_colour(c_white);
}
