///@description update select text or something
if (!bosslvl)
	textasset_cleanup(statstextasset)
currentlevel=lvlindex[select]
endlevel=endlvlindex[select]
lvlname=lvlnameindex[select]
actname=actnameindex[select]
sprname=lvlsprindex[select]
bosslvl=lvlisboss[select]
ini_open("savedata.ini")
var characterfile = "file"+global.char+string(global.slot)
hiscore=ini_read_real(characterfile+"_records",string(endlevel)+string("_score"),0)
timer = ini_read_real(characterfile+"_records",string(endlevel)+string("_time"),359999)
timestring=string_replace_all(string_format(floor(timer / 3600), 2, 0) + ":" + string_format(floor(timer / 60) % 60, 2, 0) + "." + string_format(timer % 60, 2, 0), " ", "0")
ini_close()
if (!bosslvl)
{
	statstextasset = textasset_create("{spr;spr_savescoreicon;0} " + string(hiscore) + "{n}{spr;spr_savetimeicon;0} " + timestring, 123123)
}
if hiscore>=2500
	rank=4
else if hiscore>=2000
	rank=3
else if hiscore>=1500
	rank=2
else if hiscore>=1000
	rank=1
else
	rank=0