function rb_game_check(_g, _max = 2) {
    var _need = ["create", "copy_into", "step", "checksum", "describe"];
    var _missing = "";
    for (var i = 0; i < array_length(_need); i += 1) {
        if (!is_callable(_g[$ _need[i]])) _missing += " " + _need[i];
    }
    var _p = _g[$ "players"];
    if (!is_numeric(_p) || _p < 2 || _p > _max) _missing += " players(de 2 a " + string(_max) + ")";
    if (_missing != "") {
        show_error("REBOBINA: al juego le falta:" + _missing, true);
    }
}
