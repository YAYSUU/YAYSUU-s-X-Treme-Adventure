/// @description Insert description here
// You can write your code in this editor
if !talking && x<=160
{
	x+=2
	sprite_index=global.mainplayer.playersprites[playersprite.walk]
}
else if !talking {
	dialogueprogress=-1
	talking=true
	sprite_index = global.mainplayer.playersprites[playersprite.idle]
	x=160
}
if talking && !talked
{
	if global.key_runp
	{
		talking=false
		talked=true
		global.mainplayer.newstate=playerstates.normal
	}
	global.mainplayer.showarrow = false
	if !instance_exists(obj_dialoguebox)
	{
		//show_debug_message("make new dialoguebox")
		dialogueprogress++
		if (dialogueprogress < array_length(dialoguearray))
		{
			var dialoguedata = dialoguearray[dialogueprogress]
			
			if (struct_exists(dialoguedata, "plyspr"))
				sprite_index = asset_get_index(dialoguedata.plyspr)
			else
				sprite_index = defaultplyspr
			if (struct_exists(dialoguedata, "bossspr"))
				obj_cutsceneboss.sprite_index = asset_get_index(dialoguedata.bossspr)
			else
				obj_cutsceneboss.sprite_index = defaultbossspr
			
			if (struct_exists(dialoguedata, "special"))
			{
				switch (dialoguedata.special)
				{
					case "event_user":
						event_user(dialoguedata.eventnum)
						break;
					case "end":
						talking=false
						talked=true
						global.mainplayer.newstate=playerstates.normal
						break;
				}
			}
			else
			{
				with instance_create_depth(0,0,depth,obj_dialoguebox)
				{
					name = dialoguedata.name
					namecolor = scr_colorfromstring(dialoguedata.namecolor)
					text = dialoguedata.text
					playaudiosingle = true
					dialoguesound = asset_get_index(dialoguedata.voiceline)
					event_user(0)
				}
			}
		}
		else
		{
			talking=false
			talked=true
			global.mainplayer.sprite_index = global.mainplayer.playersprites[playersprite.idle]
		}
	}
}
if talked && !flower
{
	flower=true
	audio_stop_sound(mus_cutscene)
	global.currentsong = mus_chillfields_boss
	audio_play_sound(global.currentsong,1,true,global.musvol)
	instance_destroy(obj_dialoguebox)
	audio_group_stop_all(voicelines)
	sprite_index=global.mainplayer.playersprites[playersprite.idle]
	x=160
	alarm_set(0,1)
}