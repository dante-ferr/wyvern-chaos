// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information

function nearest_path(reference_x, reference_y) {
	var near_path = noone
	var path_dist = noone
	
	var p_index = round(reference_x / global.path_hist_sep)
	for (var i = 0; i < global.max_paths; i ++)
	{
		var yy = ds_list_find_value(global.path_hist_y[i], p_index)
		var dist = abs(yy - reference_y)
		if ((dist < path_dist || path_dist = noone) && yy != noone)
		{
			path_dist = dist
			near_path = i
		}
	}
	//show_debug_message(near_path)
	return near_path
}