/// @description thing that makes the titlecard go byebye
// You can write your code in this editor
if xoffset<64
	xoffset++
else
	xoffset=0
if goawaytime>0
	goawaytime-=1
else if goawaytime=0 && image_alpha>0
	image_alpha-=1/60
if image_alpha=0
	visible = false