function fg_char_saori() {
    var c = fg_personaje("SAORI", 130);

    c.spr.idle          = spr_saori_idle;
    c.spr.walk          = spr_saori_walk;
    c.spr.walk_atras    = spr_saori_walk_backward;
    c.spr.agachado      = spr_saori_crouch;
    c.spr.salto         = spr_saori_jump;
    c.spr.salto_atras   = spr_saori_jump_backward;
    c.spr.golpeado      = spr_saori_hitstun_ground;
    c.spr.golpeado_aire = spr_saori_hitstun_aerial;
    c.spr.defensa_alta  = spr_saori_defenza_alta;
    c.spr.defensa_baja  = spr_saori_defenza_baja;
    c.spr.derribado     = spr_saori_knockdown;
    c.spr.acostado      = spr_saori_acostado;
    c.spr.agarrado      = spr_saori_grabbed_throw1;
    c.spr.victoria      = spr_saori_win;

    c.alto = 172;
    c.alto_agachado = 113;
    c.alto_golpe_bajo = 118;
    fg_movimiento(c, 684, 575, 2567, 700);
    fg_dash(c, spr_saori_dash, 220, 22);
    fg_correr(c, 1300, 26, 8, 900);
    c.paleta = spr_saori_palette;
    c.cara = 3;
    c.cadena_aire = 1;
    c.intro = [
        { spr : spr_saori_special_divekick, d : 30, fps : 12, loop : true, polvo : true },
        { spr : spr_saori_walk, d : 40, fps : 9, loop : true, polvo : false }
    ];
    fg_sin_backdash(c);
    fg_sin_agarre(c);

    fg_golpe(c, FG_DEBIL, spr_saori_light_ground, 4, 3, 7, 5);
    fg_golpe_tabla(c, FG_DEBIL, [0, 0, 2, 1, 3, 2, 4, 3, 6, 4, 9, 5, 11, 6, 13, 7]);
    fg_golpe_caja(c, FG_DEBIL, 6, 100, 101, 143);

    fg_golpe(c, FG_DEBIL_2, spr_saori_light_ground, 8, 4, 6, 5);
    fg_golpe_tabla(c, FG_DEBIL_2, [0, 8, 2, 9, 5, 10, 8, 11, 11, 12, 13, 13, 15, 14, 17, 15]);
    fg_golpe_caja(c, FG_DEBIL_2, 7, 93, 102, 162);
    fg_golpe_avance(c, FG_DEBIL_2, 2000, 1);

    var l3 = fg_cadena(c, FG_DEBIL_2, FG_IN_LP, spr_saori_light_ground, 6, 5, 7, 6);
    fg_golpe_tabla(c, l3, [0, 16, 2, 17, 4, 18, 6, 19, 8, 20, 10, 21, 12, 22, 14, 23, 16, 24]);
    fg_golpe_caja(c, l3, 5, 115, 102, 136);
    fg_golpe_tipo(c, l3, FG_NIVEL_MEDIO, 2040);
    fg_golpe_impacto(c, l3, 300, 5);
    fg_golpe_avance(c, l3, 1100, 1);

    fg_golpe(c, FG_MEDIO, spr_saori_medium_ground, 4, 4, 6, 5);
    fg_golpe_tabla(c, FG_MEDIO, [0, 0, 2, 1, 4, 2, 6, 3, 8, 4, 10, 5, 11, 6, 12, 7, 13, 8]);
    fg_golpe_caja(c, FG_MEDIO, 11, 88, 106, 158);

    var m2 = fg_cadena(c, FG_MEDIO, FG_IN_MP, spr_saori_medium_ground, 8, 4, 6, 5);
    fg_golpe_tabla(c, m2, [0, 9, 3, 10, 8, 11, 10, 12, 12, 13, 14, 14, 15, 15, 16, 16, 17, 17]);
    fg_golpe_caja(c, m2, 10, 104, 84, 126);
    fg_golpe_avance(c, m2, 1500, 1);

    var m3 = fg_cadena(c, m2, FG_IN_MP, spr_saori_medium_ground, 4, 4, 6, 7);
    fg_golpe_tabla(c, m3, [0, 18, 2, 19, 4, 20, 6, 22, 9, 23, 12, 24]);
    fg_golpe_caja(c, m3, 7, 110, 103, 155);
    fg_golpe_tipo(c, m3, FG_NIVEL_MEDIO, 2550);
    fg_golpe_impacto(c, m3, 300, 8);
    fg_golpe_avance(c, m3, 900, 1);

    fg_golpe(c, FG_FUERTE, spr_saori_heavy_ground, 8, 5, 17, 15);
    fg_golpe_tabla(c, FG_FUERTE, [0, 0, 4, 1, 8, 2, 10, 3, 13, 4, 16, 5, 19, 6, 22, 7, 25, 8, 27, 9, 29, 10]);
    fg_golpe_caja(c, FG_FUERTE, 10, 103, 95, 137);
    fg_golpe_tipo(c, FG_FUERTE, FG_NIVEL_MEDIO, 0);
    fg_golpe_aturde(c, FG_FUERTE, 24, 16);
    fg_golpe_impacto(c, FG_FUERTE, 1500, 12);
    fg_golpe_avance(c, FG_FUERTE, 500, 8);

    fg_golpe(c, FG_AGACHADO_DEBIL, spr_saori_light_crouch, 4, 4, 8, 5);
    fg_golpe_tabla(c, FG_AGACHADO_DEBIL, [0, 0, 2, 1, 4, 2, 7, 3, 10, 4, 12, 5, 14, 6]);
    fg_golpe_caja(c, FG_AGACHADO_DEBIL, 10, 79, 46, 132);

    fg_golpe(c, FG_AGACHADO_MEDIO, spr_saori_medium_crouch, 5, 4, 14, 7);
    fg_golpe_tabla(c, FG_AGACHADO_MEDIO, [0, 0, 3, 1, 5, 2, 11, 3, 15, 4, 18, 5, 21, 6]);
    fg_golpe_caja(c, FG_AGACHADO_MEDIO, 10, 79, 0, 132);
    fg_golpe_tipo(c, FG_AGACHADO_MEDIO, FG_NIVEL_BAJO, 850);
    fg_golpe_avance(c, FG_AGACHADO_MEDIO, 500, 5);

    fg_golpe(c, FG_AGACHADO_FUERTE, spr_saori_heavy_crouch, 8, 5, 17, 15);
    fg_golpe_tabla(c, FG_AGACHADO_FUERTE, [0, 0, 4, 1, 8, 2, 14, 3, 20, 4, 26, 5]);
    fg_golpe_caja(c, FG_AGACHADO_FUERTE, 10, 73, 101, 177);
    fg_golpe_tipo(c, FG_AGACHADO_FUERTE, FG_NIVEL_MEDIO, 1870);
    fg_golpe_impacto(c, FG_AGACHADO_FUERTE, 800, 12);

    fg_golpe(c, FG_AEREO_DEBIL, spr_saori_light_aerial, 4, 5, 0, 5);
    fg_golpe_tabla(c, FG_AEREO_DEBIL, [0, 0, 4, 1, 8, 2, 12, 3, 15, 4]);
    fg_golpe_caja(c, FG_AEREO_DEBIL, 6, 83, 120, 150);

    fg_golpe(c, FG_AEREO_MEDIO, spr_saori_medium_aerial, 5, 5, 0, 7);
    fg_golpe_tabla(c, FG_AEREO_MEDIO, [0, 0, 5, 1, 9, 2, 13, 3, 17, 4, 21, 5]);
    fg_golpe_caja(c, FG_AEREO_MEDIO, 10, 72, 25, 59);

    fg_golpe(c, FG_AEREO_FUERTE, spr_saori_heavy_aerial, 6, 8, 0, 12);
    fg_golpe_tabla(c, FG_AEREO_FUERTE, [0, 0, 6, 1, 10, 2, 15, 3, 20, 4, 25, 5]);
    fg_golpe_caja(c, FG_AEREO_FUERTE, -1, 67, 30, 72);
    fg_golpe_impacto(c, FG_AEREO_FUERTE, 900, 12);

    var picada = fg_especial(c, FG_CMD_BB, FG_TIPO_PICADA, spr_saori_special_divekick, 2, 20, 5, 10);
    fg_especial_boton(c, picada, FG_IN_LP | FG_IN_MP);
    fg_especial_picada(c, picada, 1400, 1600);
    fg_golpe_tabla(c, picada, [0, 0, 2, 1, 4, 2, 6, 3, 8, 4, 10, 5, 12, 6, 14, 1, 16, 2, 18, 3, 20, 4, 22, 5, 24, 6]);
    fg_golpe_caja(c, picada, -2, 100, 13, 81);
    fg_golpe_aturde(c, picada, 22, 14);
    fg_golpe_impacto(c, picada, 800, 8);
    fg_especial_costo(c, picada, 0);
    fg_especial_nombre(c, picada, "DIVE KICK");

    var dp = fg_especial(c, FG_CMD_QCF, FG_TIPO_NORMAL, spr_saori_special_shoryu, 3, 5, 60, 10);
    fg_especial_boton(c, dp, FG_IN_LP | FG_IN_MP);
    fg_golpe_tabla(c, dp, [0, 0, 3, 1, 5, 2, 7, 3, 21, 4, 25, 5, 28, 6]);
    fg_golpe_caja(c, dp, 10, 77, 98, 184);
    fg_golpe_tipo(c, dp, FG_NIVEL_MEDIO, 3400);
    fg_golpe_impacto(c, dp, 1200, 12);
    fg_golpe_avance(c, dp, 700, 3);
    fg_golpe_sube(c, dp, 2212, 3);
    fg_golpe_aterriza(c, dp, 20);
    fg_especial_invencible(c, dp, 5);
    fg_especial_nombre(c, dp, "RISING KICK");

    c.poses = [spr_saori_crouch, spr_saori_super_tumble, spr_saori_special_divekick, spr_saori_special_shoryu, spr_saori_light_aerial, spr_saori_medium_aerial, spr_saori_idle];
    var clavadas = fg_super_asalto(c, FG_IN_MP, 1, FG_COSTO_SUPER, 2, 12, 14, 24);
    fg_especial_nombre(c, clavadas, "TRIPLE DIVE");
    var combo_aereo = fg_super_asalto(c, FG_IN_HP, 2, FG_COSTO_SUPER2, 3, 10, 5, 22);
    fg_especial_nombre(c, combo_aereo, "SKY RUSH");

    return c;
}
