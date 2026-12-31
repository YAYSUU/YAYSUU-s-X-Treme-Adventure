/// @description Insert description here
// You can write your code in this editor

if xoffset=632
	xoffset=0
else
	xoffset+=2
//if instance_exists(obj_notification)
//	return;
var prevselect = select
if global.key_leftp
{
	select-=1
	audio_play_sound(snd_move,1,false,global.sndvol)
	changedlevel = true
}
else if global.key_rightp
{
	select+=1
	audio_play_sound(snd_move,1,false,global.sndvol)
	changedlevel = true
}
select=clamp(select,0,maxsel)
show_debug_message(changedlevel)
if (changedlevel)
{
	event_user(0)
}
changedlevel = false

if global.key_menuaccept
{
	if currentlevel=room_jasperror
		audio_play_sound(snd_nicetry,1,false,global.sndvol)
	else {
		audio_stop_all()
		audio_play_sound(snd_confirm,1,false,global.sndvol)
		loadnewstage(global.lives, currentlevel)
	}
}
else if global.key_menuquit
{
	audio_play_sound(snd_nahnvm,1,false,global.sndvol)
	instance_destroy()
	instance_activate_object(obj_worldmap_cursor)
	instance_activate_object(obj_worldmap_marquee)
}
if global.key_runp && !instance_exists(obj_notification)
{
	with instance_create_depth(0,0,depth-1,obj_notification)
	{
		text="Are you sure you want to delete ALL records on this save?"
		color="red"
		choicer=true
		notifid=5
	}
}