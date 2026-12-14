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

// Medallón del mago en la esquina izquierda arriba (más pequeño aún)
if(asset_get_index("spr_medallon_mago")!=-1){
 draw_sprite_ext(spr_medallon_mago,0,15,15,0.08,0.08,0,c_white,1);
}
// Vidas como corazones originales (a la derecha del medallón, con separación)
for(var h=0;h<5;h++){
 var hx=115+h*26, hy=50;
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
 draw_text_transformed(480,182,gameover?"GAME OVER":(won?"¡EL BOSQUE MÁGICO ESTÁ SALVO!":(paused?"PAUSA":"MYSTIC FOREST")),1.6,1.6,0);
 draw_set_color(c_white);
 if(won){
   draw_set_halign(fa_center);
   draw_set_color(make_color_rgb(225,223,172));
   draw_text_transformed(480,220,"Has conquistado el bosque y completado la aventura.",1.2,1.2,0);
   draw_set_color(c_white);
   draw_text(480,260,"Monedas recogidas: "+string(collected)+" / "+string(global.coins_total));
   
   // Botón VOLVER A JUGAR
   var _by=300;
   draw_set_color(make_color_rgb(173,197,132)); draw_rectangle(350,_by,610,_by+44,false);
   draw_set_color(make_color_rgb(6,15,23)); draw_text(480,_by+12,"VOLVER A JUGAR (R)");
   
   // Botón MENÚ PRINCIPAL
   var _by2=360;
   draw_set_color(make_color_rgb(173,197,132)); draw_rectangle(350,_by2,610,_by2+44,false);
   draw_set_color(make_color_rgb(6,15,23)); draw_text(480,_by2+12,"MENÚ PRINCIPAL (ESC)");
   
   draw_set_halign(fa_left);
   draw_set_color(make_color_rgb(173,192,189));
   draw_text(480,430,"CLIC en un botón o usa el teclado");
  }
 else if(gameover){
  draw_set_color(make_color_rgb(29,50,56));draw_rectangle(0,0,960,540,false);
  draw_set_color(make_color_rgb(173,197,132));draw_rectangle(8,8,952,532,true);
  if(asset_get_index("spr_gameover_menu")!=-1){
   var _gw=sprite_get_width(spr_gameover_menu), _gh=sprite_get_height(spr_gameover_menu);
   var _sc=min(900/_gw,480/_gh);
   draw_sprite_ext(spr_gameover_menu,0,480-(_gw*_sc)/2,270-(_gh*_sc)/2,_sc,_sc,0,c_white,1);
  }
  draw_set_halign(fa_center); draw_set_color(c_white);
  draw_text(480,440,"Monedas recogidas: "+string(collected));
  draw_set_color(make_color_rgb(173,197,132)); draw_rectangle(350,470,610,514,false);
  draw_set_color(make_color_rgb(6,15,23)); draw_text(480,482,"REINICIAR");
  draw_set_halign(fa_left);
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
   draw_text(480,250,"(Proximamente)");
   draw_set_color(make_color_rgb(173,192,189));
   draw_text(480,430,"ENTER / CLIC / ESC  -  Volver");
  } else if(show_volume){
   draw_set_color(make_color_rgb(29,50,56)); draw_rectangle(150,180,810,390,false);
   draw_set_color(make_color_rgb(173,197,132)); draw_rectangle(150,180,810,390,true);
   draw_set_color(make_color_rgb(225,223,172)); draw_text_transformed(480,200,"VOLUMEN",1.3,1.3,0);
   draw_set_color(c_white); draw_text(480,250,"Musica: "+string(round(music_volume*100))+"%");
   draw_set_color(make_color_rgb(122,165,128)); draw_rectangle(280,270,680,320,false);
   draw_set_color(make_color_rgb(231,201,117)); draw_rectangle(280,270,280+400*music_volume,320,false);
   draw_set_color(make_color_rgb(173,192,189));
   draw_text(480,340,"Toca la barra o usa FLECHAS   ENTER/ESC  Volver");
  } else {
   var popts=["CONTINUAR","VOLUMEN","CONTROLES","SALIR AL MENU"];
   for(var b=0;b<4;b++){
    var by=250+b*50;
    if(b==pause_index) draw_set_color(make_color_rgb(225,223,172)); else draw_set_color(make_color_rgb(173,197,132));
    draw_rectangle(350,by,610,by+44,b==pause_index?false:true);
    draw_set_color(b==pause_index?make_color_rgb(6,15,23):make_color_rgb(225,223,172));
    // Iconos
    if(b==0 && asset_get_index("spr_play")!=-1){
     var _iw=sprite_get_width(spr_play), _ih=sprite_get_height(spr_play);
     draw_sprite_ext(spr_play,0,360,by+22-_ih,2,2,0,b==pause_index?make_color_rgb(6,15,23):make_color_rgb(225,223,172),1);
    }
    if(b==1 && (asset_get_index("spr_volsi")!=-1 || asset_get_index("spr_volno")!=-1)){
     var _vs = (music_volume>0) ? spr_volsi : spr_volno;
     var _iw=sprite_get_width(_vs), _ih=sprite_get_height(_vs);
     draw_sprite_ext(_vs,0,360,by+22-_ih,2,2,0,b==pause_index?make_color_rgb(6,15,23):make_color_rgb(225,223,172),1);
    }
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
  draw_set_color(c_white);
  // Datos de logros con categoría
var _achs_data = [
    // [id, nombre, descripcion, categoría, progreso_actual, progreso_max]
    ["first_blood","Primera sangre","Derrota a tu primer enemigo","Combate", global.enemies_defeated, 1],
    ["hunter","Cazador de goblins","Derrota 10 enemigos","Combate", global.enemies_defeated, 10],
    ["collector","Coleccionista","Recoge todas las monedas","Coleccionables", array_length(global.collected_coins), global.coins_total],
    ["explorer","Explorador","Visita los 3 niveles","Exploración", ds_map_size(global.rooms_visited), 3],
    ["survivor","Superviviente","Nivel sin perder vida","Habilidad", global.no_damage?1:0, 1],
    ["immortal","Inmortal","Juego sin morir","Habilidad", global.deaths==0?1:0, 1],
    ["boss2_slayer","Mataboss 2","Derrota al Boss 2","Combate", array_contains(global.achievements,"boss2_slayer")?1:0, 1],
    ["juggernaut","Tanque Humano","Derrota 50 enemigos","Combate", global.enemies_defeated, 50],
    ["world_traveler","Viajero del Mundo","Visita los 3 niveles","Exploración", ds_map_size(global.rooms_visited), 3],
    ["secret_finder","Cazador de Secretos","Consigue la llave del Boss 2","Exploración", global.boss2_key_collected?1:0, 1],
    ["speed_run","Velocista","Gana en menos de 5 min","Habilidad", (current_time - global.game_start_time < 300000)?1:0, 1]
];

// Categorías para agrupar
var _cats = [
    ["Combate", make_color_rgb(220,80,80)],
    ["Exploración", make_color_rgb(80,180,220)],
    ["Coleccionables", make_color_rgb(231,201,117)],
    ["Habilidad", make_color_rgb(180,120,220)]
];
  var _total_unlocked = array_length(global.achievements);
   draw_set_halign(fa_center);
   draw_set_color(make_color_rgb(231,201,117));
   draw_text_transformed(480,118,"LOGROS  "+string(_total_unlocked)+" / "+string(array_length(_achs_data)),1.3,1.3,0);
   
   var _y = 155 + ach_scroll_y;
   for(var c=0;c<array_length(_cats);c++){
    var _cat_name = _cats[c][0];
    var _cat_col = _cats[c][1];
    
    // Solo dibujar categoría si está visible en pantalla
    if(_y + 42 > 140 && _y - 12 < 520){
     draw_set_color(_cat_col);
     draw_rectangle(100,_y-12,860,_y+28,false);
     draw_set_color(make_color_rgb(6,15,23));
     draw_text(480,_y+8,_cat_name);
     draw_set_color(c_white);
    }
    _y += 42;
    
    for(var a=0;a<array_length(_achs_data);a++){
     if(_achs_data[a][3] != _cat_name) continue;
     
     var _unlocked = array_contains(global.achievements, _achs_data[a][0]);
     var _progreso = clamp(_achs_data[a][4] / max(1,_achs_data[a][5]), 0, 1);
     
     // Solo dibujar logro si está visible en pantalla
     if(_y + 52 > 140 && _y < 520){
      draw_set_color(_unlocked?make_color_rgb(35,45,55):make_color_rgb(25,30,40));
      draw_rectangle(120,_y,840,_y+52,_unlocked?false:true);
      draw_set_color(_cat_col);
      draw_rectangle(120,_y,840,_y+52,true);
      
      draw_set_color(_unlocked?make_color_rgb(231,201,117):make_color_rgb(100,100,100));
      draw_text(150,_y+16,_unlocked?"★":"☆");
      
      draw_set_color(_unlocked?c_white:make_color_rgb(150,150,150));
      draw_text(260,_y+10,_achs_data[a][1]);
      
      draw_set_color(make_color_rgb(173,192,189));
      draw_text(260,_y+30,_achs_data[a][2]);
      
      draw_set_color(make_color_rgb(60,70,80));
      draw_rectangle(540,_y+36,800,_y+46,false);
      draw_set_color(_cat_col);
      draw_rectangle(540,_y+36,540+260*_progreso,_y+46,false);
      
      draw_set_color(make_color_rgb(173,192,189));
      draw_text(810,_y+34,string(floor(_progreso*100))+"%");
     }
     _y += 60;
    }
    _y += 25;
   }
   
   // Barra de scroll visual
   var _total_height = array_length(_achs_data) * 60 + array_length(_cats) * 45 + 100;
   var _visible_height = 360;
   var _max_scroll = max(0, _total_height - _visible_height);
   if(_total_height > _visible_height){
    var _bar_h = clamp(_visible_height / _total_height * 360, 40, 360);
    var _bar_y = 140 + clamp(-ach_scroll_y / _max_scroll, 0, 1) * (360 - _bar_h);
    draw_set_color(make_color_rgb(60,70,80));
    draw_rectangle(870,140,890,500,false);
    draw_set_color(make_color_rgb(231,201,117));
    draw_rectangle(870,_bar_y,890,_bar_y+_bar_h,false);
   }
   
   draw_set_halign(fa_left);
   // Botón VOLVER táctil
   draw_set_color(make_color_rgb(173,197,132));
   draw_rectangle(350,530,610,570,false);
   draw_set_color(make_color_rgb(6,15,23));
   draw_text(480,542,"VOLVER");
   draw_set_color(c_white);
   draw_set_color(make_color_rgb(173,192,189));
   draw_text(480,565,"▲▼ / Desliza dedo  Scroll");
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
// Notificacion de logro animada
if(achievement_popup_timer>0){ achievement_popup_timer-=1; }
if(achievement_popup_timer>0 || achievement_popup != ""){
 draw_set_halign(fa_center);
 draw_set_alpha(ach_popup_alpha);
 draw_set_color(make_color_rgb(6,15,23));
 draw_rectangle(220,ach_popup_y-25,740,ach_popup_y+75,false);
 draw_set_alpha(ach_popup_alpha*0.8);
 draw_set_color(make_color_rgb(231,201,117));
 draw_rectangle(220,ach_popup_y-25,740,ach_popup_y+75,true);
 draw_set_alpha(ach_popup_alpha);
 draw_set_color(c_white);
 draw_rectangle(222,ach_popup_y-23,738,ach_popup_y+73,false);
 
 // Estrella dorada
 draw_set_color(make_color_rgb(255,215,0));
 draw_circle(250,ach_popup_y+25,14,false);
 draw_line(242,ach_popup_y+17,258,ach_popup_y+17);
 draw_line(250,ach_popup_y+9,250,ach_popup_y+33);
 
 // Título
 draw_set_color(make_color_rgb(255,215,0));
 draw_text(480,ach_popup_y+8,"¡LOGRO DESBLOQUEADO!");
 
 // Nombre del logro
 draw_set_color(c_white);
 draw_text(480,ach_popup_y+42,achievement_popup);
 
 draw_set_alpha(1);
 draw_set_halign(fa_left);
}
// Boton de pausa - circulo (siempre visible para testing)
if(!paused){
 if(asset_get_index("spr_pause")!=-1){
  var _pw=sprite_get_width(spr_pause), _ph=sprite_get_height(spr_pause);
  draw_sprite_ext(spr_pause,0,900,16,2.5,2.5,0,c_white,1);
 } else {
  draw_set_alpha(0.5); draw_set_color(c_white);
  draw_rectangle(900,16,944,60,true);
  draw_set_alpha(1); draw_set_color(c_white);
  draw_set_halign(fa_center); draw_text(922,30,"II"); draw_set_halign(fa_left);
 }
}
// Botones tactiles (estilo PUBG: mano izquierda movimiento, mano derecha acciones)
if(started && !paused && !gameover){
 draw_set_alpha(0.8); draw_set_color(make_color_rgb(255,230,120));
 // Flecha izquierda
 if(asset_get_index("spr_flechaizquierda")!=-1){
  var _w=sprite_get_width(spr_flechaizquierda), _h=sprite_get_height(spr_flechaizquierda);
  draw_sprite_ext(spr_flechaizquierda,0,50-_w/2,455-_h/2,4,4,0,make_color_rgb(255,230,120),0.9);
 } else { draw_rectangle(40,420,120,500,true); draw_text(80,450,"<"); }
 // Flecha derecha
 if(asset_get_index("spr_flechaderecha")!=-1){
  var _w=sprite_get_width(spr_flechaderecha), _h=sprite_get_height(spr_flechaderecha);
  draw_sprite_ext(spr_flechaderecha,0,200-_w/2,455-_h/2,4,4,0,make_color_rgb(255,230,120),0.9);
 } else { draw_rectangle(130,420,210,500,true); draw_text(170,450,">"); }
 // Saltar
 if(asset_get_index("spr_saltar")!=-1){
  var _w=sprite_get_width(spr_saltar), _h=sprite_get_height(spr_saltar);
  draw_sprite_ext(spr_saltar,0,850-(_w*1.5),470-(_h*1.5),3,3,0,make_color_rgb(255,230,120),0.9);
 } else { draw_circle(850,470,50,true); draw_text(850,460,"SALTAR"); }
 // Atacar
 draw_circle(760,380,45,true);
 draw_set_alpha(1); draw_set_color(make_color_rgb(255,230,120));
 draw_set_halign(fa_center);
 draw_text(760,370,"ATACAR");
 draw_set_halign(fa_left);
}
// Fade de transicion
if(fade_alpha>0){ draw_set_alpha(fade_alpha); draw_set_color(c_black); draw_rectangle(0,0,960,540,false); draw_set_alpha(1); draw_set_color(c_white); }
draw_set_color(c_white);draw_set_alpha(1);
