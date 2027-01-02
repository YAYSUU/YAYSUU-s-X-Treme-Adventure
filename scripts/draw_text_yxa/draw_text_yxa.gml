// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function draw_text_yxa(x,y,textstring,color,dropshadow,maxlength = 640,sprite = -1,subimg = 0){
	var colorhex = #FF00FF
	draw_set_font(global.subtitlefont) // NOT SO FAST!
	var alpha = draw_get_alpha()
	var xi = -1
	var yi = 0
	var codei = 0
	var shake = false
	var xshakeoffset = 0
	var yshakeoffset = 0
	
	textstring = string_wrap(string_replace_all(textstring, "\\n", "\n"),maxlength); // gotta love gamemaker!
	var alignleft=0
	switch draw_get_halign()
	{
		case fa_right:
		alignleft=string_width(textstring)
		break;
		case fa_center:
		alignleft=string_width(textstring)/2
		break;
		default:
		alignleft=0
		break;
	}
	
	for (var i = 1; i<=string_length(textstring); i++) {
		xi++
		var ch = string_char_at(textstring, i)
		if (ord(ch) == 10) || (ord(ch) == 13)
		{
			yi+=16
			xi=-1
			continue;
		}
		if ch == "`"
		{
			i++
			switch string_char_at(textstring, i)
			{
				case "s":
				shake = true
				i++
				codei--
				break;
				case "u":
				shake = false
				i++
				codei--
				break;
				case "d":
				draw_sprite(sprite,subimg,x+(16*xi)-alignleft,y+yi)
				i++
				codei--
				break;
				case "c":
				i++
				codei--
				//no more color. you are wrong.
				i++
				codei--
				break;
			}
			xi -= 1;
			i -= 1;
			continue;
		}
		xshakeoffset = shake?choose(-1,0,1):0
		yshakeoffset = shake?choose(-1,0,1):0
		if dropshadow
			draw_text_ext_color(x+(16*(xi))+(xshakeoffset)+1-alignleft,y+(yi)+(yshakeoffset)+1,string_char_at(textstring,i),16,maxlength,c_black,c_black,c_black,c_black,alpha/2)
		draw_text_ext_color(x+(16*(xi))+(xshakeoffset)-alignleft,y+(yi)+(yshakeoffset),string_char_at(textstring,i),16,maxlength,colorhex,colorhex,colorhex,colorhex,alpha)
	}
}