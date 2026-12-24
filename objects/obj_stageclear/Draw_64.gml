/// @description Insert description here
// You can write your code in this editor
draw_self()
draw_set_valign(fa_top)
draw_set_halign(fa_left)
draw_set_font(global.font)
if !global.inboss
{
	if display>=1
	{
		if global.speedrun=true
		{
			draw_sprite(spr_stopwatch,0,64+xoffset,288)
			draw_text(96+xoffset,288,obj_hud.timerstring)
			draw_sprite(spr_bonus,0,352+xoffset,288)
			draw_text(416+xoffset,288,obj_hud.timebonus)
		}
		else
		{
			draw_sprite(spr_stopwatch,0,96+xoffset,288)
			draw_text(128+xoffset,288,obj_hud.timerstring)
			draw_sprite(spr_bonus,0,320+xoffset,288)
			draw_text(384+xoffset,288,obj_hud.timebonus)
		}
	}
	if display>=2
	{
		draw_sprite(spr_yaysuucoinicon,0,96+xoffset,320)
		draw_text(128+xoffset,320,global.coins)
		draw_sprite(spr_bonus,0,320+xoffset,320)
		draw_text(384+xoffset,320,(global.coins * 10))
	}
	if display>=3
	{
		draw_sprite(spr_scoreicon,0,96+xoffset,384)
		draw_sprite(spr_total,0,128+xoffset,384)
		draw_text(192+xoffset,384,round(yearnedscore))
	}
	if display>=4
	{
		draw_sprite(spr_ranktext,0,544+xoffset,256)
		draw_sprite(spr_rank,rank,544+xoffset,288)
	}
}
if display>=5
{
	draw_set_halign(fa_right)
	if global.inputtype == 2
	{
		//draw_sprite(spr_next,1,416,416)
		draw_text_yxa(624+xoffset,416,"`d   Next","yellow",true,,global.buttonsprite ? spr_playstationbuttons : spr_xboxbuttons,4)
		//draw_sprite(spr_retry,1,512,416)
		if !global.arcade
		{
			draw_text_yxa(624+xoffset,432,"`d   Retry","orange",true,,global.buttonsprite ? spr_playstationbuttons : spr_xboxbuttons,5)
			draw_text_yxa(624+xoffset,448,"`d   Map","yellow",true,,global.buttonsprite ? spr_playstationbuttons : spr_xboxbuttons,6)
		}
	}
	else if global.inputtype == 1 || global.inputtype == 0
	{
		//draw_sprite(spr_next,0,416,416)
		draw_text_yxa(624+xoffset,416,keytostring(global.p1_jumpkey)+" Next","yellow",true)
		//draw_sprite(spr_retry,0,512,416)
		if !global.arcade
		{
			draw_text_yxa(624+xoffset,432,keytostring(global.p1_dashkey)+" Retry","orange",true)
			draw_text_yxa(624+xoffset,448,keytostring(global.p1_runkey)+" Map","yellow",true)
		}
	}
	else if global.inputtype == 3
	{
		draw_sprite(spr_resume,0,416,384)
		draw_sprite(spr_redo,0,480,384)
		draw_sprite(spr_quit,0,544,384)
	}
}