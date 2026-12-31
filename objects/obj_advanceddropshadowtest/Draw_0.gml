myshadow = dropshadow_start(myshadow, 64, 64) //check if it still exists and start drawing on it
//all of this will get drop shadowed!
//anything you draw in here will use the position space of the surface, not the global position.
draw_sprite(sprite_index, image_index, sprite_xoffset, sprite_yoffset)
//end drop shadow
dropshadow_end(myshadow, x-sprite_xoffset, y-sprite_yoffset) //the anchor of the surface is always at the top left so you gotta move it yourself