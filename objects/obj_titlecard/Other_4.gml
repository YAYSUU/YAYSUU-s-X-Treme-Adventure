/// @description which level am i on
// You can write your code in this editor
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
	break;
	case room_chillfields_2:
	stagename="CHILL FIELDS"
	actname="Stage 2"
	break;
	case room_mysticmanor_1:
	stagename="MYSTIC MANOR"
	actname="Stage 1"
	break;
	case room_mysticmanor_2:
	stagename="MYSTIC MANOR"
	actname="Stage 2"
	break;
	case room_glowstickcity:
	stagename="GLOWSTICK CITY"
	actname="from Uncanny Cat Golf"
	break;
	case room_tutorial:
	stagename="TUTORIAL"
	actname="Stage"
	break;
	case room_chilifields_a:
	stagename="CHILI FIELDS"
	actname="Hard Mode"
	break;
	default:
	image_alpha=0
	break;
}