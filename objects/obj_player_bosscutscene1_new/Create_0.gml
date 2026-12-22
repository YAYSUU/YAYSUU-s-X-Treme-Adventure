/// @description Insert description here
// You can write your code in this editor
event_inherited();
cameraoffset=0
pancamera=false
skipped=false
flower=false
bossname="ELECTRO-BOT"
stringchr=0
if global.arcade || global.levelloadtype=loadtype.respawn // skip the walk
{
	x=160
	talked=true
	skipped=true
}
else {
	x=-64
}
sprite_index=global.mainplayer.playersprites[playersprite.idle]
endialog=8