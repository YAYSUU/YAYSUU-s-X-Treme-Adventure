// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function savestory(stageprogress){
	if global.arcade || cheatsing()
		return;
	ini_open("savedata.ini")
	var characterfile = "file" + global.char + string(global.slot)
	var alreadyplayed = stageprogress<(ini_read_real(characterfile,"stage",0))
	var wallet = ini_read_real(characterfile,"coins",0)
	ini_write_real(characterfile,"lives",global.lives)
	ini_write_real(characterfile,"stage",alreadyplayed ? ini_read_real(characterfile,"stage",0) : stageprogress)
	ini_write_real(characterfile,"coins",wallet+global.coins)
	ini_write_real(characterfile,"month",date_get_month(date_current_datetime()))
	ini_write_real(characterfile,"day",date_get_day(date_current_datetime()))
	ini_write_real(characterfile,"year",date_get_year(date_current_datetime()))
	global.score=0
	ini_close()
}
function getsaveinfo(stage){
	switch stage
	{
		case 0:
		currentstage=room_intro
		lvlname="EMPTY"
		gameprogress=0
		break;
		case 1:
		currentstage=room_chillfields_1
		lvlname="Chill Fields Stage 1"
		gameprogress=4
		break;
		case 2:
		currentstage=room_chillfields_2
		lvlname="Chill Fields Stage 2"
		gameprogress=8
		break;
		case 3:
		currentstage=room_chillfields_boss
		lvlname="Vs. Electrobot"
		gameprogress=17
		break;
		case 4:
		currentstage=room_mysticmanor_1
		lvlname="Mystic Manor Stage 1"
		gameprogress=25
		break;
		case 5:
		currentstage=room_mysticmanor_2
		lvlname="Mystic Manor Stage 2"
		gameprogress=33
		break;
		case 6:
		currentstage=room_househub
		lvlname="ALL CLEAR"
		gameprogress=100
		break;
		default:
		currentstage=room_jasperror
		lvlname="???"
		gameprogress=404
		break;
	}
}