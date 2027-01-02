draw_set_font(global.subtitlefont)
var drawtext
if (textprogress == maxprogress)
{
	drawtext = string_replace(text, "${original text}", "replacement text")
}
else if (finishingreplace)
{
	drawtext = string_copy(text, 1, textprogress)
}
else
{
	drawtext = string_replace(string_copy(text, 1, textprogress), "${original text}", "replacement text")
}
draw_text_ext(x, y, drawtext, 16, 400)