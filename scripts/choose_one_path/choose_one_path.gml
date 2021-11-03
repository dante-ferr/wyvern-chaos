// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function choose_one_path(exception) {
	var list = ds_list_create()
	for (var i = 0; i < ds_list_size(active_paths); i ++)
	{
		var val = ds_list_find_value(active_paths, i)
		if (val != exception) ds_list_add(list, val)
	}
	
	var chance = irandom(ds_list_size(list) - 1)
	return ds_list_find_value(list, chance)
}