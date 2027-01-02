#macro c_picowhite #FFF1E8

function scr_colorfromstring(color){
	switch color {
		case "white":
		case "wit":
		return #FFF1E8
		
		case "lgray":
		case "lgry":
		return #C2C3C7
		
		case "dgray":
		case "dgry":
		return #5F574F
		
		case "black":
		case "blk":
		return #000000
		
		case "dblue":
		case "dblu":
		return #1D2B53
		
		case "crimson":
		case "crm":
		case "dred":
		return #7E2553
		
		case "dgreen":
		case "dgrn":
		return #008751
		
		case "brown":
		case "brw":
		case "poopyshitty":
		return #AB5236
		
		case "red":
		return #FF004D
		
		case "orange":
		case "orn":
		return #FFA300
		
		case "yellow":
		case "ylw":
		return #FFEC27
		
		case "green":
		case "grn":
		return #00E436
		
		case "blue":
		case "blu":
		return #29ADFF
		
		case "lavender":
		case "lav":
		return #83769C
		
		case "pink":
		case "pnk":
		return #FF77A8
		
		case "peach":
		case "pch":
		return #FFCCAA
		
		case "none":
		case "no":
		case "":
		return #FFFFFF
		
		default:
		show_error("invalid color " + color + " (refer to scr_colorfromstring)",true)
		return #000000
	}
}