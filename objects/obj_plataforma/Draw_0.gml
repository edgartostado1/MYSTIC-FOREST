var ww=abs(image_xscale)*sprite_get_width(sprite_index), hh=abs(image_yscale)*sprite_get_height(sprite_index);
draw_set_color(make_color_rgb(83,58,79));draw_rectangle(x,y,x+ww,y+hh,false);
for(var by=0;by<hh;by+=16){
 for(var bx=0;bx<ww;bx+=32){
  var offset=((by div 16) mod 2)*16;
  var left=max(0,bx-offset),right=min(ww,bx+31-offset);
  draw_set_color(make_color_rgb(154+((bx div 32) mod 3)*9,102,98));
  draw_rectangle(x+left,y+by+1,x+right,y+min(hh,by+15),false);
 }
}
draw_set_color(make_color_rgb(245,188,121));draw_rectangle(x,y,x+ww,y+5,false);
draw_set_color(c_white);
