/// @description which level am i on
// You can write your code in this editor
if (global.levelloadtype == loadtype.nextroom || !global.inlevel || global.inboss || global.inhub)
	return;
image_alpha=1
visible = true // FUCK YOU! YOU FUCKIN' DICK.
x=288 // sorry, this is hardcoded
y=192
goawaytime=120
xoffset=0
switch global.char {
	case "Y":
	charname="YAYSUU"
	break;
	case "T":
	charname="TEDDY"
	break;
}
switch room {
	case room_chillfields_1:
	stagename="CHILL FIELDS"
	actname="Stage 1"
	mission="Enter the mountain!"
	break;
	case room_chillfields_2:
	case room_chillfields_2b:
	case room_chillfields_2c:
	case room_chillfields_2d:
	stagename="CHILL FIELDS"
	actname="Stage 2"
	mission="Make it across the giant cave!"
	break;
	case room_mysticmanor_1:
	case room_mysticmanor_1b:
	case room_mysticmanor_1c:
	stagename="MYSTIC MANOR"
	actname="Stage 1"
	mission="Arrive at your reserved room!"
	break;
	case room_mysticmanor_2:
	case room_mysticmanor_2b:
	case room_mysticmanor_2c:
	case room_mysticmanor_2d:
	stagename="MYSTIC MANOR"
	actname="Stage 2"
	mission="Get out of the hotel!"
	break;
	case room_glowstickcity:
	stagename="GLOWSTICK CITY"
	actname="from Uncanny Cat Golf"
	mission="Indulge yourself in consumerism!"
	break;
	case room_tutorial:
	stagename="TUTORIAL"
	actname="Stage"
	mission="Learn how to play as "+charname+"!"
	break;
	case room_chilifields_a:
	case room_chilifields_b:
	case room_chilifields_c:
	case room_chilifields_d:
	case room_chilifields_e:
	stagename="CHILI FIELDS"
	actname="Hard Mode"
	mission="Survive the deadly gauntlet."
	break;
	case room_dev:
	stagename="FUN DEV ROOM!"
	actname="Room"
	mission="Enjoy our selection of testing goods!"
	break;
	default:
	image_alpha=0
	stagename=""
	actname=""
	mission=""
	break;
}
draw_set_font(global.subtitlefont)
mission = string_wrap("Mission: " + mission, 576)