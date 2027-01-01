/// @description yes
// You can write your code in this editor
if !global.inlevel
	return;
draw_set_alpha(image_alpha)
if image_alpha>0
{
	draw_sprite_tiled(spr_titlecard_tophalf,0,0+xoffset,-128+(128*image_alpha))
	draw_set_halign(0)
	draw_set_font(global.subtitlefont)
	draw_text_dropshadow(32, 16, charname+" in...", c_picowhite)
	draw_set_font(global.font)
	draw_text(32,32,stagename)
	draw_set_font(global.subtitlefont)
	draw_text_dropshadow(32, 64, actname, c_picowhite)
	draw_sprite_tiled(spr_titlecard_bottomhalf,0,0-xoffset,64-(64*image_alpha))
	draw_text_dropshadow(32, 448, mission, c_picowhite)
}
draw_set_alpha(1)