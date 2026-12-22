draw_set_font(global.font)
if point!=noone
{
	switch point.zoneid
	{
		case 0:
		draw_text(0,0,"EXTRA STAGES")
		flavorstring="Crossovers, remixes, and other additional stages outside the story! "
		break;
		case 1:
		draw_text(0,0,"CHILL FIELDS")
		flavorstring="A beautiful, seaside meadow with a scenic vista, home to a small village and a deep, large cave network. "
		break;
		case 2:
		draw_text(0,0,"MYSTIC MANOR")
		flavorstring="A mysterious mansion-like hotel complex home to twisting corridors and staircases, and ghosts offering hotel service quality to DIE for! "
		break;
		case 3:
		draw_text(0,0,"SCALLYWAG SHIP")
		flavorstring="Yarr! All aboard the SS Scallywag. This creatively named ship is armed with a crew of skeletal rebels, and ready for adventure across the sea! "
		break;
		case 4:
		draw_text(0,0,"VOLCANIC TUNDRA")
		flavorstring="A quiet, lonely mountain marks the penultimate frontier of your journey. It is said to erupt into a raging volcano when you least expect it...! "
		break;
		case 5:
		draw_text(0,0,"FORTRESS FRINGLEBERT")
		flavorstring="The dastardly Fringlebert's base of operations, in the veneer of an old castle. Inside, any number of poor souls could be getting roboticized and sent out as his foot-soldiers... so make no mistake, this place is trouble with a capital T! "
		break;
		default:
		flavorstring=" "
		break;
	}
}
else
	flavorstring=" "
draw_sprite(global.char="Y"? spr_yaysuulifeicon : spr_teddylifeicon,3,32,384)
draw_text(96,384,global.lives)
draw_sprite(spr_yaysuucoinicon,0,96,416)
draw_text(128,416,global.coins)