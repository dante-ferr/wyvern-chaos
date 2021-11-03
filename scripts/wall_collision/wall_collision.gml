// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function wall_collision(x, sep_right, sep_left){
	var right_w_index = round((x + sep_right) / wall_width)
	var left_w_index = round((x - sep_left) / wall_width)
	
	var col = true
	for (var i = left_w_index; i < right_w_index; i ++)
	{
		if (ds_list_find_value(wall_existence, i) = false) col = false
	}
	
	if (col = true) return true
	else return false
}