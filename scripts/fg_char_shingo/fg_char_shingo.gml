function fg_char_shingo() {
    var c = fg_personaje("SHINGO", 160);

    c.spr.idle          = spr_shingo_idle;
    c.spr.walk          = spr_shingo_walk;
    c.spr.walk_atras    = spr_shingo_walk_backward;
    c.spr.agachado      = spr_shingo_crouch;
    c.spr.salto         = spr_shingo_jump;
    c.spr.salto_atras   = spr_shingo_jump_backward;
    c.spr.golpeado      = spr_shingo_idle;
    c.spr.golpeado_aire = spr_shingo_idle;
    c.spr.defensa_alta  = spr_shingo_idle;
    c.spr.defensa_baja  = spr_shingo_idle;
    c.spr.derribado     = spr_shingo_idle;
    c.spr.acostado      = spr_shingo_idle;
    c.spr.agarrado      = spr_shingo_idle;
    c.spr.victoria      = spr_shingo_idle;

    c.ancho = 27;
    c.alto = 200;
    c.alto_agachado = 130;
    c.alto_golpe_bajo = 138;
    fg_movimiento(c, 380, 320, 2213, 560);
    fg_dash(c, spr_shingo_walk, 150, 18);
    fg_correr(c, 900, 20, 8, 450);
    c.cara = 8;
    c.intro = [
        { spr : spr_shingo_walk, d : 70, fps : 6, loop : true, polvo : false },
        { spr : spr_shingo_idle, d : 45, fps : 9, loop : false, polvo : true }
    ];

	fg_golpe(c, FG_DEBIL, spr_shingo_light_ground, 4, 3, 8, 5);
    fg_golpe_tabla(c, FG_DEBIL, [0, 1, 2, 2, 4, 3, 6, 4, 7, 5, 9, 6, 12, 7]);
    fg_golpe_caja(c, FG_DEBIL, 10, 92, 100, 180);
    fg_golpe_aturde(c, FG_DEBIL, 16, 12);

    return c;
}