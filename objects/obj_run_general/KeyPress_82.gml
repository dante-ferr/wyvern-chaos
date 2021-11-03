for (var i = 0; i < array_length(paths); i ++)
{
	ds_list_destroy(global.path_hist_y[i])
	ds_list_destroy(global.path_hist_size[i])
}
ds_list_destroy(global.zone_name)
ds_list_destroy(obs_possible_spawn_locations)
ds_list_destroy(active_paths)

ds_list_destroy(wall_existence)

game_restart()