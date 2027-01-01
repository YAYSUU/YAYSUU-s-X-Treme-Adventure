if (global.showcollision)
{
	draw_self()
	if (y != intendedy)
		draw_sprite_ext(sprite_index, image_index, x, intendedy, image_xscale, image_yscale, image_angle, image_blend, 0.5)
}