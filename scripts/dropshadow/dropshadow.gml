function dropshadow_check(dropsurf, width, height){
	if (!surface_exists(dropsurf))
	    dropsurf = surface_create(width, height)
	show_debug_message("advanced dropshadow is probably not that useful anymore :/ check " + object_get_name(object_index))
	return dropsurf
}
function dropshadow_cleanup(dropsurf){
	if (surface_exists(dropsurf))
	    surface_free(dropsurf)
}
function dropshadow_start(dropsurf, width, height){
	if (!surface_exists(dropsurf))
	    dropsurf = surface_create(width, height)
	surface_set_target(dropsurf)
	draw_clear_alpha(c_white, 0)
	return dropsurf
}
function dropshadow_end(dropsurf, posx, posy, offx = 1, offy = 1, alpha = 1, color = #000000){
	surface_reset_target()
	draw_surface_ext(dropsurf, posx + offx, posy + offy, 1, 1, 0, color, alpha * 0.5)
	draw_surface(dropsurf, posx, posy)
}