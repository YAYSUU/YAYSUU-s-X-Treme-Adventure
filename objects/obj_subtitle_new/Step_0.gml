/// @description Insert description here
// You can write your code in this editor
if !audio_is_playing(dialoguesound) || global.key_jumpp
{
	audio_stop_sound(dialoguesound)
	instance_destroy()
}