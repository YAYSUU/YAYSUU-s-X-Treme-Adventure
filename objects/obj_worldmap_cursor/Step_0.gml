var prevx=x
var prevy=y
var prevmoving=moving
point=instance_place(x,y,obj_worldmap_point)
if !moving && point!=noone
{
	if audio_is_playing(snd_move_map)
	{
		audio_stop_sound(snd_move_map)
		audio_stop_sound(snd_confirm_map)
		audio_play_sound(snd_confirm_map,0,false,global.sndvol*3)
	}
	sprite_index=spr_worldmap_cursor_big
	x=lerp(x,point.x,0.3)
	y=lerp(y,point.y,0.3)
	if global.key_menuaccept 
 	{
		if point.unlocked
		{
			instance_create_depth(x,y,depth,obj_worldmap_stageselect)
			instance_deactivate_object(obj_worldmap_marquee)
			instance_deactivate_object(self)
			audio_play_sound(snd_confirm,0,false,global.sndvol)
		}
		else
			audio_play_sound(snd_nicetry,0,false,global.sndvol)
	}
}
else {
	sprite_index=spr_worldmap_cursor_small
	x+=(global.key_right-global.key_left)*4
	y+=(global.key_down-global.key_up)*4
	x=clamp(x,0,640)
	y=clamp(y,0,480)
	if moving && !audio_is_playing(snd_move_map)
		audio_play_sound(snd_move_map,0,true,global.sndvol*3)
	else if !moving
		audio_stop_sound(snd_move_map)
}
moving=(abs(global.key_right-global.key_left) || abs(global.key_down-global.key_up))
if global.key_menuquit
{
	audio_stop_all()
	audio_play_sound(snd_nahnvm,1,false,global.sndvol)
	loadroom(room_savemenu, loadtype.menu)
}