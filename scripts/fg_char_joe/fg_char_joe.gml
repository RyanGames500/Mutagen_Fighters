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
    fg_dash(c, spr_blocky_dash, 150, 19);
    c.paleta = spr_blocky_palette;
    c.intro = [
        { spr : spr_blocky_runkick, d : 40, fps : 9, loop : false, polvo : true },
        { spr : spr_blocky_runpunch, d : 40, fps : 9, loop : false, polvo : true }
    ];	
    fg_sin_backdash(c);

    fg_golpe(c, FG_DEBIL,  spr_blocky_light_ground,  4,  3,  8,  5);
    fg_golpe(c, FG_MEDIO,  spr_blocky_light_ground2, 6,  3,  13, 9);
    fg_golpe(c, FG_FUERTE, spr_blocky_heavy_ground,  10, 4,  20, 18);
    fg_golpe(c, FG_BAJO,   spr_blocky_light_crouch,  4,  3,  14, 7);
    fg_golpe(c, FG_UPPER,  spr_blocky_heavy_crouch,  9,  4,  24, 14);
    fg_golpe(c, FG_AEREO,  spr_blocky_light_aerial,  5,  10, 0,  10);
    fg_golpe(c, FG_AGARRE, spr_blocky_throw,         5,  5,  25, 0);
    fg_golpe(c, FG_AEREO_MEDIO,  spr_blocky_medium_aerial, 4, 10, 20, 5);
    fg_golpe(c, FG_AEREO_FUERTE, spr_blocky_heavy_aerial,  9, 2,  18, 15);
    fg_golpe(c, FG_LANZA,  spr_blocky_throw,         40, 0,  20, 15);
    fg_golpe_impacto(c, FG_LANZA, 675, 12);
    fg_golpe_tipo(c, FG_LANZA, FG_NIVEL_MEDIO, 1350);

    fg_golpe_cuadros(c, FG_DEBIL,  [0, 1],    [2],    [3, 4]);
    fg_golpe_cuadros(c, FG_MEDIO,  [0, 1],    [2],    [3, 4]);
    fg_golpe_cuadros(c, FG_FUERTE, [0, 1, 2], [3],    [4, 5, 6]);
    fg_golpe_cuadros(c, FG_BAJO,   [0],       [1, 2], [3, 4, 5]);
    fg_golpe_cuadros(c, FG_UPPER,  [0, 1],    [2, 3], [4, 5, 6]);
    fg_golpe_cuadros(c, FG_AEREO,  [0, 1],    [2],    [3]);
    fg_golpe_tabla(c, FG_AGARRE, [0, 0, 5, 1, 9, 2, 22, 3]);
    fg_golpe_caja(c, FG_AEREO_MEDIO, 30, 98, 20, 70);
    fg_golpe_tabla(c, FG_AEREO_MEDIO, [0, 0, 4, 1, 14, 2, 24, 3]);
    fg_golpe_caja(c, FG_AEREO_FUERTE, 17, 103, 30, 128);
    fg_golpe_impacto(c, FG_AEREO_FUERTE, 900, 12);
    fg_golpe_tabla(c, FG_AEREO_FUERTE, [0, 0, 3, 1, 6, 2, 9, 3, 12, 4, 16, 5, 20, 6, 24, 7, 27, 8]);

    fg_golpe(c, FG_DEBIL_2, spr_blocky_light_ground, 4, 3, 11, 5);
    fg_golpe_avance(c, FG_DEBIL_2, 1800, 1);
    fg_golpe_tabla(c, FG_DEBIL_2, [0, 7, 2, 8, 4, 9, 6, 10, 12, 11]);

    var l3 = fg_cadena(c, FG_DEBIL_2, FG_IN_LP, spr_blocky_light_ground, 4, 3, 16, 6);
    fg_golpe_caja(c, l3, 0, 77, 108, 140);
    fg_golpe_tipo(c, l3, 0, 1200);
    fg_golpe_impacto(c, l3, 300, 12);
    fg_golpe_avance(c, l3, 700, 1);
    fg_golpe_tabla(c, l3, [0, 12, 4, 13, 7, 14, 13, 15]);

    var m2 = fg_cadena(c, FG_MEDIO, FG_IN_MP, spr_blocky_light_ground2, 6, 3, 12, 7);
    fg_golpe_caja(c, m2, 36, 100, 69, 131);
    fg_golpe_avance(c, m2, 470, 1);
    fg_golpe_tabla(c, m2, [0, 5, 2, 6, 4, 7, 6, 8, 9, 9, 12, 10, 15, 11]);

    var m3 = fg_cadena(c, m2, FG_IN_MP, spr_blocky_light_ground2, 4, 3, 16, 10);
    fg_golpe_caja(c, m3, 30, 81, 67, 128);
    fg_golpe_tipo(c, m3, 0, 1200);
    fg_golpe_impacto(c, m3, 300, 12);
    fg_golpe_avance(c, m3, 700, 1);
    fg_golpe_tabla(c, m3, [0, 12, 2, 13, 4, 14, 9, 15]);

    fg_golpe_tabla(c, FG_LANZA, [0, 4, 4, 5, 8, 6, 12, 7, 16, 8, 20, 9, 24, 10, 28, 11, 32, 12, 36, 13, 40, 14, 44, 15, 50, 16, 55, 17]);

    var runkick = fg_carrera(c, FG_CMD_BF, FG_IN_MP | FG_IN_HP, spr_blocky_runkick, 5, 15, 10, 10, 1600, 0, 0);
    fg_golpe_caja(c, runkick, 10, 95, 30, 110);
    fg_golpe_impacto(c, runkick, 675, 10);
    fg_golpe_tipo(c, runkick, FG_NIVEL_ALTO, 900);
    fg_golpe_tabla(c, runkick, [0, 0, 5, 1, 9, 2, 13, 3, 18, 4, 23, 5, 27, 6]);
    fg_especial_nombre(c, runkick, "RUNKICK");

    var runpunch = fg_carrera(c, FG_CMD_BB, FG_IN_LP, spr_blocky_runpunch, 6, 16, 8, 12, 1400, 50, 50);
    fg_golpe_caja(c, runpunch, 10, 130, 55, 125);
    fg_golpe_impacto(c, runpunch, 810, 12);
    fg_golpe_tipo(c, runpunch, FG_NIVEL_ALTO, 1080);
    fg_golpe_tabla(c, runpunch, [0, 0, 3, 1, 6, 2, 10, 3, 16, 4, 22, 5]);
    fg_especial_nombre(c, runpunch, "RUNPUNCH");

    var runkick_ex = fg_carrera(c, FG_CMD_BF, FG_IN_LP | FG_IN_MP, spr_blocky_runkick, 3, 15, 13, 5, 2400, 0, 0);
    fg_especial_ex(c, runkick_ex);
    fg_golpe_caja(c, runkick_ex, 10, 105, 30, 110);
    fg_golpe_impacto(c, runkick_ex, 360, 10);
    fg_golpe_tipo(c, runkick_ex, FG_NIVEL_ALTO, 0);
    fg_golpe_aturde_aire(c, runkick_ex, 20);
    fg_segundo_golpe(c, runkick_ex, 14, 8, 5, 900, 13, 1260, 20);
    fg_golpe_tabla(c, runkick_ex, [0, 0, 3, 1, 7, 2, 11, 3, 16, 4, 21, 5, 26, 6]);
    fg_especial_nombre(c, runkick_ex, "EX RUNKICK");

    var runpunch_ex = fg_carrera(c, FG_CMD_BB, FG_IN_LP | FG_IN_MP, spr_blocky_runpunch, 4, 18, 6, 18, 2000, 50, 50);
    fg_especial_ex(c, runpunch_ex);
    fg_golpe_caja(c, runpunch_ex, 10, 145, 55, 130);
    fg_golpe_impacto(c, runpunch_ex, 990, 14);
    fg_golpe_tipo(c, runpunch_ex, FG_NIVEL_ALTO, 1440);
    fg_golpe_tabla(c, runpunch_ex, [0, 0, 2, 1, 4, 2, 8, 3, 14, 4, 20, 5]);
    fg_especial_nombre(c, runpunch_ex, "EX RUNPUNCH");

    var puno = fg_carrera(c, FG_CMD_SUPER, FG_IN_MP, spr_blocky_super_fist, 12, 26, 40, 45, 2600, 40, 120);
    fg_especial_super(c, puno, FG_COSTO_SUPER, 2, 38, 28);
    fg_golpe_caja(c, puno, 10, 170, 30, 170);
    fg_golpe_impacto(c, puno, 1350, 22);
    fg_golpe_tipo(c, puno, FG_NIVEL_ALTO, 1980);
    fg_golpe_tabla(c, puno, [0, 0, 4, 1, 8, 2, 12, 3, 17, 4, 22, 5, 27, 6, 32, 3, 37, 4, 38, 7, 64, 8]);
    fg_especial_nombre(c, puno, "GREAT FIST");

    var furia = fg_super_cine(c, FG_IN_HP, FG_COSTO_SUPER2,
        [spr_blocky_super_fist, spr_blocky_runpunch, spr_blocky_light_ground, spr_blocky_light_ground2],
        {
            carrera : 3000, cerca : 80, remate_vel : 2000, fin : 50,
            abre :   [0, 158, 94, 162, 2, 0, 135, 60, 4, 3],
            remate : [8, 246, 51, 187, 20, 2160, 1530, 50, 12, 24],
            golpes : [
                [0, 158, 94, 162, 7, 0, 135, 60, 4, 4],
                [0, 152, 85, 153, 7, 0, 135, 60, 4, 4],
                [0, 165, 44, 146, 7, 0, 135, 60, 4, 4],
                [0, 158, 41, 143, 9, 1080, 135, 60, 4, 6]
            ],
            tl : [
                [0, 2, 5, 500, -1], [4, 2, 7, 0, -1], [8, 2, 8, 0, -1], [10, 2, 9, 0, 0],
                [14, 2, 12, 400, -1], [20, 2, 13, 0, 1], [24, 3, 5, 400, -1], [28, 3, 7, 0, -1],
                [32, 3, 8, 0, 2], [36, 3, 12, 0, -1], [40, 3, 13, 300, -1], [44, 3, 14, 0, 3]
            ]
        });
    fg_especial_nombre(c, furia, "CHAMPION'S FURY");

    return c;
}
