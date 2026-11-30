function fg_char_joe() {
    var c = fg_personaje("JOE", 170);

    c.spr.idle          = spr_blocky_idle;
    c.spr.walk          = spr_blocky_walk;
    c.spr.walk_atras    = spr_blocky_walk_backward;
    c.spr.agachado      = spr_blocky_crouch;
    c.spr.salto         = spr_blocky_jump;
    c.spr.salto_atras   = spr_blocky_jump_backward;
    c.spr.golpeado      = spr_blocky_hitstun_ground;
    c.spr.golpeado_aire = spr_blocky_hitstun_aerial;
    c.spr.defensa_alta  = spr_blocky_defenza_alta;
    c.spr.defensa_baja  = spr_blocky_defenza_baja;
    c.spr.derribado     = spr_blocky_knockdown;
    c.spr.acostado      = spr_blocky_acostado;
    c.spr.agarrado      = spr_blocky_grabbed_throw1;
    c.spr.victoria      = spr_blocky_win;

    fg_proyectil(c, spr_blocky_hadoken_projectile, 900);
    fg_dash(c, spr_blocky_walk, 150, 19);
    fg_backdash(c, spr_blocky_jump_backward, 120, 23, 8);

    fg_golpe(c, FG_DEBIL,  spr_blocky_light_ground,  4,  3,  8,  5);
    fg_golpe(c, FG_MEDIO,  spr_blocky_light_ground2, 6,  3,  13, 9);
    fg_golpe(c, FG_FUERTE, spr_blocky_heavy_ground,  10, 4,  20, 18);
    fg_golpe(c, FG_BAJO,   spr_blocky_light_crouch,  4,  3,  14, 7);
    fg_golpe(c, FG_UPPER,  spr_blocky_heavy_crouch,  9,  4,  24, 14);
    fg_golpe(c, FG_AEREO,  spr_blocky_light_aerial,  5,  10, 0,  10);
    fg_golpe(c, FG_AGARRE, spr_blocky_throw,         3,  0,  22, 0);
    fg_golpe(c, FG_LANZA,  spr_blocky_throw,         24, 0,  16, 15);

    fg_golpe_cuadros(c, FG_DEBIL,  [0, 1],    [2],    [3, 4]);
    fg_golpe_cuadros(c, FG_MEDIO,  [0, 1],    [2],    [3, 4]);
    fg_golpe_cuadros(c, FG_FUERTE, [0, 1, 2], [3],    [4, 5, 6]);
    fg_golpe_cuadros(c, FG_BAJO,   [0],       [1, 2], [3, 4, 5]);
    fg_golpe_cuadros(c, FG_UPPER,  [0, 1],    [2, 3], [4, 5, 6]);
    fg_golpe_cuadros(c, FG_AEREO,  [0, 1],    [2],    [3]);
    fg_golpe_cuadros(c, FG_AGARRE, [0, 1, 2], [2],    [2, 1, 0]);
    fg_golpe_cuadros(c, FG_LANZA,  [0],       [0],    [0]);

    var bola = fg_especial(c, FG_CMD_QCF, FG_TIPO_PROYECTIL, spr_blocky_hadoken, 12, 0, 28, 10);
    fg_golpe_cuadros(c, bola, [0, 1, 2, 3, 4, 5], [5], [6, 7, 8, 9]);

    var embestida = fg_especial(c, FG_CMD_QCB, FG_TIPO_EMBESTIDA, spr_blocky_runpunch, 10, 16, 20, 12);
    fg_especial_velocidad(c, embestida, 1100);
    fg_golpe_caja(c, embestida, 10, 95, 40, 115);
    fg_golpe_cuadros(c, embestida, [0, 1], [2, 3, 4], [5]);

    var patada = fg_especial(c, FG_CMD_DP, FG_TIPO_GOLPE, spr_blocky_heavy_aerial, 5, 6, 26, 14);
    fg_especial_invencible(c, patada, 7);
    fg_golpe_caja(c, patada, 5, 95, 60, 190);
    fg_golpe_cuadros(c, patada, [0, 1, 2], [3, 4, 5], [6, 7, 8]);

    var picada = fg_especial(c, FG_CMD_ABAJO, FG_TIPO_PICADA, spr_blocky_medium_aerial, 6, 60, 10, 8);
    fg_especial_picada(c, picada, 900, 1100);
    fg_golpe_cuadros(c, picada, [0], [1, 2], [3]);

    return c;
}
