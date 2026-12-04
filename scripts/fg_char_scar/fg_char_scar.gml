function fg_char_scar() {
    var c = fg_personaje("SCAR", 150);

    c.spr.idle          = spr_scar_idle;
    c.spr.walk          = spr_scar_walk;
    c.spr.walk_atras    = spr_scar_walk_backward;
    c.spr.agachado      = spr_scar_crouch;
    c.spr.salto         = spr_scar_jump;
    c.spr.salto_atras   = spr_scar_jump_backward;
    c.spr.golpeado      = spr_scar_hitstun_ground;
    c.spr.golpeado_aire = spr_scar_hitstun_aerial;
    c.spr.defensa_alta  = spr_scar_defenza_alta;
    c.spr.defensa_baja  = spr_scar_defenza_baja;
    c.spr.derribado     = spr_scar_knockdown;
    c.spr.acostado      = spr_scar_acostado;
    c.spr.agarrado      = spr_scar_grabbed_throw1;
    c.spr.victoria      = spr_scar_win;

    c.ancho = 27;
    c.alto = 210;
    c.alto_agachado = 137;
    c.alto_golpe_bajo = 144;
    fg_movimiento(c, 228, 192, 2301, 350);
    fg_dash(c, spr_scar_dash, 110, 20);
    fg_correr(c, 690, 20, 8, 450);
    c.paleta = spr_scar_palette;
    c.cara = 4;
    c.intro = [
        { spr : spr_scar_walk, d : 70, fps : 6, loop : true, polvo : false },
        { spr : spr_scar_jump, d : 45, fps : 9, loop : false, polvo : true }
    ];
    fg_sin_backdash(c);

    fg_golpe(c, FG_DEBIL, spr_scar_light_ground, 3, 4, 8, 6);
    fg_golpe_tabla(c, FG_DEBIL, [0, 0, 2, 1, 3, 2, 6, 3, 9, 4, 12, 5]);
    fg_golpe_caja(c, FG_DEBIL, 10, 69, 139, 165);
    fg_golpe_aturde(c, FG_DEBIL, 16, 12);

    fg_golpe(c, FG_MEDIO, spr_scar_medium_ground, 5, 4, 8, 8);
    fg_golpe_tabla(c, FG_MEDIO, [0, 0, 2, 1, 4, 2, 5, 3, 8, 4, 10, 5, 12, 6, 14, 7, 16, 8]);
    fg_golpe_caja(c, FG_MEDIO, 10, 140, 78, 180);
    fg_golpe_tipo(c, FG_MEDIO, FG_NIVEL_ALTO, 0);

    var m2 = fg_cadena(c, FG_MEDIO, FG_IN_MP, spr_scar_medium_ground, 6, 4, 8, 5);
    fg_golpe_tabla(c, m2, [0, 9, 2, 10, 4, 11, 6, 12, 10, 13, 13, 14, 16, 15]);
    fg_golpe_caja(c, m2, 10, 151, 58, 84);

    var m3 = fg_cadena(c, m2, FG_IN_MP, spr_scar_medium_ground, 6, 4, 8, 7);
    fg_golpe_tabla(c, m3, [0, 16, 2, 17, 4, 18, 6, 19, 10, 22, 13, 23, 16, 24]);
    fg_golpe_caja(c, m3, 10, 140, 78, 180);
    fg_golpe_tipo(c, m3, FG_NIVEL_ALTO, 2040);
    fg_golpe_impacto(c, m3, 1200, 10);

    fg_golpe(c, FG_FUERTE, spr_scar_heavy_ground, 8, 4, 20, 15);
    fg_golpe_tabla(c, FG_FUERTE, [0, 0, 2, 1, 4, 2, 6, 3, 7, 4, 8, 5, 12, 6, 16, 7, 20, 8, 24, 9, 28, 10, 31, 11]);
    fg_golpe_caja(c, FG_FUERTE, 10, 133, 98, 174);
    fg_golpe_tipo(c, FG_FUERTE, FG_NIVEL_MEDIO, 1360);
    fg_golpe_aturde(c, FG_FUERTE, 16, 24);
    fg_golpe_impacto(c, FG_FUERTE, 2000, 12);
    fg_golpe_avance(c, FG_FUERTE, 400, 8);

    fg_golpe(c, FG_AGACHADO_DEBIL, spr_scar_light_crouch, 4, 4, 8, 5);
    fg_golpe_tabla(c, FG_AGACHADO_DEBIL, [0, 0, 1, 1, 3, 2, 4, 3, 7, 4, 10, 5, 13, 6, 15, 7]);
    fg_golpe_caja(c, FG_AGACHADO_DEBIL, 4, 98, 0, 27);
    fg_golpe_aturde(c, FG_AGACHADO_DEBIL, 16, 12);

    fg_golpe(c, FG_AGACHADO_MEDIO, spr_scar_medium_crouch, 6, 4, 14, 7);
    fg_golpe_tabla(c, FG_AGACHADO_MEDIO, [0, 0, 2, 1, 4, 2, 6, 3, 10, 4, 14, 5, 18, 6, 22, 7]);
    fg_golpe_caja(c, FG_AGACHADO_MEDIO, 10, 147, 48, 194);
    fg_golpe_tipo(c, FG_AGACHADO_MEDIO, FG_NIVEL_BAJO, 0);
    fg_golpe_aturde(c, FG_AGACHADO_MEDIO, 16, 18);
    fg_golpe_impacto(c, FG_AGACHADO_MEDIO, 600, 8);
    fg_golpe_avance(c, FG_AGACHADO_MEDIO, 400, 6);

    fg_golpe(c, FG_AGACHADO_FUERTE, spr_scar_heavy_crouch, 10, 5, 22, 14);
    fg_golpe_tabla(c, FG_AGACHADO_FUERTE, [0, 0, 2, 1, 5, 2, 7, 3, 9, 4, 10, 5, 13, 6, 16, 7, 19, 8, 22, 9, 25, 10, 28, 11, 31, 12, 34, 13]);
    fg_golpe_caja(c, FG_AGACHADO_FUERTE, 10, 154, 120, 196);
    fg_golpe_tipo(c, FG_AGACHADO_FUERTE, FG_NIVEL_MEDIO, 2380);
    fg_golpe_aturde(c, FG_AGACHADO_FUERTE, 38, 24);
    fg_golpe_impacto(c, FG_AGACHADO_FUERTE, 400, 12);
    fg_golpe_avance(c, FG_AGACHADO_FUERTE, 300, 10);
    fg_golpe_combo(c, FG_AGACHADO_MEDIO, FG_IN_HP, FG_AGACHADO_FUERTE);

    fg_golpe(c, FG_AEREO_DEBIL, spr_scar_light_aerial, 4, 5, 0, 5);
    fg_golpe_tabla(c, FG_AEREO_DEBIL, [0, 0, 2, 1, 4, 2, 8, 3, 12, 4, 16, 5]);
    fg_golpe_caja(c, FG_AEREO_DEBIL, 10, 140, 34, 196);

    fg_golpe(c, FG_AEREO_MEDIO, spr_scar_medium_aerial, 5, 5, 0, 12);
    fg_golpe_tabla(c, FG_AEREO_MEDIO, [0, 0, 3, 1, 5, 2, 8, 3, 11, 4, 14, 5, 17, 6, 20, 7, 23, 8, 25, 9]);
    fg_golpe_caja(c, FG_AEREO_MEDIO, 9, 78, 46, 132);

    fg_golpe(c, FG_AEREO_FUERTE, spr_scar_heavy_aerial, 9, 5, 0, 12);
    fg_golpe_tabla(c, FG_AEREO_FUERTE, [0, 0, 3, 1, 6, 2, 9, 3, 11, 4, 14, 5, 17, 6, 20, 7, 22, 8, 24, 9, 26, 10, 28, 11, 30, 12, 32, 13]);
    fg_golpe_caja(c, FG_AEREO_FUERTE, 9, 78, 46, 132);
    fg_golpe_tipo(c, FG_AEREO_FUERTE, FG_NIVEL_ALTO, 0);
    fg_golpe_impacto(c, FG_AEREO_FUERTE, 800, 12);

    fg_golpe(c, FG_AGARRE, spr_scar_special1_ground, 5, 5, 25, 0);
    fg_golpe_tabla(c, FG_AGARRE, [0, 0, 5, 3, 9, 4, 22, 5]);
    fg_golpe(c, FG_LANZA, spr_scar_special1_ground, 80, 0, 20, 15);
    fg_golpe_tabla(c, FG_LANZA, [0, 6, 6, 7, 12, 8, 18, 11, 26, 13, 32, 14, 38, 16, 46, 18, 52, 19, 58, 21, 64, 23, 70, 25, 80, 27, 84, 29, 88, 30, 92, 31, 96, 32]);
    fg_golpe_impacto(c, FG_LANZA, 1800, 13);
    fg_golpe_tipo(c, FG_LANZA, FG_NIVEL_MEDIO, 1700);
    fg_agarre_pos(c, 70, 19, [18, 4, 38, 10, 58, 4]);

    c.poses = [spr_scar_heavy_crouch, spr_scar_slam, spr_scar_idle];
    var muro = fg_super_fuego(c, FG_IN_MP, 1, FG_COSTO_SUPER, 2, 10, 8, 16, 22);
    fg_especial_nombre(c, muro, "FIRE WALL");
    var bateo = fg_super_fuego(c, FG_IN_HP, 2, FG_COSTO_SUPER2, 3, 0, 5, 20, 0);
    fg_especial_nombre(c, bateo, "INFERNO SLAM");

    return c;
}
