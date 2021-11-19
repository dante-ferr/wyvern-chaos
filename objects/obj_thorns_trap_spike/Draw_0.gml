/// @description Insert description here
// You can write your code in this editor

event_inherited()

var ii_check = clamp(image_index - 4, 0, 1000)
var xx = x + fake_3d_x_sep(8) * ii_check
draw_sprite_ext(sprite_index, 0, x, y, xscale, yscale, image_angle, image_blend, image_alpha)
draw_sprite_ext(sprite_index, image_index, xx, y + 3 * ii_check, xscale, yscale, image_angle, image_blend, image_alpha)