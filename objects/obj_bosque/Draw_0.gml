// Escenario estatico en las capas del room; aqui se dibuja la vida del bosque.
draw_set_alpha(1);draw_set_color(c_white);
for(var i=0;i<36;i++){
 var fx=(i*79+sin(ticks*.008+i)*18) mod room_width;
 var fy=170+(i*37 mod 252)+sin(ticks*.025+i)*8;
 draw_set_alpha(.18);draw_set_color(make_color_rgb(185,224,119));draw_circle(fx,fy,5,false);
 draw_set_alpha(.7);draw_circle(fx,fy,1,false);
}
draw_set_alpha(1);draw_set_color(c_white);
for(var i=0;i<array_length(coins);i++){
 var c=coins[i];if(!c.taken)draw_sprite(spr_coin,floor(ticks/7),c.cx,c.cy+sin(ticks*.06+i)*3);
}
if(has_key_marker && !has_key)draw_sprite_ext(spr_key,floor(ticks/7),key_x,key_y+sin(ticks*.05)*4,2,2,0,c_white,1);
if(boss2_key_dropped && !global.boss2_key_collected)draw_sprite_ext(spr_key,floor(ticks/7),boss2_key_x,boss2_key_y+sin(ticks*.05)*4,2,2,0,c_white,1);
if(has_flag_marker)draw_sprite(spr_flag,checkpoint?floor(ticks/8):0,flag_x,flag_y);
if(has_chest_marker)draw_sprite(spr_chest,won?7:0,chest_x,chest_y);
// Indicador tactil para abrir cofre (celular)
if(has_chest_marker && has_key && abs(px-chest_x)<52 && abs(py-chest_y)<20){
 draw_set_halign(fa_center);
 draw_set_color(make_color_rgb(231,201,117));
 draw_text(chest_x,chest_y-50,"TOCA EL COFRE PARA ABRIR");
 draw_set_color(c_white);
 draw_text(chest_x,chest_y-32,"(Toca en el cofre)");
 draw_set_halign(fa_left);
}
for(var i=0;i<array_length(enemies);i++){
 var e=enemies[i];if(!e.alive && e.dying<=0)continue;
 if(e.dying>0){ draw_sprite_ext(enemy_dead_spr,floor((18-e.dying)/3),e.ex,e.ey,e.dir*enemy_scale,enemy_scale,0,c_white,1); continue; }
 var espr=enemy_spr;
 var _eframe = (e.attack>0) ? clamp(floor((25-e.attack)/2),0,sprite_get_number(espr)-1) : floor(ticks/8);
 if(room==rm_bosque_2){
  if(e.attack>0 && asset_get_index(enemy_attack_spr)!=-1) espr=enemy_attack_spr;
  else if(abs(e.ex-e.ox)>2 && asset_get_index(enemy_run_spr)!=-1) espr=enemy_run_spr;
  else espr=enemy_idle_spr;
  draw_sprite_ext(espr,_eframe,e.ex,e.ey,-e.dir*enemy_scale,enemy_scale,0,c_white,1);
  continue;
 } else {
  if(e.attack>0) espr=enemy_attack_spr;
  else if(enemy_behavior=="chase" && point_distance(px,py-20,e.ex,e.ey)>=220) espr=enemy_idle_spr;
 }
 draw_sprite_ext(espr,_eframe,e.ex,e.ey,e.dir*enemy_scale,enemy_scale,0,c_white,1);
}
// Boss
for(var b=0;b<array_length(bosses);b++){
 var bs=bosses[b]; if(!bs.alive) continue;
 var _bd=point_distance(px,py-20,bs.bx,bs.by);
 var _moving = (abs(bs.bx-bs.ox)>2) || (_bd<120 && _bd>80);
 var _bspr = spr_idle3;
 if(bs.attack>0 && asset_get_index("spr_attack3")!=-1) _bspr = spr_attack3;
 else if(_moving && asset_get_index("spr_run3")!=-1) _bspr = spr_run3;
 var _bframe = (bs.attack>0) ? clamp(floor((104-bs.attack)/6),0,sprite_get_number(_bspr)-1) : floor(ticks/8);
 draw_sprite_ext(_bspr, _bframe, bs.bx, bs.by-40, bs.dir, 1, 0, c_white, 1);
 // Barra de vida
 draw_set_color(make_color_rgb(60,20,20)); draw_rectangle(bs.bx-40, bs.by-120, bs.bx+40, bs.by-110, false);
 draw_set_color(make_color_rgb(220,60,60)); draw_rectangle(bs.bx-40, bs.by-120, bs.bx-40+80*(bs.hp/bs.maxhp), bs.by-110, false);
 draw_set_color(c_white);
}
// Boss 2
for(var b2=0;b2<array_length(bosses2);b2++){
 var bs2=bosses2[b2]; if(!bs2.alive) continue;
 var _bd2=point_distance(px,py-20,bs2.bx,bs2.by);
 var _moving2 = (abs(bs2.bx-bs2.ox)>2) || (_bd2<140 && _bd2>90);
 var _b2spr = boss2_idle_spr;
 if(bs2.attack>0 && asset_get_index(boss2_attack_spr)!=-1) _b2spr = boss2_attack_spr;
 else if(_moving2 && asset_get_index(boss2_run_spr)!=-1) _b2spr = boss2_run_spr;
 else if(asset_get_index(boss2_idle_spr)!=-1) _b2spr = boss2_idle_spr;
 var _b2frame = (bs2.attack>0) ? clamp(floor((200-bs2.attack)/10),0,sprite_get_number(_b2spr)-1) : floor(ticks/10);
 draw_sprite_ext(_b2spr, _b2frame, bs2.bx, bs2.by-80, bs2.dir*boss2_scale, boss2_scale, 0, c_white, 1);
 // Barra de vida del Boss 2 (más arriba por ser más grande)
 draw_set_color(make_color_rgb(60,20,20)); draw_rectangle(bs2.bx-60, bs2.by-170, bs2.bx+60, bs2.by-160, false);
 draw_set_color(boss2_color); draw_rectangle(bs2.bx-60, bs2.by-170, bs2.bx-60+120*(bs2.hp/15), bs2.by-160, false);
 draw_set_color(c_white);
 draw_text(bs2.bx, bs2.by-185, "BOSS 2");
}
// Particulas
for(var p=0;p<array_length(particles);p++){
 var pt=particles[p];
 draw_set_alpha(pt.life/pt.maxlife);
 draw_set_color(pt.col);
 draw_circle(pt.x,pt.y,pt.size,false);
}
draw_set_alpha(1);
draw_set_color(c_white);
if(gameover || death_timer>0){
 draw_sprite_ext(spr_hero_dead,floor(ticks/6),px,py,facing*1.5,1.5,0,c_white,1);
} else {
 // Los sprites base miran a la derecha; facing invierte solo al ir a la izquierda.
 var s=attack>0?spr_hero_attack:(abs(vx)>.1?spr_hero_run:spr_hero_idle);
 draw_sprite_ext(s,attack>0?min(3,floor((22-attack)/6)):floor(ticks/7),px,py,facing*1.5,1.5,0,c_white,1);
}
if(attack>8){
 draw_set_alpha(.6);draw_set_color(make_color_rgb(223,240,181));
 draw_circle(px+facing*27,py-24,24,true);draw_set_alpha(1);draw_set_color(c_white);
}
// Cofre deshabilitado por ahora
// Icono E sobre gatos cercanos
with(obj_cat){ if(point_distance(other.px,other.py-20,x,y)<60){ draw_set_halign(fa_center); draw_set_color(make_color_rgb(225,223,172)); draw_text(x,y-24,"E"); draw_set_halign(fa_left); } }
with(obj_cat2){ if(point_distance(other.px,other.py-20,x,y)<60){ draw_set_halign(fa_center); draw_set_color(make_color_rgb(225,223,172)); draw_text(x,y-24,"E"); draw_set_halign(fa_left); } }
if(player_dialogue_timer>0 && player_dialogue!=""){
 draw_set_halign(fa_center); draw_set_color(c_white);
 draw_text(px,py-70,player_dialogue);
 draw_set_halign(fa_left);
}
if(chest_msg_timer>0 && chest_msg!=""){
 draw_set_halign(fa_center); draw_set_color(make_color_rgb(231,201,117));
 draw_text(px,py-90,chest_msg);
 draw_set_halign(fa_left);
}
if(chat_display_timer>0 && chat_display!=""){
 draw_set_halign(fa_center); draw_set_color(c_white);
 draw_text(px,py-90,chat_display);
 draw_set_halign(fa_left);
}
if(cat_say_timer>0 && cat_say!=""){
 draw_set_halign(fa_center); draw_set_color(c_white);
 draw_text(cat_say_x, cat_say_y-60, cat_say);
 draw_set_halign(fa_left);
}
