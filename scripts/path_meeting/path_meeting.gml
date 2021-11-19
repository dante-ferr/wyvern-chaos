// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information

/*function path_meeting(xx, yy, sep_top, sep_bottom, sep_right, sep_left) {
	var path_col = false
	var without_value = 0
	for (var i = 0; i < global.max_paths; i ++)
	{
		for (var j = 0; j < 3; j ++)
		{
			switch(j)
			{
				case 0:
					var xxx = xx
					break
						
				case 1:
					var xxx = xx - sep_left
					break
						
				case 2:
					var xxx = xx + sep_right
					break
			}
			
			var pos = xxx - obj_run_general.timer_switch_hist_chunk
			var x_index1 = floor(pos / global.path_hist_sep)
			var x_index2 = ceil(pos / global.path_hist_sep)
			
			var py1 = ds_list_find_value(global.path_hist_y[i], x_index1)
			var py2 = ds_list_find_value(global.path_hist_y[i], x_index2)
			var py = lerp(py1, py2, xxx / global.path_hist_sep - x_index1)
			
			/*var x_index = round(xxx / global.path_hist_sep)
			var py = ds_list_find_value(global.path_hist_y[i], x_index)*/

			/*var ps = obj_run_general.path_size_average
				
			if (yy + sep_bottom > py - ps && yy - sep_top < py + ps && py != noone) path_col = true
		}
		if (py = noone) without_value ++
	}
	if (path_col = false && without_value < global.max_paths)
	{
		return false
	}
	else return true
}*/

function path_meeting(xx, yy, sep_top, sep_bottom, sep_right, sep_left) {
	var without_value = 0
	
	var reference_x = [xx, xx - sep_left, xx + sep_right]
	var ps = obj_run_general.path_size_average
	
	for (var i = 0; i < global.max_paths; i ++)
	{
		for (var j = 0; j < 3; j ++)
		{
			var py = path_y_from_x(i, reference_x[j])
			if (py = noone) without_value ++
			
			/*var x_index = round(xxx / global.path_hist_sep)
			var py = ds_list_find_value(global.path_hist_y[i], x_index)*/
			
			if (yy + sep_bottom >= py - ps && yy - sep_top <= py + ps && py != noone) return true
		}
	}
	if (without_value < global.max_paths * 3) return false
	else return true
}