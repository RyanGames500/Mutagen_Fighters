#macro FG_GMDA_GAME    "ac850458-90dc-4d5f-bc52-bf330ce49617"
#macro FG_GMDA_KEY     "gd_1ffb8ac0deef9243885a92a81080690e"
#macro FG_GMDA_VERSION "rebobina-0.1"
#macro FG_GMDA_REGION  "latam"

function fg_gamdato_activo() {
    return variable_global_exists("_gmda_initialized") && global._gmda_initialized;
}

function fg_gamdato_arrancar(_puerto) {
    if (fg_gamdato_activo()) return;
    gmda_start_inic();
    if (_puerto != 7000) global.GMDA_LOG_FILE = "gamdato_" + string(_puerto) + ".dat";
    gmda_setController(FG_GMDA_GAME, FG_GMDA_KEY);
}

function fg_gamdato_tick() {
    if (!fg_gamdato_activo()) return;
    gmda_Updatefunction();
    var _e = gmda_pollEvent();
    var _n = 0;
    while (!is_undefined(_e) && _n < 64) {
        if (_e.event == "matchmaking_joined" && !_e.success) global.fg_gmda_error = "No se pudo entrar a la cola: " + string(_e.error);
        _e = gmda_pollEvent();
        _n += 1;
    }
}

function fg_gamdato_unirse() {
    return gmda_matchmakingJoin({ team_size : 1, auto_accept : true, region : FG_GMDA_REGION, version : FG_GMDA_VERSION + "-" + string(fg_version()) });
}

function fg_gamdato_abrir_red() {
    for (var _p = 7000; _p <= 7009; _p += 1) {
        var _t = new RbTransportUdp(_p, "", 0);
        if (_t.ok) return _t;
        _t.destroy();
    }
    return undefined;
}
