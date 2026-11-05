// RUINAS DEL SOL — estado y mapa
window_set_caption("Mystic Forest");
window_set_size(1152,648);
display_set_gui_size(960,540);
gpu_set_texfilter(false);
game_set_speed(60,gamespeed_fps);
// Musica de fondo
music_id = -1;
music_started = false;
if(variable_global_exists("music_id")) music_id = global.music_id;
cam = view_camera[0];
px=90; py=448; vx=0; vy=0; facing=1; grounded=true;
life=5; invul=0; attack=0; ticks=0; collected=0; has_key=false;
if(!variable_global_exists("collected")) global.collected=0;
collected=global.collected;
won=false; started=false; paused=false; checkpoint=false; spawn_x=90; gameover=false; death_timer=0; menu_index=0; menu_notice=""; menu_notice_timer=0; fade_alpha=1; fading="in";
if(room != rm_bosque) started=true;
if(variable_global_exists("skip_menu") && global.skip_menu){ started=true; global.skip_menu=false; }
if(!variable_global_exists("dead_list")) global.dead_list = [];
if(!variable_global_exists("spawn_side")) global.spawn_side = "";
if(!variable_global_exists("checkpoints")) global.checkpoints = ds_map_create();
// Sprites de enemigo por room (cambia los nombres si creas sprites nuevos)
if(room==rm_bosque){ enemy_spr=spr_slime; enemy_attack_spr=spr_enemy_attack; enemy_dead_spr=spr_dead_enemy; enemy_scale=1.5; enemy_idle_spr=spr_slime; enemy_behavior="patrol"; }
else { enemy_spr=spr_enemy2; enemy_attack_spr=spr_attack2; enemy_dead_spr=spr_deade2; enemy_scale=1.0; enemy_idle_spr=spr_idle2; enemy_behavior="chase"; }
coyote=0; jump_buffer=0;
// El room es la fuente de posiciones y dimensiones. Se lee en Room Start.
platforms=[]; coins=[]; enemies=[]; traps=[];
key_x=0;key_y=0;chest_x=0;chest_y=0;flag_x=0;flag_y=0;
spawn_y=448;initial_x=90;initial_y=448;
has_key_marker=false;has_chest_marker=false;has_flag_marker=false;has_door_marker=false;door_x=0;door_y=0;
hurt = function() {
 if(invul>0 || won || gameover) return;
 life-=1; invul=90; vy=-5;
 if(life<=0){ life=0; death_timer=120; vx=0; vy=0; audio_stop_sound(sound_fondo); if(asset_get_index("sound_gameover")!=-1) audio_play_sound(sound_gameover,1,false); }
};
