if(loading){
 if(asset_get_index("spr_cargando")!=-1){
  var _lw=sprite_get_width(spr_cargando), _lh=sprite_get_height(spr_cargando);
  draw_sprite_ext(spr_cargando,0,0,0,960/_lw,540/_lh,0,c_white,1);
 } else {
  draw_set_color(c_black); draw_rectangle(0,0,960,540,false);
 }
 // Personaje animado
 if(asset_get_index("spr_hero_run")!=-1){
  draw_sprite_ext(spr_hero_run,floor(ticks/7),480,420,2,2,0,c_white,1);
 }
 draw_set_halign(fa_center); draw_set_color(c_white);
 draw_text_transformed(480,240,"CARGANDO...",1.6,1.6,0);
 draw_set_color(make_color_rgb(122,165,128)); draw_rectangle(300,300,660,320,false);
 draw_set_color(make_color_rgb(231,201,117)); draw_rectangle(300,300,300+360*(1-loading_timer/180),320,false);
 draw_set_halign(fa_left);
 draw_set_color(c_white); draw_set_alpha(1);
 exit;
}
draw_set_alpha(.88);draw_set_color(make_color_rgb(10,20,30));draw_rectangle(18,16,942,69,false);draw_set_alpha(1);

// Vidas como corazones
for(var h=0;h<5;h++){
 var hx=32+h*26, hy=44;
 if(h<life) draw_set_color(make_color_rgb(231,80,110)); else draw_set_color(make_color_rgb(60,40,50));
 draw_circle(hx-5,hy-3,5,false); draw_circle(hx+5,hy-3,5,false);
 draw_triangle(hx-10,hy,hx+10,hy,hx,hy+11,false);
}
draw_set_color(c_white);
draw_text(300,30,"MONEDAS  "+string(collected));
// Llave/cofre deshabilitados por ahora

draw_set_halign(fa_center);draw_set_color(make_color_rgb(225,223,172));draw_text(560,30,level_name);draw_set_halign(fa_left);
draw_set_color(make_color_rgb(122,165,128));draw_rectangle(780,48,924,51,false);
draw_set_color(make_color_rgb(231,201,117));draw_rectangle(780,48,780+144*(px/room_width),51,false);
if(!started || paused || won || gameover){
 draw_set_alpha(.79);draw_set_color(make_color_rgb(6,15,23));draw_rectangle(0,0,960,540,false);draw_set_alpha(1);
 if(gameover){
  draw_set_color(make_color_rgb(29,50,56));draw_rectangle(230,150,730,420,false);
  draw_set_color(make_color_rgb(173,197,132));draw_rectangle(238,158,722,412,true);
 } else {
  draw_set_color(make_color_rgb(29,50,56));draw_rectangle(0,0,960,540,false);
  draw_set_color(make_color_rgb(173,197,132));draw_rectangle(8,8,952,532,true);
 }
 draw_set_halign(fa_center);draw_set_color(make_color_rgb(225,223,172));
 draw_text_transformed(480,182,gameover?"GAME OVER":(won?"EL BOSQUE HA DESPERTADO":(paused?"PAUSA":"MYSTIC FOREST")),1.6,1.6,0);
 draw_set_color(c_white);
 if(won){draw_text(480,240,"Has conquistado el bosque y completado la aventura.");draw_text(480,269,"Monedas recogidas: "+string(collected));draw_text(480,340,"R  -  VOLVER A JUGAR");}
 else if(gameover){
  if(asset_get_index("spr_gameover_menu")!=-1){
   var _gw=sprite_get_width(spr_gameover_menu), _gh=sprite_get_height(spr_gameover_menu);
   var _sc=min(484/_gw,254/_gh);
   draw_sprite_ext(spr_gameover_menu,0,480-(_gw*_sc)/2,285-(_gh*_sc)/2,_sc,_sc,0,c_white,1);
  }
  draw_text(480,300,"Monedas recogidas: "+string(collected));draw_text(480,370,"R  -  VOLVER A JUGAR");
 }
 else if(intro_active){
  draw_set_halign(fa_center);
  draw_set_color(make_color_rgb(225,223,172));
  draw_text_transformed(480,250,intro_lines[intro_index],1.4,1.4,0);
  draw_set_color(make_color_rgb(173,192,189));
  draw_text(480,320,"ENTER / CLIC  -  Continuar");
  draw_set_halign(fa_left);
 }
 else if(paused){
  draw_set_halign(fa_center);
  if(show_controls){
   draw_set_color(make_color_rgb(29,50,56)); draw_rectangle(100,100,860,470,false);
   draw_set_color(make_color_rgb(173,197,132)); draw_rectangle(100,100,860,470,true);
   draw_set_color(make_color_rgb(225,223,172)); draw_text_transformed(480,120,"CONTROLES",1.3,1.3,0);
   draw_set_color(c_white);
   draw_text(480,170,"A / D o Flechas  -  Mover");
   draw_text(480,195,"ESPACIO / W  -  Saltar");
   draw_text(480,220,"F o CLIC  -  Atacar");
   draw_text(480,245,"E  -  Interactuar (NPC / puerta)");
   draw_text(480,270,"C o /  -  Chat");
   draw_text(480,295,"ESC  -  Pausa");
   draw_set_color(make_color_rgb(173,192,189));
   draw_text(480,430,"ENTER / CLIC / ESC  -  Volver");
  } else if(show_volume){
   draw_set_color(make_color_rgb(29,50,56)); draw_rectangle(150,180,810,390,false);
   draw_set_color(make_color_rgb(173,197,132)); draw_rectangle(150,180,810,390,true);
   draw_set_color(make_color_rgb(225,223,172)); draw_text_transformed(480,200,"VOLUMEN",1.3,1.3,0);
   draw_set_color(c_white); draw_text(480,250,"Musica: "+string(round(music_volume*100))+"%");
   draw_set_color(make_color_rgb(122,165,128)); draw_rectangle(280,280,680,300,false);
   draw_set_color(make_color_rgb(231,201,117)); draw_rectangle(280,280,280+400*music_volume,300,false);
   draw_set_color(make_color_rgb(173,192,189));
   draw_text(480,340,"FLECHAS IZQ/DER  Ajustar     ENTER/ESC  Volver");
  } else {
   var popts=["CONTINUAR","VOLUMEN","CONTROLES","SALIR AL MENU"];
   for(var b=0;b<4;b++){
    var by=250+b*50;
    if(b==pause_index) draw_set_color(make_color_rgb(225,223,172)); else draw_set_color(make_color_rgb(173,197,132));
    draw_rectangle(350,by,610,by+44,b==pause_index?false:true);
    draw_set_color(b==pause_index?make_color_rgb(6,15,23):make_color_rgb(225,223,172));
    draw_text(480,by+12,popts[b]);
   }
   draw_set_color(make_color_rgb(173,192,189));
   draw_text(480,470,"FLECHAS / W S  Navegar     ENTER / CLIC  Seleccionar");
  }
  draw_set_halign(fa_left);
 }
 else if(show_achievements){
  draw_set_halign(fa_center);
  draw_set_color(make_color_rgb(29,50,56)); draw_rectangle(100,80,860,500,false);
  draw_set_color(make_color_rgb(173,197,132)); draw_rectangle(100,80,860,500,true);
  draw_set_color(make_color_rgb(225,223,172)); draw_text_transformed(480,100,"LOGROS",1.3,1.3,0);
  draw_set_color(c_white);
  var _achs = [["first_blood","Primera sangre","Derrota a tu primer enemigo"],["hunter","Cazador de goblins","Derrota 10 enemigos"],["collector","Coleccionista","Recoge 20 monedas"],["explorer","Explorador","Llega a la torre"],["survivor","Superviviente","Completa un nivel sin perder vida"],["immortal","Inmortal","Completa el juego sin morir"]];
  for(var a=0;a<array_length(_achs);a++){
   var _unlocked = array_contains(global.achievements, _achs[a][0]);
   draw_set_color(_unlocked?make_color_rgb(231,201,117):make_color_rgb(100,100,100));
   draw_text(480,150+a*45, (_unlocked?"[X] ":"[ ] ")+_achs[a][1]+" - "+_achs[a][2]);
  }
  draw_set_color(make_color_rgb(173,192,189));
  draw_text(480,470,"ENTER / CLIC / ESC  -  Volver");
  draw_set_halign(fa_left);
 }
 else{
  // Fondo del menu
  if(asset_get_index("spr_fondo_menu")!=-1){
   var _fw=sprite_get_width(spr_fondo_menu), _fh=sprite_get_height(spr_fondo_menu);
   draw_sprite_ext(spr_fondo_menu,0,0,0,960/_fw,540/_fh,0,c_white,1);
  }
  // Marco animado del menu (encima del fondo)
  if(asset_get_index("spr_menu_marco")!=-1){
   var _mw=sprite_get_width(spr_menu_marco), _mh=sprite_get_height(spr_menu_marco);
   var _mf=floor(ticks/12) mod sprite_get_number(spr_menu_marco);
   draw_sprite(spr_menu_marco,_mf,480-_mw/2,270-_mh/2);
  }
  // Logo
  if(asset_get_index("spr_logo")!=-1){
   var _lw=sprite_get_width(spr_logo), _lh=sprite_get_height(spr_logo);
   var _sc=min(1, 400/_lw);
   draw_sprite_ext(spr_logo,0,480-(_lw*_sc)/2,120,_sc,_sc,0,c_white,1);
  }
  draw_set_halign(fa_center);
  var opts=["INICIAR JUEGO","LOGROS","SALIR"];
  for(var b=0;b<3;b++){
   var by=270+b*60;
   if(b==menu_index) draw_set_color(make_color_rgb(225,223,172)); else draw_set_color(make_color_rgb(173,197,132));
   draw_rectangle(350,by,610,by+44,b==menu_index?false:true);
   draw_set_color(b==menu_index?make_color_rgb(6,15,23):make_color_rgb(225,223,172));
   draw_text(480,by+12,opts[b]);
  }
  draw_set_color(make_color_rgb(173,192,189));
  draw_text(480,470,"FLECHAS / W S  Navegar     ENTER / CLIC  Seleccionar");
  if(menu_notice_timer>0){ draw_set_color(make_color_rgb(231,201,117)); draw_text(480,230,menu_notice); }
  draw_set_halign(fa_left);
 }
 draw_set_halign(fa_left);
}
// Dialogo con NPC
if(dialogue_active && array_length(dialogue_lines)>0){
 draw_set_alpha(.9); draw_set_color(make_color_rgb(6,15,23)); draw_rectangle(40,420,920,520,false); draw_set_alpha(1);
 draw_set_color(make_color_rgb(173,197,132)); draw_rectangle(40,420,920,520,true);
 draw_set_halign(fa_left); draw_set_color(c_white);
 draw_text(60,435,dialogue_lines[dialogue_index]);
 draw_set_color(make_color_rgb(173,192,189));
 draw_text(700,495,"E / ENTER  -  Continuar");
}
// Chat input
if(chat_input_active){
 draw_set_alpha(.9); draw_set_color(make_color_rgb(6,15,23)); draw_rectangle(40,470,920,520,false); draw_set_alpha(1);
 draw_set_color(make_color_rgb(173,197,132)); draw_rectangle(40,470,920,520,true);
 draw_set_color(c_white); draw_text(60,485,"> "+chat_text+"_");
 draw_set_color(make_color_rgb(173,192,189)); draw_text(60,500,"ENTER enviar   ESC cancelar");
}
// Notificacion de logro
if(achievement_popup_timer>0){
 achievement_popup_timer-=1;
 draw_set_halign(fa_center); draw_set_alpha(.9); draw_set_color(make_color_rgb(6,15,23)); draw_rectangle(200,80,760,130,false); draw_set_alpha(1);
 draw_set_color(make_color_rgb(231,201,117)); draw_rectangle(200,80,760,130,true);
 draw_set_color(make_color_rgb(225,223,172)); draw_text(480,95,achievement_popup);
 draw_set_halign(fa_left);
}
// Fade de transicion
if(fade_alpha>0){ draw_set_alpha(fade_alpha); draw_set_color(c_black); draw_rectangle(0,0,960,540,false); draw_set_alpha(1); draw_set_color(c_white); }
draw_set_color(c_white);draw_set_alpha(1);
