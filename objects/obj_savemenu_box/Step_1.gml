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
	mytextasset = textasset_create("FILE " + string(slot+1) + "{n}{spr;spr_savescoreicon;0} " + string(gameprogress) +
	"%{n}{spr;spr_savelifeicon;" + string(minispriteicon) + "} " + string(savelives) + " {spr;spr_savecoinicon;0} " + string(savecoins) +
	"{n}{spr;spr_savetimeicon;0} " + string(savemonth)+"/"+string(saveday)+"/"+string_replace_all(string_format(saveyear,4,0)," ","0") +
	"{n}" + lvlname, 320) //big ahh textasset bro
}