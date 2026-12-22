if !init
{
	init=true
	ini_open("savedata.ini")
	var characterfile = "file" + global.char + string(slot)
	savelives=ini_read_real(characterfile,"lives",3)
	savecoins=ini_read_real(characterfile,"coins",0)
	savestage=ini_read_real(characterfile,"stage",0)
	saveday=ini_read_real(characterfile,"day",0)
	savemonth=ini_read_real(characterfile,"month",0)
	saveyear=ini_read_real(characterfile,"year",0)
	ini_close()
	spriteicon=(global.char="Y" ? spr_yaysuulifeicon : spr_teddylifeicon)
	minispriteicon=(global.char="Y" ? 0 : 1)
	spriteimag=(savestage>0 ? 3 : 0)
	getsaveinfo(savestage)
}