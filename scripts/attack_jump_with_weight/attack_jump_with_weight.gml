// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information

function attack_jump_start_speed_with_weight(x_distance, y_distance, y_max_sep) {
	//var yms
	/*if (y_max_sep = "auto") */yms = (global.floor_y[0] - abs(y_distance)) * y_max_sep
	//else yms = y_max_sep
	//show_message(point_direction(0, 0, x_distance, y_distance))
	vspd = -sqrt(2 * weight * abs(y_distance + yms))
	if (x_distance != 0)
	{
		var time_to_y_reach = (-vspd + weight) / weight + sqrt((yms * 2) / weight)
		//show_message(time_to_y_reach)
		//var time_to_y_reach = (-vspd + weight) / weight
		hspd = (x_distance + (time_to_y_reach * -global.general_speed[0] + time_to_y_reach * -global.general_speed_add)) / time_to_y_reach
	}
}

//(sqrt(2 * weight * abs(y_distance)))