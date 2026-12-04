# Notas para Claude: Rebobina / Mutagen Fighters

Léelas al empezar un chat nuevo. Proyecto: `C:\Users\Hans\Documents\Rebobina`.
Referencia del juego viejo (GGMR, "Mortal Master"): `C:\Users\Hans\GameMakerProjects\Mortal_Master_Gamdato.yyp\` (es una carpeta).

## Cómo trabajar con Ryan
- Español, casual, decirle "bro", sin tecnicismos.
- Cambios visuales: primero preview (GIF/imagen) y esperar a que elija.
- No quitar ni cambiar nada que funcione sin preguntar.
- Ser sincero con lo no probado; terminar con "qué probar".
- Código sin comentarios. Funciones delicadas: según el manual de GameMaker.
- Se puede escribir directo en sus archivos: antes, stage del archivo actual del dispositivo y comparar; al escribir, usar expectedMtimeMs. Archivos en CRLF.
- Si se tocan .yy/.yyp: GameMaker cerrado (sin guardar) y reabrir después. GameMaker reordena el .yyp: rehacerlo siempre desde la copia actual del dispositivo.
- Nunca poner en nada público el ID/clave de Gamdato (`scripts/fg_gamdato`). No pedir acceso a AppData.
- Gastar pocos tokens: leer el personaje viejo con scripts que resuman, importar sprites en lote, que Ryan reporte todos los fallos en un mensaje.

## Motor (simulación determinista con enteros, rollback)
- Scripts: `fg_sim` (simulación), `fg_personajes` (datos y helpers), `fg_char_joe` (Joe), `fg_draw` (dibujo e intro), `mf_ui` (menús, HUD, Training, lista de movimientos), `fg_input` (CPU), `fg_sonido`.
- Estado nuevo del jugador: agregarlo en fg_player_new / fg_reset_round / fg_copy_into / fg_checksum / fg_describe (o a la lista fg_campos_fx).
- Al cambiar la simulación, subir `FG_SIM_VERSION` en fg_personajes (va en **26**).
- Unidades: velocidades 1:1 con GGMR px/frame (x100 sub); geometría = px GGMR x 2/3; 1 px de sprite = 4 unidades de sim (FG_SC 4).
- Golpes por datos: `fg_mv_nuevo(st, ac, rc, x1, x2, y1, y2, dmg, hs, bs, push, stop, lvl, launch, crouch)` y campos extra (tipo, cmd, aire, boton, inv, vel, costo, ex, freno, rc_hit, g2, nivel_fx, avance/avance_t, lev_aire, cine...). Animación: `fg_golpe(c, cual, spr, st, ac, rc, dmg)` + `fg_golpe_tabla(c, cual, [t, cuadro, ...])`.
- Slots de golpes: 0-11 normales, 12 F+M, 13 B+M, 14 F+L, 15 L,L, 16 F+H (opcionales, solo si el personaje tiene sprite); especiales desde `FG_MV_ESP0 = 17`.
- Sin agarre: `fg_sin_agarre(c)` (L+H sale como H).
- Balas (proyectiles nuevos, hasta 6 por jugador en `p.bl`, array plano de 9 campos c/u): `fg_especial_bala` / `fg_golpe_bala` (ac=0) + `fg_bala(c, mv, spr, fizzle, salida, alto, radio, vida, grav, suelo, grupo)` + `fg_disparo(c, mv, t, vel, vel_atras, sube)`; extras `fg_bala_busca` (misiles en arco a puntos fijos delante de Lex, distancia = vel del disparo y altura = sube; no miran al rival), `fg_bala_aspecto`, `fg_bala_ultimo`. Velocidades de balas = GGMR x 2/3. El proyectil viejo de Joe (`pj_*`) sigue igual. Las balas se dibujan giradas según su dirección.
- Munición: `fg_municion(c, max, frames_recarga)` + `fg_golpe_municion(c, mv, costo)`; sin balas el golpe con dirección sale como el normal. HUD: icono de bala grande (x2) + "xN" pegado al nombre del jugador (no junto al centro, ahí están las marcas de rondas). Cara del char select: `c.cara` (índice en spr_chars_caras: 0 Joe, 1 Lex, 2 Blitsen...).
- Comandos: FG_CMD_BF (atrás, adelante), FG_CMD_BB, FG_CMD_SUPER (QCF x2). EX = L+M. Tipos: FG_TIPO_CARRERA, FG_TIPO_CINE, proyectil.

## Reglas de gameplay ya hechas (para todos)
- Barra de súper (EX, súper de 2 barras, cinemática de 3 barras).
- Contra (+20% daño) y castigo (+50%); escalado de combo `clamp(100-10*(n-2),40,100)` salvo súpers; chip = daño/4, no mata.
- Contador de combo: solo cuenta si el rival está en HIT/AIRHIT/THROWN (como SF).
- Máximo 6 golpes en el aire. Correr (trayecto corto, no bloquea, se le puede agarrar). Levantarse normal 28 / rápido 16 (botón de ataque); súpers y agarre hacen caída dura.
- Agarre estilo GGMR (L+H), rompible.
- Efectos: temblor según fuerza, chispas GGMR, sangre, líneas de acción solo en golpes críticos, paleta P2 (shader shd_pal_swapper) si los dos eligen el mismo.
- Intro por personaje: `c.intro = [{ spr, d, fps, loop, polvo }, ...]` (por ahora solo tipo "entrar con animación"; el GGMR tenía también drop/jump/pose/fade en `scr_intro`).

## Personajes
- **Lex: METIDO (dic 2026), falta probar en GameMaker.** Normales, L,L, F+H, Lex es de CARGA estilo Guile: Disparo (cargar atrás 40 cuadros, luego adelante+L/H), Disparo anti-aéreo (cargar abajo, luego arriba+L/H, diagonal hacia arriba, usa la animación de shot2 porque no hay sprite propio, 1 a la vez), Bomba (BB+L/M), EX Bomba, súper misiles (QCFx2+M). Sin agarre. Anti-aéreos: 2L (rápido) y 2H (fuerte, lanza). 2M es su golpe bajo. Súper misiles: caen en puntos fijos a 300/380/460/540 px delante de Lex, el último lanza. Súper cinemática 3 barras LOCK AND LOAD (QCFx2+H) METIDA (v20, sacada de lex_super_cine del juego viejo). FALTA: revisar cajas e intro.
- **Joe (Blocky): TERMINADO.** Normales, aéreos, 4 golpes con dirección, Runkick/Runpunch (+EX), Super Fist (2 barras), Furia (cine, 3 barras), agarre, carrera, intro, paleta. Falta solo su fatality (al final, cuando estén todos).
- Orden del juego viejo: 1 Joe, 2 Lex, **3 Blitsen**, **4 Saori (sigue)**, 5 Scar, 6 Brad, 7 Mayel, 8 Danny, 9 Mariel, 10 Demon, 11 Bear.
- `fg_char_blitsen` por ahora es solo una copia de Joe con otro nombre.

## Pendientes generales
- Objetos del escenario (palo, botella, roca, barril).
- Intros con más tipos (caer, saltar, pose).
- Agarres de comando (Brad, Scar, Mariel).
- Fatalities: al final.

## Pruebas
Simulador en Node en el espacio de trabajo de Claude (se pierde entre chats): si hace falta, rehacer un build que convierta los .gml a JS y correr el fuzz de rollback ("TODO OK"). Para importar sprites del juego viejo: pedir a Ryan que copie las carpetas `spr_*` en el Explorador (pasarlas desde aquí es muy lento), después solo cambiar el `parent` de cada .yy y registrar en el .yyp.

- Carga (v17): `FG_CMD_CARGA_AF` / `FG_CMD_CARGA_AA`, campos cg_b/cg_bt/cg_d/cg_dt, `FG_CARGA` 40 cuadros, `FG_CARGA_MEM` 10 cuadros de memoria al soltar. Abajo-atrás carga las dos. CPU: `c.bot_zoner = 1` usa `fg_bot_zoner` (se queda agachado cargando y dispara).
- Dic 2026: Ryan probó efectos (rebote suelo/pared, mareo) y NO los quiso: se quitaron (queda v17). A Lex se le quitaron F+M (HIGH SHOT) y B+M (SHOTGUN); sin munición (el sistema de munición sigue en el motor por si otro personaje lo usa).
- Autocombos (v19): `fg_cadena(c, desde, boton, spr, st, ac, rc, dmg)` crea un golpe extra al final de c.mv que sale si el anterior conectó y se aprieta ese botón (sin abajo). Joe y Lex: L,L,L (el 3ro lanza) y M,M,M (el 3ro levanta poquito), como el juego viejo. Los golpes de cadena se pueden cancelar en especiales. Los slots de cadena quedan antes de los especiales (fg_start_move solo trata como especial si cmd >= 0). Carga: adelante/arriba tienen memoria de 10 cuadros (cg_f, cg_u) para cancelar con carga.
- Dic 2026: Ryan pidió quitar los golpes con dirección: Joe sin F+M / B+M / F+L, Lex sin F+H (RIFLE BUTT). Con dirección sale el golpe normal. Los slots siguen en el motor.
- Cine genérico (v20): campos opcionales en el struct de fg_super_cine: fr_inicio [ct,pfr,...], fr_corre, fr_dispara, fr_remate [ct,pfr,...] (si no está, ciclo de Joe), fr_pega, fr_fin [ct,pfr,...], boom (0 = sin explosión). Sin esos campos se comporta igual que Joe.

## Avances 2 dic 2026 (chat largo)
- Autocombos arreglados: L-chain (JAB/JAB2) pasa a M-chain si conecta (J,J,K,K,K = 5 golpes); JAB2 avanza (avance 1800); `cad_b` recuerda botones apretados durante el golpe para encadenar.
- Lex (Ryan los aprobó, reemplaza lo de quitar golpes): Rising Knee (B+M, sube con `fg_golpe_sube`), Spin Punch (F+H, cancelable, también remata autocombos), Shotgun Blast (QCF+H, 2 balas), Bomb Trap (BB+H, bala con `fg_bala_trampa`, se queda en el piso), Reload (D+L+M, `fg_recarga`). Lex con munición 6 (recarga 1 cada 120 cuadros); SHOT y anti-aéreo gastan 1.
- Blitsen METIDO (sprites importados por Ryan con Local Package): normales, autocombos, Tongue Lash (QCF+M), Flower Trap (BF+L), Vine Whip (QCFx2+M, 2 barras, `fg_golpe_multi`/`fg_multi_golpe`, 8 golpes, `flota` mantiene al rival en el aire), Tongue Slam (QCFx2+H, 3 barras, `FG_TIPO_LENGUA` con `fg_super_lengua`, lengua dibujada por código en pixeles de 1 px de sprite, atrapa también en el aire). Su L, H y 2H son "high" (solo se bloquean parados) como en GGMR. Falta: Planta (super fosa, Ryan duda), intro de 2 pasos, tamaño 5.5.
- Ryan ya importó TODOS los sprites y sonidos de los personajes que faltan: no hace falta copiarlos.
- Conversión GGMR -> Rebobina usada: caja x = (xo +- 64*xs)/escala*4, y centro = (pies_ecb - yo/escala)*4; daño 1:1 (ligeros 3->5); launch_speed*170; velocidades de caminar x76, salto vsp x88.5, hsp x70.
