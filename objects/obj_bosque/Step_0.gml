ticks++;
// Transicion fade
if(fading=="out"){ fade_alpha=min(1,fade_alpha+0.05); if(fade_alpha>=1){ global.skip_menu=true; global.spawn_side = (room==rm_bosque)?"left":"right"; var tr = (room==rm_bosque)?rm_bosque_1:rm_bosque; room_goto(tr); } }
else if(fading=="in"){ fade_alpha=max(0,fade_alpha-0.05); if(fade_alpha<=0) fading="none"; }
if(started && !music_started){
 music_started=true;
 if(asset_get_index("sound_fondo")!=-1){
  if(variable_global_exists("music_id") && audio_is_playing(global.music_id)){
   music_id=global.music_id;
  } else {
   audio_stop_sound(sound_fondo);
   music_id=audio_play_sound(sound_fondo,1,true);
   global.music_id=music_id;
  }
 }
}
if(keyboard_check_pressed(ord("R"))) { audio_stop_sound(sound_fondo); room_restart(); exit; }
if(!started && !gameover && !won){
 // Navegacion del menu
 if(keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W"))) menu_index = (menu_index + 2) mod 3;
 if(keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"))) menu_index = (menu_index + 1) mod 3;
 var mx = device_mouse_x_to_gui(0), my = device_mouse_y_to_gui(0);
 for(var b=0;b<3;b++){
  var by = 270 + b*60;
  if(mx>=350 && mx<=610 && my>=by && my<=by+44){
   menu_index=b;
   if(mouse_check_button_pressed(mb_left)){
    if(b==0){ started=true; }
    else if(b==1){ menu_notice="Proximamente"; menu_notice_timer=90; }
    else { game_end(); }
   }
  }
 }
 if(keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space)){
  if(menu_index==0){ started=true; }
  else if(menu_index==1){ menu_notice="Proximamente"; menu_notice_timer=90; }
  else { game_end(); }
 }
 if(menu_notice_timer>0) menu_notice_timer-=1;
 exit;
}
if(keyboard_check_pressed(vk_escape)){
 paused=!paused;
 if(paused){ if(music_id!=-1) audio_pause_sound(music_id); }
 else { if(music_id!=-1) audio_resume_sound(music_id); }
}
if(death_timer>0){ death_timer-=1; if(death_timer<=0) gameover=true; exit; }
if(paused || won || gameover) exit;
invul=max(0,invul-1); attack=max(0,attack-1);
var move=keyboard_check(ord("D"))+keyboard_check(vk_right)-keyboard_check(ord("A"))-keyboard_check(vk_left);
move=clamp(move,-1,1);vx=move*3.3;
if(move!=0) facing=sign(move);
if(mouse_check_button_pressed(mb_left) || keyboard_check_pressed(ord("F"))) attack=22;
if(grounded)coyote=7;else coyote=max(0,coyote-1);
if(keyboard_check_pressed(vk_space)||keyboard_check_pressed(ord("W"))||keyboard_check_pressed(vk_up))jump_buffer=7;
else jump_buffer=max(0,jump_buffer-1);
if(jump_buffer>0 && coyote>0){vy=-11.3;grounded=false;coyote=0;jump_buffer=0;}
px=clamp(px+vx,16,room_width-16);
var previous_y=py;
vy=min(12,vy+0.48);py+=vy;grounded=false;
// Las repisas se atraviesan al subir y sostienen al caer.
for(var i=0;i<array_length(platforms);i++){
 var p=platforms[i];
 if(vy>=0 && previous_y<=p[1]+1 && py>=p[1] && px+9>p[0] && px-9<p[0]+p[2]){
  py=p[1];vy=0;grounded=true;
 }
}
if(py>room_height+64){ life=0; death_timer=120; vx=0; vy=0; audio_stop_sound(sound_fondo); if(asset_get_index("sound_gameover")!=-1) audio_play_sound(sound_gameover,1,false); }
for(var i=0;i<array_length(coins);i++){
 var c=coins[i];
 if(!c.taken && point_distance(px,py-20,c.cx,c.cy)<27){c.taken=true;collected++; global.collected=collected; if(asset_get_index("sound_coin")!=-1) audio_play_sound(sound_coin,1,false);}
// Trampas: quitan vida al pisarlas (todo el sprite)
var _sw=sprite_get_width(spr_trampas), _sh=sprite_get_height(spr_trampas);
for(var t=0;t<array_length(traps);t++){
 var tr=traps[t];
 if(abs(px-tr.tx)<(_sw/2+12) && abs(py-tr.ty)<(_sh/2+16)){ hurt(); break; }
}
}
if(has_key_marker && !has_key && point_distance(px,py-22,key_x,key_y)<32)has_key=true;
if(has_flag_marker && !checkpoint && abs(px-flag_x)<40 && abs(py-flag_y)<48){checkpoint=true;spawn_x=flag_x;spawn_y=flag_y; global.checkpoints[? room_get_name(room)] = [flag_x, flag_y];}
for(var i=0;i<array_length(enemies);i++){
 var e=enemies[i];if(!e.alive && e.dying<=0)continue;
 if(e.dying>0){ e.dying-=1; if(e.dying<=0)e.alive=false; continue; }
 if(e.attack>0) e.attack-=1;
 if(enemy_behavior=="chase"){
  if(point_distance(px,py-20,e.ex,e.ey)<220){
   if(px>e.ex) e.dir=1; else e.dir=-1;
   if(point_distance(px,py-20,e.ex,e.ey)<55 && e.attack<=0) e.attack=25;
  }
 } else {
  e.ex+=e.dir*.7;
  if(e.ex<e.left || e.ex>e.right)e.dir=-e.dir;
  if(point_distance(px,py-20,e.ex,e.ey)<55 && e.attack<=0) e.attack=25;
 }
 if(attack>0 && abs(px-e.ex)<64 && abs(py-e.ey)<48 && (e.ex-px)*facing>-12){ e.hp-=1; attack=0; if(e.hp<=0){ e.dying=18; var _k=room_get_name(room)+"_"+string(e.sx)+"_"+string(e.sy); var _f=false; for(var _d=0;_d<array_length(global.dead_list);_d++){if(global.dead_list[_d]==_k){_f=true;break;}} if(!_f) array_push(global.dead_list,_k); } continue; }
 if(abs(px-e.ex)<24 && abs(py-e.ey)<27){
  if(vy>0 && previous_y<e.ey-15 && invul<=0){e.dying=18;vy=-8; var _k=room_get_name(room)+"_"+string(e.sx)+"_"+string(e.sy); var _f=false; for(var _d=0;_d<array_length(global.dead_list);_d++){if(global.dead_list[_d]==_k){_f=true;break;}} if(!_f) array_push(global.dead_list,_k); } else { if(e.attack>15) hurt(); }
 }
 // Daño por ataque a distancia corta
 if(e.attack>15 && abs(px-e.ex)<40 && abs(py-e.ey)<30) hurt();
}
if(has_chest_marker && has_key && abs(px-chest_x)<52 && abs(py-chest_y)<20 && keyboard_check_pressed(ord("E"))){ won=true; audio_stop_sound(sound_fondo); if(asset_get_index("sound_gamewin")!=-1) audio_play_sound(sound_gamewin,1,false); }
// Transicion automatica al llegar al borde derecho del room (solo en el primer nivel)
if(fading=="none" && room==rm_bosque && px>=room_width-40){ fading="out"; fade_alpha=0; }
// Volver al room anterior al llegar al borde izquierdo
if(fading=="none" && room==rm_bosque_1 && px<=40){ fading="out"; fade_alpha=0; }
camera_set_view_pos(cam,clamp(lerp(camera_get_view_x(cam),px-420,.09),0,max(0,room_width-960)),0);
