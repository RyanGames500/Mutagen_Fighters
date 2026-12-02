function fg_sonidos_config() {
    if (!variable_global_exists("fg_snd_cfg")) {
        global.fg_snd_cfg = {
            aire_debil  : snd_whoosh_light,
            aire_medio  : snd_whoosh_medium,
            aire_fuerte : snd_whoosh_heavy,
            golpe_debil : [snd_hit_light, snd_hit_light_2, snd_hit_light_3],
            golpe_fuerte: [snd_hit_heavy, snd_hit_heavy_2, snd_hit_heavy_3],
            bloqueo     : snd_block,
            caida       : [snd_hit_floor1, snd_hit_floor2],
            ronda_final : snd_round_final,
            combos      : [snd_super_combo, snd_ultra_combo, snd_mega_combo],
            pelea       : snd_fight,
            rondas      : [snd_round_1, snd_round_2, snd_round_3, snd_round_4, snd_round_5]
        };
    }
    return global.fg_snd_cfg;
}

function fg_sonidos_nuevo() {
    return { listo : false, atk : [0, 0], hitl : [0, 0], hith : [0, 0], blk : [0, 0], kd : [0, 0], ronda : -1, pelea : -1, combo : [0, 0] };
}

function fg_sonar(_snd) {
    audio_play_sound(_snd, 10, false, mf_aj().efectos / 10);
}

function fg_sonidos(_s, _m) {
    var _c = fg_sonidos_config();
    if (!_m.listo) {
        for (var j = 0; j < 2; j += 1) {
            var _q = _s.pl[j];
            _m.atk[j] = _q.sn_atk; _m.hitl[j] = _q.sn_hitl; _m.hith[j] = _q.sn_hith;
            _m.blk[j] = _q.sn_blk; _m.kd[j] = _q.sn_kd;
        }
        _m.listo = true;
    }
    for (var i = 0; i < 2; i += 1) {
        var _p = _s.pl[i];
        if (_p.sn_atk > _m.atk[i]) {
            var _w = _c.aire_fuerte;
            if (_p.mv == FG_MV_JAB || _p.mv == FG_MV_LOW || _p.mv == FG_MV_JAB2 || _p.mv == FG_MV_FWDL) _w = _c.aire_debil;
            else if (_p.mv == FG_MV_MED || _p.mv == FG_MV_JMP || _p.mv == FG_MV_LOWM || _p.mv == FG_MV_JMPM || _p.mv == FG_MV_FWDM || _p.mv == FG_MV_BACKM) _w = _c.aire_medio;
            fg_sonar(_w);
        }
        if (_p.sn_hitl > _m.hitl[i]) fg_sonar(_c.golpe_debil[_p.sn_hitl mod 3]);
        if (_p.sn_hith > _m.hith[i]) fg_sonar(_c.golpe_fuerte[_p.sn_hith mod 3]);
        if (_p.sn_blk > _m.blk[i]) fg_sonar(_c.bloqueo);
        if (_p.sn_kd > _m.kd[i]) fg_sonar(_c.caida[_p.sn_kd mod 2]);
        if (_p.combo < 2 && _m.combo[i] >= 5) {
            var _cv = (_m.combo[i] >= 10) ? 2 : ((_m.combo[i] >= 7) ? 1 : 0);
            fg_sonar(_c.combos[_cv]);
        }
        _m.combo[i] = _p.combo;
        _m.atk[i] = _p.sn_atk; _m.hitl[i] = _p.sn_hitl; _m.hith[i] = _p.sn_hith;
        _m.blk[i] = _p.sn_blk; _m.kd[i] = _p.sn_kd;
    }
    if (_s.phase == FG_PH_INTRO && _s.cine <= 0) {
        var _key = _s.partida * 100 + _s.round;
        if (_m.ronda != _key && _s.ph_t < 50) {
            _m.ronda = _key;
            if (_s.wins0 == FG_WINS - 1 && _s.wins1 == FG_WINS - 1) fg_sonar(_c.ronda_final);
            else fg_sonar(_c.rondas[min(_s.round, array_length(_c.rondas)) - 1]);
        }
        if (_m.pelea != _key && _s.ph_t >= 55) {
            _m.pelea = _key;
            _m.ronda = _key;
            fg_sonar(_c.pelea);
        }
    }
}
