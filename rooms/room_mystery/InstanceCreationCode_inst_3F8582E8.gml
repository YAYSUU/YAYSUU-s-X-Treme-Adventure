myname = "load 1st save"
myfunc = function()
{
	with (global.mainplayer)
		scr_setupcharacter(global.char, global.skin)
	global.slot=0
	global.arcade=false
	ini_open("savedata.ini")
	var characterfile = "file" + global.char + string(global.slot)
	savestage = ini_read_real(characterfile, "stage", 0)
	savelives = ini_read_real(characterfile, "lives", 3)
	savecoins = ini_read_real(characterfile, "coins", 0)
	ini_close()
	global.savestage=savestage
	global.lives=savelives
	global.coins=savecoins
	loadroom(room_worldmap, loadtype.menu)
}