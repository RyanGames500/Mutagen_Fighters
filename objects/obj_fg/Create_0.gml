window_set_caption("Mutagen Fighters - Online Test");
fg_pads_init();

randomize();
gui_w_antes = display_get_gui_width();
gui_h_antes = display_get_gui_height();
display_set_gui_size(1280, 720);

cfg = global.rb_cfg;
estado = "menu";
st = undefined;
sesion = undefined;
synctest = undefined;
clock = new RbClock();
yo = 0;
nombres = ["J1", "J2"];
aviso = "";
aviso_t = 0;
pedir_id = -1;
ver_debug = false;
ip_host = cfg.host_ip;
red = undefined;
gm_fase = "";
gm_t = 0;
gm_msg = "";
gm_partida = false;
gm_online = false;
t_inicio = 0;
log_corte = false;
sonidos = fg_sonidos_nuevo();
ver_cajas = false;
rep = undefined;
rep_next = 0;
rep_k = 0;
fin_t = 0;
fin_msg = "";
ping_suma = 0;
ping_n = 0;
ping_max = 0;
red_lag = 0;
red_var = 0;
red_perdida = 0;
espec = undefined;
mirador = undefined;
info_t = 0;
gano_abandono = false;
esp_cargando = false;
esp_ganador = -1;
hud = mf_hud_nuevo();
cam = fg_cam_nueva();
css = mf_css_nuevo();
global.fg_cam_x = (FG_STAGE_W - FG_CAM_W) div 2;
global.fg_cam_y = 0;
menu = mf_menu_nuevo();
mf_aj_cargar();
mmv = mf_buscar_nuevo();
gm_rival = "RIVAL";
gm_busca_t = 0;
gm_nombre = 0;
gm_nombre_t = 0;
gm_nombre_viejo = "";
trn = mf_tr_nuevo();
pausa = false;
pmenu = mf_pausa_nueva();
touch = mf_touch_nuevo();
touch_vis = false;
olm = mf_olm_nuevo();

ini_open("pelea.ini");
ip_host = ini_read_string("red", "ip", ip_host);
ini_close();

avisar = function(_t) { aviso = _t; aviso_t = 240; mf_menu_aviso(menu, _t); };

fg_fecha = function() {
    var _f = string(current_year);
    var _p = [current_month, current_day, current_hour, current_minute, current_second];
    for (var i = 0; i < 5; i += 1) {
        if (i == 2) _f += "_";
        if (_p[i] < 10) _f += "0";
        _f += string(_p[i]);
    }
    return _f;
};

guardar_texto = function(_archivo, _texto) {
    var _fh = file_text_open_write(_archivo);
    if (_fh < 0) return;
    file_text_write_string(_fh, _texto);
    file_text_close(_fh);
};

rep_empezar = function(_seed) {
    rep = { v : fg_version(), seed : _seed, entradas : [] };
    rep_next = 0;
};

rep_guardar = function() {
    if (is_undefined(rep) || estado == "repeticion") return;
    if (!mf_aj().grabar) return;
    if (array_length(rep.entradas) < 120) return;
    var _txt = json_stringify(rep);
    if (!directory_exists("repeticiones")) directory_create("repeticiones");
    guardar_texto("repeticiones/ultima.json", _txt);
    guardar_texto("repeticiones/rep_" + fg_fecha() + ".json", _txt);
};

registro_guardar = function() {
    if (is_undefined(sesion) || is_undefined(sesion.state)) return;
    var _t = "REBOBINA - registro de partida online\n";
    _t += "fecha: " + fg_fecha() + "\n";
    _t += "modo: " + (gm_online ? "Gamdato" : "directa") + "\n";
    _t += "version del juego: " + string(fg_version()) + "\n";
    _t += "yo soy: J" + string(yo + 1) + "\n";
    _t += "duracion: " + string((current_time - t_inicio) div 1000) + " s\n";
    _t += "frames jugados: " + string(sesion.frame) + "\n";
    _t += "retraso de controles: " + string(sesion.input_delay) + " frames\n";
    _t += "ping promedio: " + string((ping_n > 0) ? (ping_suma div ping_n) : 0) + " ms\n";
    _t += "ping maximo: " + string(ping_max) + " ms\n";
    _t += "rollbacks: " + string(sesion.stat_rollbacks) + "\n";
    _t += "rollback mas largo: " + string(sesion.stat_max_rb) + " frames\n";
    _t += "frames recalculados: " + string(sesion.stat_resim) + "\n";
    _t += "esperas por adivinar demasiado: " + string(sesion.stat_stall_pred) + "\n";
    _t += "esperas para ir al mismo ritmo: " + string(sesion.stat_waits) + "\n";
    _t += "cortes de mas de 1 s: " + string(sesion.stat_cortes) + "\n";
    _t += "red de prueba: lag " + string(red_lag) + " ms, variacion " + string(red_var) + " ms, perdida " + string(red_perdida) + "%\n";
    _t += "desync: " + ((sesion.desync_frame >= 0) ? ("si, frame " + string(sesion.desync_frame) + " (" + sesion.desync_file + ")") : "no") + "\n";
    _t += "final: " + ((fin_t > 0) ? fin_msg : "salio normal") + "\n";
    if (gano_abandono) _t += "resultado: victoria por abandono\n";
    if (!directory_exists("registros")) directory_create("registros");
    guardar_texto("registros/partida_" + fg_fecha() + ".txt", _t);
};

terminar = function() {
    rep_guardar();
    registro_guardar();
    hud = mf_hud_nuevo();
    cam = fg_cam_nueva();
    if (!is_undefined(espec)) {
        var _mo = 1;
        var _g = 255;
        if (fin_t == 0 && !is_undefined(sesion) && is_struct(sesion.state) && sesion.state.phase != FG_PH_SELECT && sesion.state.phase != FG_PH_OVER) { _mo = 2; _g = 1; }
        espec.fin(_mo, _g);
        espec.destroy();
        espec = undefined;
    }
    esp_ganador = -1;
    menu.reps_ok = false;
    pausa = false;
    olm.open = false;
    trn.ml = false;
    if (!is_undefined(mirador)) { mirador.destroy(); mirador = undefined; }
    gano_abandono = false;
    rep = undefined;
    red_lag = 0;
    red_var = 0;
    red_perdida = 0;
    fin_t = 0;
    fin_msg = "";
    ping_suma = 0;
    ping_n = 0;
    ping_max = 0;
    sonidos = fg_sonidos_nuevo();
    if (gm_partida) gmda_matchmakingMatchEnded();
    if (fg_gamdato_activo() && gmda_matchmakingState().ticket_id != "") gmda_matchmakingCancel();
    if (fg_gamdato_activo()) gmda_matchmakingClear();
    gm_partida = false;
    gm_online = false;
    gm_fase = "";
    if (!is_undefined(sesion)) sesion.destroy();
    else if (!is_undefined(red)) red.destroy();
    sesion = undefined;
    red = undefined;
    synctest = undefined;
    st = undefined;
};

iniciar_local = function(_cpu) {
    terminar();
    var _seed = irandom_range(1, 2000000000);
    st = fg_state_new(_seed, 2);
    rep_empezar(_seed);
    global.fg_bot_seq = [-1, -1];
    nombres = _cpu ? ["TU", "CPU"] : ["J1", "J2"];
    trn = mf_tr_nuevo();
    yo = 0;
    clock.reset();
    estado = _cpu ? "cpu" : "local";
};

iniciar_training = function() {
    terminar();
    var _seed = irandom_range(1, 2000000000);
    st = fg_state_new(_seed, 2);
    global.fg_bot_seq = [-1, -1];
    trn = mf_tr_nuevo();
    nombres = [mf_aj().nombre, "DUMMY"];
    yo = 0;
    clock.reset();
    estado = "training";
};

iniciar_synctest = function() {
    terminar();
    synctest = new RbSyncTest(fg_game(), 7);
    global.fg_bot_seq = [-1, -1];
    nombres = ["TU", "CPU"];
    clock.reset();
    estado = "synctest";
};

iniciar_online = function(_host) {
    terminar();
    var _t = _host ? new RbTransportUdp(cfg.host_port, "", 0) : new RbTransportUdp(cfg.client_port, ip_host, cfg.host_port);
    if (!_t.ok) {
        _t.destroy();
        avisar("No se pudo abrir el puerto UDP (ya hay otro juego usandolo?)");
        estado = "menu";
        return;
    }
    yo = _host ? 0 : 1;
    nombres = _host ? [mf_aj().nombre, "RIVAL"] : ["RIVAL", mf_aj().nombre];
    sesion = new RbSessionMulti({
        players : 2,
        local_player : yo,
        transport : _t,
        game : fg_game(),
        input_delay : 1,
        input_delay_max : 3,
        delay_ping : [100, 200],
        start_delay_ms : cfg.start_delay_ms,
        version : fg_version()
    });
    if (_host) {
        espec = new RbSpecServer(cfg.host_port + 2, fg_version());
        if (!espec.ok) { espec.destroy(); espec = undefined; }
    }
    clock.reset();
    t_inicio = current_time;
    log_corte = false;
    estado = "online";
};

iniciar_gamdato = function() {
    terminar();
    red = fg_gamdato_abrir_red();
    if (is_undefined(red)) {
        avisar("No se pudo abrir ningun puerto UDP (7000-7009)");
        estado = "menu";
        return;
    }
    fg_gamdato_arrancar(red.local_port);
    gmda_matchmakingSetSocket(red.sock, red.local_port);
    gm_fase = "sesion";
    gm_t = current_time;
    gm_busca_t = current_time;
    gm_rival = "RIVAL";
    gm_nombre = 0;
    mmv = mf_buscar_nuevo();
    gm_msg = "Connecting to server";
    estado = "buscando";
};

gamdato_reintentar = function(_motivo) {
    if (gm_partida) gmda_matchmakingMatchEnded();
    gm_partida = false;
    gm_online = false;
    if (gmda_matchmakingState().ticket_id != "") gmda_matchmakingCancel();
    var _puerto = red.local_port;
    if (!is_undefined(sesion)) sesion.destroy();
    else red.destroy();
    sesion = undefined;
    red = new RbTransportUdp(_puerto, "", 0);
    if (!red.ok) {
        red.destroy();
        red = undefined;
        avisar("Se perdio el puerto UDP");
        estado = "menu";
        return;
    }
    gmda_matchmakingSetSocket(red.sock, red.local_port);
    gm_msg = _motivo;
    gm_fase = "reintentar";
    gm_t = current_time;
    gm_busca_t = current_time;
    estado = "buscando";
};

gamdato_conectar = function(_mm) {
    yo = (_mm.slot == 0) ? 0 : 1;
    if (yo == 1) {
        var _ops = _mm.opponents;
        var _idx = 0;
        for (var i = 0; i < array_length(_ops); i += 1) {
            if (_ops[i].slot == 0) { _idx = i; break; }
        }
        var _ep = gmda_matchmakingGetEndpoint(_idx);
        if (_ep.host == "" || _ep.port <= 0) {
            gamdato_reintentar("No host address. Back to the queue");
            return;
        }
        red.remote_ip = _ep.host;
        red.remote_port = _ep.port;
        red.learn_remote = false;
    }
    nombres = (yo == 0) ? [mf_aj().nombre, gm_rival] : [gm_rival, mf_aj().nombre];
    sesion = new RbSessionMulti({
        players : 2,
        local_player : yo,
        transport : red,
        game : fg_game(),
        input_delay : 1,
        input_delay_max : 3,
        delay_ping : [100, 200],
        start_delay_ms : cfg.start_delay_ms,
        version : fg_version()
    });
    gm_online = true;
    gm_partida = false;
    gm_t = current_time;
    clock.reset();
    t_inicio = current_time;
    log_corte = false;
    estado = "online";
};

iniciar_repeticion = function(_archivo = "repeticiones/ultima.json") {
    terminar();
    if (!file_exists(_archivo)) {
        avisar("Todavia no hay ninguna repeticion guardada");
        estado = "menu";
        return;
    }
    var _fh = file_text_open_read(_archivo);
    var _txt = "";
    while (!file_text_eof(_fh)) {
        _txt += file_text_read_string(_fh);
        file_text_readln(_fh);
    }
    file_text_close(_fh);
    var _d = undefined;
    try { _d = json_parse(_txt); } catch (_err) { _d = undefined; }
    if (!is_struct(_d) || !variable_struct_exists(_d, "v") || _d.v != fg_version()) {
        avisar("REPLAY NOT COMPATIBLE!");
        estado = "menu";
        return;
    }
    rep = _d;
    rep_k = 0;
    st = fg_state_new(rep.seed, 2);
    nombres = ["J1", "J2"];
    clock.reset();
    estado = "repeticion";
};

iniciar_espectador = function() {
    terminar();
    mirador = new RbSpecClient(ip_host, cfg.host_port + 2, fg_version(), cfg.host_port + 3);
    if (!mirador.ok) {
        mirador.destroy();
        mirador = undefined;
        avisar("No se pudo abrir un puerto UDP para mirar");
        estado = "menu";
        return;
    }
    st = undefined;
    rep = undefined;
    rep_k = 0;
    esp_cargando = false;
    nombres = ["J1", "J2"];
    t_inicio = current_time;
    clock.reset();
    estado = "espectador";
};
