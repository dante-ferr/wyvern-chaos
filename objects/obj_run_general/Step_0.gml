randomize()

//zones


//Room switcher debbug
if (keyboard_check_pressed(ord("O")))
{
	global.current_zone --
	get_zones_info(global.current_zone)
	room_restart()
}
if (keyboard_check_pressed(ord("P")))
{
	global.current_zone ++
	get_zones_info(global.current_zone)
	room_restart()
}

if (keyboard_check_pressed(ord("G")))
{
	for (var i = 0; i < ds_list_size(active_paths); i ++)
	{
		path_goal_y[i] = mouse_y
	}
}

//////////////////// OBSTACLE GENERATION SYSTEM ////////////////////
#region Obstacle Generation System
//////////////////// PATH 
#region Path
////////// PATH HISTORY
#region Path History
timer_switch_hist_chunk += global.general_speed[0]
if (timer_switch_hist_chunk < 0)
{
	restart_tshc = true
	
	for (var i = 0; i < global.max_paths; i ++)
	{
		var ph_size = ds_list_size(global.path_hist_y[i])
		//repeat (step_size)
		//{
			//Path y and path size     
			for (var j = 0; j < ph_size - 1; j ++)
			{
				var py = ds_list_find_value(global.path_hist_y[i], j)
				var ps = ds_list_find_value(global.path_hist_size[i], j)
				var next_py = ds_list_find_value(global.path_hist_y[i], j + 1)
				var next_ps = ds_list_find_value(global.path_hist_size[i], j + 1)
				
				if (py != next_py) ds_list_replace(global.path_hist_y[i], j, next_py)
				if (ps != next_ps) ds_list_replace(global.path_hist_size[i], j, next_ps)
			}
			
			if (paths[i] = true)
			{
				ds_list_replace(global.path_hist_y[i], ph_size - 1, global.path_y[i])
				ds_list_replace(global.path_hist_size[i], ph_size - 1, global.path_size[i])
			}
			else
			{
				ds_list_replace(global.path_hist_y[i], ph_size - 1, noone)
				ds_list_replace(global.path_hist_size[i], ph_size - 1, noone)
			}
		//}
	}
	timer_switch_hist_chunk += global.path_hist_sep
}
#endregion

////////// PATH MOVEMENT
#region Path Movement
for (var i = 0; i < ds_list_size(active_paths); i ++)
{
	var current_path = ds_list_find_value(active_paths, i)
	var py = global.path_y[current_path]

	//Path size
	if (space_to_path_size[current_path] > 0)
	{
		space_to_path_size[current_path] += global.general_speed[0]
	}
	else
	{
		space_to_path_size[current_path] += space_to_path_size_max
		path_size_goal[current_path] = random_range(path_size_average - path_size_var, path_size_average + path_size_var)
	}
	
	var goal_dist = path_size_goal[current_path] - global.path_size[current_path]
	if (abs(goal_dist) > .25)
	{
		path_size_spd[current_path] = lerp(path_size_spd[current_path], goal_dist / (space_to_path_size_max), path_size_softness)
		global.path_size[current_path] += path_size_spd[current_path]// * global.general_speed[0]
	}

	//Path goal dist
	var path_radius = global.path_size[current_path] / 2
	var room_path_min = global.ceil_y + path_radius
	var room_path_max = global.floor_y[0] - path_radius
	var path_goal_dist = (room_path_max - room_path_min) / path_goal_dist_var
	
	var time_to_path_goal = (path_goal_y[current_path] - py) / space_to_path_goal_max[current_path] * abs(global.general_speed[0])
	if (merge_path[current_path] = noone)
	{
		if (space_to_path_goal[current_path] > 0)
		{
			space_to_path_goal[current_path] += global.general_speed[0]
		}
		else
		{
			space_to_path_goal_max[current_path] = random_range(space_to_path_goal_average - space_to_path_goal_var, space_to_path_goal_average + space_to_path_goal_var)
			space_to_path_goal[current_path] += space_to_path_goal_max[current_path]
			
			//Creating other path
			if (ds_list_size(active_paths) < global.max_paths)
			{
				var chance = random(100)
				if (chance < chance_create_path)
				{
					for (var j = 0; j < global.max_paths; j ++)
					{
						if (paths[j] = false)
						{
							ds_list_add(active_paths, j)
							paths[j] = true
							global.path_y[j] = py
							global.path_size[j] = global.path_size[current_path]
							
							break
						}
					}
				}
			}
		
			//Merging
			if (ds_list_size(active_paths) > 1 && another_path_is_merging() = false)
			{
				var chance = random(100)
				if (chance < chance_merge)
				{
					merge_path[current_path] = choose_one_path(current_path)
				}
			}
			
			//Determining path goal y
			//var rand_min = clamp(global.path_y[current_path] - path_goal_dist, room_path_min, room_path_max)
			//var rand_max = clamp(global.path_y[current_path] + path_goal_dist, room_path_min, room_path_max)
			
			path_goal_y[current_path] = random_range(room_path_min, room_path_max)
			
			//path_goal_y[current_path] = clamp(random_range(py - path_goal_max_dist, py + path_goal_max_dist), room_path_min, room_path_max)
		}
	}
	else
	{
		path_goal_y[current_path] = global.path_y[merge_path[current_path]]
		
		//Following the size of merge path
		global.path_size[current_path] = lerp(global.path_size[current_path], global.path_size[merge_path[current_path]], .2)
		
		//Being deleted
		if (abs(global.path_y[current_path] - path_goal_y[current_path]) < 1)
		{
			reset_path(current_path)
			
			paths[current_path] = false
			ds_list_delete(active_paths, ds_list_find_index(active_paths, current_path))
			merge_path[current_path] = noone
		}
	}
	
	//Changing path y
	if (path_goal_y[current_path] != global.path_y[current_path])
	{
		path_spd[current_path] = lerp(path_spd[current_path], time_to_path_goal, path_softness)
		global.path_y[current_path] += path_spd[current_path]// * global.general_speed[0]
	}
}
#endregion
#endregion

//////////////////// WALLS
#region Walls
var chance_create_wall = global.walls[2]
var chance_abort_wall = global.walls[3]

timer_switch_wall_chunk += global.general_speed[0]
if (timer_switch_wall_chunk < 0)
{
	var we_size = ds_list_size(wall_existence)
	
	//Creating wall
	if (active_wall = false)
	{
		ds_list_replace(wall_existence, we_size - 1, false)
		
		var chance = random(100)
		if (chance < chance_create_wall)
		{
			active_wall = true
		}
	}
	else
	{
		ds_list_replace(wall_existence, we_size - 1, true)
		active_wall_num ++
		
		if (active_wall_num >= min_wall_num)
		{
			var chance = random(100)
			if (chance < chance_abort_wall)
			{
				active_wall = false
				active_wall_num = 0
			}
		}
	}
	
	//Wall existence information flow
	for (var i = 0; i < we_size - 1; i ++)
	{
		var wall = ds_list_find_value(wall_existence, i)
		var next_wall = ds_list_find_value(wall_existence, i + 1)
		
		if (wall != next_wall)
		{ 
			ds_list_replace(wall_existence, i, next_wall)
		}
	}
	
	timer_switch_wall_chunk += wall_width
}
#endregion

////////// OBS SPAWN
var obs_index = draw_with_chance(chance_gspeed_alteration(global.obstacles[1]))
if (obs_index != -1)
{
	obstacle_spawn(global.obstacles[0][obs_index])
}
#endregion