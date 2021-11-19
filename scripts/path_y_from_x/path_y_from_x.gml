// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function path_y_from_x(path_id, path_x){
	path_x -= obj_run_general.timer_switch_hist_chunk
	var x_index1 = floor(path_x / global.path_hist_sep)
	var x_index2 = ceil(path_x / global.path_hist_sep)
			
	var py1 = ds_list_find_value(global.path_hist_y[path_id], x_index1)
	var py2 = ds_list_find_value(global.path_hist_y[path_id], x_index2)
	
	return lerp(py1, py2, (path_x + obj_run_general.timer_switch_hist_chunk) / global.path_hist_sep - x_index1)
	//return ds_list_find_value(global.path_hist_y[path_id], round(path_x / global.path_hist_sep))
}