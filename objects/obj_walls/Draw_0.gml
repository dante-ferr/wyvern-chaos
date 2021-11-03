/// @description Insert description here
// You can write your code in this editor

add = obj_run_general.wall_width - obj_run_general.timer_switch_wall_chunk

if (global.walls[2] > 0) //The current zone has walls
{
	var we_size = ds_list_size(obj_run_general.wall_existence)
	for (var i = 0; i < we_size; i ++)
	{
		var previous_wall = ds_list_find_value(obj_run_general.wall_existence, i - 1)
		var middle_wall = ds_list_find_value(obj_run_general.wall_existence, i)
		var next_wall = ds_list_find_value(obj_run_general.wall_existence, i + 1)
		
		var w_width = obj_run_general.wall_width
	
		var w_subimg = 0
		var w_xscale = 1
		if (middle_wall = true)
		{
			if (previous_wall = false) //I'm a left lateral wall
			{
				w_xscale = -1
			}
			else if (next_wall = false) //I'm a right lateral wall
			{
				w_xscale = 1
			}
			else //I'm a center wall
			{
				var f1 = global.walls[0]
				var f2 = global.walls[1]
				w_subimg = irandom_range(f1 + 1, f2)
			}
			
			draw_sprite_ext(spr_wall, w_subimg, i * w_width - add + w_width / 2, 0, w_xscale, 1, 0, c_white, 1)
		}
	}
}