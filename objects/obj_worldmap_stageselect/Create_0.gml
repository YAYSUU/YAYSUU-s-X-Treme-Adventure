/// @description Insert description here
// You can write your code in this editor
select=0
zoneinit(obj_worldmap_cursor.point.zoneid)
/*currentlevel=lvlindex[0]
endlevel=endlvlindex[0]
lvlname=lvlnameindex[0]
actname=actnameindex[0]
sprname=lvlsprindex[0]
bosslvl=true
ini_open("savedata.ini")
var characterfile = "file"+global.char+string(global.slot)
hiscore=ini_read_real(characterfile+"_records",string(endlevel)+string("_score"),0)
timer = ini_read_real(characterfile+"_records",string(endlevel)+string("_time"),359999)
timestring=string_replace_all(string_format(floor(timer / 3600), 2, 0) + ":" + string_format(floor(timer / 60) % 60, 2, 0) + "." + string_format(timer % 60, 2, 0), " ", "0")
ini_close()
if hiscore>=2500
{
	rank=4
}
else if hiscore>=2000
{
	rank=3
}
else if hiscore>=1500
{
	rank=2
}
else if hiscore>=1000
{
	rank=1
}
else {
	rank=0
}*/
xoffset=0
changedlevel = false
bosslvl=true
event_user(0)
myshadow = dropshadow_check(-1, 640, 32)