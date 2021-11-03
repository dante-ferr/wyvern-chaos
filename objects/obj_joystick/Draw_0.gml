/// @description Insert description here
// You can write your code in this editor

draw_self()

if (being_held = true)
{
	var len = sprite_get_width(sprite_index) / 2
	var xx = x + lengthdir_x(len, angle)
	var yy = y + lengthdir_y(len, angle)
	draw_sprite_ext(spr_joystick_arrow, 0, xx, yy, 1, 1, angle, c_white, image_alpha)
}