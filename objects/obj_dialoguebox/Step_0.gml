/// @description Insert description here
// You can write your code in this editor
if (!finished)
{
    if (playaudiosingle && !hasplayedaudiosingle)
    {
        audio_play_sound(dialoguesound, 1, false, global.sndvol);
        hasplayedaudiosingle = true;
    }
    
    if (progressdelay == 0)
    {
        progress++
		progressdelay = 1
        /*if (string_char_at(text, progress) == "." || string_char_at(text, progress) == "?" || string_char_at(text, progress) == "!" || string_char_at(text, progress) == ":") && string_char_at(text,progress+1) == " "
            progressdelay = 15;
        else if (string_char_at(text, progress) == ",") && string_char_at(text, progress+1) == " "
            progressdelay = 10;
        else
            progressdelay = 1;
        
        if (progress >= string_length(text))
        {
            finished = true;
        }
		else if (!playaudiosingle)
        {
			if !(string_char_at(text, progress)==" ")
			{
				audio_play_sound(dialoguesound, 1, false, global.sndvol);
			}
        }*/
		if (progress >= maxprogress)
		{
			finished = true
		}
		else if (!playaudiosingle)
		{
			audio_play_sound(dialoguesound, 1, false, global.sndvol);
		}
    }
    else
    {
        progressdelay--;
    }
}
if (voicebox)
{
	if (!audio_is_playing(dialoguesound))
		instance_destroy()
}
else if (global.key_jumpp && !tutorialbox)
{
    if (finished)
        instance_destroy();
    else
        finished = true;
}