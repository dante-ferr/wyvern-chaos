/// @description Insert description here
// You can write your code in this editor

for (var i = 0; i < global.max_paths; i ++)
{
	reset_path(i)
	reset_path_hist(i)
}
clear_wall_existence()

ds_list_clear(obs_possible_spawn_locations)

if (surface_exists(global.path_surface))
{
	surface_set_target(global.path_surface)
	draw_clear_alpha(c_black, 0)
	surface_reset_target()
}

////////// PATH
//Path history
instance_create_layer(x, y, "Path", obj_path)