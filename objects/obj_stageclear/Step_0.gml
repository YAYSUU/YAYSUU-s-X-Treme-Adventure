/// @description Insert description here
// You can write your code in this editor
if (image_alpha < 1)
	image_alpha += 0.05
if (image_xscale > 1)
{
	image_xscale -= 0.01
	image_yscale = image_xscale
}

if begintimer > 0
{
	begintimer--
	return;
}
if bangtimer>0
	bangtimer--
else if (display == 0) // skips straight to the next and retry if you're in a boss stage
{
	if global.inboss
		display=4
	else
		display=1
	audio_play_sound(bangsound,1,false,global.sndvol)
	bangtimer=15
}
else if display < 3 // shows the time and coin bonuses
{
	display+=1
	audio_play_sound(bangsound,1,false,global.sndvol)
	bangtimer=15
}
else if display = 3
{
	if yearnedscore=global.score // shows your RANK!
	{
		display++
		audio_play_sound(bangsound,1,false,global.sndvol)
		bangtimer=75
		switch rank
		{
			case 0:
			audio_play_sound(global.char="Y"?snd_yaysuudrank : snd_teddydrank,0,false,global.sndvol*global.voicelines)
			break;
			case 1:
			audio_play_sound(global.char="Y"?snd_yaysuucrank : snd_teddycrank,0,false,global.sndvol*global.voicelines)
			break;
			case 2:
			audio_play_sound(global.char="Y"?snd_yaysuubrank : snd_teddybrank,0,false,global.sndvol*global.voicelines)
			break;
			case 3:
			audio_play_sound(global.char="Y"?snd_yaysuuarank : snd_teddyarank,0,false,global.sndvol*global.voicelines)
			break;
			case 4:
			audio_play_sound(global.char="Y"?snd_yaysuuxrank : snd_teddyxrank,0,false,global.sndvol*global.voicelines)
			break;
		}
	}
	if yearnedscore<global.score
	{
		yearnedscore+=global.score/60
		audio_play_sound(snd_dialogue_default,0,false,global.sndvol)
	}
}
else if display = 4
{
	display = 5
	if !global.inboss
	{
		if room=room_glowstickcity
		{
			audio_play_sound(mus_glowstickcity_results,1,true,global.musvol)
		}
		else {
			audio_play_sound(mus_results,1,true,global.musvol)
		}
	}
}
else if display == 5
{
	display = 6
	virtual_key_add(416,384,64,64,global.p1_jumpkey)
	virtual_key_add(480,384,64,64,global.p1_dashkey)
	virtual_key_add(544,384,64,64,global.p1_runkey)
}
else if (!obj_fadeblack.fading)
{
	if global.key_dashp && !global.arcade
	{
		audio_stop_all()
		audio_play_sound(snd_confirm,1,false,global.sndvol)
		if global.mainplayer.issecondplayer
		{
			if global.char="Y"
			{
				global.char="T"
				global.p2char="Y"
			}
			else
			{
				global.char="Y"
				global.p2char="T"
			}
		}
		scr_restartlevel()
	}
	else if global.key_jumpp || (global.key_runp && !global.arcade)
	{
		audio_stop_all()
		audio_play_sound(snd_confirm,1,false,global.sndvol)
		instance_activate_object(obj_mobilecontrols)
		if global.mainplayer.issecondplayer
		{
			if global.char="Y"
			{
				global.char="T"
				global.p2char="Y"
			}
			else
			{
				global.char="Y"
				global.p2char="T"
			}
		}
		var gonext=global.key_jumpp
		switch (room)
		{
			case room_tutorial:
				if gonext loadnewstage(global.lives, room_chillfields_1)
				savestory(1)
				break;
			case room_chillfields_1:
				if gonext loadnewstage(global.lives, room_chillfields_2)
				savestory(2)
				break;
			case room_chillfields_2d:
				if gonext loadnewstage(global.lives, room_chillfields_boss)
				savestory(3)
				break;
			case room_chillfields_boss:
				if gonext loadnewstage(global.lives, room_mysticmanor_1)
				savestory(4)
				break;
			case room_mysticmanor_1c:
				if gonext loadnewstage(global.lives, room_mysticmanor_2)
				savestory(5)
				break;
			case room_mysticmanor_2d:
				loadroom(room_worldmap, loadtype.menu)
				savestory(6)
				break;
			default:
				loadroom(room_worldmap, loadtype.menu)
				break;
		}
		if !gonext loadroom(room_worldmap,loadtype.menu)
	}
}