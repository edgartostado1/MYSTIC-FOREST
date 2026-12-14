// RUINAS DEL SOL — estado y mapa
window_set_caption("Mystic Forest");
window_set_fullscreen(true);
display_set_gui_size(960,540);
gpu_set_texfilter(false);
game_set_speed(60,gamespeed_fps);
// Musica de fondo
music_id = -1;
music_started = false;
if(variable_global_exists("music_id")) music_id = global.music_id;
cam = view_camera[0];
px=90; py=448; vx=0; vy=0; facing=1; grounded=true;
life=5; invul=0; attack=0; ticks=0; collected=0; has_key=false; swing_hit=false;
if(!variable_global_exists("life")) global.life=5;
life=global.life;
if(!variable_global_exists("collected")) global.collected=0;
collected=global.collected;
won=false; started=false; paused=false; checkpoint=false; spawn_x=90; gameover=false; death_timer=0; menu_index=0; menu_notice=""; menu_notice_timer=0; pause_index=0; show_controls=false; show_volume=false; show_achievements=false; music_volume=1; sfx_volume=1; vol_drag_target=-1; fade_alpha=1; fading="in";
if(!variable_global_exists("game_loaded")){ global.game_loaded=false; }
loading = false;
loading_timer = 0;
intro_active=false; intro_timer=0; intro_index=0; intro_elapsed=0; sound_start_timer=0;
dialogue_active=false; dialogue_index=0; dialogue_lines=[]; dialogue_npc_x=0; dialogue_npc_y=0;
player_dialogue=""; player_dialogue_timer=0;
chest_msg=""; chest_msg_timer=0;
cat_say=""; cat_say_timer=0; cat_say_x=0; cat_say_y=0;
chat_input_active=false; chat_text=""; chat_display=""; chat_display_timer=0; last_typed=""; backspace_cd=0;
intro_lines=["En un bosque olvidado por el tiempo...","El valle oculta un secreto ancestral.","Tu mision: cruzar el bosque y llegar al final."];
if(room != rm_bosque) started=true;
// Nombre del nivel
if(room==rm_bosque) level_name="VALLE ESMERALDA"; else if(room==rm_bosque_1) level_name="TORRE OLVIDADA"; else level_name="EL BOSQUE ETERNO";
if(variable_global_exists("skip_menu") && global.skip_menu){ started=true; global.skip_menu=false; }
if(!variable_global_exists("dead_list")) global.dead_list = [];
if(!variable_global_exists("collected_coins")) global.collected_coins = [];
if(!variable_global_exists("coins_per_room")) global.coins_per_room = ds_map_create();
if(!variable_global_exists("coins_total")) global.coins_total = 0;
if(!variable_global_exists("spawn_side")) global.spawn_side = "";
if(!variable_global_exists("next_room")) global.next_room = rm_bosque_1;
if(!variable_global_exists("checkpoints")) global.checkpoints = ds_map_create();
if(!variable_global_exists("achievements")) global.achievements = [];
if(!variable_global_exists("enemies_defeated")) global.enemies_defeated = 0;
if(!variable_global_exists("deaths")) global.deaths = 0;
if(!variable_global_exists("no_damage")) global.no_damage = true;
if(!variable_global_exists("rooms_visited")) global.rooms_visited = ds_map_create();
if(!variable_global_exists("game_start_time")) global.game_start_time = current_time;

if(!variable_global_exists("boss2_key_collected")) global.boss2_key_collected = false;
if(!variable_global_exists("boss2_defeated")) global.boss2_defeated = false;
achievement_popup = ""; achievement_popup_timer = 0;
ach_popup_y = -200; ach_popup_alpha = 0; ach_popup_scale = 0.5;
ach_scroll_y = 0; ach_scroll_target = 0; ach_scroll_speed = 12;
ach_touch_start_y = 0; ach_touch_active = false; ach_touch_start_scroll = 0;
unlock_ach = function(_id, _name){
 if(!array_contains(global.achievements, _id)){
  array_push(global.achievements, _id);
  achievement_popup = "Logro: " + _name;
  achievement_popup_timer = 180;
  ach_popup_y = -200;
  ach_popup_alpha = 0;
  ach_popup_scale = 0.5;
  // Sonido al desbloquear logro
  if(asset_get_index("sound_logro")!=-1){
   var _s = audio_play_sound(sound_logro, 1, false);
   if(variable_global_exists("sfx_volume")) audio_sound_gain(_s, global.sfx_volume, 0);
  }
 }
};
// Sprites de enemigo por room (cambia los nombres si creas sprites nuevos)
if(room==rm_bosque){ enemy_spr=spr_slime; enemy_attack_spr=spr_enemy_attack; enemy_dead_spr=spr_dead_enemy; enemy_scale=1.5; enemy_idle_spr=spr_slime; enemy_behavior="patrol"; particle_col=make_color_rgb(180,200,160); }
else if(room==rm_bosque_1){ enemy_spr=spr_enemy2; enemy_attack_spr=spr_attack2; enemy_dead_spr=spr_deade2; enemy_scale=1.0; enemy_idle_spr=spr_idle2; enemy_behavior="patrol"; particle_col=make_color_rgb(120,180,255); }
else if(room==rm_bosque_2){ enemy_spr=spr_idle4; enemy_attack_spr=spr_attack4; enemy_dead_spr=spr_dead4; enemy_scale=1.0; enemy_idle_spr=spr_idle4; enemy_run_spr=spr_run4; enemy_behavior="patrol"; particle_col=make_color_rgb(120,180,255); }
// Sprites del Boss 2 (spr_boss2_idle, spr_boss2_run, spr_boss2_attack, spr_boss2_dead)
if(room==rm_bosque_2){
    boss2_idle_spr = spr_boss2_idle;
    boss2_run_spr = spr_boss2_run;
    boss2_attack_spr = spr_boss2_attack;
    boss2_dead_spr = spr_boss2_dead;
    boss2_scale = 3.0;
    boss2_hp = 15;
    boss2_color = make_color_rgb(200, 80, 80);
}
// Fondo de room 3 (bosque 2 / cuesta del crepúsculo)
if(room==rm_bosque_2){
    if(asset_get_index("spr_cielo_room3")!=-1){
        var _layer = layer_get_id("Background");
        if(!variable_instance_exists(_layer, "background_id") || layer_get_id("Background")==-1){
            _layer = layer_create(1000000, "Background");
        }
        var _els = layer_get_all_elements(_layer);
        for(var _i=0; _i<array_length(_els); _i++){
            if(layer_get_element_type(_els[_i]) == layerelementtype_background){
                layer_background_destroy(_els[_i]);
            }
        }
        var _bg = layer_background_create(_layer, spr_cielo_room3);
        layer_background_stretch(_bg, true);
    }
}
coyote=0; jump_buffer=0;
// El room es la fuente de posiciones y dimensiones. Se lee en Room Start.
platforms=[]; coins=[]; enemies=[]; traps=[]; particles=[]; npcs=[]; bosses2=[];
key_x=0;key_y=0;chest_x=0;chest_y=0;flag_x=0;flag_y=0;
boss2_key_dropped=false; boss2_key_x=0; boss2_key_y=0;
spawn_y=448;initial_x=90;initial_y=448;
has_key_marker=false;has_chest_marker=false;has_flag_marker=false;has_door_marker=false;door_x=0;door_y=0;
hurt = function() {
 if(invul>0 || won || gameover) return;
 life-=1; invul=90; vy=-5; global.life=life; global.no_damage=false;
 if(asset_get_index("sound_hurt")!=-1){ var _h=audio_play_sound(sound_hurt,1,false); audio_sound_gain(_h,2,0); }
 if(life<=0){ life=0; global.life=0; death_timer=120; vx=0; vy=0; global.deaths+=1; audio_stop_sound(sound_fondo); if(asset_get_index("sound_gameover")!=-1) audio_play_sound(sound_gameover,1,false); }
};
