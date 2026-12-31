if !instance_exists(obj_stageclear)  
{
	if (touchingplayer(x, y) && global.mainplayer.grounded && !instance_exists(obj_dialoguebox) && !global.multiplayer && (abs(global.mainplayer.hsp) <= global.mainplayer.walkspeed))
	{
		global.mainplayer.showarrow = true
		if (global.mainplayer.key_upp && !talking)
		{
			dialogueprogress = -1
			talking = true
			global.mainplayer.newstate = playerstates.inactive
			global.mainplayer.sprite_index = global.mainplayer.playersprites[playersprite.idle]
		}
	}
}
else {
	talking = false
	dialogueprogress = -1
}

if talking
{
	global.mainplayer.showarrow = false
	if !instance_exists(obj_dialoguebox)
	{
		//show_debug_message("make new dialoguebox")
		dialogueprogress++
		//show_debug_message(dialogueprogress)
		var dialoguearray = global.dialoguestruct[$ dialogues[selecteddialogue]]
		if (dialogueprogress < array_length(dialoguearray))
		{
			var dialoguedata = dialoguearray[dialogueprogress]
			with instance_create_depth(0,0,depth,obj_dialoguebox)
			{
				name = dialoguedata.name
				namecolor = scr_colorfromstring(dialoguedata.namecolor)
				text = dialoguedata.text
				event_user(0)
			}
		}
		else
		{
			talking=false
			talked=true
			global.mainplayer.newstate=playerstates.normal
		}
	}
}