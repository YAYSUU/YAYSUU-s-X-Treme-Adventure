/// @description Insert description here
// You can write your code in this editor
var xx = camera_get_view_x(view_camera[view_current]);
var yy = camera_get_view_y(view_camera[view_current]);
draw_sprite(spr_uncannynews,0,xx,yy)
draw_set_halign(0)
draw_set_font(global.subtitlefont)
var white = scr_colorfromstring("wit")
draw_text_colour(xx-strlen*17+xoffset, yy+465, str, c_black, c_black, c_black, c_black, 1)
draw_text_colour(xx-strlen*16+xoffset, yy+464, str, white, white, white, white, 1)