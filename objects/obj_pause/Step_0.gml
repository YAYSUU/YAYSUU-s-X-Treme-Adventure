/// @description Insert description here
// You can write your code in this editor
if room=room_options_test
{
	return;
}
if (global.key_start || (global.p2_key_start && global.multiplayer) || (os_is_paused() && !global.pause && !debug_mode)) && global.inlevel && !instance_exists(obj_gameover) && !instance_exists(obj_stageclear)
{
	global.pause = !global.pause
	cursor=0 // default to resume per a blondie
	if global.pause
	{
		audio_pause_all()
		audio_stop_sound(snd_paused)
		audio_play_sound(snd_paused,1,false,global.sndvol)
		var w = surface_get_width(application_surface)
		var h = surface_get_height(application_surface)
		var pausesurf = surface_create(w, h)
		surface_copy(pausesurf, 0, 0, application_surface)
		surface_set_target(pausesurf)
		with (obj_hud)
		{
			if (visible)
				event_user(12)
		}
		with (obj_titlecard)
		{
			if (visible)
				event_user(12)
		}
		if (instance_exists(obj_itemdefault))
		{
			with (obj_itemdefault)
			{
				if (visible)
					event_user(12)
			}
		}
		surface_reset_target()
		pausespr=sprite_create_from_surface(pausesurf,0,0,w,h,false,false,0,0)
		surface_free(pausesurf)
		instance_deactivate_all(true)
		instance_activate_object(obj_newmanager)
		instance_activate_object(obj_fadeblack)
	}
	else
	{
		audio_resume_all()
		audio_sound_gain(global.currentsong,global.musvol,0)
		audio_stop_sound(snd_paused)
		audio_play_sound(snd_paused,1,false,global.sndvol)
		instance_activate_all()
		scr_layerobjects()
		if (sprite_exists(pausespr))
			sprite_delete(pausespr)
	}
}

if (global.pause)
{
	if scroll < 64
		scroll++
	else
		scroll = 0
	if !(global.inputtype = 3) // NOW, YOU CAN INPUTS!
	{
		if inoptions
			return
		if (global.key_upp || global.p2_key_upp)
		{
			cursor--
			audio_play_sound(snd_move,1,false,global.sndvol)
		}
		if (global.key_downp || global.p2_key_downp)
		{
			cursor++
			audio_play_sound(snd_move,1,false,global.sndvol)
		}
		cursor=clamp(cursor,0,3)
		
		if (global.key_jumpp || global.p2_key_jumpp)
		{
			switch(cursor)
			{
				case 0:
					global.pause = false
					audio_play_sound(snd_confirm,1,false,global.sndvol)
					audio_resume_all()
					instance_activate_all()
					break;
				case 1:
					if (global.lives <= 1 && !global.trial)
						audio_play_sound(snd_nicetry,1,false,global.sndvol)
					else
					{
						if (!global.trial)
							global.lives--
						else
							global.lives=3
						global.checkpoint=false
						audio_stop_all()
						audio_play_sound(snd_confirm,1,false,global.sndvol)
						scr_restartlevel()
					}
					break;
				case 2:
					inoptions=true
					instance_create_depth(x,y,depth,obj_options)
					audio_play_sound(snd_confirm,1,false,global.sndvol)
					audio_play_sound(mus_options,1,true,global.musvol)
					break;
				case 3:
					global.checkpoint=false
					audio_play_sound(snd_confirm,1,false,global.sndvol)
					if global.multiplayer && global.mainplayer.issecondplayer
					{
						if (global.char="T")
						{
							global.char = "Y"
							global.p2char = "T"
						}
						else if (global.char="Y")
						{
							global.char = "T"
							global.p2char = "Y"
						}
						with (global.mainplayer)
							scr_setupcharacter(global.char, 0)
					}
					loadroom(room_worldmap, loadtype.menu)
					break;
			}
		}
	}
	else
	{
		virtual_key_add(160,224,64,64,vk_f5)
		virtual_key_add(288,224,64,64,vk_f6)
		virtual_key_add(416,224,64,64,vk_f8)
		resumekey=keyboard_check_pressed(vk_f5)
		retrykey=keyboard_check_pressed(vk_f6)
		optionkey=keyboard_check_pressed(vk_f7)
		quitkey=keyboard_check_pressed(vk_f8)
		if inoptions
			return
		if resumekey
		{
			global.pause = false
			audio_play_sound(snd_confirm,1,false,global.sndvol)
			audio_resume_all()
			instance_activate_all()
		}
		if retrykey && !(room=room_househub || room=room_househub_extra) && global.lives!=1
		{
			if (global.lives <= 1 && !global.trial)
				audio_play_sound(snd_nicetry,1,false,global.sndvol)
			else
			{
				if (!global.trial)
					global.lives--
				global.checkpoint=false
				audio_stop_all()
				audio_play_sound(snd_confirm,1,false,global.sndvol)
				scr_restartlevel()
			}
		}
		if retrykey && (room=room_househub || room=room_househub_extra || global.lives=1)
		{
			audio_play_sound(snd_nicetry,1,false,global.sndvol)
		}
		if optionkey
		{
			inoptions=true
			instance_create_depth(x,y,depth,obj_options)
			instance_activate_object(obj_mobilecontrols)
			audio_play_sound(snd_confirm,1,false,global.sndvol)
			audio_play_sound(mus_options,1,true,global.musvol)
		}
		if quitkey
		{
			global.checkpoint=false
			audio_play_sound(snd_confirm,1,false,global.sndvol)
			if global.trial
				if isextrastage()
					loadroom(room_extrastages, loadtype.menu)
				else
					loadroom(room_trialmenu, loadtype.menu)
			else
				loadroom(room_mainmenu, loadtype.menu)
		}
	}
}