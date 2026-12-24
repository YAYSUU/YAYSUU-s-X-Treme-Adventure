if global.key_down && !instance_exists(obj_notification)
{
	dedede++
	if dedede >= global.menurepeat_delay && dedede % global.menurepeat_holddelay == 0
	{
		chos++
		audio_play_sound(snd_move,1,false,global.sndvol)	
	}
} else if global.key_up && !instance_exists(obj_notification)
{
	dedede++
	if dedede >= global.menurepeat_delay && dedede % global.menurepeat_holddelay == 0
	{
		chos--
		audio_play_sound(snd_move,1,false,global.sndvol)
	}
} else {
	dedede = 0
}

if global.key_upp && selected=false && !instance_exists(obj_notification)
{
	chos--
	audio_play_sound(snd_move,1,false,global.sndvol)
}
else if global.key_downp && selected=false && !instance_exists(obj_notification)
{
	chos++
	audio_play_sound(snd_move,1,false,global.sndvol)
}

lastitem = 3
if chos > lastitem chos = 0 else if chos < 0 chos = lastitem
switch (chos)
{
	case 0:
		y=32
		fileinst=file_0
		sprite_index=spr_savemenu_cursor
		break
	case 1:
		y=160
		fileinst=file_1
		sprite_index=spr_savemenu_cursor
		break
	case 2:
		y=288
		fileinst=file_2
		sprite_index=spr_savemenu_cursor
		break
	case 3:
		y=416
		fileinst=file_arc
		sprite_index=spr_savemenu_cursor_arcade
		break
}
if (global.key_menuaccept) && !instance_exists(obj_notification) && selected=false
{
	if chos<3
	{
		global.slot=chos
		global.arcade=false
		ini_open("savedata.ini")
		var characterfile = "file" + global.char + string(global.slot)
		savestage = ini_read_real(characterfile, "stage", 0)
		savelives = ini_read_real(characterfile, "lives", 3)
		savecoins = ini_read_real(characterfile, "coins", 0)
		ini_close()
		if savestage=0
			nextroom=room_intro
		else
			nextroom=room_worldmap
		global.savestage=savestage
		global.lives=savelives
		global.coins=savecoins
		image_alpha=1
		image_speed=1
		delay=60
		selected=true
		audio_play_sound(snd_confirm,1,false,global.sndvol)
	}
	else
	{
		global.arcade=true
		nextroom=room_tutorial
		image_alpha=1
		image_speed=1
		delay=60
		selected=true
		audio_play_sound(snd_confirm,1,false,global.sndvol)
	}
}
if global.key_runp && !instance_exists(obj_notification) && !selected && chos<3
{
	with instance_create_depth(0,0,depth-1,obj_notification)
	{
		text="Are you sure you want to delete file "+string(other.chos+1)+" for "+other.charname+"?"
		color="red"
		choicer=true
		notifid=1
	}
}
if global.key_menuquit && !instance_exists(obj_notification)
{
	audio_play_sound(snd_nahnvm,1,false,global.sndvol)
	loadroom(room_charselect, loadtype.menu)
}
if delay>0 && !global.quickmenu
	delay--
else if selected=true && !obj_fadeblack.fading
if global.arcade
	loadroom(nextroom, loadtype.newlevel)
else
	loadroom(nextroom, loadtype.menu)