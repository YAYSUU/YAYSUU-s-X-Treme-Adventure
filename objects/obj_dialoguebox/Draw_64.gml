/// @description Insert description here
// You can write your code in this editor
draw_set_halign(fa_left)
draw_set_font(global.subtitlefont)
if !nobox
{
	if (tutorialbox)
		draw_sprite(spr_dialoguebox_tutorial,0,0,0)
	else
		draw_sprite(spr_dialoguebox,0,0,0)
}
if (name != "")
{
	draw_text_dropshadow(16,327,name,namecolor)
}
var defaultcolor = tutorialbox ? "black" : "white"
if (finished)
	draw_textasset(16, 363, mytextasset, defaultcolor, false)
else
	draw_textasset(16, 363, mytextasset, defaultcolor, false, progress)