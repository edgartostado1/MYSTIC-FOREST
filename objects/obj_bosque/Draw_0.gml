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
if(has_flag_marker)draw_sprite(spr_flag,checkpoint?floor(ticks/8):0,flag_x,flag_y);
if(has_chest_marker)draw_sprite(spr_chest,won?7:0,chest_x,chest_y);
for(var i=0;i<array_length(enemies);i++){
 var e=enemies[i];if(!e.alive && e.dying<=0)continue;
 if(e.dying>0){ draw_sprite_ext(enemy_dead_spr,floor((18-e.dying)/3),e.ex,e.ey,e.dir*enemy_scale,enemy_scale,0,c_white,1); continue; }
 var espr=enemy_spr;
 if(e.attack>0) espr=enemy_attack_spr;
 else if(enemy_behavior=="chase" && point_distance(px,py-20,e.ex,e.ey)>=220) espr=enemy_idle_spr;
 var _eframe = (e.attack>0) ? clamp(floor((25-e.attack)/2),0,sprite_get_number(espr)-1) : floor(ticks/8);
 draw_sprite_ext(espr,_eframe,e.ex,e.ey,e.dir*enemy_scale,enemy_scale,0,c_white,1);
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
