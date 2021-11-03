// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function dist_to_frames(dist, spd){
	var fut_g_spd = global.general_speed[0]
	var fut_distance = 0
	var fut_frames = 0
	while (fut_distance < dist)
	{
		fut_distance += abs(fut_g_spd + spd)
		if (fut_g_spd > obj_run_general.max_gspeed)
		{ 
			fut_g_spd += global.general_speed_add
		}
		if (fut_g_spd <= obj_run_general.max_gspeed)
		{
			fut_g_spd = obj_run_general.max_gspeed
		}
			
		fut_frames ++
	}
		
	return fut_frames - 1
}