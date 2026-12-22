draw_set_font(global.font)
draw_set_halign(fa_left)
draw_text(0,0,"FILE SELECT")
draw_set_halign(fa_right)
if global.inputtype == 2
{
	draw_text_yxa(624,416,"`d   Select","white",true,,global.buttonsprite ? spr_playstationbuttons : spr_xboxbuttons,4)
	draw_text_yxa(624,432,"`d   Back","white",true,,global.buttonsprite ? spr_playstationbuttons : spr_xboxbuttons,5)
	draw_text_yxa(624,448,"`d   Delete","white",true,,global.buttonsprite ? spr_playstationbuttons : spr_xboxbuttons,6)
}
else if global.inputtype == 1 || global.inputtype == 0
{
	draw_text_yxa(624,416,keytostring(global.p1_jumpkey)+" Select","white",true)
	draw_text_yxa(624,432,keytostring(global.p1_dashkey)+" Back","white",true)
	draw_text_yxa(624,448,keytostring(global.p1_runkey)+" Delete","white",true)
}
draw_set_halign(fa_left)