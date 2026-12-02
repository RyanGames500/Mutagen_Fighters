if (aviso_t > 0) aviso_t -= 1;
touch_vis = touch.activo && (estado == "local" || estado == "cpu" || estado == "training" || estado == "online") && !pausa && !olm.open && !trn.ml;
mf_touch_step(touch, touch_vis);
fg_gamdato_tick();
if (keyboard_check_pressed(ord("H"))) ver_debug = !ver_debug;
if (keyboard_check_pressed(vk_f1)) ver_cajas = !ver_cajas;

if (estado == "menu") {
    var _hk = (menu.estado != "nombre");
    if (_hk && keyboard_check_pressed(ord("1"))) iniciar_local(false);
    else if (_hk && keyboard_check_pressed(ord("2"))) iniciar_local(true);
    else if (_hk && keyboard_check_pressed(ord("3"))) iniciar_online(true);
    else if (_hk && keyboard_check_pressed(ord("4"))) iniciar_online(false);
    else if (_hk && keyboard_check_pressed(ord("5"))) pedir_id = get_string_async("IP del host:", ip_host);
    else if (_hk && keyboard_check_pressed(ord("6"))) iniciar_synctest();
    else if (_hk && keyboard_check_pressed(ord("7"))) iniciar_gamdato();
    else if (_hk && keyboard_check_pressed(ord("8"))) iniciar_repeticion();
    else if (_hk && keyboard_check_pressed(ord("9"))) iniciar_espectador();
    else {
        var _acc = mf_menu_step(menu, ip_host);
        switch (_acc) {
            case "local":      iniciar_local(false); break;
            case "cpu":        iniciar_local(true); break;
            case "host":       iniciar_online(true); break;
            case "join":       iniciar_online(false); break;
            case "ip":         pedir_id = get_string_async("IP del host:", ip_host); break;
            case "gamdato":    iniciar_gamdato(); break;
            case "repeticion": iniciar_repeticion(menu.rep_archivo); break;
            case "mirar":      iniciar_espectador(); break;
            case "training":   iniciar_training(); break;
            case "salir":      game_end(); break;
        }
    }
    exit;
}

if ((estado == "local" || estado == "cpu" || estado == "training") && !is_undefined(st) && st.phase != FG_PH_SELECT && st.over == 0) {
    if (pausa) {
        var _pa = mf_pausa_step(pmenu, trn, st, estado == "training");
        switch (_pa) {
            case "resume":
                pausa = false;
                clock.reset();
            break;
            case "rec":
                mf_tr_rec(st, trn, (trn.rec_st + 1) mod 3);
                hud = mf_hud_nuevo();
            break;
            case "hitbox":
                ver_cajas = !ver_cajas;
            break;
            case "reset":
                mf_tr_reset(st, trn);
                hud = mf_hud_nuevo();
                pausa = false;
                clock.reset();
            break;
            case "exit":
                terminar();
                estado = "menu";
            break;
        }
        exit;
    }
    if (trn.ml) {
        mf_tr_ml_step(trn);
        if (!trn.ml) clock.reset();
        exit;
    }
    if (mf_pausa_abrir_tecla() || touch.pausa_pressed) {
        pausa = true;
        pmenu.idx = 0;
        exit;
    }
}

var _olm_uso = false;
if (estado == "online" && !is_undefined(sesion) && sesion.estado == "jugando" && is_struct(sesion.state) && sesion.state.phase != FG_PH_SELECT && sesion.state.over == 0 && fin_t == 0) {
    if (olm.open) {
        _olm_uso = true;
        if (mf_olm_step(olm, trn, sesion.state.pl[yo].ch) == "leave") {
            terminar();
            estado = "menu";
            avisar("MATCH LEFT - You forfeited the match");
            exit;
        }
    } else if (mf_olm_tecla() || mf_atras_movil() || touch.pausa_pressed) {
        _olm_uso = true;
        mf_olm_abrir(olm);
    }
} else if (olm.open) {
    olm.open = false;
    trn.ml = false;
}

if ((keyboard_check_pressed(vk_escape) || mf_atras_movil() || (touch.pausa_pressed && (estado == "local" || estado == "cpu" || estado == "training"))) && !_olm_uso) {
    terminar();
    estado = "menu";
    exit;
}

if (estado == "buscando") {
    if (variable_global_exists("fg_gmda_error") && global.fg_gmda_error != "") {
        var _err = global.fg_gmda_error;
        global.fg_gmda_error = "";
        terminar();
        estado = "menu";
        avisar(_err);
        exit;
}
    if (mf_buscar_click(mmv)) {
        terminar();
        estado = "menu";
        avisar("Search cancelled");
        exit;
    }
    var _mm = gmda_matchmakingState();
    switch (gm_fase) {
        case "sesion":
            gm_msg = "Connecting to server";
            if (gmda_isSessionActive()) {
                if (gm_nombre == 0) {
                    gm_nombre = 2;
                    if (gmda_getPlayername() != mf_aj().nombre) {
                        gm_nombre_viejo = gmda_getPlayername();
                        if (gmda_setNewname(mf_aj().nombre) == 1) { gm_nombre = 1; gm_nombre_t = current_time; }
                    }
                }
                if (gm_nombre == 1) {
                    if (gmda_getPlayername() != gm_nombre_viejo || current_time - gm_nombre_t > 3000) gm_nombre = 2;
                    else break;
                }
                if (fg_gamdato_unirse()) { gm_fase = "cola"; gm_t = current_time; gm_busca_t = current_time; gm_msg = "Searching for players"; }
            } else if (current_time - gm_t > 20000) {
                terminar();
                avisar("No se pudo conectar con Gamdato");
                estado = "menu";
            }
        break;
        case "reintentar":
            if (_mm.ticket_id == "" && !_mm.in_queue && !_mm.found) {
                gm_fase = "sesion";
                gm_t = current_time;
            } else if (current_time - gm_t > 8000) {
                terminar();
                avisar("No se pudo volver a la cola");
                estado = "menu";
            }
        break;
        case "cola":
            if (gmda_matchmakingTakeCancelled()) { gamdato_reintentar("The match was not accepted. Back to the queue"); break; }
            if (_mm.found && _mm.all_ready) {
                var _ops = mf_mmv(_mm, "opponents", []);
                gm_rival = "RIVAL";
                if (array_length(_ops) > 0) {
                    var _o = _ops[0];
                    gm_rival = (variable_struct_exists(_o, "player_name") && string(_o.player_name) != "") ? string(_o.player_name) : string(_o.player_id);
                }
                gm_msg = "Opponent found! Connecting...";
                gm_fase = "encontrado";
                gm_t = current_time;
                break;
            }
            if (_mm.found) {
                gm_msg = _mm.confirmed ? "Waiting for the other players" : "Accept the match";
                if (mf_mmv(_mm, "confirm_ms_left", 1) <= 0) { gamdato_reintentar("Nobody else accepted. Back to the queue"); break; }
            } else if (_mm.in_queue) gm_msg = "Searching for players";
            if (_mm.server_ms_ago > 15000) {
                terminar();
                avisar("Se perdio el contacto con Gamdato");
                estado = "menu";
            }
        break;
        case "encontrado":
            if (gmda_matchmakingTakeCancelled()) { gamdato_reintentar("The match was not accepted. Back to the queue"); break; }
            if (current_time - gm_t >= 1500) gamdato_conectar(_mm);
        break;
    }
    exit;
}

if (!is_undefined(sesion) && sesion.estado == "desconectado" && !log_corte) {
    log_corte = true;
    show_debug_message("[PELEA] CORTE: " + sesion.msg + " | segundos=" + string((current_time - t_inicio) div 1000)
        + " | gamdato=" + string(gm_online) + " | fase=" + (is_struct(sesion.state) ? string(sesion.state.phase) : "-") + " | frame=" + string(sesion.frame));
}

if (gm_online && !is_undefined(sesion)) {
    if (!gm_partida && sesion.estado != "conectando" && sesion.estado != "desconectado") {
        gm_partida = true;
        gmda_matchmakingMatchStarted();
        global._gmda_mm_bind_enabled = true;
    }
    if (sesion.estado == "conectando" && fin_t == 0 && mf_buscar_click(mmv)) {
        terminar();
        estado = "menu";
        avisar("Search cancelled");
        exit;
    }
    if (sesion.estado == "conectando" && current_time - gm_t > 20000) {
        gamdato_reintentar("Could not connect. Back to the queue");
        exit;
    }
}

if ((estado == "local" || estado == "cpu") && !is_undefined(st) && st.over == 1 && st.ph_t >= FG_OVER_WAIT + 60) {
    iniciar_local(estado == "cpu");
    exit;
}
if (estado == "training" && !is_undefined(st) && st.phase != FG_PH_SELECT) {
    if (keyboard_check_pressed(vk_f2)) {
        mf_tr_reset(st, trn);
        hud = mf_hud_nuevo();
    }
    if (keyboard_check_pressed(vk_f3)) {
        trn.dummy = (trn.dummy + 1) mod array_length(mf_tr_nombres());
        trn.inp[1] = [];
    }
    if (keyboard_check_pressed(vk_f4)) {
        mf_tr_rec(st, trn, (trn.rec_st == 1) ? 0 : 1);
        hud = mf_hud_nuevo();
    }
    if (keyboard_check_pressed(vk_f5)) {
        mf_tr_rec(st, trn, (trn.rec_st == 2) ? 0 : 2);
        hud = mf_hud_nuevo();
    }
    if (keyboard_check_pressed(vk_f6) && trn.rec_st != 1) {
        mf_tr_ml_abrir(trn, st);
        exit;
    }
}
if (estado == "synctest" && keyboard_check_pressed(ord("R"))) {
    iniciar_synctest();
    exit;
}
if (estado == "online" && !is_undefined(sesion) && keyboard_check_pressed(vk_f9)) sesion.inject_bug();
if (estado == "repeticion" && keyboard_check_pressed(vk_enter)) {
    rep_k = 0;
    st = fg_state_new(rep.seed, 2);
    sonidos = fg_sonidos_nuevo();
}
if (estado == "online" && !is_undefined(sesion)) {
    var _cambio = false;
    if (keyboard_check_pressed(vk_f5)) { red_lag = (red_lag >= 200) ? 0 : red_lag + 20; _cambio = true; }
    if (keyboard_check_pressed(vk_f6)) { red_var = (red_var >= 60) ? 0 : red_var + 10; _cambio = true; }
    if (keyboard_check_pressed(vk_f7)) { red_perdida = (red_perdida >= 20) ? 0 : red_perdida + 2; _cambio = true; }
    if (keyboard_check_pressed(vk_f8)) { red_lag = 0; red_var = 0; red_perdida = 0; _cambio = true; }
    if (_cambio) {
        sesion.transport.link.lag_ms = red_lag;
        sesion.transport.link.jitter_ms = red_var;
        sesion.transport.link.loss_pct = red_perdida;
    }
}

if (estado == "espectador") {
    mirador.update();
    if (is_undefined(st) && mirador.seed >= 0 && array_length(mirador.entradas) > 0) {
        st = fg_state_new(mirador.seed, 2);
        rep = { v : fg_version(), seed : mirador.seed, entradas : mirador.entradas };
        rep_k = 0;
        sonidos = fg_sonidos_nuevo();
    }
    if (!is_undefined(st)) {
        var _meta = array_length(rep.entradas) - RB_SPEC_RETRASO;
        if (_meta - rep_k > 120) esp_cargando = true;
        if (esp_cargando) {
            var _n2 = 0;
            while (rep_k < _meta && _n2 < 3000) {
                var _e3 = rep.entradas[rep_k];
                fg_step(st, [_e3 & 255, (_e3 >> 8) & 255]);
                rep_k += 1;
                _n2 += 1;
            }
            sonidos = fg_sonidos_nuevo();
            if (mirador.al_dia && rep_k >= _meta) esp_cargando = false;
        }
    }
    if (fin_t == 0) {
        if (mirador.rechazo == 1) fin_msg = "El host tiene otra version del juego";
        else if (mirador.rechazo == 2) fin_msg = "Ya hay " + string(RB_SPEC_MAX) + " personas mirando esa partida";
        else if (mirador.ultimo == 0 && current_time - t_inicio > 10000) fin_msg = "No hay ninguna partida en " + ip_host;
        else if (mirador.ultimo > 0 && current_time - mirador.ultimo > 5000) fin_msg = "Se perdio la conexion con el host";
        else if (mirador.terminado && (is_undefined(rep) || rep_k >= array_length(rep.entradas))) {
            if (mirador.fin_motivo == 2 && mirador.fin_ganador <= 1) {
                esp_ganador = mirador.fin_ganador;
                fin_msg = "J" + string(2 - esp_ganador) + " ABANDONO LA PARTIDA";
            } else if (mirador.fin_motivo == 3) fin_msg = "Se perdio la conexion entre los jugadores";
            else fin_msg = "Los jugadores salieron de la partida";
        }
        if (fin_msg != "") fin_t = current_time;
    }
    if (fin_t > 0 && current_time - fin_t > 3000) {
        var _fe = fin_msg;
        terminar();
        estado = "menu";
        avisar(_fe);
        exit;
    }
}

fg_pads_asignar();
var _k0 = fg_keys(0) | fg_pad_jugador(0) | (touch_vis ? mf_touch_bits(touch) : 0);
var _k1 = fg_keys(1) | fg_pad_jugador(1);
var _ticks = clock.ticks();
repeat (_ticks) {
    switch (estado) {
        case "local":
            var _l0 = fg_clean(_k0);
            var _l1 = fg_clean(_k1);
            fg_step(st, [_l0, _l1]);
            if (!is_undefined(rep)) array_push(rep.entradas, _l0 | (_l1 << 8));
        break;
        case "cpu":
            var _c0 = fg_clean(_k0 | _k1);
            var _c1 = fg_bot_input(st, 1);
            fg_step(st, [_c0, _c1]);
            if (!is_undefined(rep)) array_push(rep.entradas, _c0 | (_c1 << 8));
        break;
        case "training":
            mf_tr_step(st, trn, mf_tr_entradas(st, trn, _k0, _k1));
        break;
        case "repeticion":
            var _vel = keyboard_check(vk_space) ? 4 : 1;
            repeat (_vel) {
                if (rep_k < array_length(rep.entradas)) {
                    var _e = rep.entradas[rep_k];
                    fg_step(st, [_e & 255, (_e >> 8) & 255]);
                    rep_k += 1;
                }
            }
        break;
        case "espectador":
            if (!is_undefined(st) && !esp_cargando) {
                var _hay = array_length(rep.entradas);
                var _lim = mirador.terminado ? _hay : _hay - RB_SPEC_RETRASO;
                var _falta = _lim - rep_k;
                var _v2 = 1;
                if (_falta > 60 || keyboard_check(vk_space)) _v2 = 8;
                else if (_falta > 6) _v2 = 2;
                repeat (_v2) {
                    if (rep_k < _lim) {
                        var _e2 = rep.entradas[rep_k];
                        fg_step(st, [_e2 & 255, (_e2 >> 8) & 255]);
                        rep_k += 1;
                    }
                }
            }
        break;
        case "synctest":
            var _ss = synctest.state;
            synctest.update([fg_clean(_k0 | _k1), fg_bot_input(_ss, 1)]);
        break;
        case "online":
            sesion.update(olm.open ? 0 : fg_clean(_k0 | _k1));
        break;
    }
}

if (estado == "repeticion" && !is_undefined(st) && st.phase == FG_PH_SELECT) {
    while (rep_k < array_length(rep.entradas) && st.phase == FG_PH_SELECT) {
        var _es = rep.entradas[rep_k];
        fg_step(st, [_es & 255, (_es >> 8) & 255]);
        rep_k += 1;
    }
    sonidos = fg_sonidos_nuevo();
}

if (estado == "online" && !is_undefined(sesion) && sesion.estado == "jugando") {
    if (is_undefined(rep)) rep_empezar(sesion.seed);
    var _hasta = min(sesion.last_conf[0], sesion.last_conf[1], sesion.frame - 1);
    while (rep_next <= _hasta) {
        var _ix = rep_next mod RB_RING;
        if (sesion.in_frame[0][_ix] != rep_next || sesion.in_frame[1][_ix] != rep_next) break;
        array_push(rep.entradas, sesion.in_val[0][_ix] | (sesion.in_val[1][_ix] << 8));
        rep_next += 1;
    }
    ping_suma += sesion.rtt_ms;
    ping_n += 1;
    ping_max = max(ping_max, sesion.rtt_ms);
}

if (!is_undefined(espec)) {
    var _jug = (estado == "online" && !is_undefined(rep));
    espec.update(_jug ? rep.seed : 0, _jug ? rep.entradas : [], _jug);
    if (!is_undefined(sesion) && sesion.estado == "jugando" && current_time - info_t >= 500) {
        info_t = current_time;
        sesion.send_info(espec.cuantos());
    }
}

if (estado == "online" && !is_undefined(sesion)) {
    if (fin_t == 0 && (sesion.estado == "desconectado" || sesion.desync_frame >= 0)) {
        fin_t = current_time;
        if (sesion.desync_frame >= 0) fin_msg = "Se perdio la sincronizacion con el rival (se guardo un reporte)";
        else if (sesion.version_mala) fin_msg = "El otro jugador tiene otra version del juego";
        else {
            var _salio = string_pos("se salio", sesion.msg) > 0;
            var _ps = sesion.state;
            if (is_struct(_ps) && _ps.phase != FG_PH_SELECT && _ps.phase != FG_PH_OVER) {
                gano_abandono = true;
                fin_msg = "EL RIVAL ABANDONO LA PARTIDA";
                fg_on_abandono({ yo : yo, rival : 1 - yo, motivo : _salio ? "salio" : "conexion", frame : sesion.frame, segundos : (current_time - t_inicio) div 1000, gamdato : gm_online });
            } else fin_msg = _salio ? "El rival salio de la partida" : "Se perdio la conexion con el rival";
        }
        if (!is_undefined(espec)) {
            if (gano_abandono) espec.fin(2, yo);
            else if (sesion.desync_frame >= 0 || sesion.version_mala) espec.fin(3, 255);
            else espec.fin(1, 255);
        }
    }
    if (fin_t > 0 && current_time - fin_t > 5000) {
        var _fm = gano_abandono ? "GANASTE POR ABANDONO - el rival abandono la partida" : fin_msg;
        terminar();
        estado = "menu";
        avisar(_fm);
        exit;
    }
}

var _vis = undefined;
if (estado == "local" || estado == "cpu" || estado == "training" || estado == "repeticion" || (estado == "espectador" && !esp_cargando)) _vis = st;
else if (estado == "synctest" && !is_undefined(synctest)) _vis = synctest.state;
else if (estado == "online" && !is_undefined(sesion) && sesion.estado == "jugando") _vis = sesion.state;
if (!is_undefined(_vis)) fg_sonidos(_vis, sonidos);
