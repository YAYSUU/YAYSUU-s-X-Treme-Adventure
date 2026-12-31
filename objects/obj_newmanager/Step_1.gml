#macro inputtype_keyboard 0
#macro inputtype_controller 2
#macro inputtype_mobile 3

var prevaxislh = axislh
var prevaxislv = axislv
axislh = gamepad_axis_value(global.p1_controlslot,gp_axislh)
axislv = gamepad_axis_value(global.p1_controlslot,gp_axislv)
var p2prevaxislh = p2axislh
var p2prevaxislv = p2axislv
p2axislh = gamepad_axis_value(global.p2_controlslot,gp_axislh)
p2axislv = gamepad_axis_value(global.p2_controlslot,gp_axislv)
var prevfullscreen = fullscreen 
fullscreen = window_get_fullscreen()

if (global.inputtype != inputtype_mobile)
{
	if keyboard_check_any_pressed(1) && global.inputtype != inputtype_keyboard
		global.inputtype = inputtype_keyboard
	// NOT ANYMORE!
}
if (gamepad_any_button_pressed(global.p1_controlslot) || axislh!=prevaxislh || axislv!=prevaxislv) && global.inputtype != 2 // GAMEPAD PLAYERS CAN REST EASY
	global.inputtype = inputtype_controller
if keyboard_check_any_pressed(2) && global.p2inputtype != inputtype_keyboard
	global.p2inputtype = inputtype_keyboard
if (gamepad_any_button_pressed(global.p2_controlslot) || p2axislh!=p2prevaxislh || p2axislv!=p2prevaxislv) && global.p2inputtype != 2
	global.p2inputtype = inputtype_controller
if (global.inputtype == inputtype_keyboard) || (global.inputtype == inputtype_mobile)
{
	global.key_left = keyboard_check(global.p1_leftkey)
	global.key_leftp = keyboard_check_pressed(global.p1_leftkey)
	global.key_right = keyboard_check(global.p1_rightkey)
	global.key_rightp = keyboard_check_pressed(global.p1_rightkey)
	global.key_up = keyboard_check(global.p1_upkey)
	global.key_upp = keyboard_check_pressed(global.p1_upkey)
	global.key_down = keyboard_check(global.p1_downkey)
	global.key_downp = keyboard_check_pressed(global.p1_downkey)
	global.key_jump = keyboard_check(global.p1_jumpkey)
	global.key_jumpp = keyboard_check_pressed(global.p1_jumpkey)
	global.key_dash = keyboard_check(global.p1_dashkey)
	global.key_dashp = keyboard_check_pressed(global.p1_dashkey)
	global.key_run = keyboard_check(global.p1_runkey)
	global.key_runp = keyboard_check_pressed(global.p1_runkey)
	global.key_start = keyboard_check_pressed(global.p1_startkey) && !keyboard_check(vk_alt)
	global.key_menuaccept = global.key_jumpp || (global.key_start && !global.menubuttontype)
	global.key_menuquit = global.key_dashp || (global.key_start && global.menubuttontype)
}
else if global.inputtype == inputtype_controller
{
	if gamepad_is_connected(global.p1_controlslot)
	{
		global.key_left = axislh < -global.sensitivity || gamepad_button_check(global.p1_controlslot,gp_padl)
		global.key_leftp = (axislh < -global.sensitivity && prevaxislh >= -global.sensitivity) || gamepad_button_check_pressed(global.p1_controlslot,gp_padl)
		global.key_right = axislh > global.sensitivity || gamepad_button_check(global.p1_controlslot,gp_padr)
		global.key_rightp = (axislh > global.sensitivity && prevaxislh <= global.sensitivity) || gamepad_button_check_pressed(global.p1_controlslot,gp_padr)
		global.key_up = axislv < -global.sensitivity || gamepad_button_check(global.p1_controlslot,gp_padu)
		global.key_upp = (axislv < -global.sensitivity && prevaxislv >= -global.sensitivity) || gamepad_button_check_pressed(global.p1_controlslot,gp_padu)
		global.key_down = axislv > global.sensitivity || gamepad_button_check(global.p1_controlslot,gp_padd)
		global.key_downp = (axislv > global.sensitivity && prevaxislv <= global.sensitivity) || gamepad_button_check_pressed(global.p1_controlslot,gp_padd)
		if (global.buttonsprite == 2) //this is prob stupid
		{
			global.key_jump = gamepad_button_check(global.p1_controlslot,gp_face2)
			global.key_jumpp = gamepad_button_check_pressed(global.p1_controlslot,gp_face2)
			global.key_dash = gamepad_button_check(global.p1_controlslot,gp_face1)
			global.key_dashp = gamepad_button_check_pressed(global.p1_controlslot,gp_face1)
			global.key_run = gamepad_button_check(global.p1_controlslot,gp_face4)
			global.key_runp = gamepad_button_check_pressed(global.p1_controlslot,gp_face4)
		}
		else
		{
			global.key_jump = gamepad_button_check(global.p1_controlslot,gp_face1)
			global.key_jumpp = gamepad_button_check_pressed(global.p1_controlslot,gp_face1)
			global.key_dash = gamepad_button_check(global.p1_controlslot,gp_face2)
			global.key_dashp = gamepad_button_check_pressed(global.p1_controlslot,gp_face2)
			global.key_run = gamepad_button_check(global.p1_controlslot,gp_face3)
			global.key_runp = gamepad_button_check_pressed(global.p1_controlslot,gp_face3)
		}
		global.key_start = gamepad_button_check_pressed(global.p1_controlslot,gp_start)
		global.key_menuaccept = global.key_jumpp || global.key_start
		global.key_menuquit = global.key_dashp
	}
	else
		global.inputtype=inputtype_keyboard // FUCK YOU NO CONTROLLER SCREEN!
}
if (global.p2inputtype == inputtype_keyboard)
{
	global.p2_key_left = keyboard_check(global.p2_leftkey)
	global.p2_key_leftp = keyboard_check_pressed(global.p2_leftkey)
	global.p2_key_right = keyboard_check(global.p2_rightkey)
	global.p2_key_rightp = keyboard_check_pressed(global.p2_rightkey)
	global.p2_key_up = keyboard_check(global.p2_upkey)
	global.p2_key_upp = keyboard_check_pressed(global.p2_upkey)
	global.p2_key_down = keyboard_check(global.p2_downkey)
	global.p2_key_downp = keyboard_check_pressed(global.p2_downkey)
	global.p2_key_jump = keyboard_check(global.p2_jumpkey)
	global.p2_key_jumpp = keyboard_check_pressed(global.p2_jumpkey)
	global.p2_key_dash = keyboard_check(global.p2_dashkey)
	global.p2_key_dashp = keyboard_check_pressed(global.p2_dashkey)
	global.p2_key_run = keyboard_check(global.p2_runkey)
	global.p2_key_runp = keyboard_check_pressed(global.p2_runkey)
	global.p2_key_start = keyboard_check_pressed(global.p2_startkey) && !keyboard_check(vk_alt)
	global.p2_key_menuaccept = global.p2_key_jumpp || (global.p2_key_start && !global.menubuttontype)
	global.p2_key_menuquit = global.p2_key_dashp || (global.p2_key_start && global.menubuttontype)
}
else if global.p2inputtype == inputtype_controller
{
	if gamepad_is_connected(global.p2_controlslot)
	{
		global.p2_key_left = p2axislh < -global.sensitivity || gamepad_button_check(global.p2_controlslot,gp_padl)
		global.p2_key_leftp = (p2axislh < -global.sensitivity && p2prevaxislh >= -global.sensitivity) || gamepad_button_check_pressed(global.p2_controlslot,gp_padl)
		global.p2_key_right = p2axislh > global.sensitivity || gamepad_button_check(global.p2_controlslot,gp_padr)
		global.p2_key_rightp = (p2axislh > global.sensitivity && p2prevaxislh <= global.sensitivity) || gamepad_button_check_pressed(global.p2_controlslot,gp_padr)
		global.p2_key_up = p2axislv < -global.sensitivity || gamepad_button_check(global.p2_controlslot,gp_padu)
		global.p2_key_upp = (p2axislv < -global.sensitivity && p2prevaxislv >= -global.sensitivity) || gamepad_button_check_pressed(global.p2_controlslot,gp_padu)
		global.p2_key_down = p2axislv > global.sensitivity || gamepad_button_check(global.p2_controlslot,gp_padd)
		global.p2_key_downp = (p2axislv > global.sensitivity && p2prevaxislv <= global.sensitivity) || gamepad_button_check_pressed(global.p1_controlslot,gp_padd)
		if (global.buttonsprite == 2) //this is prob stupid
		{
			global.p2_key_jump = gamepad_button_check(global.p2_controlslot,gp_face2)
			global.p2_key_jumpp = gamepad_button_check_pressed(global.p2_controlslot,gp_face2)
			global.p2_key_dash = gamepad_button_check(global.p2_controlslot,gp_face1)
			global.p2_key_dashp = gamepad_button_check_pressed(global.p2_controlslot,gp_face1)
			global.p2_key_run = gamepad_button_check(global.p2_controlslot,gp_face4)
			global.p2_key_runp = gamepad_button_check_pressed(global.p2_controlslot,gp_face4)
		}
		else
		{
			global.p2_key_jump = gamepad_button_check(global.p2_controlslot,gp_face1)
			global.p2_key_jumpp = gamepad_button_check_pressed(global.p2_controlslot,gp_face1)
			global.p2_key_dash = gamepad_button_check(global.p2_controlslot,gp_face2)
			global.p2_key_dashp = gamepad_button_check_pressed(global.p2_controlslot,gp_face2)
			global.p2_key_run = gamepad_button_check(global.p2_controlslot,gp_face3)
			global.p2_key_runp = gamepad_button_check_pressed(global.p2_controlslot,gp_face3)
		}
		global.p2_key_start = gamepad_button_check_pressed(global.p2_controlslot,gp_start)
		global.p2_key_menuaccept = global.p2_key_jumpp || global.p2_key_start
		global.p2_key_menuquit = global.p2_key_dashp
	}
	else
		global.p2inputtype = inputtype_keyboard
}
else
{
	global.key_left = false
	global.key_leftp = false
	global.key_right = false
	global.key_rightp = false
	global.key_up = false
	global.key_upp = false
	global.key_down = false
	global.key_downp = false
	global.key_jump = false
	global.key_jumpp = false
	global.key_dash = false
	global.key_dashp = false
	global.key_run = false
	global.key_runp = false
	global.key_start = false
}
global.globaltimer++
if (windowtimer > 0)
	windowtimer--
if (!fullscreen && prevfullscreen) || (inwidescreen() && !(window_get_width()=640*global.screenscale*2))
{
	window_set_size(640*global.screenscale*(inwidescreen()*2),480*global.screenscale)
	window_center()
}
if (windowtimer < 1 || newwindowname != windowname)
{
	if (windowpos < 1)
		windowpos += 0.05
	else if (newwindowname != windowname)
		windowname = newwindowname
}
else
{
	if (windowpos > 0)
		windowpos -= 0.05
}