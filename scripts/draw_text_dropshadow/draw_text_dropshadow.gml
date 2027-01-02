function draw_text_dropshadow(xx, yy, texty, color){
	draw_text_colour(xx+1, yy+1, texty, c_black,c_black,c_black,c_black, draw_get_alpha() * 0.5)
	draw_text_colour(xx, yy, texty, color,color,color,color, draw_get_alpha())
}
function draw_text_dropshadow_ext(xx, yy, texty, color, width, sep = 16){
	draw_text_ext_colour(xx+1, yy+1, texty, sep, width, c_black,c_black,c_black,c_black, draw_get_alpha() * 0.5)
	draw_text_ext_colour(xx, yy, texty, sep, width, color,color,color,color, draw_get_alpha())
}
