/// @description Insert description here
// You can write your code in this editor
if !talking && x<=160
{
	x+=2
	sprite_index=global.mainplayer.playersprites[playersprite.walk]
}
else if !talking {
	dialogueprogress=0
	talking=true
	sprite_index = global.mainplayer.playersprites[playersprite.idle]
	x=160
}
if talking && !pancamera && !talked
{
	if global.key_runp
	{
		instance_destroy(obj_dialoguebox)
		dialogueprogress=endialog-1
		skipped=true
	}
	if !instance_exists(obj_dialoguebox)
	{
		dialogueprogress++
		switch global.char
		{
			case "Y":
			switch dialogueprogress
			{
				case 1:
				sayvoiceline(snd_elecboss1vo_y,"Hey, who's that?","white","YAYSUU")
				sprite_index=spr_yaysuu_talk_surprised
				break;
				case 2:
				sayvoiceline(snd_elecboss2vo,"TARGET SPOTTED.","white","???")
				sprite_index=spr_yaysuu_idle
				obj_electrobot_bosscutscene1.sprite_index=spr_electrobot_talk1
				break;
				case 3:
				sayvoiceline(snd_elecboss3vo_y,"Hmm... It's all adding up now. You must be the big cheese behind all the weird deeds goin' on here!","white","YAYSUU")
				sprite_index=spr_yaysuu_talk_confused
				obj_electrobot_bosscutscene1.sprite_index=spr_electrobot_idle
				break;
				case 4:
				sayvoiceline(snd_elecboss4vo_y,"IDENTIFIED AS: `cfYAYSUU. `clAGE: UNKNOWN. SPECIES: STICKLING. DIRECTIVE: IMMEDIATE ELIMINATION","white","???")
				sprite_index=spr_yaysuu_idle
				obj_electrobot_bosscutscene1.sprite_index=spr_electrobot_talk1
				break;
				case 5:
				sayvoiceline(snd_elecboss5vo_y,"Immediate elimination, huh? Well, you'll have to pry it from my cold, dead...","white","YAYSUU")
				sprite_index=spr_yaysuu_talk_confused
				obj_electrobot_bosscutscene1.sprite_index=spr_electrobot_idle
				break;
				case 6: 
				sayvoiceline(snd_elecboss6vo_y,"...uhhh...wait.","white","YAYSUU")
				sprite_index=spr_yaysuu_talk_surprised
				break;
				case 7:
				sayvoiceline(snd_elecboss7vo_y,"CHALLENGE ACCEPTED. ENGAGING `crSCR BATTLE.GML.","white","???")
				sprite_index=spr_yaysuu_idle
				obj_electrobot_bosscutscene1.sprite_index=spr_electrobot_talk2
				break;
				case 8:
				obj_electrobot_bosscutscene1.sprite_index=spr_electrobot_idle
				talking=false
				talked=true
				break;
			}
			break;
			case "T":
			switch dialogueprogress
			{
				case 1:
				sayvoiceline(snd_elecboss1vo_t,"Hmph. Well, this oughta be somethin'.","white","Teddy")
				sprite_index=spr_teddy_talk_unamused
				break;
				case 2:
				sayvoiceline(snd_elecboss2vo,"TARGET SPOTTED.","white","???")
				sprite_index=spr_teddy_idle
				obj_electrobot_bosscutscene1.sprite_index=spr_electrobot_talk1
				break;
				case 3:
				sayvoiceline(snd_elecboss3vo_t,"So. What in the world are YOU supposed to be?","white","Teddy")
				sprite_index=spr_teddy_talk_assertive
				obj_electrobot_bosscutscene1.sprite_index=spr_electrobot_idle
				break;
				case 4:
				sayvoiceline(snd_elecboss4vo_t,"IDENTIFIED AS: `coTEDDY. `clAGE: UNKNOWN. SPECIES: STICKLING. DIRECTIVE: ELIMINATION BY PROXY","white","???")
				sprite_index=spr_teddy_idle
				obj_electrobot_bosscutscene1.sprite_index=spr_electrobot_talk1
				break;
				case 5:
				sayvoiceline(snd_elecboss5vo_t,"Elimination by... proxy?","white","Teddy")
				sprite_index=spr_teddy_talk_unamused
				obj_electrobot_bosscutscene1.sprite_index=spr_electrobot_idle
				break;
				case 6: 
				sayvoiceline(snd_elecboss6vo_t,"DETECTED FAMILIAL RELATION WITH `cfMAIN TARGET. `clCANNOT BE ALLOWED TO EXIST","white","???")
				sprite_index=spr_teddy_idle
				obj_electrobot_bosscutscene1.sprite_index=spr_electrobot_talk2
				break;
				case 7:
				sayvoiceline(snd_elecboss7vo_t,"Well, I'd like to see you try!","white","Teddy")
				sprite_index=spr_teddy_talk_assertive
				obj_electrobot_bosscutscene1.sprite_index=spr_electrobot_idle
				break;
				case 8:
				sprite_index=spr_teddy_idle
				talking=false
				talked=true
				break;
			}
			break;
			default:
			switch dialogueprogress
			{
				case 1:
				saydialogue("Pay goee may. How are you doing this")
				break;
				case 2:
				talking=false
				talked=true
				break;
			}
		}
	}
}
if talked && !flower
{
	flower=true
	audio_stop_sound(mus_cutscene)
	global.currentsong=mus_chillfields_boss
	audio_play_sound(global.currentsong,1,true,global.musvol)
	alarm_set(0,15)
	event_perform(ev_alarm,0)
}