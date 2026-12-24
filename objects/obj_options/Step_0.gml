/// @description Insert description here
// You can write your code in this editor
if (obj_fadeblack.fading)
	return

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

if global.key_downp && !instance_exists(obj_notification)
{
	chos++
	audio_play_sound(snd_move,1,false,global.sndvol)
}
if global.key_upp && !instance_exists(obj_notification)
{
	chos--
	audio_play_sound(snd_move,1,false,global.sndvol)
}

lastitem = 11
if chos > lastitem chos = 1 else if chos < 1 chos = lastitem

switch chos
{
	case 1:
	if global.key_menuaccept
	{
		audio_play_sound(snd_confirm,1,false,global.sndvol)
		instance_deactivate_object(obj_options)
		instance_create_depth(x,y,depth,obj_options_volume)
	}
	break;
	case 2:
	if global.key_menuaccept
	{
		audio_play_sound(snd_confirm,1,false,global.sndvol)
		instance_deactivate_object(obj_options)
		instance_create_depth(x,y,depth,obj_options_controls)
	}
	break;
	case 3:
	if global.key_menuaccept && !global.mobile
	{
		window_set_fullscreen(!window_get_fullscreen())
		audio_play_sound(snd_confirm,1,false,global.sndvol)
	}
	break;
	case 4:
	var prevscale=global.screenscale
	if global.key_rightp && !global.mobile
	{
		global.screenscale++
		audio_play_sound(snd_move,1,false,global.sndvol)
	}
	if global.key_leftp && !global.mobile
	{
		global.screenscale--
		audio_play_sound(snd_move,1,false,global.sndvol)
	}
	global.screenscale=clamp(global.screenscale,1,3)
	if !(global.screenscale=prevscale)
	{
		window_set_size(640*global.screenscale,480*global.screenscale)
	}
	break;
	case 5:
	if global.key_menuaccept
	{
		global.screenshake=!global.screenshake
		audio_play_sound(snd_confirm,1,false,global.sndvol)
	}
	break;
	case 6:
	if global.key_menuaccept
	{
		global.borders=!global.borders
		audio_play_sound(snd_confirm,1,false,global.sndvol)
	}
	break;
	case 7:
	if global.key_menuaccept
	{
		global.speedrun=!global.speedrun
		audio_play_sound(snd_confirm,1,false,global.sndvol)
	}
	break;
	case 8:
	if global.key_menuaccept && !instance_exists(obj_notification)
	{
		if global.inlevel
			audio_play_sound(snd_nicetry,1,false,global.sndvol)
		else {	
			with (instance_create_depth(0,0,depth-1,obj_notification))
			{
				text="Are you sure you want to delete ALL save data?"
				color="red"
				choicer=true
				notifid=4
			}
		}
	}
	break;
	case 9:
	if global.key_menuaccept
	{
		volume=1
		audio_master_gain(volume)
		global.sensitivity=0.35
		global.controlalpha=0.5
		global.screenshake=true
		global.borders=true
		global.speedrun=false
		global.screenscale=1
		window_set_size(640*global.screenscale,480*global.screenscale)
		audio_play_sound(snd_kablooey,1,false,global.sndvol)
	}
	break;
	case 10:
	if global.key_menuaccept
	{
		if global.inlevel
			audio_play_sound(snd_nicetry,0,false)
		else {
			audio_play_sound(snd_confirm,1,false,global.sndvol)
			global.multiplayer= !(global.mobile)
			global.char = "Y"
			global.p2char = "T"
			with (global.mainplayer)
				scr_setupcharacter(global.char, global.skin)
			loadnewstage(420, room_options_test)
		}
	}
	break;
	case 11:
	if global.key_menuaccept
	{
		ini_open("savedata.ini")
		ini_write_real("settings","volume",volume)
		ini_write_real("settings","controlalpha",global.controlalpha)
		ini_write_real("settings","fullscreen",window_get_fullscreen())
		ini_write_real("settings","screenshake",global.screenshake)
		ini_write_real("settings","borders",global.borders)
		ini_write_real("settings","speedrun",global.speedrun)
		ini_write_real("settings","screenscale",global.screenscale)
		ini_close()
		audio_stop_sound(mus_options)
		audio_play_sound(snd_confirm,1,false,global.sndvol)
		if global.inlevel
		{
			instance_destroy()
			obj_pause.inoptions=false
			global.pause = false
			audio_play_sound(snd_confirm,1,false,global.sndvol)
			audio_resume_all()
			instance_activate_all()
		}
		else
			loadroom(room_mainmenu, false)
	}
	break;
}
if global.key_menuquit
{
	ini_open("savedata.ini")
	audio_master_gain(ini_read_real("settings","volume",1))
	global.controlalpha=ini_read_real("settings","controlalpha",0.5)
	window_set_fullscreen(ini_read_real("settings","fullscreen",0))
	global.screenshake=ini_read_real("settings","screenshake",1)
	global.borders=ini_read_real("settings","borders",1)
	global.speedrun=ini_read_real("settings","speedrun",1)
	global.screenscale=ini_read_real("settings","screenscale",1)
	ini_close()
	window_set_size(640*global.screenscale,480*global.screenscale)
	audio_stop_sound(mus_options)
	audio_play_sound(snd_nahnvm,1,false,global.sndvol)
	if global.inlevel
	{
		instance_destroy()
		obj_pause.inoptions=false
		instance_deactivate_object(obj_mobilecontrols)
	}
	else
		loadroom(room_mainmenu, false)
}