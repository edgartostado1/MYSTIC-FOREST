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

draw_set_color(make_color_rgb(122,165,128));draw_rectangle(780,48,924,51,false);
draw_set_color(make_color_rgb(231,201,117));draw_rectangle(780,48,780+144*(px/room_width),51,false);
if(!started || paused || won || gameover){
 draw_set_alpha(.79);draw_set_color(make_color_rgb(6,15,23));draw_rectangle(0,0,960,540,false);draw_set_alpha(1);
 draw_set_color(make_color_rgb(29,50,56));draw_rectangle(175,145,785,470,false);
 draw_set_color(make_color_rgb(173,197,132));draw_rectangle(183,153,777,462,true);
 draw_set_halign(fa_center);draw_set_color(make_color_rgb(225,223,172));
 draw_text_transformed(480,182,gameover?"GAME OVER":(won?"EL BOSQUE HA DESPERTADO":(paused?"PAUSA":"MYSTIC FOREST")),1.6,1.6,0);
 draw_set_color(c_white);
 if(won){draw_text(480,240,"Has conquistado el bosque y desbloqueado el tesoro.");draw_text(480,269,"Monedas recogidas: "+string(collected));draw_text(480,340,"R  -  VOLVER A JUGAR");}
 else if(gameover){draw_text(480,269,"Monedas recogidas: "+string(collected));draw_text(480,340,"R  -  VOLVER A JUGAR");}
 else if(paused){draw_text(480,253,"Descansa. El sol aun no se ha puesto.");draw_text(480,330,"ESC  -  CONTINUAR");}
 else{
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
// Fade de transicion
if(fade_alpha>0){ draw_set_alpha(fade_alpha); draw_set_color(c_black); draw_rectangle(0,0,960,540,false); draw_set_alpha(1); draw_set_color(c_white); }
draw_set_color(c_white);draw_set_alpha(1);
