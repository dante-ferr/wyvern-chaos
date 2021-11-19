//Drawing path
add = global.path_hist_sep - obj_run_general.timer_switch_hist_chunk

if (surface_exists(global.path_surface))
{
	surface_set_target(global.path_surface)
	draw_clear_alpha(c_black, 0)
	for (var i = 0; i < global.max_paths; i ++)
	{
		var current_path = i
		var ph_width = ds_list_size(global.path_hist_y[i])
		for (var j = 0; j < ph_width - 1; j ++)
		{
			var x1 = j * global.path_hist_sep - add
			if (x1 < room_width)
			{
				var x2 = (j + 1) * global.path_hist_sep - add
				var y1 = ds_list_find_value(global.path_hist_y[current_path], j)
				var y2 = ds_list_find_value(global.path_hist_y[current_path], j + 1)
				var ps = ds_list_find_value(global.path_hist_size[current_path], j)
				if (y1 != noone && y2 != noone)
				{
					/*show_message(x1)
					show_message(x2)
					show_message(y1)
					show_message(y2)*/
					
					draw_line_width_color(x1, y1, x2, y2, ps, c_white, c_white)
					draw_circle(x1, y1, ps / 2, false)
				}
			}
		}
	}

	surface_reset_target()

	if (global.draw_p = true)
	{
		draw_set_alpha(.2)
		draw_surface(global.path_surface, 0, 0)
		draw_set_alpha(1)
	}
}