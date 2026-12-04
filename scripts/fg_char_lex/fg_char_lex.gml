function fg_char_lex() {
    var c = fg_personaje("LEX", 130);

    c.spr.idle          = spr_lex_idle;
    c.spr.walk          = spr_lex_walk;
    c.spr.walk_atras    = spr_lex_walk_backward;
    c.spr.agachado      = spr_lex_crouch;
    c.spr.salto         = spr_lex_jump;
    c.spr.salto_atras   = spr_lex_jump;
    c.spr.golpeado      = spr_lex_hitstun_ground;
    c.spr.golpeado_aire = spr_lex_hitstun_aerial;
    c.spr.defensa_alta  = spr_lex_defenza_alta;
    c.spr.defensa_baja  = spr_lex_defenza_baja;
    c.spr.derribado     = spr_lex_knockdown;
    c.spr.acostado      = spr_lex_acostado;
    c.spr.agarrado      = spr_lex_grabbed_throw1;
    c.spr.victoria      = spr_lex_win;

    fg_movimiento(c, 304, 256, 2035, 420);
    fg_dash(c, spr_lex_dash, 110, 17);
    fg_correr(c, 620, 22, 8, 600);
    c.paleta = spr_lex_palette;
    c.cara = 1;
    c.intro = [
        { spr : spr_lex_walk, d : 30, fps : 8, loop : true, polvo : false },
        { spr : spr_lex_shot, d : 40, fps : 8, loop : false, polvo : false }
    ];
    fg_sin_backdash(c);
    fg_sin_agarre(c);
    fg_municion(c, 6, 120);
    c.bot_zoner = 1;

    fg_golpe(c, FG_DEBIL,  spr_lex_light_ground,  5, 3, 9,  5);
    fg_golpe(c, FG_MEDIO,  spr_lex_medium_ground, 5, 4, 12, 7);
    fg_golpe(c, FG_FUERTE, spr_lex_heavy_ground,  8, 4, 22, 14);
    fg_golpe(c, FG_AGACHADO_DEBIL,  spr_lex_light_crouch,  4, 4, 12, 6);
    fg_golpe(c, FG_AGACHADO_MEDIO,  spr_lex_medium_crouch, 4, 3, 13, 7);
    fg_golpe(c, FG_AGACHADO_FUERTE, spr_lex_heavy_crouch,  6, 5, 24, 13);
    fg_golpe(c, FG_AEREO_DEBIL,  spr_lex_light_aerial,  4, 10, 0, 6);
    fg_golpe(c, FG_AEREO_MEDIO,  spr_lex_medium_aerial, 5, 6,  0, 7);
    fg_golpe(c, FG_AEREO_FUERTE, spr_lex_heavy_aerial,  8, 6,  0, 14);

    fg_golpe_cuadros(c, FG_DEBIL,  [0, 1], [2], [3, 4]);
    fg_golpe_cuadros(c, FG_MEDIO,  [0, 1], [2], [3, 4]);
    fg_golpe_caja(c, FG_MEDIO, 39, 103, 59, 99);
    fg_golpe_tabla(c, FG_FUERTE, [0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 14, 9, 22, 10]);
    fg_golpe_caja(c, FG_FUERTE, 24, 96, 90, 150);
    fg_golpe_impacto(c, FG_FUERTE, 900, 14);
    fg_golpe_cuadros(c, FG_AGACHADO_DEBIL,  [0, 1],    [2, 3], [4, 5, 6, 7, 8]);
    fg_golpe_caja(c, FG_AGACHADO_DEBIL, 20, 85, 60, 170);
    fg_golpe_tipo(c, FG_AGACHADO_DEBIL, FG_NIVEL_MEDIO, 0);
    fg_golpe_cuadros(c, FG_AGACHADO_MEDIO,  [0, 1],    [2, 3], [4, 5, 6, 7]);
    fg_golpe_cuadros(c, FG_AGACHADO_FUERTE, [0, 1, 2], [3, 4], [5, 6]);
    fg_golpe_caja(c, FG_AGACHADO_FUERTE, 15, 95, 70, 215);
    fg_golpe_tipo(c, FG_AGACHADO_FUERTE, FG_NIVEL_MEDIO, 2200);
    fg_golpe_impacto(c, FG_AGACHADO_FUERTE, 700, 14);
    fg_golpe_cuadros(c, FG_AEREO_DEBIL,  [0],    [1, 2], [3, 4]);
    fg_golpe_caja(c, FG_AEREO_DEBIL, -20, 45, 50, 140);
    fg_golpe_cuadros(c, FG_AEREO_MEDIO,  [0],    [1],    [2]);
    fg_golpe_caja(c, FG_AEREO_MEDIO, 41, 85, 32, 70);
    fg_golpe_cuadros(c, FG_AEREO_FUERTE, [0, 1], [2],    [3]);
    fg_golpe_caja(c, FG_AEREO_FUERTE, 30, 84, 60, 110);
    fg_golpe_impacto(c, FG_AEREO_FUERTE, 900, 12);

    fg_golpe(c, FG_DEBIL_2, spr_lex_light_ground, 6, 3, 11, 5);
    fg_golpe_avance(c, FG_DEBIL_2, 1800, 1);
    fg_golpe_tabla(c, FG_DEBIL_2, [0, 5, 2, 6, 4, 7, 6, 8, 8, 9, 12, 10, 16, 11]);

    var l3 = fg_cadena(c, FG_DEBIL_2, FG_IN_LP, spr_lex_light_ground, 4, 3, 16, 10);
    fg_golpe_caja(c, l3, 0, 77, 108, 140);
    fg_golpe_tipo(c, l3, 0, 2000);
    fg_golpe_impacto(c, l3, 300, 12);
    fg_golpe_avance(c, l3, 700, 1);
    fg_golpe_tabla(c, l3, [0, 12, 4, 13, 7, 14, 12, 15, 17, 16]);

    var m2 = fg_cadena(c, FG_MEDIO, FG_IN_MP, spr_lex_medium_ground, 6, 3, 12, 7);
    fg_golpe_caja(c, m2, 36, 100, 69, 131);
    fg_golpe_avance(c, m2, 470, 1);
    fg_golpe_tabla(c, m2, [0, 5, 2, 6, 4, 7, 6, 8, 9, 9, 12, 10, 15, 11]);

    var m3 = fg_cadena(c, m2, FG_IN_MP, spr_lex_medium_ground, 4, 3, 16, 10);
    fg_golpe_caja(c, m3, 30, 81, 67, 128);
    fg_golpe_tipo(c, m3, 0, 1200);
    fg_golpe_impacto(c, m3, 300, 12);
    fg_golpe_avance(c, m3, 700, 1);
    fg_golpe_tabla(c, m3, [0, 12, 2, 13, 4, 14, 7, 15, 11, 16, 15, 17]);

    var shot = fg_especial_bala(c, FG_CMD_CARGA_AF, FG_IN_LP | FG_IN_HP, spr_lex_shot, 8, 22, 10);
    fg_golpe_tabla(c, shot, [0, 0, 3, 1, 8, 2, 11, 3, 15, 4, 19, 5, 23, 6, 27, 7]);
    fg_golpe_avance(c, shot, -1000, 8);
    fg_bala(c, shot, spr_lex_shot_projectile, spr_lex_shot_fizzle, 75, 99, 22, 150, 0, 0, 1);
    fg_disparo(c, shot, 8, 1670, 1000, 0);
    fg_golpe_municion(c, shot, 1);
    fg_especial_nombre(c, shot, "SHOT");

    var antiaereo = fg_especial_bala(c, FG_CMD_CARGA_AA, FG_IN_LP | FG_IN_HP, spr_lex_shot2, 6, 20, 10);
    fg_golpe_tabla(c, antiaereo, [0, 0, 3, 1, 6, 2, 10, 3, 16, 4]);
    fg_bala(c, antiaereo, spr_lex_shot2_projectile, spr_lex_shotGun_fizzle, 89, 172, 16, 45, 0, 0, 3);
    fg_disparo(c, antiaereo, 6, 1100, 1100, 1100);
    fg_golpe_municion(c, antiaereo, 1);
    fg_especial_nombre(c, antiaereo, "ANTI-AIR SHOT");

    var bomba = fg_especial_bala(c, FG_CMD_BB, FG_IN_LP | FG_IN_MP, spr_lex_bomb, 6, 18, 12);
    fg_golpe_tabla(c, bomba, [0, 0, 3, 1, 6, 2, 12, 3, 18, 4]);
    fg_bala(c, bomba, spr_lex_bomb_projectile, spr_lex_shot_fizzle, 27, 157, 25, 100, 27, 1, 2);
    fg_disparo(c, bomba, 6, 1000, 400, 400);
    fg_especial_nombre(c, bomba, "BOMB");

    var bomba_ex = fg_especial_bala(c, FG_CMD_BB, FG_IN_LP | FG_IN_MP, spr_lex_bomb, 4, 26, 9);
    fg_especial_ex(c, bomba_ex);
    fg_golpe_tabla(c, bomba_ex, [0, 0, 2, 1, 4, 2, 10, 1, 12, 2, 18, 1, 20, 2, 24, 3, 27, 4]);
    fg_golpe_aturde(c, bomba_ex, 28, 14);
    fg_golpe_impacto(c, bomba_ex, 800, 8);
    fg_bala(c, bomba_ex, spr_lex_bomb_projectile, spr_lex_shot_fizzle, 27, 157, 25, 100, 27, 1, -1);
    fg_disparo(c, bomba_ex, 4,  330, 330, 270);
    fg_disparo(c, bomba_ex, 12, 670, 670, 400);
    fg_disparo(c, bomba_ex, 20, 930, 930, 530);
    fg_especial_nombre(c, bomba_ex, "EX BOMBS");

    fg_golpe(c, FG_ATRAS_MEDIO, spr_lex_heavy_f_ground, 5, 5, 22, 9);
    fg_golpe_tabla(c, FG_ATRAS_MEDIO, [0, 0, 2, 1, 4, 2, 5, 3, 7, 4, 9, 5, 11, 6, 15, 7, 20, 8]);
    fg_golpe_caja(c, FG_ATRAS_MEDIO, 0, 80, 90, 200);
    fg_golpe_aturde(c, FG_ATRAS_MEDIO, 18, 12);
    fg_golpe_impacto(c, FG_ATRAS_MEDIO, 500, 10);
    fg_golpe_sube(c, FG_ATRAS_MEDIO, 1400, 4);
    fg_golpe_levanta_aire(c, FG_ATRAS_MEDIO, 1700);
    fg_especial_nombre(c, FG_ATRAS_MEDIO, "RISING KNEE");

    fg_golpe(c, FG_ADELANTE_FUERTE, spr_lex_special_ground, 12, 3, 18, 12);
    fg_golpe_tabla(c, FG_ADELANTE_FUERTE, [0, 0, 2, 1, 4, 6, 6, 7, 8, 10, 10, 11, 12, 15, 15, 16, 21, 17, 25, 18, 29, 19]);
    fg_golpe_caja(c, FG_ADELANTE_FUERTE, 20, 110, 100, 170);
    fg_golpe_tipo(c, FG_ADELANTE_FUERTE, FG_NIVEL_MEDIO, 0);
    fg_golpe_aturde(c, FG_ADELANTE_FUERTE, 20, 14);
    fg_golpe_impacto(c, FG_ADELANTE_FUERTE, 1600, 12);
    fg_golpe_avance(c, FG_ADELANTE_FUERTE, 900, 6);
    fg_golpe_cancelable(c, FG_ADELANTE_FUERTE);
    fg_especial_nombre(c, FG_ADELANTE_FUERTE, "SPIN PUNCH");

    var escopeta = fg_especial(c, FG_CMD_QCF, FG_TIPO_NORMAL, spr_lex_shotgun, 7, 4, 22, 14);
    fg_especial_boton(c, escopeta, FG_IN_HP);
    fg_golpe_tabla(c, escopeta, [0, 0, 7, 1, 9, 2, 12, 3, 18, 4]);
    fg_golpe_caja(c, escopeta, 40, 160, 90, 180);
    fg_golpe_tipo(c, escopeta, FG_NIVEL_MEDIO, 1100);
    fg_golpe_aturde(c, escopeta, 0, 14);
    fg_golpe_impacto(c, escopeta, 1400, 12);
    fg_golpe_municion(c, escopeta, 2);
    fg_especial_nombre(c, escopeta, "SHOTGUN BLAST");

    var trampa = fg_especial_bala(c, FG_CMD_BB, FG_IN_HP, spr_lex_bomb, 6, 18, 12);
    fg_golpe_tabla(c, trampa, [0, 0, 3, 1, 6, 2, 12, 3, 18, 4]);
    fg_bala(c, trampa, spr_lex_bomb_projectile, spr_lex_shot_fizzle, 27, 60, 25, 360, 27, 1, 4);
    fg_disparo(c, trampa, 6, 450, 450, 200);
    fg_bala_trampa(c, trampa);
    fg_golpe_tipo(c, trampa, FG_NIVEL_MEDIO, 1600);
    fg_golpe_impacto(c, trampa, 800, 10);
    fg_especial_nombre(c, trampa, "BOMB TRAP");

    fg_recarga(c, spr_lex_special_ground, 24, 10, 3, [0, 17, 6, 18, 12, 19, 18, 18, 24, 19, 28, 17]);

    var misiles = fg_especial_bala(c, FG_CMD_SUPER, FG_IN_MP, spr_lex_shot, 12, 62, 12);
    fg_especial_super(c, misiles, FG_COSTO_SUPER, 2, 12, -1);
    fg_golpe_tabla(c, misiles, [0, 0, 5, 1, 13, 2, 16, 3, 19, 4, 22, 1, 25, 2, 28, 3, 31, 4, 34, 1, 37, 2, 40, 3, 43, 4, 46, 1, 49, 2, 52, 3, 55, 4, 58, 1, 61, 4, 63, 5, 68, 6, 73, 7]);
    fg_golpe_aturde(c, misiles, 50, 14);
    fg_golpe_impacto(c, misiles, 400, 8);
    fg_golpe_tipo(c, misiles, FG_NIVEL_MEDIO, 0);
    fg_bala(c, misiles, spr_lex_shot_projectile, spr_lex_shot_fizzle, 80, 99, 22, 0, 0, 0, -1);
    fg_bala_busca(c, misiles, 34, 100, 140);
    fg_bala_aspecto(c, misiles, 1.2, make_colour_rgb(255, 140, 40));
    fg_disparo(c, misiles, 13, 300, 0, 90);
    fg_disparo(c, misiles, 25, 380, 0, 90);
    fg_disparo(c, misiles, 37, 460, 0, 90);
    fg_disparo(c, misiles, 49, 540, 0, 90);
    fg_bala_ultimo(c, misiles, 16, 2000, 14);
    fg_especial_nombre(c, misiles, "MISSILE STORM");

    var furia = fg_super_cine(c, FG_IN_HP, FG_COSTO_SUPER2,
        [spr_lex_shot, spr_lex_dash, spr_lex_light_ground, spr_lex_shot2, spr_lex_shotgun, spr_lex_bomb],
        {
            carrera : 3000, cerca : 80, remate_vel : -1400, fin : 70,
            fr_inicio : [], fr_corre : 0, fr_dispara : 2, fr_remate : [18, 3, 12, 4], fr_pega : 5, fr_fin : [24, 6, 12, 7], boom : 0,
            abre :   [0, 158, 94, 162, 2, 0, 135, 60, 4, 3],
            remate : [0, 254, 56, 261, 20, 2160, 1530, 70, 12, 24],
            golpes : [
                [0, 158, 94, 162, 7, 0, 135, 60, 3, 4],
                [0, 147, 85, 153, 7, 0, 135, 60, 3, 4],
                [0, 165, 91, 176, 4, 0, 135, 60, 10, 4],
                [0, 165, 91, 176, 4, 0, 135, 60, 10, 4],
                [0, 165, 91, 176, 5, 0, 135, 60, 12, 4],
                [0, 189, 68, 222, 10, 1350, 135, 60, 8, 6],
                [0, 141, 88, 242, 8, 1080, 135, 60, 2, 6]
            ],
            tl : [
                [0, 2, 5, 500, -1], [4, 2, 7, 0, -1], [8, 2, 8, 0, -1], [10, 2, 9, 0, 0],
                [14, 2, 12, 400, -1], [20, 2, 13, 0, 1], [26, 3, 0, 600, -1], [30, 3, 1, 400, 2],
                [36, 3, 2, 400, 3], [42, 3, 1, 400, 4], [48, 4, 0, 300, -1], [52, 4, 1, 0, 5],
                [56, 4, 2, 0, -1], [60, 5, 1, 0, -1], [64, 5, 2, 0, 6]
            ]
        });
    fg_especial_nombre(c, furia, "LOCK AND LOAD");

    return c;
}
