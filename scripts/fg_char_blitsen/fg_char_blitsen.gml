function fg_char_blitsen() {
    var c = fg_personaje("BLITSEN", 150);

    c.spr.idle          = spr_blitsen_idle;
    c.spr.walk          = spr_blitsen_walk;
    c.spr.walk_atras    = spr_blitsen_walk_backward;
    c.spr.agachado      = spr_blitsen_crouch;
    c.spr.salto         = spr_blitsen_jump;
    c.spr.salto_atras   = spr_blitsen_jump_backward;
    c.spr.golpeado      = spr_blitsen_hitstun_ground;
    c.spr.golpeado_aire = spr_blitsen_hitstun_aerial;
    c.spr.defensa_alta  = spr_blitsen_defenza_alta;
    c.spr.defensa_baja  = spr_blitsen_defenza_baja;
    c.spr.derribado     = spr_blitsen_knockdown;
    c.spr.acostado      = spr_blitsen_acostado;
    c.spr.agarrado      = spr_blitsen_grabbed_throw1;
    c.spr.victoria      = spr_blitsen_win;

    c.alto = 215;
    c.alto_agachado = 141;
    c.alto_golpe_bajo = 148;
    fg_movimiento(c, 608, 512, 2212, 595);
    fg_dash(c, spr_blitsen_dash, 185, 20);
    fg_correr(c, 1100, 26, 8, 800);
    fg_backdash(c, spr_blitsen_dash_left, 120, 23, 8);
    c.paleta = spr_blitsen_palette;
    c.cara = 2;
    c.intro = [
        { spr : spr_blitsen_summon, d : 50, fps : 9, loop : false, polvo : false },
        { spr : spr_blitsen_walk, d : 45, fps : 9, loop : true, polvo : false }
    ];
    fg_sin_agarre(c);

    fg_golpe(c, FG_DEBIL, spr_blitsen_light_ground, 4, 3, 9, 5);
    fg_golpe_tabla(c, FG_DEBIL, [0, 0, 2, 1, 4, 2, 7, 3, 10, 4, 13, 5, 15, 6]);
    fg_golpe_caja(c, FG_DEBIL, 10, 103, 107, 154);
    fg_golpe_tipo(c, FG_DEBIL, FG_NIVEL_ALTO, 0);

    fg_golpe(c, FG_DEBIL_2, spr_blitsen_light_ground, 6, 3, 9, 5);
    fg_golpe_tabla(c, FG_DEBIL_2, [0, 7, 2, 8, 6, 9, 9, 10, 12, 11, 15, 12, 17, 13]);
    fg_golpe_caja(c, FG_DEBIL_2, 10, 92, 116, 163);
    fg_golpe_tipo(c, FG_DEBIL_2, FG_NIVEL_ALTO, 0);
    fg_golpe_avance(c, FG_DEBIL_2, 1800, 1);

    var l3 = fg_cadena(c, FG_DEBIL_2, FG_IN_LP, spr_blitsen_light_ground, 8, 3, 12, 6);
    fg_golpe_tabla(c, l3, [0, 14, 2, 15, 4, 16, 6, 17, 8, 18, 9, 19, 12, 20, 15, 21]);
    fg_golpe_caja(c, l3, 10, 107, 104, 150);
    fg_golpe_tipo(c, l3, FG_NIVEL_MEDIO, 2040);
    fg_golpe_impacto(c, l3, 300, 12);
    fg_golpe_avance(c, l3, 700, 1);

    fg_golpe(c, FG_MEDIO, spr_blitsen_medium_ground, 4, 4, 8, 7);
    fg_golpe_tabla(c, FG_MEDIO, [0, 0, 2, 1, 4, 2, 7, 3, 10, 4, 13, 5, 15, 6]);
    fg_golpe_caja(c, FG_MEDIO, 3, 106, 67, 160);

    var m2 = fg_cadena(c, FG_MEDIO, FG_IN_MP, spr_blitsen_medium_ground, 6, 4, 8, 7);
    fg_golpe_tabla(c, m2, [0, 7, 2, 8, 6, 9, 9, 10, 12, 11, 15, 12, 17, 13]);
    fg_golpe_caja(c, m2, 3, 106, 71, 127);
    fg_golpe_avance(c, m2, 900, 1);

    var m3 = fg_cadena(c, m2, FG_IN_MP, spr_blitsen_medium_ground, 8, 4, 8, 8);
    fg_golpe_tabla(c, m3, [0, 14, 2, 15, 8, 16, 10, 18, 15, 19, 18, 20]);
    fg_golpe_caja(c, m3, 3, 106, 67, 160);
    fg_golpe_tipo(c, m3, FG_NIVEL_ALTO, 2040);
    fg_golpe_impacto(c, m3, 300, 12);
    fg_golpe_avance(c, m3, 700, 1);

    fg_golpe(c, FG_FUERTE, spr_blitsen_heavy_ground, 11, 4, 18, 12);
    fg_golpe_tabla(c, FG_FUERTE, [0, 0, 3, 1, 6, 2, 9, 3, 11, 4, 15, 5, 20, 6, 25, 7, 29, 8]);
    fg_golpe_caja(c, FG_FUERTE, -3, 127, 114, 169);
    fg_golpe_tipo(c, FG_FUERTE, FG_NIVEL_ALTO, 2040);
    fg_golpe_impacto(c, FG_FUERTE, 900, 13);

    fg_golpe(c, FG_AGACHADO_DEBIL, spr_blitsen_light_crouch, 4, 3, 15, 6);
    fg_golpe_tabla(c, FG_AGACHADO_DEBIL, [0, 0, 2, 1, 4, 2, 10, 3, 16, 4]);
    fg_golpe_caja(c, FG_AGACHADO_DEBIL, 7, 147, 0, 33);
    fg_golpe_tipo(c, FG_AGACHADO_DEBIL, FG_NIVEL_BAJO, 0);

    fg_golpe(c, FG_AGACHADO_MEDIO, spr_blitsen_medium_crouch, 5, 4, 16, 6);
    fg_golpe_tabla(c, FG_AGACHADO_MEDIO, [0, 0, 2, 1, 5, 2, 9, 3, 13, 4, 17, 5, 21, 6]);
    fg_golpe_caja(c, FG_AGACHADO_MEDIO, 4, 134, 0, 116);
    fg_golpe_tipo(c, FG_AGACHADO_MEDIO, FG_NIVEL_BAJO, 1190);

    fg_golpe(c, FG_AGACHADO_FUERTE, spr_blitsen_heavy_crouch, 12, 5, 19, 11);
    fg_golpe_tabla(c, FG_AGACHADO_FUERTE, [0, 0, 3, 1, 6, 2, 8, 3, 10, 4, 12, 5, 15, 6, 18, 7, 21, 8, 24, 9, 27, 10, 30, 11, 33, 12]);
    fg_golpe_caja(c, FG_AGACHADO_FUERTE, 13, 125, 101, 240);
    fg_golpe_tipo(c, FG_AGACHADO_FUERTE, FG_NIVEL_ALTO, 2210);
    fg_golpe_impacto(c, FG_AGACHADO_FUERTE, 700, 12);

    fg_golpe(c, FG_AEREO_DEBIL, spr_blitsen_light_aerial, 5, 6, 0, 6);
    fg_golpe_tabla(c, FG_AEREO_DEBIL, [0, 0, 3, 1, 5, 2, 9, 3, 13, 4, 18, 5]);
    fg_golpe_caja(c, FG_AEREO_DEBIL, 10, 181, 118, 145);

    fg_golpe(c, FG_AEREO_MEDIO, spr_blitsen_medium_aerial, 6, 6, 0, 8);
    fg_golpe_tabla(c, FG_AEREO_MEDIO, [0, 0, 2, 1, 4, 2, 6, 3, 12, 4, 19, 5]);
    fg_golpe_caja(c, FG_AEREO_MEDIO, -4, 98, 108, 146);

    fg_golpe(c, FG_AEREO_FUERTE, spr_blitsen_heavy_aerial, 10, 6, 0, 12);
    fg_golpe_tabla(c, FG_AEREO_FUERTE, [0, 0, 3, 1, 7, 2, 10, 3, 18, 4]);
    fg_golpe_caja(c, FG_AEREO_FUERTE, 31, 143, 43, 145);
    fg_golpe_impacto(c, FG_AEREO_FUERTE, 900, 14);

    var lengua = fg_especial(c, FG_CMD_QCF, FG_TIPO_NORMAL, spr_blitsen_special1, 10, 6, 22, 14);
    fg_especial_boton(c, lengua, FG_IN_MP);
    fg_golpe_tabla(c, lengua, [0, 0, 3, 1, 7, 2, 10, 3, 16, 4, 21, 5, 26, 6, 30, 7]);
    fg_golpe_caja(c, lengua, 10, 343, 101, 138);
    fg_golpe_tipo(c, lengua, FG_NIVEL_ALTO, 2210);
    fg_golpe_impacto(c, lengua, 1200, 12);
    fg_especial_nombre(c, lengua, "TONGUE LASH");

    var flor = fg_especial(c, FG_CMD_BF, FG_TIPO_NORMAL, spr_blitsen_special2, 12, 5, 27, 13);
    fg_especial_boton(c, flor, FG_IN_LP);
    fg_golpe_tabla(c, flor, [0, 0, 3, 1, 6, 2, 9, 3, 12, 4, 17, 5, 22, 6, 27, 7, 32, 8, 36, 9, 39, 10, 42, 11]);
    fg_golpe_caja(c, flor, 361, 510, 0, 150);
    fg_golpe_tipo(c, flor, FG_NIVEL_BAJO, 2040);
    fg_golpe_impacto(c, flor, 1100, 12);
    fg_especial_nombre(c, flor, "FLOWER TRAP");

    var latigo = fg_especial(c, FG_CMD_SUPER, FG_TIPO_NORMAL, spr_blitsen_super_whip, 10, 0, 96, 0);
    fg_especial_boton(c, latigo, FG_IN_MP);
    fg_especial_super(c, latigo, FG_COSTO_SUPER, 2, 10, -1);
    fg_golpe_tabla(c, latigo, [0, 0, 11, 1, 13, 2, 15, 3, 16, 4, 17, 5, 18, 6, 19, 7, 20, 8, 22, 9, 24, 10, 25, 11, 26, 12, 27, 13, 29, 14, 31, 15, 32, 16, 33, 17, 34, 18, 35, 19, 36, 20, 38, 21, 40, 22, 41, 23, 42, 0, 43, 1, 45, 2, 47, 3, 48, 4, 49, 5, 50, 6, 51, 7, 52, 8, 54, 9, 56, 10, 57, 11, 58, 12, 59, 13, 61, 14, 63, 15, 64, 16, 65, 17, 66, 18, 67, 19, 68, 20, 70, 21, 72, 22, 73, 23, 84, 3, 91, 4, 95, 5, 99, 6, 103, 7]);
    fg_golpe_multi(c, latigo, 17, 84, 84);
    fg_multi_golpe(c, latigo, 11, 10, 348, 95, 153, 6, FG_NIVEL_MEDIO, 0, 40, 60, 4);
    fg_multi_golpe(c, latigo, 20, 10, 348, 111, 185, 6, FG_NIVEL_ALTO, 0, 40, 60, 4);
    fg_multi_golpe(c, latigo, 27, 10, 348, 110, 190, 6, FG_NIVEL_ALTO, 0, 40, 60, 4);
    fg_multi_golpe(c, latigo, 36, 10, 332, 4, 116, 7, FG_NIVEL_BAJO, 0, 40, 60, 4);
    fg_multi_golpe(c, latigo, 43, 10, 348, 95, 153, 6, FG_NIVEL_MEDIO, 0, 40, 60, 4);
    fg_multi_golpe(c, latigo, 52, 10, 348, 111, 185, 6, FG_NIVEL_ALTO, 0, 40, 60, 4);
    fg_multi_golpe(c, latigo, 59, 10, 348, 110, 190, 6, FG_NIVEL_ALTO, 0, 40, 60, 4);
    fg_multi_golpe(c, latigo, 68, 10, 332, 4, 116, 14, FG_NIVEL_BAJO, 2720, 0, 1400, 10);
    fg_especial_nombre(c, latigo, "VINE WHIP");

    var lengua_super = fg_super_lengua(c, FG_IN_HP, spr_blitsen_super_grab, FG_COSTO_SUPER2, [128, 172, 272, 288], 92, 143, 6, 2, 10);
    fg_especial_nombre(c, lengua_super, "TONGUE SLAM");

    return c;
}
