ticks++;
if(loading){ loading_timer-=1; if(loading_timer<=0) loading=false; exit; }
// Boton de pausa tactil
if(!paused){
 for(var _ti=0;_ti<5;_ti++){
  if(device_mouse_check_button_pressed(_ti,mb_left)){
   var _tx=device_mouse_x_to_gui(_ti), _ty=device_mouse_y_to_gui(_ti);
   if(_tx>=880 && _tx<=960 && _ty>=0 && _ty<=80){
    paused=true; if(music_id!=-1) audio_pause_sound(music_id);
   }
  }
 }
}
// Transicion fade
if(fading=="out"){ fade_alpha=min(1,fade_alpha+0.05); if(fade_alpha>=1){ global.skip_menu=true; if((room==rm_bosque_2 && global.next_room==rm_bosque_1) || (room==rm_bosque_1 && global.next_room==rm_bosque)){ global.spawn_side="right"; } else { global.spawn_side="left"; } if(global.next_room==rm_bosque_1 && room==rm_bosque) unlock_ach("explorer","Explorador"); room_goto(global.next_room); } }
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
// R: reiniciar en game over
if(gameover && keyboard_check_pressed(ord("R"))){ global.life=5; global.skip_menu=true; audio_stop_sound(sound_gameover); room_restart(); exit; }
if(intro_active){
 if(intro_timer==0 && intro_index==0 && asset_get_index("sound_cinema")!=-1) audio_play_sound(sound_cinema,1,false);
 intro_timer++; intro_elapsed++;
 if(intro_elapsed>=900) audio_stop_sound(sound_cinema);
 if(intro_timer>180 || keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space) || mouse_check_button_pressed(mb_left)){
  intro_index++; intro_timer=0;
  if(intro_index >= array_length(intro_lines)){ intro_active=false; started=true; audio_stop_sound(sound_cinema); if(asset_get_index("sound_start")!=-1) audio_play_sound(sound_start,1,false); sound_start_timer=120; intro_elapsed=0; }
 }
 exit;
}
if(show_achievements){
 // Cerrar con teclado
 if(keyboard_check_pressed(vk_escape) || keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space)){
  show_achievements=false;
  ach_touch_active=false;
  ach_scroll_y=0;
  ach_scroll_target=0;
  exit;
 }
 // Botón táctil VOLVER (abajo de la pantalla)
 for(var _ti=0;_ti<5;_ti++){
  if(device_mouse_check_button_pressed(_ti,mb_left)){
   var _tx=device_mouse_x_to_gui(_ti), _ty=device_mouse_y_to_gui(_ti);
   // Botón VOLVER: x: 200-420, y: 480-520
   if(_tx>=200 && _tx<=760 && _ty>=480 && _ty<=520){
    show_achievements=false;
    ach_touch_active=false;
    ach_scroll_y=0;
    ach_scroll_target=0;
    exit;
   }
   // Botón REGRESAR AL MENÚ: x: 540-760, y: 520-560 (va al menú principal / jugar)
   if(_tx>=100 && _tx<=860 && _ty>=140 && _ty<=470){
    ach_touch_active=true;
    ach_touch_start_y=_ty;
    ach_touch_start_scroll=ach_scroll_y;
   }
  }
  if(device_mouse_check_button(_ti,mb_left) && ach_touch_active){
   var _ty=device_mouse_y_to_gui(_ti);
   var _diff=_ty-ach_touch_start_y;
   ach_scroll_target=ach_touch_start_scroll+_diff;
  }
  if(device_mouse_check_button_released(_ti,mb_left)){
   ach_touch_active=false;
  }
 }
 // Scroll con teclado
 if(keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W"))){ ach_scroll_target -= 100; }
 if(keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"))){ ach_scroll_target += 100; }
 // Scroll con rueda del mouse
 if(mouse_wheel_up){ ach_scroll_target -= 40; }
 if(mouse_wheel_down){ ach_scroll_target += 40; }
 // Limitar scroll máximo (ajustado para ver todos los 11 logros en 4 categorías)
 var _max_scroll = 700;
 ach_scroll_target = clamp(ach_scroll_target, -_max_scroll, 0);
 // Suavizar scroll
 ach_scroll_y = lerp(ach_scroll_y, ach_scroll_target, 0.15);
 exit;
}
if(!started && !gameover && !won && !intro_active){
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
    else if(b==1){ show_achievements=true; ach_scroll_y=0; ach_scroll_target=0; }
    else { game_end(); }
   }
  }
 }
 if(keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space)){
  if(menu_index==0){ started=true; }
  else if(menu_index==1){ show_achievements=true; ach_scroll_y=0; ach_scroll_target=0; }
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
if(paused){
 if(show_controls){
  if(keyboard_check_pressed(vk_escape) || keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space) || mouse_check_button_pressed(mb_left)){ show_controls=false; }
  exit;
 }
 if(show_volume){
  if(keyboard_check_pressed(vk_left) || keyboard_check_pressed(ord("A"))){ music_volume=max(0,music_volume-0.1); audio_master_gain(music_volume); if(music_id!=-1) audio_sound_gain(music_id,music_volume,0); }
  if(keyboard_check_pressed(vk_right) || keyboard_check_pressed(ord("D"))){ music_volume=min(1,music_volume+0.1); audio_master_gain(music_volume); if(music_id!=-1) audio_sound_gain(music_id,music_volume,0); }
  // Arrastre táctil para ajustar volumen (desliza izquierda = baja, derecha = sube)
  for(var _ti=0; _ti<5; _ti++){
   if(device_mouse_check_button(_ti, mb_left)){
    var _tx = device_mouse_x_to_gui(_ti);
    var _ty = device_mouse_y_to_gui(_ti);
    // Barra de música (y: 270-320)
    if(_tx>=280 && _tx<=680 && _ty>=270 && _ty<=320){
     music_volume = clamp((_tx-280)/400, 0, 1);
     global.music_volume = music_volume;
     audio_master_gain(music_volume);
     if(music_id!=-1) audio_sound_gain(music_id, music_volume, 0);
    }
    // Barra de SFX (y: 305-335)
    if(_tx>=280 && _tx<=680 && _ty>=305 && _ty<=335){
     sfx_volume = clamp((_tx-280)/400, 0, 1);
     global.sfx_volume = sfx_volume;
    }
   }
  }
  var _vol_close = true;
  for(var _ti=0; _ti<5; _ti++){
   if(device_mouse_check_button_pressed(_ti, mb_left)){
    var _tx2 = device_mouse_x_to_gui(_ti);
    var _ty2 = device_mouse_y_to_gui(_ti);
    if((_tx2>=280 && _tx2<=680 && _ty2>=270 && _ty2<=320) || (_tx2>=280 && _tx2<=680 && _ty2>=305 && _ty2<=335)){ _vol_close=false; }
   }
  }
  if(keyboard_check_pressed(vk_escape) || keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space) || (_vol_close && mouse_check_button_pressed(mb_left))){ show_volume=false; vol_drag_target=-1; }
  exit;
 }
 // Menu de pausa (4 opciones) - Tactil para celular
 if(keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W"))) pause_index = (pause_index + 3) mod 4;
 if(keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"))) pause_index = (pause_index + 1) mod 4;
 // Navegacion tactil
 for(var _ti=0;_ti<5;_ti++){
  if(device_mouse_check_button_pressed(_ti,mb_left)){
   var _tx=device_mouse_x_to_gui(_ti), _ty=device_mouse_y_to_gui(_ti);
   for(var _pb=0;_pb<4;_pb++){
    var _pby = 250 + _pb*50;
    if(_tx>=350 && _tx<=610 && _ty>=_pby && _ty<=_pby+44){
     pause_index=_pb;
     if(_pb==0){ paused=false; if(music_id!=-1) audio_resume_sound(music_id); }
     else if(_pb==1){ show_volume=true; }
     else if(_pb==2){ show_controls=true; }
     else { paused=false; global.skip_menu=false; global.life=5; audio_stop_sound(sound_fondo); room_goto(rm_bosque); exit; }
    }
   }
  }
 }
 if(keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space)){
  if(pause_index==0){ paused=false; if(music_id!=-1) audio_resume_sound(music_id); }
  else if(pause_index==1){ show_volume=true; }
  else if(pause_index==2){ show_controls=true; }
  else { paused=false; global.skip_menu=false; global.life=5; audio_stop_sound(sound_fondo); room_goto(rm_bosque); exit; }
 }
 exit;
}
if(gameover){
 // Reiniciar con cualquier toque/clic o R
 if(keyboard_check_pressed(ord("R"))){ global.life=5; global.skip_menu=true; audio_stop_sound(sound_gameover); room_restart(); exit; }
 for(var _ti=0;_ti<5;_ti++){
  if(device_mouse_check_button_pressed(_ti,mb_left)){ global.life=5; global.skip_menu=true; audio_stop_sound(sound_gameover); room_restart(); exit; }
 }
 if(mouse_check_button_pressed(mb_left)){ global.life=5; global.skip_menu=true; audio_stop_sound(sound_gameover); room_restart(); exit; }
 exit;
}
if(won){
  // Teclado (para testing en PC)
  if(keyboard_check_pressed(ord("R"))){ global.life=5; global.skip_menu=true; audio_stop_sound(sound_fondo); room_restart(); exit; }
  if(keyboard_check_pressed(vk_escape) || keyboard_check_pressed(vk_space)){ won=false; started=false; global.skip_menu=false; global.life=5; audio_stop_sound(sound_fondo); room_goto(rm_bosque); exit; }
  // Tactil: detectar toques en botones (celular)
  for(var _ti=0;_ti<5;_ti++){
   if(device_mouse_check_button_pressed(_ti,mb_left)){
    var _mx=device_mouse_x_to_gui(_ti), _my=device_mouse_y_to_gui(_ti);
    // Botón VOLVER A JUGAR (y: 300-344)
    if(_mx>=350 && _mx<=610 && _my>=300 && _my<=344){ global.life=5; global.skip_menu=true; audio_stop_sound(sound_fondo); room_restart(); exit; }
    // Botón MENÚ PRINCIPAL (y: 360-404)
    if(_mx>=350 && _mx<=610 && _my>=360 && _my<=404){ won=false; started=false; global.skip_menu=false; global.life=5; audio_stop_sound(sound_fondo); room_goto(rm_bosque); exit; }
   }
  }
  exit;
}
// Interaccion con gato (E)
with(obj_cat){
 if(point_distance(other.px,other.py-20,x,y)<60 && keyboard_check_pressed(ord("E"))){
  var _s=-1;
  if(asset_get_index("sound_cat")!=-1) _s=audio_play_sound(sound_cat,1,false);
  else if(asset_get_index("snd_cat")!=-1) _s=audio_play_sound(snd_cat,1,false);
  else if(asset_get_index("sound_gato")!=-1) _s=audio_play_sound(sound_gato,1,false);
  if(_s!=-1){ audio_sound_pitch(_s,1.5); audio_sound_gain(_s,1.5,0); }
  other.cat_say="Miau!"; other.cat_say_timer=90; other.cat_say_x=x; other.cat_say_y=y;
 }
}
with(obj_cat2){
 if(point_distance(other.px,other.py-20,x,y)<60 && keyboard_check_pressed(ord("E"))){
  var _s=-1;
  if(asset_get_index("sound_cat")!=-1) _s=audio_play_sound(sound_cat,1,false);
  else if(asset_get_index("snd_cat")!=-1) _s=audio_play_sound(snd_cat,1,false);
  else if(asset_get_index("sound_gato")!=-1) _s=audio_play_sound(sound_gato,1,false);
  if(_s!=-1){ audio_sound_pitch(_s,1.5); audio_sound_gain(_s,1.5,0); }
  other.cat_say="Miau!"; other.cat_say_timer=90; other.cat_say_x=x; other.cat_say_y=y;
 }
}
// Dialogo con NPC
if(dialogue_active){
 if(keyboard_check_pressed(ord("E")) || keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space) || mouse_check_button_pressed(mb_left)){
  dialogue_index++;
  if(dialogue_index >= array_length(dialogue_lines)){ dialogue_active=false; }
 }
 exit;
}
// Interaccion con NPC cercano
for(var n=0;n<array_length(npcs);n++){
 var np=npcs[n];
 if(point_distance(px,py-20,np.nx,np.ny)<60 && keyboard_check_pressed(ord("E"))){
  dialogue_active=true; dialogue_index=0;
  if(room==rm_bosque) dialogue_lines=["Hola, viajero.","Cruza el valle y llega al final.","Cuidado con los goblins y trampas."];
  else dialogue_lines=["Has llegado a la torre.","Derrota a los enemigos y avanza.","Buena suerte."];
  dialogue_npc_x=np.nx; dialogue_npc_y=np.ny;
  break;
 }
}
// Dialogo con T deshabilitado
// Chat: abrir con C o /
if(!chat_input_active && (keyboard_check_pressed(ord("C")) || keyboard_check_pressed(191))){
 chat_input_active=true; chat_text=""; keyboard_string=""; last_typed=keyboard_lastchar;
}
if(chat_input_active){
 var _ch = keyboard_lastchar;
 if(_ch != "" && _ch != last_typed){ chat_text += _ch; last_typed = _ch; }
 if(backspace_cd>0) backspace_cd-=1;
 if((keyboard_check(vk_backspace) || keyboard_check(vk_delete)) && string_length(chat_text)>0 && backspace_cd<=0){ chat_text=string_delete(chat_text,string_length(chat_text),1); last_typed=""; backspace_cd=8; }
 if(keyboard_check_pressed(vk_enter)){
  if(string_length(chat_text)>0){ chat_display=chat_text; chat_display_timer=240; }
  chat_input_active=false; chat_text=""; last_typed="";
 }
 if(keyboard_check_pressed(vk_escape)){ chat_input_active=false; chat_text=""; last_typed=""; }
 exit;
}
if(chat_display_timer>0) chat_display_timer-=1; else chat_display="";
if(player_dialogue_timer>0) player_dialogue_timer-=1; else player_dialogue="";
if(cat_say_timer>0) cat_say_timer-=1; else cat_say="";
if(sound_start_timer>0){ sound_start_timer-=1; if(sound_start_timer<=0) audio_stop_sound(sound_start); }
// Animación popup de logro
if(achievement_popup_timer>0){
 ach_popup_y = lerp(ach_popup_y, 80, 0.15);
 ach_popup_alpha = lerp(ach_popup_alpha, 1, 0.15);
 ach_popup_scale = lerp(ach_popup_scale, 1, 0.15);
} else if(achievement_popup != ""){
 ach_popup_y = lerp(ach_popup_y, -200, 0.15);
 ach_popup_alpha = lerp(ach_popup_alpha, 0, 0.15);
 ach_popup_scale = lerp(ach_popup_scale, 0.5, 0.15);
 if(ach_popup_alpha <= 0.05) achievement_popup = "";
}
invul=max(0,invul-1); attack=max(0,attack-1);
if(attack<=0) swing_hit=false;
// Controles tactiles
var _tl=false,_tr=false,_tj=false,_ta=false;
if(true){
 for(var _ti=0;_ti<5;_ti++){
  if(device_mouse_check_button(_ti,mb_left)){
   var _tx=device_mouse_x_to_gui(_ti), _ty=device_mouse_y_to_gui(_ti);
   if(point_distance(_tx,_ty,50,455)<=80) _tl=true;
   if(point_distance(_tx,_ty,200,455)<=80) _tr=true;
   if(point_distance(_tx,_ty,850,470)<=80) _tj=true;
   if(point_distance(_tx,_ty,760,380)<=80) _ta=true;
  }
 }
}
var move=keyboard_check(ord("D"))+keyboard_check(vk_right)-keyboard_check(ord("A"))-keyboard_check(vk_left);
if(_tl) move-=1; if(_tr) move+=1;
move=clamp(move,-1,1);vx=move*3.3;
if(move!=0) facing=sign(move);
var _attack_click = false;
if(mouse_check_button_pressed(mb_left)){
 var _mcx = device_mouse_x_to_gui(0), _mcy = device_mouse_y_to_gui(0);
 if(point_distance(_mcx,_mcy,760,380)<=45) _attack_click = true;
}
if(keyboard_check_pressed(ord("F")) || _ta || _attack_click) attack=22;
if(grounded)coyote=7;else coyote=max(0,coyote-1);
if(keyboard_check_pressed(vk_space)||keyboard_check_pressed(ord("W"))||keyboard_check_pressed(vk_up) || _tj)jump_buffer=7;
else jump_buffer=max(0,jump_buffer-1);
if(jump_buffer>0 && coyote>0){vy=-11.3;grounded=false;coyote=0;jump_buffer=0;
 if(asset_get_index("sound_jump")!=-1) audio_play_sound(sound_jump,1,false);
 for(var d=0;d<6;d++) array_push(particles,{x:px,y:py,vx:random_range(-1.5,1.5),vy:random_range(-0.5,1),life:20,maxlife:20,size:random_range(2,4),col:particle_col});
}
px=clamp(px+vx,16,room_width-16);
var previous_y=py;
var was_grounded=grounded;
vy=min(12,vy+0.48);py+=vy;grounded=false;
// Las repisas se atraviesan al subir y sostienen al caer.
for(var i=0;i<array_length(platforms);i++){
 var p=platforms[i];
 if(vy>=0 && previous_y<=p[1]+1 && py>=p[1] && px+9>p[0] && px-9<p[0]+p[2]){
  py=p[1];vy=0;grounded=true;
 }
}
if(!was_grounded && grounded){
 for(var d=0;d<8;d++) array_push(particles,{x:px,y:py,vx:random_range(-2,2),vy:random_range(-1.5,-0.2),life:18,maxlife:18,size:random_range(2,5),col:particle_col});
}
if(py>room_height+64){ life=0; death_timer=120; vx=0; vy=0; audio_stop_sound(sound_fondo); if(asset_get_index("sound_gameover")!=-1) audio_play_sound(sound_gameover,1,false); }
for(var i=0;i<array_length(coins);i++){
 var c=coins[i];
 if(!c.taken && point_distance(px,py-20,c.cx,c.cy)<27){c.taken=true;collected++; global.collected=collected; var _ck=room_get_name(room)+"_"+string(c.cx)+"_"+string(c.cy); var _f=false; for(var _c=0;_c<array_length(global.collected_coins);_c++){if(global.collected_coins[_c]==_ck){_f=true;break;}} if(!_f) array_push(global.collected_coins,_ck); if(global.coins_total > 0 && array_length(global.collected_coins) >= global.coins_total) unlock_ach("collector","Coleccionista"); if(asset_get_index("sound_coin")!=-1) audio_play_sound(sound_coin,1,false);}
// Trampas: quitan vida al pisarlas (todo el sprite)
var _sw=sprite_get_width(spr_trampas), _sh=sprite_get_height(spr_trampas);
for(var t=0;t<array_length(traps);t++){
 var tr=traps[t];
 if(abs(px-tr.tx)<(_sw/2+12) && abs(py-tr.ty)<(_sh/2+16)){ hurt(); break; }
}
// Boss: gravedad, persecucion, ataque y daño
for(var b=0;b<array_length(bosses);b++){
 var bs=bosses[b]; if(!bs.alive) continue;
 if(!variable_struct_exists(bs,"vy")) bs.vy=0;
 bs.vy = min(12, bs.vy + 0.48);
 bs.by += bs.vy;
 for(var p=0;p<array_length(platforms);p++){
  var pl=platforms[p];
  if(bs.vy>=0 && bs.by>=pl[1] && bs.by<=pl[1]+8 && bs.bx+20>pl[0] && bs.bx-20<pl[0]+pl[2]){ bs.by=pl[1]; bs.vy=0; }
 }
 if(bs.by>room_height+64){ bs.alive=false; continue; }
 var _bd=point_distance(px,py-20,bs.bx,bs.by);
 if(_bd<120 && _bd>80){
  if(px>bs.bx) bs.dir=1; else bs.dir=-1;
  bs.bx += bs.dir*0.4;
 } else if(_bd>=120){
  if(bs.bx>bs.ox) bs.dir=-1; else bs.dir=1;
  bs.bx += bs.dir*0.4;
  if(abs(bs.bx-bs.ox)<2){ bs.bx=bs.ox; }
 }
 if(bs.invul>0) bs.invul-=1;
 if(bs.attack>0){ bs.attack-=1; if(bs.attack<=0) bs.attack_cd=60; }
 if(bs.attack_cd>0) bs.attack_cd-=1;
 if(_bd<120 && bs.attack<=0 && bs.attack_cd<=0) bs.attack=104;
 if(attack>0 && !swing_hit && bs.invul<=0 && abs(px-bs.bx)<150 && abs(py-bs.by)<90){ bs.hp-=1; bs.invul=25; swing_hit=true; if(bs.hp<=0) bs.alive=false; }
 if(abs(px-bs.bx)<30 && abs(py-bs.by)<40){ hurt(); }
}
// Boss 2: gravedad, persecucion, ataque y daño (para rm_bosque_2)
for(var b2=0;b2<array_length(bosses2);b2++){
 var bs2=bosses2[b2]; if(!bs2.alive) continue;
 if(!variable_struct_exists(bs2,"vy")) bs2.vy=0;
 bs2.vy = min(12, bs2.vy + 0.48);
 bs2.by += bs2.vy;
 for(var p=0;p<array_length(platforms);p++){
  var pl=platforms[p];
  if(bs2.vy>=0 && bs2.by>=pl[1] && bs2.by<=pl[1]+8 && bs2.bx+20>pl[0] && bs2.bx-20<pl[0]+pl[2]){ bs2.by=pl[1]; bs2.vy=0; }
 }
 if(bs2.by>room_height+64){ bs2.alive=false; continue; }
 var _bd2=point_distance(px,py-20,bs2.bx,bs2.by);
 if(_bd2<140 && _bd2>90){
  if(px>bs2.bx) bs2.dir=1; else bs2.dir=-1;
  bs2.bx += bs2.dir*0.5;
 } else if(_bd2>=140){
  if(bs2.bx>bs2.ox) bs2.dir=-1; else bs2.dir=1;
  bs2.bx += bs2.dir*0.5;
  if(abs(bs2.bx-bs2.ox)<2){ bs2.bx=bs2.ox; }
 }
 if(bs2.invul>0) bs2.invul-=1;
 if(bs2.attack>0){ bs2.attack-=1; if(bs2.attack<=0) bs2.attack_cd=120; }
 if(bs2.attack_cd>0) bs2.attack_cd-=1;
 if(_bd2<140 && bs2.attack<=0 && bs2.attack_cd<=0) bs2.attack=200;
 if(attack>0 && !swing_hit && bs2.invul<=0 && abs(px-bs2.bx)<220 && abs(py-bs2.by)<130){ bs2.hp-=1; bs2.invul=30; swing_hit=true; if(bs2.hp<=0){ bs2.alive=false; global.enemies_defeated+=1; unlock_ach("boss2_slayer","Mataboss 2"); boss2_key_dropped=true; boss2_key_x=bs2.bx; boss2_key_y=bs2.by; instance_create_layer(bs2.bx, bs2.by, "Control_del_juego", obj_llave); global.boss2_defeated = true; } }
 if(abs(px-bs2.bx)<50 && abs(py-bs2.by)<65){ hurt(); }
}
// Actualizar particulas
for(var p=array_length(particles)-1;p>=0;p--){
 var pt=particles[p];
 pt.x+=pt.vx; pt.y+=pt.vy; pt.vy+=0.15; pt.life-=1;
 if(pt.life<=0) array_delete(particles,p,1);
}
}
if(has_key_marker && !has_key && point_distance(px,py-22,key_x,key_y)<32)has_key=true;
// Recoger llave del Boss 2
if(boss2_key_dropped && !global.boss2_key_collected && point_distance(px,py-22,boss2_key_x,boss2_key_y)<32){
 has_key=true; global.boss2_key_collected=true; boss2_key_dropped=false;
 if(asset_get_index("sound_coin")!=-1) audio_play_sound(sound_coin,1,false);
 chest_msg="¡Llave obtenida! Ve al cofre."; chest_msg_timer=120;
 unlock_ach("secret_finder","Cazador de Secretos");
}
if(has_flag_marker && !checkpoint && abs(px-flag_x)<40 && abs(py-flag_y)<48){checkpoint=true;spawn_x=flag_x;spawn_y=flag_y; global.checkpoints[? room_get_name(room)] = [flag_x, flag_y];}
for(var i=0;i<array_length(enemies);i++){
 var e=enemies[i];if(!e.alive && e.dying<=0)continue;
 if(e.dying>0){ e.dying-=1; if(e.dying<=0)e.alive=false; continue; }
 if(e.attack>0) e.attack-=1;
 if(e.attack<=0 && e.attack_cd>0) e.attack_cd-=1;
 if(enemy_behavior=="chase"){
  var _dd=point_distance(px,py-20,e.ex,e.ey);
  if(px>e.ex) e.dir=1; else e.dir=-1;
  if(_dd<55 && e.attack<=0 && e.attack_cd<=0){ e.attack=25; e.attack_cd=40; }
 } else {
  e.ex+=e.dir*.7;
  if(e.ex<e.left || e.ex>e.right)e.dir=-e.dir;
  if(point_distance(px,py-20,e.ex,e.ey)<55 && e.attack<=0 && e.attack_cd<=0){ e.attack=25; e.attack_cd=40; }
 }
 if(attack>0 && !swing_hit && abs(px-e.ex)<64 && abs(py-e.ey)<48 && (e.ex-px)*facing>-12){ e.hp-=1; swing_hit=true; if(e.hp<=0){ e.dying=18; var _k=room_get_name(room)+"_"+string(e.sx)+"_"+string(e.sy); var _f=false; for(var _d=0;_d<array_length(global.dead_list);_d++){if(global.dead_list[_d]==_k){_f=true;break;}} if(!_f) array_push(global.dead_list,_k); global.enemies_defeated+=1; unlock_ach("first_blood","Primera sangre"); if(global.enemies_defeated>=10) unlock_ach("hunter","Cazador de goblins"); if(global.enemies_defeated>=50) unlock_ach("juggernaut","Tanque Humano"); if(asset_get_index("sound_enemy_hurt")!=-1) audio_play_sound(sound_enemy_hurt,1,false); } }
 if(abs(px-e.ex)<24 && abs(py-e.ey)<27){
  if(vy>0 && previous_y<e.ey-15 && invul<=0){e.dying=18;vy=-8; var _k=room_get_name(room)+"_"+string(e.sx)+"_"+string(e.sy); var _f=false; for(var _d=0;_d<array_length(global.dead_list);_d++){if(global.dead_list[_d]==_k){_f=true;break;}} if(!_f) array_push(global.dead_list,_k); global.enemies_defeated+=1; unlock_ach("first_blood","Primera sangre"); if(global.enemies_defeated>=10) unlock_ach("hunter","Cazador de goblins"); if(global.enemies_defeated>=50) unlock_ach("juggernaut","Tanque Humano"); if(asset_get_index("sound_enemy_hurt")!=-1) audio_play_sound(sound_enemy_hurt,1,false); } else { if(e.attack>15) hurt(); }
 }
 // Daño por ataque a distancia corta
 if(e.attack>15 && abs(px-e.ex)<40 && abs(py-e.ey)<30) hurt();
}
if(has_chest_marker && has_key && abs(px-chest_x)<52 && abs(py-chest_y)<20){
  if(keyboard_check_pressed(ord("E"))){ won=true; audio_stop_sound(sound_fondo); if(asset_get_index("sound_gamewin")!=-1) audio_play_sound(sound_gamewin,1,false); if(global.no_damage) unlock_ach("survivor","Superviviente"); if(global.deaths==0) unlock_ach("immortal","Inmortal"); if(current_time - global.game_start_time < 300000) unlock_ach("speed_run","Velocista"); }
  // Tactil: abrir cofre tocando en el area del cofre (para celular)
  for(var _ti=0;_ti<5;_ti++){
   if(device_mouse_check_button_pressed(_ti,mb_left)){
    var _tx=device_mouse_x_to_gui(_ti), _ty=device_mouse_y_to_gui(_ti);
    // Convertir posicion del cofre a coordenadas de pantalla (compensar camara)
    var _cam_x=camera_get_view_x(cam), _cam_y=camera_get_view_y(cam);
    var _cx_screen=chest_x-_cam_x+480, _cy_screen=chest_y-_cam_y+270;
    if(point_distance(_tx,_ty,_cx_screen,_cy_screen)<60){ won=true; audio_stop_sound(sound_fondo); if(asset_get_index("sound_gamewin")!=-1) audio_play_sound(sound_gamewin,1,false); if(global.no_damage) unlock_ach("survivor","Superviviente"); if(global.deaths==0) unlock_ach("immortal","Inmortal"); if(current_time - global.game_start_time < 300000) unlock_ach("speed_run","Velocista"); }
   }
  }
}
else if(has_chest_marker && !has_key && abs(px-chest_x)<52 && abs(py-chest_y)<20 && keyboard_check_pressed(ord("E"))){ chest_msg="¡Necesitas la llave del jefe!"; chest_msg_timer=120; }
if(chest_msg_timer>0) chest_msg_timer-=1; else chest_msg="";
// Transicion automatica al llegar al borde derecho
if(fading=="none" && room==rm_bosque && px>=room_width-40){ global.next_room=rm_bosque_1; fading="out"; fade_alpha=0; }
if(fading=="none" && room==rm_bosque_1 && px>=room_width-40){ global.next_room=rm_bosque_2; fading="out"; fade_alpha=0; }
// Volver al room anterior al llegar al borde izquierdo
if(fading=="none" && room==rm_bosque_1 && px<=40){ global.next_room=rm_bosque; fading="out"; fade_alpha=0; }
if(fading=="none" && room==rm_bosque_2 && px<=40){ global.next_room=rm_bosque_1; fading="out"; fade_alpha=0; }
// Victoria al llegar al final del ultimo nivel (solo si tienes la llave del Boss 2)
if(!won && room==rm_bosque_2 && px>=room_width-40 && has_key){ won=true; audio_stop_sound(sound_fondo); if(asset_get_index("sound_gamewin")!=-1) audio_play_sound(sound_gamewin,1,false); if(global.no_damage) unlock_ach("survivor","Superviviente"); if(global.deaths==0) unlock_ach("immortal","Inmortal"); if(current_time - global.game_start_time < 300000) unlock_ach("speed_run","Velocista"); }
camera_set_view_pos(cam,clamp(lerp(camera_get_view_x(cam),px-420,.09),0,max(0,room_width-960)),0);
