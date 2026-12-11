var prevx=x
var prevy=y
var point=instance_place(x,y,obj_worldmap_point)
if !moving && point!=noone
{
	sprite_index=spr_worldmap_cursor_big
	x=lerp(x,point.x,0.3)
	y=lerp(y,point.y,0.3)
}
else {
	sprite_index=spr_worldmap_cursor_small
	x+=(global.key_right-global.key_left)*4
	y+=(global.key_down-global.key_up)*4
}
moving=(abs(global.key_right-global.key_left) || abs(global.key_down-global.key_up))
