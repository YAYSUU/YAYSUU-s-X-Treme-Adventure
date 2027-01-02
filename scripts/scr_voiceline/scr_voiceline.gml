// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function sayvoiceline(voiceline,voicetext,voicename="",voicecolor="no"){ // say the line, bart!
	if audio_is_playing(voiceline)
		return;
	else {
		with instance_create_depth(0,0,0,obj_dialoguebox)
		{
			name = voicename
			namecolor = scr_colorfromstring(voicecolor)
			text = voicetext
			playaudiosingle = true
			dialoguesound = voiceline
			voicebox = true
			event_user(0)
		}
	}
}