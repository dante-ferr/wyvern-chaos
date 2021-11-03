// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function square_collision(xx, yy, sep_top, sep_bottom, sep_right, sep_left, obj) {
	var col = collision_rectangle(xx - sep_left, yy - sep_top, xx + sep_right, yy + sep_bottom, obj, true, true)
	return col
}