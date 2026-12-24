moving=false
ini_open("savedata.ini")
var characterfile="file"+global.char+string(global.slot)
global.lives=ini_read_real(characterfile,"lives",3)
global.coins=ini_read_real(characterfile,"coins",0)
ini_close()
flavorstring=" "