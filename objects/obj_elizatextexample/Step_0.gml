if (textprogress < maxprogress)
{
	if (progdelay == 0)
	{
		progdelay = 1
		textprogress++
	}
	else
		progdelay--
}
if (global.p2_key_upp)
	textprogress = 0
if (global.p2_key_leftp)
	finishingreplace = false
if (global.p2_key_rightp)
	finishingreplace = true