#macro RB_RING        128
#macro RB_CHK_RING    256
#macro RB_MAX_PRED    8
#macro RB_WARN_MS     1000
#macro RB_WARN2_MS    4000
#macro RB_TIMEOUT_MS  15000
#macro RB_MAGIC       21058

#macro RB_PKT_HELLO   1
#macro RB_PKT_PONG    2
#macro RB_PKT_START   3
#macro RB_PKT_INPUT   4

#macro RB_FPS         60
#macro RB_FRAME_SEC   (1 / 60)
#macro RB_MAX_TICKS   4

global.rb_demo_bug_random = false;
global.rb_demo_bug_copy = false;

global.rb_cfg = {
    input_delay    : 2,
    start_delay_ms : 600,

    host_ip     : "127.0.0.1",
    host_port   : 7000,
    client_port : 7001,

    sim_lag_ms    : 0,
    sim_jitter_ms : 0,
    sim_loss_pct  : 0,
    local_lag_ms    : 50,
    local_jitter_ms : 10,
    local_loss_pct  : 5
};
