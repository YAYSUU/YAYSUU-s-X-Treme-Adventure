/// @description Insert description here
// You can write your code in this editor
if touchingplayer(x, y) && !touched
{
	touched=true
	whichplayer=global.firstplayertouch
	if obj_player.state=playerstates.hangglide
	{
		obj_player.newstate=playerstates.normal
		obj_player.state=playerstates.normal
		obj_player.visualrotation=0
	}
	instance_destroy(obj_ghost2)
	endtimer=120
	if whichplayer.char="Y"
		sprite_index=spr_goalflag_transition
	else if whichplayer.char="T"
		sprite_index=spr_goalflag_transition_t
	else if whichplayer.char="C"
		sprite_index=spr_goalflag_transition_cotton
	if room=room_glowstickcity
		audio_play_sound(snd_glowstickcity_flagspin,1,false,global.sndvol)
	else
		audio_play_sound(snd_flagspin,1,false,global.sndvol)
}
if endtimer>0 && touched
	endtimer--
else if endtimer==0 && touched && !winning
{
	winning=true
	global.score += global.scoreadd + obj_hud.timebonus + (global.coins * 10)
	global.scoreadd = 0
	if (!cheatsing()) && (!global.multiplayer)
	{
		ini_open("savedata.ini")
		var characterfile = "file"+global.char+string(global.slot)
		if global.score > ini_read_real(characterfile+"_records", string(room) + "_score", 0) && !global.inboss
			ini_write_real(characterfile+"_records", string(room) + "_score", global.score)
		if obj_hud.timer < ini_read_real(characterfile+"_records", string(room) + "_time", 359999) && !global.inboss
			ini_write_real(characterfile+"_records", string(room) + "_time", obj_hud.timer)
		ini_close()
	}
	audio_stop_all()
	if whichplayer.char="Y"
	{
		if room=room_glowstickcity
		{
			audio_play_sound(mus_glowstickcity_win,1,false,global.musvol)
		}
		else {
			audio_play_sound(mus_yaysuuwin,1,false,global.musvol)
		}
		audio_group_stop_all(voicelines)
		if global.skin == 1
			audio_play_sound(snd_yanwin,1,false,global.sndvol*global.voicelines)
		else if global.inboss
			audio_play_sound(snd_yaysuuwinboss,1,false,global.sndvol*global.voicelines)
		else
			audio_play_sound(snd_yaysuuwinstage,1,false,global.sndvol*global.voicelines)
	}
	else if whichplayer.char="T"
	{
		if room=room_glowstickcity
		{
			audio_play_sound(mus_glowstickcity_win,1,false,global.musvol)
		}
		else {
			audio_play_sound(mus_teddywin,1,false,global.musvol)
		}
		audio_group_stop_all(voicelines)
		if global.inboss
		{
			audio_play_sound(snd_teddywinboss,1,false,global.sndvol*global.voicelines)
		}
		else {
			audio_play_sound(snd_teddywinstage,1,false,global.sndvol*global.voicelines)
		}
	}
}