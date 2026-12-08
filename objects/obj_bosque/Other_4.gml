 // Room Start: todas las instancias ya existen, incluso las recien colocadas.
platforms=[]; coins=[]; enemies=[]; traps=[]; particles=[]; npcs=[]; bosses=[];
global.no_damage = true;
with(obj_plataforma){ array_push(other.platforms,[x,y,abs(image_xscale)*sprite_get_width(sprite_index),abs(image_yscale)*sprite_get_height(sprite_index)]); }
with(obj_moneda){ var _ck = room_get_name(room)+"_"+string(x)+"_"+string(y); var _was=false; for(var _c=0;_c<array_length(global.collected_coins);_c++){ if(global.collected_coins[_c]==_ck){_was=true;break;} } array_push(other.coins,{cx:x,cy:y,taken:_was}); }
with(obj_enemigo){
 // Patrulla sobre la plataforma que contiene al enemigo.
 var lo=x-70, hi=x+70;
 for(var j=0;j<array_length(other.platforms);j++){
  var p=other.platforms[j];
  if(abs(y-p[1])<4 && x>=p[0] && x<=p[0]+p[2]){lo=max(lo,p[0]+12);hi=min(hi,p[0]+p[2]-12);break;}
 }
 array_push(other.enemies,{ex:x,ey:y,left:lo,right:hi,dir:1,alive:true,attack:0,hp:3,dying:0,sx:x,sy:y,attack_cd:0,ox:x,oy:y});
 // Si este enemigo ya fue derrotado antes, marcarlo como muerto
 var _k = room_get_name(room) + "_" + string(x) + "_" + string(y);
 var _was_dead = false;
 for(var _d=0;_d<array_length(global.dead_list);_d++){ if(global.dead_list[_d]==_k){ _was_dead=true; break; } }
 if(_was_dead){ other.enemies[array_length(other.enemies)-1].alive=false; other.enemies[array_length(other.enemies)-1].hp=0; }
}
var marker=instance_find(obj_inicio_jugador,0);
if(instance_exists(marker)){px=marker.x;py=marker.y;}
// Restaurar checkpoint guardado para este room
var _rn = room_get_name(room);
if(ds_map_exists(global.checkpoints, _rn)){
 var _cp = global.checkpoints[? _rn];
 spawn_x = _cp[0]; spawn_y = _cp[1]; px = spawn_x; py = spawn_y; checkpoint = true;
}
// Al volver de otro room, aparecer al lado correcto (prioridad sobre checkpoint)
if(variable_global_exists("spawn_side") && global.spawn_side=="right"){ px=room_width-60; spawn_x=px; global.spawn_side=""; }
if(variable_global_exists("spawn_side") && global.spawn_side=="left"){ global.spawn_side=""; }
spawn_x=px;spawn_y=py;initial_x=px;initial_y=py;
marker=instance_find(obj_llave,0);has_key_marker=instance_exists(marker);
if(has_key_marker){key_x=marker.x;key_y=marker.y;}
marker=instance_find(obj_cofre,0);has_chest_marker=instance_exists(marker);
if(has_chest_marker){chest_x=marker.x;chest_y=marker.y;}
with(obj_trampa){ array_push(other.traps,{tx:x,ty:y}); }
with(obj_npc){ array_push(other.npcs,{nx:x,ny:y}); }
with(obj_boss){ array_push(other.bosses,{bx:x,by:y,hp:10,maxhp:10,dir:1,alive:true,attack:0,invul:0,ox:x,oy:y,attack_cd:0}); }
marker=instance_find(obj_checkpoint,0);has_flag_marker=instance_exists(marker);
if(has_flag_marker){flag_x=marker.x;flag_y=marker.y;}
camera_set_view_pos(cam,clamp(px-420,0,max(0,room_width-960)),0);
show_debug_message("Mapa editable: "+string(array_length(platforms))+" plataformas, "+string(array_length(coins))+" monedas.");
