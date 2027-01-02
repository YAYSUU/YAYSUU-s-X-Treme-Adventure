enum textasset_piecetype { text, setcolor, sprite, setalpha, shake, variable, delay, setspeed, setoffset, swirl, reset, widthinfo, setfont, setdropshadow }
//bro tip: if you are jasper it's probably better not to touch any of this

#macro textasset_internal_poptextrun if (currenttextrun != "") { \
var textstruct = { \
	type : textasset_piecetype.text, \
	posx : currenttextstartx, \
	posy : currenttexty, \
	txt : currenttextrun }; \
ds_list_add(textdslist, textstruct) \
currenttextstartx += (string_length(currenttextrun) * charwidth) \
currenttextrun = "" \
}

#macro textasset_internal_breakline textasset_internal_poptextrun; \
if (align != 1) { \
	var widthstruct = { \
	type : textasset_piecetype.widthinfo, \
	width : textasset_internal_calccurwidth }; \
	ds_list_add(textdslist, widthstruct) \
}\
currenttextstartx = 0; \
currenttexty += charheight \
currenttextwidth = 0

#macro textasset_internal_calccurwidth (currenttextstartx + (string_length(currenttextrun) * charwidth))

#macro textasset_internal_addparttocurrenttextrun var newtextwidth = textasset_internal_calccurwidth + (string_length(part) * charwidth) \
global.textasset_charactercount += string_length(part) \
if (newtextwidth > maxwidth) { \
	textasset_internal_breakline; \
	currenttextrun = part \
} else \
	currenttextrun += part

function textasset_create(text, maxwidth, align = 1, charsize = 16){
	var charwidth = charsize
	var charheight = charsize
	//show_debug_message("making textasset " + text)
	//initial string parsing
	var partlist = ds_list_create()
	var workingchunk = ""
	var char
	var isspecial = false
	for (var i = 1; i <= string_length(text); i += 1)
	{
	    char = string_char_at(text, i)
		if (char == " " && !isspecial)
		{
			if (workingchunk != "")
				ds_list_add(partlist, workingchunk)
			workingchunk = ""
			ds_list_add(partlist, " ")
				
		}
		else if (char == "{")
		{
			if (workingchunk != "")
				ds_list_add(partlist, workingchunk)
			workingchunk = "{"
			isspecial = true
		}
		else if (char == "}")
		{
			ds_list_add(partlist, workingchunk)
			workingchunk = ""
			isspecial = false
		}
		else
		{
			workingchunk += char
		}
	}
	if (workingchunk != "")
		ds_list_add(partlist, workingchunk)
	
	//textasset creation
	var textdslist = ds_list_create()
	var currenttextstartx = 0
	var currenttexty = 0
	var currenttextrun = ""
	var part
	global.textasset_charactercount = 0
	var lastswirlspeed = 0
	var lastswirlradius = 0
	var lastswirltimeoffset = 0
	for (var i = 0; i < ds_list_size(partlist); i += 1)
	{
		part = partlist[|i]
		if (string_starts_with(part, "{"))
		{
			var specialsomething = string_split(part, ";")
			switch (specialsomething[0])
			{
				default:
					show_debug_message(part + " is not a valid textasset function!")
					break;
				case "{n":
					{ textasset_internal_breakline }
					break
				case "{":
					{ textasset_internal_poptextrun }
					break
				case "{col":
					{
						textasset_internal_poptextrun
						var colorstruct = {
							type : textasset_piecetype.setcolor,
							color : scr_colorfromstring(specialsomething[1])
						};
						ds_list_add(textdslist, colorstruct)
					}
					break
				case "{spr":
					{
						textasset_internal_poptextrun
						var chosensprite = asset_get_index(specialsomething[1])
						var spritestruct = {
							type : textasset_piecetype.sprite,
							posx : (currenttextstartx + sprite_get_xoffset(chosensprite)),
							posy : (currenttexty + sprite_get_yoffset(chosensprite)),
							sprite : chosensprite,
							framei : real(specialsomething[2])
						};
						var sprwidth = sprite_get_width(chosensprite)
						var newtextwidth = textasset_internal_calccurwidth + sprwidth
						if (newtextwidth > maxwidth)
							{ textasset_internal_breakline }
						else
							currenttextstartx = newtextwidth
						ds_list_add(textdslist, spritestruct)
						global.textasset_charactercount++
					}
					break
				case "{inp":
					{
						if (global.inputtype != inputtype_keyboard)
						{
							textasset_internal_poptextrun
							var buttonindex = 0
							switch (specialsomething[1])
							{
								case "up":
									buttonindex = 0
									break;
								case "right":
									buttonindex = 1
									break;
								case "down":
									buttonindex = 2
									break;
								case "left":
									buttonindex = 3
									break;
								case "jump":
									buttonindex = 4
									break;
								case "dash":
									buttonindex = 5
									break;
								case "run":
									buttonindex = 6
									break;
							}
							var spritestruct = {
								type : textasset_piecetype.sprite,
								posx : currenttextstartx,
								posy : currenttexty,
								sprite : scr_getbuttonspr(),
								framei : buttonindex
							};
							var newtextwidth = textasset_internal_calccurwidth + 16
							if (newtextwidth > maxwidth)
								{ textasset_internal_breakline }
							else
								currenttextstartx = newtextwidth
							ds_list_add(textdslist, spritestruct)
							global.textasset_charactercount++
						}
						else
						{
							var inputget = 0
							switch (specialsomething[1])
							{
								case "up":
									inputget = global.p1_upkey
									break;
								case "right":
									inputget = global.p1_rightkey
									break;
								case "down":
									inputget = global.p1_downkey
									break;
								case "left":
									inputget = global.p1_leftkey
									break;
								case "jump":
									inputget = global.p1_jumpkey
									break;
								case "dash":
									inputget = global.p1_dashkey
									break;
								case "run":
									inputget = global.p1_runkey
									break;
							}
							part = keytostring(inputget)
							textasset_internal_addparttocurrenttextrun
						}
					}
					break
				case "{alpha":
					{
						textasset_internal_poptextrun
						var alphastruct = {
							type : textasset_piecetype.setalpha,
							alpha : real(specialsomething[1])
						};
						ds_list_add(textdslist, alphastruct)
					}
					break
				case "{shake":
					{
						textasset_internal_poptextrun
						var shakestruct = {
							type : textasset_piecetype.shake,
							strength : real(specialsomething[1])
						};
						ds_list_add(textdslist, shakestruct)
					}
					break
				case "{dynvar":
					{
						textasset_internal_poptextrun
						var varstruct = {
							type : textasset_piecetype.variable,
							posx : currenttextstartx,
							posy : currenttexty,
							varname : specialsomething[2],
							varidentifier : specialsomething[1]
						};
						var reservedcharacters = real(specialsomething[3]) * charwidth
						var newtextwidth = textasset_internal_calccurwidth + reservedcharacters
						if (newtextwidth > maxwidth)
							{ textasset_internal_breakline }
						else
							currenttextstartx = newtextwidth
						ds_list_add(textdslist, varstruct)
						global.textasset_charactercount++
					}
					break
				case "{stswitch":
					{
						var checkvalue = string(get_variable_stringy(specialsomething[1], specialsomething[2]))
						var usedefault = true
						for (var j = 4; j < array_length(specialsomething); j += 2)
						{
							if (specialsomething[j] == checkvalue)
							{
								j++
								part = specialsomething[j]
								usedefault = false
								break;
							}
						}
						if (usedefault)
							part = specialsomething[3]
						textasset_internal_addparttocurrenttextrun
					}
					break
				case "{d":
					{
						textasset_internal_poptextrun
						var delaystruct = {
							type : textasset_piecetype.delay,
							frames : real(specialsomething[1])
						};
						ds_list_add(textdslist, delaystruct)
					}
					break
				case "{readspd":
					{
						textasset_internal_poptextrun
						var speedstruct = {
							type : textasset_piecetype.setspeed,
							frames : real(specialsomething[1])
						};
						ds_list_add(textdslist, speedstruct)
					}
					break
				case "{offset":
					{
						textasset_internal_poptextrun
						var offsetstruct = {
							type : textasset_piecetype.setoffset,
							offx : real(specialsomething[1]),
							offy : real(specialsomething[2])
						};
						ds_list_add(textdslist, offsetstruct)
					}
					break
				case "{swirl":
					{
						textasset_internal_poptextrun
						var swirlstruct = {
							type : textasset_piecetype.swirl,
							sped : real(specialsomething[1]),
							radius : real(specialsomething[2]),
							timeoffset : real(specialsomething[3])
						};
						lastswirlspeed = real(specialsomething[1])
						lastswirlradius = real(specialsomething[2])
						lastswirltimeoffset = real(specialsomething[3])
						ds_list_add(textdslist, swirlstruct)
					}
					break
				case "{r":
					{
						textasset_internal_poptextrun
						var resetstruct = {
							type : textasset_piecetype.reset
						};
						ds_list_add(textdslist, resetstruct)
					}
					break
				case "{sw":
					{
						textasset_internal_poptextrun
						lastswirltimeoffset += real(specialsomething[1])
						var swirlstruct = {
							type : textasset_piecetype.swirl,
							sped : lastswirlspeed,
							radius : lastswirlradius,
							timeoffset : lastswirltimeoffset
						};
						ds_list_add(textdslist, swirlstruct)
					}
					break
				case "{font":
					{
						textasset_internal_poptextrun
						var fontstruct = {
							type : textasset_piecetype.setfont,
							font : variable_global_get(specialsomething[1]) 
						};
						ds_list_add(textdslist, fontstruct)
						charwidth = real(specialsomething[2])
						charheight = real(specialsomething[2])
					}
					break
				case "{(":
					part = "{"
					{ textasset_internal_addparttocurrenttextrun }
					break
				case "{)":
					part = "}"
					{ textasset_internal_addparttocurrenttextrun }
					break
				case "{dropshadow":
					{
						textasset_internal_poptextrun
						var shadowstruct = {
							type : textasset_piecetype.setdropshadow,
							active : real(specialsomething[1])
						};
						ds_list_add(textdslist, shadowstruct)
					}
					break
			}
		}
		else if (part == " ")
		{
			if (currenttextrun != "" || currenttextstartx != 0)
				currenttextrun += " "
		}
		else
		{ textasset_internal_addparttocurrenttextrun }
	}
	{
		var newtextwidth = textasset_internal_calccurwidth
		textasset_internal_breakline
	}
	ds_list_destroy(partlist)
	if (align != 1)
	{
		var curlength = 0
		align = ((align + 1) / 2) - 1
		for (var i = ds_list_size(textdslist)-1; i >= 0; i -= 1)
		{
			if (textdslist[|i].type == textasset_piecetype.text || textdslist[|i].type == textasset_piecetype.sprite)
				textdslist[|i].posx += curlength * align
			else if (textdslist[|i].type == textasset_piecetype.widthinfo)
			{
				curlength = textdslist[|i].width
				ds_list_delete(textdslist, i)
			}
		}
	}
	
	//convert to array (less memory)
	var textassetarray = array_create(ds_list_size(textdslist))
	for (var i = 0; i < ds_list_size(textdslist); i += 1)
	{
		textassetarray[i] = textdslist[|i]
	}
	ds_list_destroy(textdslist)
	return textassetarray
}

function draw_textasset(px, py, datextasset, defaultcolorstring = "no", dropshadow = false, progress = -1)
{
	draw_set_colour(scr_colorfromstring(defaultcolorstring))
	draw_set_alpha(1)
	draw_set_halign(0)
	var drawoffsetx = px
	var drawoffsety = py
	var charactercount = 0
	var dropshadowactive = dropshadow
	for (var i = 0; i < array_length(datextasset); i += 1)
	{
		switch (datextasset[i].type)
		{
			case textasset_piecetype.text:
				if (progress == -1)
				{
					if (dropshadowactive)
						draw_text_dropshadow(drawoffsetx + datextasset[i].posx, drawoffsety + datextasset[i].posy, datextasset[i].txt, draw_get_colour())
					else
						draw_text(drawoffsetx + datextasset[i].posx, drawoffsety + datextasset[i].posy, datextasset[i].txt)
				}
				else
				{
					var basetext = datextasset[i].txt;
					var textsubcount = 0;
					for (var j = 1; j <= string_length(basetext); j += 1)
					{
						if (charactercount >= progress)
							break;
						textsubcount++;
						if (string_char_at(basetext, j) != " ")
							charactercount++;
					}
					if (textsubcount != 0)
					{
						if (dropshadowactive)
							draw_text_dropshadow(drawoffsetx + datextasset[i].posx, drawoffsety + datextasset[i].posy, string_copy(basetext, 0, textsubcount), draw_get_colour())
						else
							draw_text(drawoffsetx + datextasset[i].posx, drawoffsety + datextasset[i].posy, string_copy(basetext, 0, textsubcount))
					}
				}
				break;
			case textasset_piecetype.sprite:
				draw_sprite(datextasset[i].sprite, datextasset[i].framei, drawoffsetx + datextasset[i].posx, drawoffsety + datextasset[i].posy)
				charactercount++;
				break;
			case textasset_piecetype.setcolor:
				draw_set_colour(datextasset[i].color)
				break;
			case textasset_piecetype.setalpha:
				draw_set_alpha(datextasset[i].alpha)
				break;
			case textasset_piecetype.shake:
				var stronk = datextasset[i].strength
				if (stronk == 0)
				{
					drawoffsetx = px
					drawoffsety = py
				}
				else
				{
					drawoffsetx = px + random_range(-stronk, stronk)
					drawoffsety = py + random_range(-stronk, stronk)
				}
				break;
			case textasset_piecetype.variable:
				var value = get_variable_stringy(datextasset[i].varidentifier, datextasset[i].varname)
				if (dropshadowactive)
					draw_text_dropshadow(drawoffsetx + datextasset[i].posx, drawoffsety + datextasset[i].posy, string(value), draw_get_colour())
				else
					draw_text(drawoffsetx + datextasset[i].posx, drawoffsety + datextasset[i].posy, string(value))
				charactercount++;
				break;
			case textasset_piecetype.setoffset:
				drawoffsetx = px + datextasset[i].offx
				drawoffsety = py + datextasset[i].offy
				break;
			case textasset_piecetype.swirl:
				var radianresult = (current_time + (datextasset[i].timeoffset * 1000)) * datextasset[i].sped * pi * 0.0008
				drawoffsetx = px + (sin(radianresult) * datextasset[i].radius)
				drawoffsety = py + (cos(radianresult) * datextasset.radius)
				break;
			case textasset_piecetype.reset:
				drawoffsetx = px
				drawoffsety = py
				draw_set_colour(scr_colorfromstring(defaultcolorstring))
				draw_set_alpha(1)
				break;
			case textasset_piecetype.setfont:
				draw_set_font(datextasset[i].font)
				break;
			case textasset_piecetype.setdropshadow:
				dropshadowactive = datextasset[i].active
				break;
		}
		if (charactercount >= progress && progress != -1)
			break;
	}
	draw_set_colour(#FFFFFF)
	draw_set_alpha(1)
}

function textasset_cleanup(datextasset)
{
	for (var i = 0; i < array_length(datextasset); i += 1)
	{
		delete (datextasset[i])
	}
}

function get_variable_stringy(varidentifier, varname)
{
	switch (varidentifier)
	{
		case "o":
			return variable_instance_get(id, varname)
		case "g":
			return variable_global_get(varname)
		default:
			return variable_instance_get(instance_find(asset_get_index(varidentifier), 0), varname)
	}
}
function textasset_debugcontents(datextasset)
{
	for (var i = 0; i < array_length(datextasset); i += 1)
	{
		var variables = struct_get_names(datextasset[i])
		var printline = ""
		for (var j = 0; j < array_length(variables); j += 1)
		{
			printline += variables[j] + ": " + string(struct_get(datextasset[i], variables[j]))
			if (j != array_length(variables)-1)
				printline += " | "
		}
		show_debug_message(printline)
	}
}