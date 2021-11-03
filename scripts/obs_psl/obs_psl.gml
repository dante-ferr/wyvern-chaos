function obs_psl(reference_x, spr, area_ystart, area_yend) {
	sprite_sep(spr, true, 1, 1, 1, 1)
	
	var possible_spawn = ds_list_create()
	for (var i = area_ystart + sep_top; i < area_yend - sep_bottom; i += global.psl_step)
	{
		if (path_meeting(reference_x, i, sep_top, sep_bottom, sep_right, sep_left) = false &&
		(square_collision(reference_x, i, sep_top, sep_bottom, sep_right, sep_left, obj_obstacles_dad) = noone)) //Without near obstacle
		{
			//show_debug_message(1)
			ds_list_add(possible_spawn, i)
		}
	}
	var list_size = ds_list_size(possible_spawn)
	var list_value
	if (list_size > 0)
	{
		list_value = ds_list_find_value(possible_spawn, irandom(list_size - 1))
	}
	else
	{
		list_value = noone
	}
	
	ds_list_destroy(possible_spawn)
	return list_value
}