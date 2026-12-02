/// @description Insert description here
// You can write your code in this editor
if (!global.mobile)
	return;
if obj_chrselect_cursor.chos!=chosindex
{
	obj_chrselect_cursor.chos=chosindex
	audio_play_sound(snd_move,1,false,global.sndvol)
}
else {
	if obj_chrselect_cursor.selected=false
	{
		if (global.inputtype!=3)
			return;
		obj_chrselect_cursor.delay=120
		obj_chrselect_cursor.selected=true
		global.char=charletter
		audio_play_sound(selectsound,1,false,global.sndvol*global.voicelines)
		with (global.mainplayer)
			scr_setupcharacter(other.charletter, 0)
		audio_play_sound(snd_confirm,1,false,global.sndvol)
	}
	else {
		obj_chrselect_cursor.selected=false
		audio_stop_sound(selectsound)
		audio_play_sound(snd_nahnvm,1,false,global.sndvol)
	}
}