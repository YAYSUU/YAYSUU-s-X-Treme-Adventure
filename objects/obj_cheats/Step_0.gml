/// @description Insert description here
// You can write your code in this editor
keyboard_string=string_letters(string_lower(keyboard_string))
if string_length(keyboard_string)>15
{
	keyboard_string=string_copy(keyboard_string,1,15)
}
if keyboard_check_pressed(vk_escape) || (global.inputtype == inputtype_controller && global.key_dashp)
{
	audio_play_sound(snd_nahnvm,0,false,global.sndvol)
	instance_destroy()
}
if keyboard_string="gaster" || keyboard_string="schmorgarefsu"
	game_restart()
if keyboard_check_pressed(vk_enter) || (global.inputtype == inputtype_controller && global.key_jumpp)
{
	switch keyboard_string
	{
		case "opensalami":
			if global.mobile
			{
				audio_play_sound(snd_nicetry,1,false,global.sndvol)
				rewardstring="Yeah, you and what function keys?"
			}
			else {
				audio_play_sound(snd_confirm,1,false,global.sndvol)
				rewardstring="Indev mode enabled! Use the FUNCTION KEYS!!"
				global.indev = true
			}
			break;
		case "skibiditoilet":
			audio_play_sound(snd_confirm,1,false,global.sndvol)
			rewardstring="Skibi spin enabled!"
			global.skibispin = true
			break;
		case "bobcatblues":
			audio_play_sound(snd_confirm,1,false,global.sndvol)
			rewardstring="What could possibly go wrong?"
			global.bobcat = true
			break;
		case "iamgod":
			audio_play_sound(snd_confirm,1,false,global.sndvol)
			rewardstring="Immortality achieved!"
			global.godmode = true
			break;
		case "gimmegimme":
			audio_play_sound(snd_confirm,1,false,global.sndvol)
			rewardstring="Extra stages unlocked!"
			ini_open("savedata.ini")
			ini_write_real("extras","extrastageunlock",true)
			ini_close()
			break;
		case "findher":
			audio_play_sound(snd_confirm,1,false,global.sndvol)
			rewardstring="Where is COTTON?"
			loadroom(room_findher,loadtype.menu)
			break;
		case "jaspernap":
			audio_play_sound(snd_confirm,1,false,global.sndvol)
			rewardstring="You can't see this text lalalalala"
			loadroom(room_jasperror,loadtype.menu,true)
			break;
		case "":
			audio_play_sound(snd_nicetry,1,false,global.sndvol)
			rewardstring="Please enter in a cheat."
			break;
		default:
			audio_play_sound(snd_nicetry,1,false,global.sndvol)
			rewardstring=choose("WRONG!","NOPE!","I'm afraid not.","Nuh uh.","Don't feel like it.","Try again!","loud incorrect buzzer","You stupid!")
			break;
	}
	keyboard_string=""
}