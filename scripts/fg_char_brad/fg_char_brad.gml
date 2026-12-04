function fg_char_brad() {
    var c = fg_personaje("BRAD", 200);

    c.spr.idle          = spr_brad_idle;
    c.spr.walk          = spr_brad_walk;
    c.spr.walk_atras    = spr_brad_walk_backward;
    c.spr.agachado      = spr_brad_crouch;
    c.spr.salto         = spr_brad_jump;
    c.spr.salto_atras   = spr_brad_jump_backward;
    c.spr.golpeado      = spr_brad_hitstun_ground;
    c.spr.golpeado_aire = spr_brad_hitstun_aerial;
    c.spr.defensa_alta  = spr_brad_defenza_alta;
    c.spr.defensa_baja  = spr_brad_defenza_baja;
    c.spr.derribado     = spr_brad_knockdown;
    c.spr.acostado      = spr_brad_acostado;
    c.spr.agarrado      = spr_brad_grabbed_throw1;
    c.spr.victoria      = spr_brad_win;

    c.ancho = 30;
    c.alto = 196;
    c.alto_agachado = 128;
    c.alto_golpe_bajo = 135;
    fg_movimiento(c, 190, 160, 2036, 490);
    fg_dash(c, spr_brad_dash, 100, 18);
    fg_correr(c, 620, 20, 8, 450);
    c.paleta = spr_brad_palette;
    c.cara = 5;
    c.pies = 24;
    c.intro = [
        { spr : spr_brad_walk, d : 70, fps : 6, loop : true, polvo : false },
        { spr : spr_brad_jump, d : 45, fps : 9, loop : false, polvo : true }
    ];
    fg_sin_backdash(c);
    c.tiene_dash = 0;
    fg_sin_carrera(c);
    c.salto_pre = 6;
    c.caida_lag = 9;
    c.caida_peso = 1;
    c.pausa_debil = 1;
    c.pausa_fuerte = 3;

    fg_golpe(c, FG_DEBIL, spr_brad_light_ground, 4, 2, 8, 6);
    fg_golpe_tabla(c, FG_DEBIL, [0, 0, 2, 1, 4, 2, 6, 3, 8, 4, 10, 5, 12, 6]);
    fg_golpe_caja(c, FG_DEBIL, 10, 92, 117, 141);
    fg_golpe_aturde(c, FG_DEBIL, 16, 12);

    var l2 = fg_cadena(c, FG_DEBIL, FG_IN_LP, spr_brad_light_ground, 4, 4, 6, 6);
    fg_golpe_tabla(c, l2, [0, 7, 2, 8, 4, 9, 6, 10, 8, 11, 10, 12, 12, 13]);
    fg_golpe_caja(c, l2, 10, 99, 117, 141);
    fg_golpe_aturde(c, l2, 16, 12);
    fg_golpe_avance(c, l2, 900, 1);

    var l3 = fg_cadena(c, l2, FG_IN_LP, spr_brad_light_ground, 6, 2, 10, 6);
    fg_golpe_tabla(c, l3, [0, 14, 1, 15, 6, 16, 12, 17, 15, 18, 17, 19]);
    fg_golpe_caja(c, l3, 0, 94, 108, 139);
    fg_golpe_impacto(c, l3, 1400, 9);
    fg_golpe_aturde(c, l3, 20, 12);
    fg_golpe_avance(c, l3, 1600, 1);

    fg_golpe(c, FG_MEDIO, spr_brad_medium_ground, 6, 2, 16, 4);
    fg_golpe_tabla(c, FG_MEDIO, [0, 0, 3, 1, 6, 2, 9, 3, 12, 4, 15, 5, 18, 6, 21, 7, 23, 8]);
    fg_golpe_caja(c, FG_MEDIO, 10, 102, 116, 156);

    var m2 = fg_cadena(c, FG_MEDIO, FG_IN_MP, spr_brad_medium_ground, 6, 5, 13, 5);
    fg_golpe_tabla(c, m2, [0, 9, 3, 10, 6, 11, 9, 12, 12, 13, 15, 14, 18, 15, 21, 16, 23, 17]);
    fg_golpe_caja(c, m2, 10, 112, 102, 133);
    fg_golpe_avance(c, m2, 1500, 1);

    var m3 = fg_cadena(c, m2, FG_IN_MP, spr_brad_medium_ground, 3, 2, 13, 5);
    fg_golpe_tabla(c, m3, [0, 18, 3, 19, 9, 20, 12, 21, 14, 22, 16, 23, 17, 24]);
    fg_golpe_caja(c, m3, 4, 107, 122, 169);
    fg_golpe_tipo(c, m3, FG_NIVEL_MEDIO, 1700);
    fg_golpe_impacto(c, m3, 1500, 10);
    fg_golpe_avance(c, m3, 1600, 1);

    fg_golpe(c, FG_FUERTE, spr_brad_heavy_ground, 13, 2, 28, 18);
    fg_golpe_tabla(c, FG_FUERTE, [0, 0, 2, 1, 4, 2, 13, 3, 23, 4, 27, 5, 30, 6, 33, 7, 36, 8, 39, 9, 41, 10]);
    fg_golpe_caja(c, FG_FUERTE, 10, 139, 98, 161);
    fg_golpe_tipo(c, FG_FUERTE, FG_NIVEL_MEDIO, 1700);
    fg_golpe_aturde(c, FG_FUERTE, 20, 24);
    fg_golpe_impacto(c, FG_FUERTE, 2000, 14);
    fg_golpe_avance(c, FG_FUERTE, 900, 13);

    fg_golpe(c, FG_AGACHADO_DEBIL, spr_brad_light_crouch, 3, 6, 4, 6);
    fg_golpe_tabla(c, FG_AGACHADO_DEBIL, [0, 0, 2, 1, 3, 2, 6, 3, 10, 4]);
    fg_golpe_caja(c, FG_AGACHADO_DEBIL, 1, 79, 90, 114);
    fg_golpe_tipo(c, FG_AGACHADO_DEBIL, FG_NIVEL_BAJO, 0);
    fg_golpe_aturde(c, FG_AGACHADO_DEBIL, 16, 12);

    fg_golpe(c, FG_AGACHADO_MEDIO, spr_brad_medium_crouch, 6, 8, 16, 8);
    fg_golpe_tabla(c, FG_AGACHADO_MEDIO, [0, 0, 1, 1, 6, 2, 14, 3, 18, 4, 22, 5, 26, 6]);
    fg_golpe_caja(c, FG_AGACHADO_MEDIO, 2, 96, 86, 118);
    fg_golpe_tipo(c, FG_AGACHADO_MEDIO, FG_NIVEL_BAJO, 1200);
    fg_golpe_impacto(c, FG_AGACHADO_MEDIO, 1200, 9);
    fg_golpe_avance(c, FG_AGACHADO_MEDIO, 750, 6);

    fg_golpe(c, FG_AGACHADO_FUERTE, spr_brad_heavy_crouch, 11, 2, 26, 16);
    fg_golpe_tabla(c, FG_AGACHADO_FUERTE, [0, 0, 2, 1, 4, 2, 11, 3, 22, 4, 25, 5, 28, 6, 31, 7, 34, 8, 37, 9]);
    fg_golpe_caja(c, FG_AGACHADO_FUERTE, 0, 98, 101, 227);
    fg_golpe_tipo(c, FG_AGACHADO_FUERTE, FG_NIVEL_MEDIO, 3060);
    fg_golpe_aturde(c, FG_AGACHADO_FUERTE, 30, 22);
    fg_golpe_impacto(c, FG_AGACHADO_FUERTE, 500, 10);
    fg_golpe_avance(c, FG_AGACHADO_FUERTE, 450, 11);

    fg_golpe(c, FG_AEREO_DEBIL, spr_brad_light_aerial, 4, 8, 0, 6);
    fg_golpe_tabla(c, FG_AEREO_DEBIL, [0, 0, 4, 1, 8, 2, 12, 3, 17, 4]);
    fg_golpe_caja(c, FG_AEREO_DEBIL, 0, 93, 75, 154);

    fg_golpe(c, FG_AEREO_MEDIO, spr_brad_medium_aerial, 6, 10, 0, 10);
    fg_golpe_tabla(c, FG_AEREO_MEDIO, [0, 0, 3, 1, 6, 2, 10, 3, 14, 4, 19, 5, 24, 6]);
    fg_golpe_caja(c, FG_AEREO_MEDIO, 0, 94, 55, 149);

    fg_golpe(c, FG_AEREO_FUERTE, spr_brad_heavy_aerial, 9, 8, 0, 15);
    fg_golpe_tabla(c, FG_AEREO_FUERTE, [0, 0, 2, 1, 3, 2, 9, 3, 17, 4, 20, 5, 23, 6, 26, 7, 29, 8, 32, 9]);
    fg_golpe_caja(c, FG_AEREO_FUERTE, 0, 111, 36, 138);
    fg_golpe_tipo(c, FG_AEREO_FUERTE, FG_NIVEL_ALTO, 0);
    fg_golpe_impacto(c, FG_AEREO_FUERTE, 1000, 12);

    fg_golpe(c, FG_AGARRE, spr_brad_throw2, 5, 5, 25, 0);
    fg_golpe_tabla(c, FG_AGARRE, [0, 0, 1, 1, 3, 2, 4, 3, 5, 4]);
    fg_golpe(c, FG_LANZA, spr_brad_throw2, 57, 0, 16, 35);
    fg_golpe_tabla(c, FG_LANZA, [0, 5, 3, 6, 6, 7, 9, 8, 14, 11, 39, 12, 56, 14, 63, 16, 65, 17, 67, 18, 69, 19, 71, 20]);
    fg_golpe_impacto(c, FG_LANZA, 2100, 16);
    fg_golpe_tipo(c, FG_LANZA, FG_NIVEL_MEDIO, 1700);
    fg_agarre_pos(c, 22, 0, [999, 0]);
    c.agarre_bb = 1;
    fg_sin_agarre(c);

    var rodar = fg_carrera(c, FG_CMD_QCB, FG_IN_MP, spr_brad_Roll, 8, 15, 17, 8, 1230, 0, 120);
    fg_golpe_caja(c, rodar, 0, 72, 0, 100);
    fg_golpe_tipo(c, rodar, FG_NIVEL_BAJO, 1400);
    fg_golpe_impacto(c, rodar, 900, 8);
    fg_golpe_tabla_spr(c, rodar, [0, spr_brad_roll_ini, 0, 2, spr_brad_roll_ini, 1, 4, spr_brad_roll_ini, 2, 6, spr_brad_roll_ini, 3, 8, spr_brad_Roll, 0, 11, spr_brad_Roll, 1, 14, spr_brad_Roll, 2, 17, spr_brad_Roll, 3, 20, spr_brad_Roll, 4, 23, spr_brad_Roll, 5, 26, spr_brad_Roll, 6, 29, spr_brad_Roll, 7, 32, spr_brad_roll_ini, 3, 34, spr_brad_roll_ini, 2, 36, spr_brad_roll_ini, 1, 38, spr_brad_roll_ini, 0]);
    fg_especial_costo(c, rodar, 0);
    fg_especial_nombre(c, rodar, "ROLLING");

    c.poses = [spr_brad_roll_ini, spr_brad_Roll, spr_brad_throw1, spr_brad_idle, spr_brad_dash];
    var rodar_ex = fg_rodar_rebote(c, FG_CMD_QCB, FG_IN_LP | FG_IN_MP, 8, 14);
    fg_especial_ex(c, rodar_ex);
    fg_especial_nombre(c, rodar_ex, "EX ROLLING");

    var presa = fg_presa(c, FG_CMD_QCB, FG_IN_HP, 1, 0, 0, 20);
    fg_especial_nombre(c, presa, "BODY SLAM");

    var presa_ex = fg_presa(c, FG_CMD_QCB, FG_IN_MP | FG_IN_HP, 2, 6, 8, 22);
    fg_especial_ex(c, presa_ex);
    c.mv[presa_ex].boton = FG_IN_MP | FG_IN_HP;
    fg_especial_nombre(c, presa_ex, "EX TRIPLE SLAM");

    var brain = fg_presa(c, FG_CMD_QCF, FG_IN_HP, 3, 0, 0, 0);
    fg_especial_nombre(c, brain, "BRAINBUSTER");

    var bola = fg_super_rueda(c, FG_IN_MP, 1, FG_COSTO_SUPER, 2, 5, 1, 20);
    fg_especial_nombre(c, bola, "BOULDER GRIND");
    var meteoro = fg_super_rueda(c, FG_IN_HP, 2, FG_COSTO_SUPER2, 3, 25, 8, 12);
    fg_especial_nombre(c, meteoro, "METEOR SLAM");

    return c;
}
