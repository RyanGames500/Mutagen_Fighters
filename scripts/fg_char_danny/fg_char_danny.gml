function fg_char_danny() {
    var c = fg_personaje("DANNY", 140);

    c.spr.idle          = spr_danny_idle;
    c.spr.walk          = spr_danny_walk;
    c.spr.walk_atras    = spr_danny_walk_backward;
    c.spr.agachado      = spr_danny_crouch;
    c.spr.salto         = spr_danny_jump;
    c.spr.salto_atras   = spr_danny_jump_backward;
    c.spr.golpeado      = spr_danny_hitstun_ground;
    c.spr.golpeado_aire = spr_danny_hitstun_aerial;
    c.spr.defensa_alta  = spr_danny_defenza_alta;
    c.spr.defensa_baja  = spr_danny_defenza_baja;
    c.spr.derribado     = spr_danny_knockdown;
    c.spr.acostado      = spr_danny_acostado;
    c.spr.agarrado      = spr_danny_grabbed_throw1;
    c.spr.victoria      = spr_danny_win;

    c.ancho = 27;
    c.alto = 201;
    c.alto_agachado = 131;
    c.alto_golpe_bajo = 139;
    fg_movimiento(c, 304, 255, 2124, 490);
    fg_dash(c, spr_danny_dash, 172, 24);
    fg_correr(c, 897, 20, 8, 450);
    c.paleta = spr_danny_palette;
    c.cara = 7;
    c.pies = 24;
    c.pal_base = 1;
    c.intro = [
        { spr : spr_danny_walk, d : 70, fps : 6, loop : true, polvo : false },
        { spr : spr_danny_jump, d : 45, fps : 9, loop : false, polvo : true }
    ];
    fg_sin_backdash(c);
    fg_sin_agarre(c);

    fg_golpe(c, FG_DEBIL, spr_danny_light_ground, 5, 4, 6, 2);
    fg_golpe_tabla(c, FG_DEBIL, [0, 0, 2, 1, 5, 2, 7, 3, 9, 4, 11, 5, 13, 6]);
    fg_golpe_caja(c, FG_DEBIL, 8, 85, 113, 139);
    fg_golpe_impacto(c, FG_DEBIL, 920, 4);

    var l2 = fg_cadena(c, FG_DEBIL, FG_IN_LP, spr_danny_light_ground, 5, 4, 8, 5);
    fg_golpe_tabla(c, l2, [0, 7, 2, 8, 5, 10, 8, 10, 11, 11, 13, 12, 15, 13]);
    fg_golpe_caja(c, l2, 7, 93, 113, 139);
    fg_golpe_impacto(c, l2, 1000, 5);
    fg_golpe_avance(c, l2, 900, 1);

    var l3 = fg_cadena(c, l2, FG_IN_LP, spr_danny_light_ground, 7, 5, 10, 5);
    fg_golpe_tabla(c, l3, [0, 14, 2, 15, 5, 16, 7, 17, 10, 19, 14, 20, 18, 21, 20, 22]);
    fg_golpe_caja(c, l3, 0, 109, 104, 155);
    fg_golpe_tipo(c, l3, FG_NIVEL_MEDIO, 1320);
    fg_golpe_impacto(c, l3, 1560, 10);
    fg_golpe_avance(c, l3, 1200, 1);

    fg_golpe(c, FG_MEDIO, spr_danny_medium_ground, 6, 3, 7, 4);
    fg_golpe_tabla(c, FG_MEDIO, [0, 0, 2, 1, 4, 2, 6, 3, 10, 4, 14, 5]);
    fg_golpe_caja(c, FG_MEDIO, 3, 97, 106, 140);
    fg_golpe_impacto(c, FG_MEDIO, 1000, 5);

    var m2 = fg_cadena(c, FG_MEDIO, FG_IN_MP, spr_danny_medium_ground, 5, 4, 6, 5);
    fg_golpe_tabla(c, m2, [0, 6, 2, 7, 5, 8, 9, 9, 13, 10]);
    fg_golpe_caja(c, m2, 2, 105, 111, 154);
    fg_golpe_impacto(c, m2, 1080, 6);
    fg_golpe_avance(c, m2, 750, 1);

    var m3 = fg_cadena(c, m2, FG_IN_MP, spr_danny_medium_ground, 4, 5, 5, 7);
    fg_golpe_tabla(c, m3, [0, 11, 4, 12, 6, 13, 11, 14]);
    fg_golpe_caja(c, m3, 1, 112, 110, 162);
    fg_golpe_tipo(c, m3, FG_NIVEL_MEDIO, 1584);
    fg_golpe_impacto(c, m3, 1880, 9);
    fg_golpe_avance(c, m3, 1200, 1);

    fg_golpe(c, FG_FUERTE, spr_danny_heavy_ground, 6, 7, 9, 8);
    fg_golpe_tabla(c, FG_FUERTE, [0, 0, 3, 1, 6, 2, 8, 3, 10, 4, 12, 5, 15, 7]);
    fg_golpe_caja(c, FG_FUERTE, 0, 81, 105, 173);
    fg_golpe_tipo(c, FG_FUERTE, FG_NIVEL_MEDIO, 1760);
    fg_golpe_aturde(c, FG_FUERTE, 30, 18);
    fg_golpe_impacto(c, FG_FUERTE, 2200, 10);
    fg_golpe_avance(c, FG_FUERTE, 300, 6);

    fg_golpe(c, FG_AGACHADO_DEBIL, spr_danny_light_crouch, 3, 4, 18, 10);
    fg_golpe_tabla(c, FG_AGACHADO_DEBIL, [0, 0, 3, 2, 5, 2, 7, 3, 13, 4, 19, 5]);
    fg_golpe_caja(c, FG_AGACHADO_DEBIL, 3, 89, 1, 26);
    fg_golpe_tipo(c, FG_AGACHADO_DEBIL, FG_NIVEL_BAJO, 0);
    fg_golpe_avance(c, FG_AGACHADO_DEBIL, 600, 3);

    fg_golpe(c, FG_AGACHADO_MEDIO, spr_danny_medium_crouch, 3, 4, 18, 10);
    fg_golpe_tabla(c, FG_AGACHADO_MEDIO, [0, 0, 3, 2, 5, 2, 7, 3, 13, 4, 19, 5]);
    fg_golpe_caja(c, FG_AGACHADO_MEDIO, 3, 89, 1, 26);
    fg_golpe_tipo(c, FG_AGACHADO_MEDIO, FG_NIVEL_BAJO, 880);
    fg_golpe_avance(c, FG_AGACHADO_MEDIO, 600, 3);

    fg_golpe(c, FG_AGACHADO_FUERTE, spr_danny_heavy_crouch, 5, 5, 12, 7);
    fg_golpe_tabla(c, FG_AGACHADO_FUERTE, [0, 0, 3, 1, 5, 2, 7, 3, 9, 4, 11, 5, 13, 6]);
    fg_golpe_caja(c, FG_AGACHADO_FUERTE, 0, 103, 89, 123);
    fg_golpe_tipo(c, FG_AGACHADO_FUERTE, FG_NIVEL_MEDIO, 1584);
    fg_golpe_aturde(c, FG_AGACHADO_FUERTE, 28, 17);
    fg_golpe_impacto(c, FG_AGACHADO_FUERTE, 1560, 9);
    fg_golpe_avance(c, FG_AGACHADO_FUERTE, 600, 5);

    fg_golpe(c, FG_AEREO_DEBIL, spr_danny_light_aerial, 4, 10, 0, 5);
    fg_golpe_tabla(c, FG_AEREO_DEBIL, [0, 0, 4, 1, 14, 2, 24, 3]);
    fg_golpe_caja(c, FG_AEREO_DEBIL, 0, 53, 26, 163);
    fg_golpe_tipo(c, FG_AEREO_DEBIL, FG_NIVEL_ALTO, 0);

    fg_golpe(c, FG_AEREO_MEDIO, spr_danny_medium_aerial, 4, 10, 0, 5);
    fg_golpe_tabla(c, FG_AEREO_MEDIO, [0, 0, 4, 1, 14, 2, 24, 3]);
    fg_golpe_caja(c, FG_AEREO_MEDIO, 0, 53, 26, 163);
    fg_golpe_tipo(c, FG_AEREO_MEDIO, FG_NIVEL_ALTO, 0);

    fg_golpe(c, FG_AEREO_FUERTE, spr_danny_heavy_aerial, 5, 7, 0, 9);
    fg_golpe_tabla(c, FG_AEREO_FUERTE, [0, 0, 3, 1, 5, 2, 7, 3, 9, 4, 11, 5, 13, 6, 15, 7]);
    fg_golpe_caja(c, FG_AEREO_FUERTE, 0, 90, 83, 143);
    fg_golpe_tipo(c, FG_AEREO_FUERTE, FG_NIVEL_ALTO, 1056);
    fg_golpe_aturde(c, FG_AEREO_FUERTE, 32, 19);
    fg_golpe_impacto(c, FG_AEREO_FUERTE, 1480, 10);

    var bola = fg_especial_bala(c, FG_CMD_QCF, FG_IN_MP, spr_danny_power1, 18, 22, 12);
    fg_golpe_tabla(c, bola, [0, 0, 3, 1, 6, 2, 10, 3, 14, 4, 18, 5, 26, 6]);
    fg_bala(c, bola, spr_danny_shuriken, spr_danny_shuriken, 63, 119, 26, 120, 0, 0, 1);
    fg_disparo(c, bola, 18, 267, 267, 0);
    fg_bala_hielo(c, bola, 90, 27, 933);
    c.mv[bola].bala.anim = 2;
    c.mv[bola].bala.estela = 1;
    fg_golpe_aturde(c, bola, 28, 16);
    fg_golpe_impacto(c, bola, 1400, 10);
    fg_especial_nombre(c, bola, "FROST BALL");

    var minas = fg_especial_bala(c, FG_CMD_QCB, FG_IN_MP, spr_danny_power1, 15, 7, 8);
    fg_golpe_tabla(c, minas, [0, 0, 3, 1, 6, 2, 9, 3, 12, 4, 15, 5, 19, 6]);
    fg_bala(c, minas, spr_danny_burbuja, spr_danny_burbuja, 87, 116, 34, 420, 0, 0, 2);
    fg_disparo(c, minas, 15, 0, 0, 0);
    fg_bala_minas(c, minas, [87, 153, 220], [116, 156, 116], 20);
    fg_bala_hielo(c, minas, 90, 0, 0);
    c.mv[minas].bala.anim = 8;
    fg_golpe_aturde(c, minas, 28, 16);
    fg_golpe_impacto(c, minas, 900, 10);
    fg_especial_costo(c, minas, 15);
    fg_especial_nombre(c, minas, "FROST MINES");

    return c;
}
