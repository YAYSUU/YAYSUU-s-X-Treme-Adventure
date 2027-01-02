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
			if (struct_exists(dialoguedata, "special"))
			{
				switch (dialoguedata.special)
				{
					case "player":
						with instance_create_depth(0,0,depth,obj_dialoguebox)
						{
							name = ""
							if (global.char == "Y")
							{
								if (dialoguedata.showname)
								{
									name = "YAYSUU"
									namecolor = scr_colorfromstring("lavender")
								}
								text = dialoguedata.textY
							}
							else if (global.char == "T")
							{
								if (dialoguedata.showname)
								{
									name = "Teddy"
									namecolor = scr_colorfromstring("orange")
								}
								text = dialoguedata.textT
							}
							event_user(0)
						}
						break;
					case "event_user":
						event_user(dialoguedata.eventnum)
						break;
					case "end":
						talking=false
						talked=true
						global.mainplayer.newstate=playerstates.normal
						break;
					case "branchswitch":
						var checkvalue = string(get_variable_stringy(dialoguedata.varidentifier, dialoguedata.varname))
						if (struct_exists(dialoguedata.cases, checkvalue))
						{
							dialogueprogress = struct_get(dialoguedata.cases, checkvalue) - 1
						}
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
					if (struct_exists(dialoguedata, "dialoguesound"))
						dialoguesound = asset_get_index(dialoguedata.dialoguesound)
					if (struct_exists(dialoguedata, "playaudiosingle"))
						playaudiosingle = dialoguedata.playaudiosingle
					event_user(0)
				}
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