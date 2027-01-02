/// @description Insert description here
// You can write your code in this editor
draw_set_font(global.subtitlefont)
keyboard_string=""
keyboard_virtual_show(kbv_type_ascii,kbv_returnkey_go,kbv_autocapitalize_none,false)
if global.mobile
{
	virtual_key_add(544,384,64,64,vk_f12)
}
rewardstring=""
var disclaimer = "WHAT THE FACK ARE YOU DOING! THESE ARE SECRET CODES! Actually, do what you want. I don't care."
x=96
y=192
if (global.mobile)
	mytextasset = textasset_create("Press Go to confirm", 123123)
else if (global.inputtype == inputtype_controller)
	mytextasset = textasset_create("Press enter or {inp;jump} to confirm{n}Press escape or {inp;dash} to leave", 123123)
else
	mytextasset = textasset_create("Press enter to confirm{n}Press escape to leave", 123123)