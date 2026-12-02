draw_set_font(-1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);

if (estado == "menu") {
    mf_draw_menu(menu, ip_host);
    exit;
}

if (estado == "buscando") {
    var _mmf = "searching";
    if (gm_fase == "reintentar") _mmf = "requeue";
    else if (gm_fase == "encontrado") _mmf = "match_found";
    else if (gm_fase == "cola" && fg_gamdato_activo() && gmda_matchmakingState().found) _mmf = "confirm";
    mf_draw_buscar(mmv, _mmf, gm_msg, (current_time - gm_busca_t) div 1000, gm_rival);
    exit;
}

var _s = undefined;
if (estado == "local" || estado == "cpu" || estado == "training" || estado == "repeticion" || (estado == "espectador" && !esp_cargando)) _s = st;
else if (estado == "synctest") _s = synctest.state;
else if (estado == "online" && !is_undefined(sesion) && is_struct(sesion.state) && (sesion.estado == "jugando" || fin_t > 0)) _s = sesion.state;

if (is_undefined(_s) && gm_online && fin_t == 0 && !is_undefined(sesion) && sesion.estado != "desconectado") {
    var _cu = (sesion.estado == "cuenta" || sesion.estado == "jugando");
    var _msg2 = _cu ? "Starting match..." : ((yo == 0) ? "Waiting for opponent to connect..." : "Connecting to host...");
    mf_draw_buscar(mmv, _cu ? "starting" : "connecting", _msg2, 0, gm_rival);
    exit;
}

if (is_undefined(_s)) {
    fg_draw_stage();
    draw_set_halign(fa_center);
    var _t1 = "Conectando a " + ip_host + "...";
    if (yo == 0) _t1 = "Esperando al rival en el puerto " + string(cfg.host_port) + "...";
    if (gm_online) _t1 = "Conectando con el rival...";
    if (!is_undefined(sesion) && sesion.estado == "cuenta") _t1 = "Rival encontrado. Empezando...";
    if (!is_undefined(sesion) && sesion.estado == "desconectado") _t1 = "Se perdio la conexion: " + sesion.msg + " (a los " + string((current_time - t_inicio) div 1000) + " s)";
    if (estado == "espectador") _t1 = (mirador.ultimo == 0) ? "Buscando la partida en " + ip_host + "..." : "Esperando que empiece la pelea...";
    if (estado == "espectador" && esp_cargando) _t1 = "Cargando la pelea en vivo" + string_repeat(".", (current_time div 400) mod 4);
    if (fin_t > 0) _t1 = fin_msg;
    fg_text(640, 320, _t1, 2, c_white);
    fg_text(640, 380, "ESC: volver al menu", 1.2, c_silver);
    draw_set_halign(fa_left);
    exit;
}

if (_s.phase == FG_PH_SELECT && (_s.stage_step == 1 || (_s.stage_step == 2 && _s.ph_t < FG_SEL_PRE))) {
    mf_draw_stage_sel(_s, estado == "online" || estado == "espectador");
} else if (_s.phase == FG_PH_SELECT) {
    mf_draw_select(_s, ["P1", (estado == "cpu" || estado == "training") ? "CPU" : "P2"], css);
} else {
    fg_camara(_s, cam);
    fg_draw_world(_s);
    if (ver_cajas) fg_draw_cajas(_s);
    if (estado == "training") {
        _s.pl[0].hp = trn.hp[0];
        _s.pl[1].hp = trn.hp[1];
    }
    if (fg_intro_activa(_s)) fg_draw_intro_barras(_s);
    else mf_draw_hud(_s, nombres, hud);
    if (estado == "training") {
        _s.pl[0].hp = fg_ch(_s.pl[0]).hp;
        _s.pl[1].hp = fg_ch(_s.pl[1]).hp;
        if (!pausa) mf_tr_draw(trn);
    }
    if (pausa) {
        draw_set_alpha(0.35);
        draw_set_colour(make_colour_rgb(6, 8, 14));
        draw_rectangle(0, 0, 1280, 720, false);
        draw_set_alpha(1);
        mf_pausa_draw(pmenu, trn, estado == "training", ver_cajas);
    }
    if (olm.open && estado == "online") mf_olm_draw(olm, trn);
    draw_set_halign(fa_center);
    if (_s.over == 1 && _s.ph_t >= FG_OVER_WAIT && estado == "online") {
        var _ry = [_s.pl[0].ok, _s.pl[1].ok];
        var _tx = "J / X: revancha     ESC: menu";
        if (_ry[0] == 1 || _ry[1] == 1) _tx = "Esperando al otro jugador...     ESC: menu";
        fg_text(640, 340, _tx, 1.4, c_white);
    }
    if (_s.over == 1 && _s.ph_t >= FG_OVER_WAIT && estado == "espectador" && fin_t == 0) fg_text(640, 340, "Esperando revancha...", 1.4, c_white);
    draw_set_halign(fa_left);
}

if (estado == "espectador" && !is_undefined(rep)) {
    draw_set_alpha(0.75);
    draw_set_colour(c_black);
    draw_rectangle(470, 98, 810, 130, false);
    draw_rectangle(0, 672, 1280, 720, false);
    draw_set_alpha(1);
    draw_set_colour(c_red);
    draw_circle(492, 114, 7, false);
    draw_set_halign(fa_center);
    fg_text(650, 104, "ESPECTADOR  -  EN VIVO", 1.3, c_red);
    var _atr = max(0, array_length(rep.entradas) - rep_k) / 60;
    fg_text(640, 684, "retraso " + string_format(_atr, 1, 1) + " s      ESPACIO: alcanzar el vivo      ESC: salir", 1.1, c_silver);
    draw_set_halign(fa_left);
}
if (estado == "online" && !is_undefined(sesion)) {
    var _mir = is_undefined(espec) ? sesion.espectadores : espec.cuantos();
    if (_mir > 0) fg_text(20, 100, "mirando: " + string(_mir), 1, c_silver);
}
if (estado == "synctest") rb_synctest_hud(synctest, 20, 660);
if (estado == "online" && !is_undefined(sesion)) {
    rb_debug_conexion(sesion, 0, 0, 1280, 720);
    if (ver_debug) rb_debug_hud(sesion, 20, 600);
    if (sesion.estado == "desconectado" && fin_t == 0) {
        draw_set_halign(fa_center);
        fg_text(640, 420, "Se perdio la conexion (ESC: menu)", 1.6, c_red);
        fg_text(640, 460, sesion.msg + "  -  a los " + string((current_time - t_inicio) div 1000) + " s de conectar", 1.2, c_white);
        draw_set_halign(fa_left);
    }
}

if (estado == "repeticion" && !is_undefined(rep)) {
    draw_set_halign(fa_center);
    var _tot = array_length(rep.entradas);
    fg_text(640, 680, "REPETICION  " + string(rep_k) + " / " + string(_tot) + "     ESPACIO: rapido     ENTER: desde el inicio     ESC: menu", 1.1, c_silver);
    if (rep_k >= _tot) fg_text(640, 300, "FIN DE LA REPETICION", 3, make_colour_rgb(255, 210, 60));
    draw_set_halign(fa_left);
}

if (estado == "online" && (red_lag > 0 || red_var > 0 || red_perdida > 0)) {
    fg_text(20, 120, "RED DE PRUEBA: lag " + string(red_lag) + " ms  variacion " + string(red_var) + " ms  perdida " + string(red_perdida) + "%   (F8 apaga)", 1, c_orange);
}

if (fin_t > 0) {
    draw_set_alpha(0.7);
    draw_set_colour(c_black);
    draw_rectangle(0, 290, 1280, 410, false);
    draw_set_alpha(1);
    draw_set_halign(fa_center);
    if (gano_abandono) {
        fg_text(640, 300, fin_msg, 2, c_white);
        fg_text(640, 345, "GANASTE POR ABANDONO!", 2.6, make_colour_rgb(255, 210, 60));
    } else if (estado == "espectador" && esp_ganador >= 0) {
        fg_text(640, 300, fin_msg, 2, c_white);
        fg_text(640, 345, "GANA J" + string(esp_ganador + 1), 2.6, make_colour_rgb(255, 210, 60));
    } else {
        fg_text(640, 310, fin_msg, 2, c_white);
        fg_text(640, 360, "Volviendo al menu...", 1.3, c_silver);
    }
    draw_set_halign(fa_left);
}
