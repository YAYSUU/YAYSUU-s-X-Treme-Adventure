if (!global.mobile) || (obj_savemenu_cursor.selected)
	return;
if obj_savemenu_cursor.chos!=slot
{
	obj_savemenu_cursor.chos=slot
	audio_play_sound(snd_move,1,false,global.sndvol)
}
else {
	if obj_savemenu_cursor.selected=false
	{
		if (global.inputtype!=3)
			return;
		obj_savemenu_cursor.delay=60
		obj_savemenu_cursor.selected=true
		global.slot=slot
		global.arcade=false
		if savestage=0
			obj_savemenu_cursor.nextroom=room_intro
		else
			obj_savemenu_cursor.nextroom=room_worldmap
		global.savestage=savestage
		global.lives=savelives
		global.coins=savecoins
		obj_savemenu_cursor.image_alpha=1
		obj_savemenu_cursor.image_speed=1
		obj_savemenu_cursor.delay=60
		obj_savemenu_cursor.selected=true
		audio_play_sound(snd_confirm,1,false,global.sndvol)
	}
}