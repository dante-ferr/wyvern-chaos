// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information

function ds_grid_find_index(grid, value, column) {
	for (var i = 0; i < ds_grid_height(grid); i ++)
	{
		if (value = grid[# i, column])
		{
			return i
			ds_grid_destroy(grid)
			break
		}
	}
}