/// @description Insert description here
// You can write your code in this editor
cameraoffset=0
skipped=false
flower=false
stringchr=0
bossname="BITCH"
nameoffset = 128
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
dialogueprogress=0
talking=false
talked=false
show_debug_message((dialoguething + global.char));
dialoguestruct = global.bossdialoguestruct[$ (dialoguething + global.char)]
defaultbossspr = asset_get_index(dialoguestruct.defaultbossspr)
defaultplyspr = asset_get_index(dialoguestruct.defaultplyspr)
dialoguearray = dialoguestruct.dialogue
obj_cutsceneboss.sprite_index = defaultbossspr