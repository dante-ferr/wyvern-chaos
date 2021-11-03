// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function path_y_from_x(path_id, path_x){
	return ds_list_find_value(global.path_hist_y[path_id], round(path_x / global.path_hist_sep))
}