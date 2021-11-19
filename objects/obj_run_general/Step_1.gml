/// @description Insert description here
// You can write your code in this editor

//General speed
if (global.general_speed[0] > max_gspeed)
{
	global.general_speed[0] += global.general_speed_add
	global.general_speed_add = gs_add
}
else
{// show_debug_message("0 SPD")
	global.general_speed[0] = max_gspeed
	global.general_speed_add = 0
}
global.general_speed[1] = global.general_speed[0] * global.layers_distance[1]