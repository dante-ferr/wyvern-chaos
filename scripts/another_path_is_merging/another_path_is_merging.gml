// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function another_path_is_merging() {
	for (var i = 0; i < ds_list_size(active_paths); i ++)
	{
		if (merge_path[ds_list_find_value(active_paths, i)] != noone) return true
	}
	return false
}