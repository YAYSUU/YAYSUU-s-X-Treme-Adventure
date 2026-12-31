function draw_text_dropshadow(xx, yy, texty, color){
	draw_text_colour(xx+1, yy+1, texty, c_black,c_black,c_black,c_black, draw_get_alpha() * 0.5)
	draw_text_colour(xx, yy, texty, color,color,color,color, draw_get_alpha())
}