event_inherited()

//Image
angle += 5  

//Speed
if (set_spd = true)
{
	/*var len = spd
	vspd = attack_jump_start_speed_with_weight(y - (goal_y - 80))
	
	var dragon_xdist = obj_dragon_dad.const_x - x
	var time_to_y_reach = abs(vspd / weight)
	hspd = dragon_xdist / time_to_y_reach*/
	attack_jump_start_speed_with_weight(obj_dragon_dad.const_x - x, y - goal_y, 65)
	//show_message(hspd)
	//show_message(vspd)
	
	set_spd = false
}

/*
spd - weight			angle_add
distance_to_dragon		360

angle_add * dist = 360 * spd - 360 * weight
angle_add = 360 (spd - weight) / dist
*/