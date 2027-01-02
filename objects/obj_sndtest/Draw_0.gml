/// @description Insert description here
// You can write your code in this editor
draw_set_font(global.font)
draw_set_halign(fa_left)
draw_set_valign(fa_top)
draw_text(32,32,"SOUND TEST")
draw_set_font(global.subtitlefont)
draw_text_dropshadow(32, 64, sndname, c_picowhite)
draw_textasset(32, room_height-80, mytextasset, "white", true)
draw_sprite_ext(spr_ostrecord,0,512,352,1,1,angle,c_white,1)