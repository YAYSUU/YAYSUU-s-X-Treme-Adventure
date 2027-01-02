/// @description Insert description here
// You can write your code in this editor
instance_destroy()
instance_destroy(obj_cutsceneboss)
with (global.mainplayer)
{
	image_angle = 0
	state = playerstates.normal
	newstate = playerstates.normal
	image_alpha = 1
	idletime = 0
}
//obj_electrobot.state = electrobotstates.idle
//obj_electrobot.image_alpha = 1
audio_group_stop_all(voicelines)