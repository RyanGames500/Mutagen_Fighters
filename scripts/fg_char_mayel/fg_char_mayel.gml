function fg_char_mayel() {
    var c = fg_personaje("MAYEL", 130);

    c.spr.idle          = spr_mayel_idle;
    c.spr.walk          = spr_mayel_walk;
    c.spr.walk_atras    = spr_mayel_walk_backward;
    c.spr.agachado      = spr_mayel_crouch;
    c.spr.salto         = spr_mayel_jump;
    c.spr.salto_atras   = spr_mayel_jump_backward;
    c.spr.golpeado      = spr_mayel_hitstun_ground;
    c.spr.golpeado_aire = spr_mayel_hitstun_aerial;
    c.spr.defensa_alta  = spr_mayel_defenza_alta;
    c.spr.defensa_baja  = spr_mayel_defenza_baja;
    c.spr.derribado     = spr_mayel_knockdown;
    c.spr.acostado      = spr_mayel_acostado;
    c.spr.agarrado      = spr_mayel_grabbed_throw1;
    c.spr.victoria      = spr_mayel_win;

    c.ancho = 27;
    c.alto = 121;
    c.alto_agachado = 79;
    c.alto_golpe_bajo = 83;
    fg_movimiento(c, 456, 383, 2213, 630);
    fg_dash(c, spr_mayel_dash, 182, 22);
    fg_correr(c, 1035, 20, 8, 450);
    c.paleta = spr_mayel_palette;
    c.cara = 6;
    c.pies = 19;
    c.intro = [
        { spr : spr_mayel_walk, d : 70, fps : 6, loop : true, polvo : false },
        { spr : spr_mayel_jump, d : 45, fps : 9, loop : false, polvo : true }
    ];
    fg_sin_backdash(c);

	fg_golpe(c, FG_AEREO_FUERTE, spr_mayel_heavy_aerial, 8, 5, 0, 14);
	fg_golpe_tabla(c, FG_AEREO_FUERTE, [0, 0, 4, 1, 8, 2, 12, 3, 17, 4, 22, 5]);
	fg_golpe_caja(c, FG_AEREO_FUERTE, 10, 64, 9, 83);
	fg_golpe_impacto(c, FG_AEREO_FUERTE, 2040, 12);

	fg_golpe(c, FG_AGACHADO_FUERTE, spr_mayel_heavy_crouch, 10, 4, 20, 12);
	fg_golpe_tabla(c, FG_AGACHADO_FUERTE, [0, 0, 6, 1, 10, 2, 14, 3, 18, 4, 22, 5, 26, 6, 30, 7, 32, 8]);
	fg_golpe_caja(c, FG_AGACHADO_FUERTE, 9, 56, 36, 64);
	fg_golpe_tipo(c, FG_AGACHADO_FUERTE, FG_NIVEL_BAJO, 1700);
	fg_golpe_impacto(c, FG_AGACHADO_FUERTE, 1560, 10);
	fg_golpe_avance(c, FG_AGACHADO_FUERTE, 600, 10);

	fg_golpe(c, FG_FUERTE, spr_mayel_heavy_ground, 9, 4, 17, 15);
	fg_golpe_tabla(c, FG_FUERTE, [0, 0, 4, 1, 9, 2, 12, 3, 15, 4, 18, 5, 21, 6, 24, 7, 27, 8, 29, 9]);
	fg_golpe_caja(c, FG_FUERTE, 10, 106, 39, 104);
	fg_golpe_tipo(c, FG_FUERTE, FG_NIVEL_MEDIO, 1760);
	fg_golpe_aturde(c, FG_FUERTE, 40, 24);
	fg_golpe_impacto(c, FG_FUERTE, 2200, 13);

	fg_golpe(c, FG_AEREO_DEBIL, spr_mayel_light_aerial, 4, 2, 0, 5);
	fg_golpe_tabla(c, FG_AEREO_DEBIL, [0, 0, 4, 1, 14, 2, 24, 3]);
	fg_golpe_caja(c, FG_AEREO_DEBIL, 3, 58, 55, 83);
	fg_golpe_tipo(c, FG_AEREO_DEBIL, FG_NIVEL_ALTO, 0);
	fg_golpe_aturde(c, FG_AEREO_DEBIL, 30, 18);
	fg_golpe_impacto(c, FG_AEREO_DEBIL, 840, 10);

	fg_golpe(c, FG_AGACHADO_DEBIL, spr_mayel_light_crouch, 4, 3, 11, 6);
	fg_golpe_tabla(c, FG_AGACHADO_DEBIL, [0, 0, 2, 1, 4, 2, 7, 3, 10, 4, 13, 5, 16, 6]);
	fg_golpe_caja(c, FG_AGACHADO_DEBIL, 10, 79, 84, 140);
	fg_golpe_impacto(c, FG_AGACHADO_DEBIL, 1080, 10);

	fg_golpe(c, FG_DEBIL, spr_mayel_light_ground, 5, 4, 6, 5);
	fg_golpe_tabla(c, FG_DEBIL, [0, 0, 2, 1, 5, 2, 8, 3, 12, 4]);
	fg_golpe_caja(c, FG_DEBIL, 10, 79, 67, 113);
	fg_golpe_impacto(c, FG_DEBIL, 1000, 10);

	var l2 = fg_cadena(c, FG_DEBIL, FG_IN_LP, spr_mayel_light_ground, 10, 4, 6, 5);
	fg_golpe_tabla(c, l2, [0, 5, 3, 6, 5, 7, 8, 8, 10, 7, 13, 8, 17, 8]);
	fg_golpe_caja(c, l2, 10, 89, 67, 113);
	fg_golpe_impacto(c, l2, 1000, 10);
	fg_golpe_avance(c, l2, 1050, 1);

	var l3 = fg_cadena(c, l2, FG_IN_LP, spr_mayel_light_ground, 4, 6, 4, 5);
	fg_golpe_tabla(c, l3, [0, 9, 2, 10, 4, 13, 7, 15, 10, 16, 12, 17, 13, 18]);
	fg_golpe_caja(c, l3, 10, 148, 60, 106);
	fg_golpe_tipo(c, l3, FG_NIVEL_MEDIO, 2200);
	fg_golpe_aturde(c, l3, 40, 24);
	fg_golpe_impacto(c, l3, 920, 10);
	fg_golpe_avance(c, l3, 1500, 1);

	fg_golpe(c, FG_AEREO_MEDIO, spr_mayel_medium_aerial, 4, 3, 0, 7);
	fg_golpe_tabla(c, FG_AEREO_MEDIO, [0, 0, 4, 0]);
	fg_golpe_caja(c, FG_AEREO_MEDIO, 10, 77, 45, 73);
	fg_golpe_impacto(c, FG_AEREO_MEDIO, 1080, 10);

	fg_golpe(c, FG_AGACHADO_MEDIO, spr_mayel_medium_crouch, 5, 6, 6, 7);
	fg_golpe_tabla(c, FG_AGACHADO_MEDIO, [0, 0, 3, 1, 5, 3, 8, 4, 11, 5, 14, 6]);
	fg_golpe_caja(c, FG_AGACHADO_MEDIO, 10, 60, 49, 95);
	fg_golpe_tipo(c, FG_AGACHADO_MEDIO, FG_NIVEL_BAJO, 0);
	fg_golpe_impacto(c, FG_AGACHADO_MEDIO, 1000, 10);

	fg_golpe(c, FG_MEDIO, spr_mayel_medium_ground, 6, 4, 5, 4);
	fg_golpe_tabla(c, FG_MEDIO, [0, 0, 3, 1, 6, 2, 9, 3, 12, 4]);
	fg_golpe_caja(c, FG_MEDIO, 6, 52, 52, 99);
	fg_golpe_impacto(c, FG_MEDIO, 1000, 10);

	var m2 = fg_cadena(c, FG_MEDIO, FG_IN_MP, spr_mayel_medium_ground, 6, 4, 8, 4);
	fg_golpe_tabla(c, m2, [0, 5, 3, 6, 6, 8, 9, 8, 12, 9, 15, 10, 17, 11]);
	fg_golpe_caja(c, m2, 6, 52, 52, 99);
	fg_golpe_impacto(c, m2, 1000, 10);
	fg_golpe_avance(c, m2, 1050, 1);

	var m3 = fg_cadena(c, m2, FG_IN_MP, spr_mayel_medium_ground, 9, 6, 6, 7);
	fg_golpe_tabla(c, m3, [0, 12, 3, 13, 6, 14, 9, 15, 12, 16, 15, 17, 18, 18, 20, 19]);
	fg_golpe_caja(c, m3, 6, 52, 52, 99);
	fg_golpe_tipo(c, m3, FG_NIVEL_MEDIO, 1700);
	fg_golpe_impacto(c, m3, 1560, 10);
	fg_golpe_avance(c, m3, 1500, 1);


    fg_golpe(c, FG_AGARRE, spr_mayel_grab, 6, 4, 20, 0);
    fg_golpe_tabla(c, FG_AGARRE, [0, 0, 3, 1, 6, 2, 14, 3]);
    fg_golpe(c, FG_LANZA, spr_mayel_grab, 28, 0, 14, 14);
    fg_golpe_tabla(c, FG_LANZA, [0, 2, 6, 3, 12, 4, 18, 5, 24, 6, 35, 8]);
    fg_golpe_impacto(c, FG_LANZA, 1450, 10);
    fg_golpe_tipo(c, FG_LANZA, FG_NIVEL_MEDIO, 1100);
    fg_agarre_pos(c, 15, 0, [999, 0]);
    c.agarre_bb = 2;
    c.aire_esp = 1;

    var bumeran = fg_especial_bala(c, FG_CMD_BF, FG_IN_MP, spr_mayel_boomerang, 8, 16, 10);
    fg_golpe_tabla(c, bumeran, [0, 0, 4, 1, 8, 3, 18, 4, 22, 5]);
    fg_bala(c, bumeran, spr_mayel_boomerang_projectile, spr_mayel_martillo_destroy, 29, 98, 37, 0, 0, 0, 1);
    fg_disparo(c, bumeran, 8, 900, 900, 0);
    fg_bala_regresa(c, bumeran);
    fg_especial_nombre(c, bumeran, "BOOMERANG");

    var martillo = fg_especial_bala(c, FG_CMD_QCF, FG_IN_LP | FG_IN_HP, spr_mayel_lanza_martillo, 8, 16, 12);
    fg_golpe_tabla(c, martillo, [0, 0, 4, 1, 8, 3, 18, 4, 22, 5]);
    fg_bala(c, martillo, spr_mayel_martillo_projectile, spr_mayel_martillo_destroy, 92, 52, 37, 100, 29, 0, 1);
    fg_disparo(c, martillo, 8, 364, 364, 1091);
    fg_especial_nombre(c, martillo, "HAMMER TOSS");

    var vuelo = fg_especial(c, FG_CMD_BF, FG_TIPO_PICADA, spr_mayel_fly, 7, 22, 14, 11);
    c.mv[vuelo].boton = FG_IN_MP;
    c.mv[vuelo].vuelo = 1;
    fg_especial_picada(c, vuelo, 1309, 364);
    fg_golpe_caja(c, vuelo, 0, 109, 39, 113);
    fg_golpe_tipo(c, vuelo, FG_NIVEL_ALTO, 1150);
    fg_golpe_aturde(c, vuelo, 38, 18);
    fg_golpe_impacto(c, vuelo, 1000, 9);
    fg_golpe_tabla(c, vuelo, [0, 0, 7, 2, 9, 1, 11, 0, 13, 3, 15, 2, 17, 1, 19, 0, 21, 3, 23, 2, 25, 1, 27, 0, 29, 3]);
    fg_especial_nombre(c, vuelo, "FLYING DIVE");

    c.poses = [spr_mayel_super_giro, spr_mayel_heavy_ground, spr_mayel_jump, spr_mayel_light_ground, spr_mayel_medium_ground, spr_mayel_idle];
    var tornado = fg_super_tornado(c, FG_IN_MP, 1, FG_COSTO_SUPER, 2, 3, 5, 12);
    fg_especial_nombre(c, tornado, "TORNADO");
    var jonron = fg_super_tornado(c, FG_IN_HP, 2, FG_COSTO_SUPER2, 3, 3, 0, 15);
    fg_especial_nombre(c, jonron, "HOME RUN");

    return c;
}
